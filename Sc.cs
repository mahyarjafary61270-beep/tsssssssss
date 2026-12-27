using System.Diagnostics;
using System.Threading.Tasks;
using TS3AudioBot;
using TS3AudioBot.Audio;
using TS3AudioBot.CommandSystem;
using TS3AudioBot.Plugins;

public class Sc : IBotPlugin
{
	public void Initialize() { }
	public void Dispose() { }

	[Command("sc")]
	public static async Task<string> CommandSc(PlayManager playManager, InvokerData invoker, params string[] words)
	{
		var psi = new ProcessStartInfo("yt-dlp") { RedirectStandardOutput = true, UseShellExecute = false };
		foreach (var a in new[] { "-f", "http_mp3/bestaudio", "--no-warnings", "--print", "%(title)s", "--print", "urls" })
			psi.ArgumentList.Add(a);
		var query = string.Join(" ", words).Replace("[URL]", "").Replace("[/URL]", "");
		psi.ArgumentList.Add(query.StartsWith("http") ? query : "scsearch1:" + query);
		using (var p = Process.Start(psi))
		{
			var lines = (await p.StandardOutput.ReadToEndAsync()).Trim().Split('\n');
			if (lines.Length < 2) return "Nothing found on SoundCloud.";
			await playManager.Play(invoker, lines[1]);
			return "SoundCloud: " + lines[0];
		}
	}
}
