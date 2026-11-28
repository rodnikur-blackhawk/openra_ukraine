using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.Json;
using OpenRA;
using OpenRA.FileSystem;
using ModFileSystem = OpenRA.FileSystem.FileSystem;
using OpenRA.Mods.Common.FileSystem;

namespace OpenRA.Mods.Ukraine
{
	public sealed class UkrainianContentFileSystemLoader : ContentInstallerFileSystemLoader, IFileSystemLoader
	{
		const string MapsMount = "ukrainian-ra-maps";
		const string MissionTextPath = "ukraine|fluent/maps/mission-text.json";
		const string MissionMessagesPath = "ukraine|fluent/maps/";
		static readonly UTF8Encoding Utf8 = new(false);

		void IFileSystemLoader.Mount(ModFileSystem fileSystem, ObjectCreator objectCreator)
		{
			Mount(fileSystem, objectCreator);

			using var text = fileSystem.Open(MissionTextPath);
			var missions = JsonSerializer.Deserialize<Dictionary<string, Dictionary<string, Dictionary<string, string>>>>(text);
			fileSystem.Mount(new MapsMountPackage(missions), MapsMount);
		}

		sealed class MapsMountPackage : IReadOnlyPackage
		{
			readonly Dictionary<string, Dictionary<string, Dictionary<string, string>>> missions;

			public MapsMountPackage(Dictionary<string, Dictionary<string, Dictionary<string, string>>> missions)
			{
				this.missions = missions;
			}

			public string Name => MapsMount;
			public IEnumerable<string> Contents => Array.Empty<string>();
			public bool Contains(string filename) => filename == "maps";
			public Stream GetStream(string filename) => null;

			public IReadOnlyPackage OpenPackage(string filename, ModFileSystem context)
			{
				return filename == "maps" ? new MapsPackage((IReadWritePackage)context.OpenPackage("ra|maps"), missions) : null;
			}

			public void Dispose() { }
		}

		sealed class MapsPackage : IReadWritePackage
		{
			readonly IReadWritePackage stock;
			readonly Dictionary<string, Dictionary<string, Dictionary<string, string>>> missions;

			public MapsPackage(IReadWritePackage stock, Dictionary<string, Dictionary<string, Dictionary<string, string>>> missions)
			{
				this.stock = stock;
				this.missions = missions;
			}

			public string Name => stock.Name;
			// The engine randomly picks among shellmaps it discovers.
			public IEnumerable<string> Contents => stock.Contents.Where(filename => Path.GetFileNameWithoutExtension(filename) != "desert-shellmap");
			public bool Contains(string filename) => stock.Contains(filename);
			public Stream GetStream(string filename) => stock.GetStream(filename);

			public IReadOnlyPackage OpenPackage(string filename, ModFileSystem context)
			{
				var map = stock.OpenPackage(filename, context);
				if (map == null)
					return null;

				var id = Path.GetFileNameWithoutExtension(filename);
				missions.TryGetValue(id, out var replacements);
				var messagesPath = MissionMessagesPath + id + ".ftl";
				return replacements != null || (map.Contains("map.ftl") && context.Exists(messagesPath))
					? new LocalizedMapPackage(map, replacements, context, messagesPath)
					: map;
			}

			public void Update(string filename, byte[] contents) => stock.Update(filename, contents);
			public void Delete(string filename) => stock.Delete(filename);
			public void Dispose() => stock.Dispose();
		}

		sealed class LocalizedMapPackage : IReadOnlyPackage
		{
			readonly IReadOnlyPackage stock;
			readonly Dictionary<string, Dictionary<string, string>> replacements;
			readonly ModFileSystem context;
			readonly string messagesPath;

			public LocalizedMapPackage(IReadOnlyPackage stock, Dictionary<string, Dictionary<string, string>> replacements,
				ModFileSystem context, string messagesPath)
			{
				this.stock = stock;
				this.replacements = replacements;
				this.context = context;
				this.messagesPath = messagesPath;
			}

			public string Name => stock.Name;
			public IEnumerable<string> Contents => stock.Contents;
			public bool Contains(string filename) => stock.Contains(filename);

			public Stream GetStream(string filename)
			{
				if (filename == "map.ftl" && stock.Contains(filename) && context.TryOpen(messagesPath, out var translated))
					return translated;

				var original = stock.GetStream(filename);
				if (original == null || replacements == null || !replacements.TryGetValue(filename, out var lines))
					return original;

				// Match whole lines so the overlay cannot change unrelated scenario data.
				using var reader = new StreamReader(original);
				var text = reader.ReadToEnd().Split('\n');

				for (var i = 0; i < text.Length; i++)
				{
					var line = text[i].TrimEnd('\r');
					if (lines.TryGetValue(line, out var replacement))
						text[i] = text[i].EndsWith('\r') ? replacement + "\r" : replacement;
				}

				return new MemoryStream(Utf8.GetBytes(string.Join('\n', text)), writable: false);
			}

			public IReadOnlyPackage OpenPackage(string filename, ModFileSystem fileSystem) => stock.OpenPackage(filename, fileSystem);
			public void Dispose() => stock.Dispose();
		}
	}
}
