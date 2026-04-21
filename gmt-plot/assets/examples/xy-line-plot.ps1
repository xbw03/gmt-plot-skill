$data = Join-Path $PSScriptRoot "..\data\sample_xy.txt"

gmt begin xy-line-plot png
  gmt basemap "-R0/10/0/100" "-JX12c/7c" "-Bxa2f1+lX" "-Bya20f10+lY" "-BWSen"
  gmt plot $data "-W1.5p,blue"
gmt end
