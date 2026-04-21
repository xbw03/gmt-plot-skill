# gmt-plot Codex Skill

`gmt-plot` is a Codex skill for creating, debugging, explaining, and refining GMT 6.4 plotting workflows.

It is designed for geoscience mapping tasks that use Generic Mapping Tools, including maps, projections, grids, CPT color palettes, legends, annotations, insets, subplots, and Windows PowerShell GMT scripting.

## Features

- GMT 6.4 modern mode plotting workflow
- Explicit `-R`, `-J`, `-B`, input data, and output format guidance
- Map, Cartesian, grid, CPT, colorbar, legend, and annotation references
- Windows PowerShell quoting and shell compatibility notes
- Lightweight helper scripts for GMT checks, rendering, and optional PDF manual extraction
- Small example scripts and sample data

## Install

Copy the `gmt-plot` folder into your Codex skills directory.

Windows:

```powershell
Copy-Item -Recurse ".\gmt-plot" "$env:USERPROFILE\.codex\skills\gmt-plot"
```

macOS/Linux:

```bash
cp -R ./gmt-plot ~/.codex/skills/gmt-plot
```

Restart Codex after installation.

## Usage

In Codex, ask for the skill explicitly:

```text
Use $gmt-plot to create a GMT 6.4 map from my NetCDF grid and CSV point data.
```

Or reference the local skill file:

```text
Use [$gmt-plot](C:\Users\<you>\.codex\skills\gmt-plot\SKILL.md) to debug this GMT script.
```

## Requirements

- GMT 6.4 or compatible GMT 6.x installation
- PowerShell on Windows, or Bash-compatible shell on macOS/Linux
- Python only for optional helper scripts, such as PDF manual extraction

## Public Package Notes

This repository intentionally does not include large generated extracts from the GMT manual. If you have a local GMT PDF manual, use:

```powershell
python .\gmt-plot\scripts\extract_gmt_pdf.py path\to\GMT_docs.pdf --out .\gmt-plot\references
```

Generated manual extracts should generally stay local unless you have confirmed redistribution rights.

## License

MIT. This skill provides workflow guidance and helper scripts. GMT itself is a separate project with its own license.
