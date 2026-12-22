# N&D Co. tools for Homebrew and Scoop

| Tool | What it does |
|---|---|
| [ShoutingToad](https://github.com/NDcompany/ShoutingToad) (`shouting-toad`) | Crawls a website and lists its SEO problems, as a desktop app and a command |
| [FussyBowerbird](https://github.com/NDcompany/FussyBowerbird) (`fussybowerbird`) | Renders and checks cover images written in HTML and SVG |
| [sysview](https://github.com/OCEANOFANYTHING/sysview) (`sysview`) | System stats in the terminal, a web dashboard and Prometheus metrics |

## macOS and Linux (Homebrew)

```shell
brew install oceanofanything/tap/shouting-toad
```

ShoutingToad has no Linux ARM build yet; the other two do.

## Windows (Scoop)

```powershell
scoop bucket add ndco https://github.com/OCEANOFANYTHING/homebrew-tap
scoop install ndco/shouting-toad
```

Replace `shouting-toad` with the tool you want. `brew upgrade` and `scoop update *` bring new versions: this repository picks up each release within a day.

To report a problem with a tool, use that tool's own repository.
