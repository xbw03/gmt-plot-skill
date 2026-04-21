# Annotations And Layout

Use `gmt text` for labels. A simple input record is usually `x y label`:

```bash
echo 116.4 39.9 Beijing | gmt text -F+f10p,Helvetica,black+jCM
```

Use `gmt legend` for legends, `gmt colorbar` for color scales, `gmt subplot` for multi-panel figures, and `gmt inset` for overview maps.

Layout options to check:

- `-X` and `-Y`: move plot origin.
- `-c`: select subplot panel.
- `-F`: panel or box styling for selected modules.
- `-Dj` or `-DJ`: place items by justified positions when supported.

Keep labels readable before adding decorative styling. Use consistent fonts, pens, and colors across panels.

