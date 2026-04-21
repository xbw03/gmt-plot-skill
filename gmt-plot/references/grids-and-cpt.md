# Grids And CPT

Use `grdimage` for raster/grid maps:

```bash
gmt begin grid-map png
  gmt makecpt -Cgeo -T-8000/4000/500
  gmt grdimage @earth_relief_10m -R100/130/15/45 -JM15c -C -I+d
  gmt coast -W0.5p -N1
  gmt colorbar -C -Bxa2000+l"Elevation" -By+l"m"
gmt end
```

Common grid modules:

- `grdimage`: render a grid as an image.
- `grdcontour`: draw contour lines from a grid.
- `grdcut`: cut a grid to a region.
- `grdinfo`: inspect grid range and metadata.
- `makecpt`: create a color palette.
- `colorbar`: add the active CPT scale.

Use `-I+d` for simple illumination on relief grids. Verify grid registration and region if output is shifted or clipped.
