---
name: gmt-plot
description: Create, debug, explain, and refine GMT 6.4 plotting scripts. Use when working with Generic Mapping Tools for maps, projections, coastlines, basemaps, Cartesian plots, grids, CPT color palettes, subplots, annotations, export formats, modern mode, classic mode, or GMT command troubleshooting.
---

# GMT Plot

Use this skill to produce reliable GMT 6.4 plotting workflows from user data, existing scripts, or plotting requirements.

## Workflow

1. Identify the plot type: map, Cartesian plot, grid/image plot, 3D perspective plot, layout task, or troubleshooting task.
2. Prefer GMT modern mode for new scripts unless the user asks for classic mode or the existing script already uses classic mode.
3. Check whether GMT is available before running plots with `scripts/check_gmt.ps1`.
4. Create reproducible scripts with explicit region (`-R`), projection (`-J`), frame (`-B`), input data, and output format.
5. Render with `scripts/render_gmt.ps1` or the user's existing shell when the script depends on Bash syntax.
6. Verify that the expected output file exists and inspect GMT errors before changing plotting logic.
7. When debugging, preserve the user's intent and change the smallest command or option needed.

## Reference Selection

Read only the file needed for the current task:

- `references/modern-mode.md`: `gmt begin`, `gmt end`, output formats, sessions, modern-vs-classic choice.
- `references/map-workflows.md`: maps, coastlines, borders, scale bars, roses, regions, and common map layers.
- `references/cartesian-workflows.md`: XY plots, symbols, lines, histograms, time axes, and non-map frames.
- `references/projections-and-regions.md`: `-R`, `-J`, projection choices, region inference, and axis sizing.
- `references/grids-and-cpt.md`: grids, `grdimage`, `grdcontour`, `makecpt`, `colorbar`, and DEM-style maps.
- `references/annotations-and-layout.md`: labels, legends, colorbars, subplots, insets, panels, and layout spacing.
- `references/modules-cheatsheet.md`: high-frequency GMT modules and option patterns.
- `references/troubleshooting.md`: common errors, blank output, Windows shell issues, missing data, and rendering failures.

Optional: when a local GMT manual PDF is available, run `scripts/extract_gmt_pdf.py` to generate private searchable manual indexes. Do not assume generated PDF extracts are bundled with this public skill.

## Script Rules

- Prefer explicit `-R` and `-J`; avoid relying on implicit state unless continuing an existing modern-mode session.
- Use `gmt begin <name> <format>` and `gmt end` for automated rendering. Add `show` only when the user wants the output opened immediately.
- Keep data files separate from plotting scripts when the data is more than a few lines.
- Choose output names without spaces unless the user needs them.
- Use comments only for non-obvious GMT options.
- Ask for missing map extent, projection, or data columns when guessing would change the scientific meaning.

## Windows Notes

- PowerShell scripts should use PowerShell syntax, not Bash heredocs or backtick command substitution.
- Quote GMT options in PowerShell when they contain punctuation, decimals, commas, or slashes, such as `"-R100/130/15/45"` and `"-W1.5p,blue"`.
- Bash-oriented GMT examples from the manual may need conversion before they run in PowerShell.
- If a script uses `#!/usr/bin/env bash`, pipes, heredocs, or shell variables like `$region`, run it in Bash/WSL/Git Bash or translate it to PowerShell first.
