# Modern Mode

Prefer modern mode for new GMT 6.4 scripts.

Basic pattern:

```bash
gmt begin output_name png
  gmt basemap -R0/10/0/5 -JX12c/6c -Baf
  gmt plot data.txt -W1p,blue
gmt end
```

Use `gmt begin name pdf,png` when multiple formats are needed. Keep the output name simple and avoid spaces. Use `gmt end show` only when the user wants GMT to open the rendered figure.

Modern mode keeps session state, so later modules can reuse `-R` and `-J` from earlier commands. For clarity, repeat `-R` and `-J` on important layers when debugging or when a script is likely to be copied.

Choose classic mode only when:

- The user provides an existing classic script.
- The plotting environment depends on classic PostScript pipelines.
- A legacy workflow must be preserved exactly.
