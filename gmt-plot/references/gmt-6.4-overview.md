# GMT 6.4 Overview

GMT is a command-line plotting system for maps, scientific figures, and grid-based visualizations. GMT 6.4 supports modern mode, where `gmt begin` and `gmt end` manage the figure session and output conversion.

The most important plotting decisions are:

- Region: what coordinate extent to draw (`-R`).
- Projection: how coordinates map onto the page (`-J`).
- Frame: axes, ticks, labels, and map border (`-B`).
- Layers: each GMT module adds one layer to the current figure.
- Output: selected in `gmt begin`, such as `png`, `pdf`, or both.

For user-facing work, prioritize reproducible scripts and small sample data over one-off terminal commands.

