# Cartesian Workflows

Use Cartesian projection `-JXwidth/height` for standard XY plots:

```bash
gmt begin xy-line png
  gmt basemap -R0/10/0/100 -JX12c/7c -Bxa2f1+l"Distance" -Bya20f10+l"Value" -BWSen
  gmt plot data.txt -W1.5p,blue
gmt end
```

Use `gmt plot` for lines, symbols, and polygons:

- `-W1p,black`: line pen.
- `-Sc0.2c`: circle symbols.
- `-Gred`: symbol or polygon fill.
- `-i`: select input columns.

Use `gmt histogram` for histograms and `gmt basemap` frame modifiers such as `+l"Label"` for axis labels.

For time axes, ensure input format and GMT time settings match the data. Do not silently reinterpret date strings.
