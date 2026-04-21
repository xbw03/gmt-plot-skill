# Map Workflows

Start maps with a region, projection, and frame:

```bash
gmt begin china-map png
  gmt coast -R70/140/15/55 -JM15c -Baf -Glightgray -Slightblue -W0.5p
gmt end
```

Common `coast` options:

- `-Rwest/east/south/north`: geographic extent.
- `-J`: map projection, such as `-JM15c` for Mercator.
- `-Baf`: automatic frame and annotations.
- `-G`: land fill.
- `-S`: water fill.
- `-W`: coastline pen.
- `-N1`: national borders.
- `-Df`, `-Dh`, `-Di`, `-Dl`, `-Dc`: coastline resolution from full to crude.

Add point, line, or polygon data with `gmt plot` after the basemap/coast layer. Use `-Sc`, `-St`, or other symbol codes for points, and `-W` for lines.

Add a scale bar with `gmt basemap -L...` and a map rose with `gmt basemap -T...`.
