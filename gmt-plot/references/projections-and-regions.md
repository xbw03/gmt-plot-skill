# Projections And Regions

GMT needs a region (`-R`) and projection (`-J`) for most plots.

Geographic region:

```bash
-Rwest/east/south/north
```

Cartesian region:

```bash
-Rxmin/xmax/ymin/ymax
```

Common projections:

- `-JM15c`: Mercator map, 15 cm wide.
- `-JQ15c`: equidistant cylindrical map.
- `-JLlon0/lat0/lat1/lat2/width`: Lambert conformal conic.
- `-JSlon0/lat0/width`: stereographic.
- `-JGlon0/lat0/width`: orthographic/global view.
- `-JX12c/8c`: Cartesian plot.

Infer `-R` from data with `gmt info data.txt -I...` only when the data extent is the intended plot extent. For publication maps, ask the user for the desired extent when it is not obvious.

