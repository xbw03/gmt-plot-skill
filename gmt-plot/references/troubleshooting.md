# Troubleshooting

Check basics first:

```powershell
scripts/check_gmt.ps1
```

Common failures:

- Blank output: missing data, wrong `-R`, wrong columns, layer outside region, or no visible pen/fill.
- `Projection not selected`: add or restore `-J`.
- Region errors: validate `-Rwest/east/south/north` or `-Rxmin/xmax/ymin/ymax` order.
- CPT errors: run `gmt makecpt` before modules that use the current CPT, or pass `-Cfile.cpt`.
- Grid errors: inspect with `gmt grdinfo`; cut with `gmt grdcut` if region and grid do not overlap.
- Windows shell errors: Bash heredocs, `$variables`, and backtick command substitution do not run as-is in PowerShell.
- PowerShell argument parsing: quote GMT options with punctuation or decimal values, such as `"-R100/130/15/45"`, `"-JX12c/7c"`, and `"-W1.5p,blue"`.
- Missing remote data: GMT may need network access to download `@earth_relief_*` grids.

When debugging an existing script, run with increased verbosity:

```bash
gmt begin debug png
  gmt coast ... -Vd
gmt end show
```
