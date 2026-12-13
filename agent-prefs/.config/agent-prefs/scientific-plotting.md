# Scientific plotting

Plots must stand alone. I read the plotbook before the report.

In the study's shared plot module, set Matplotlib styles **after** importing
analyb. Leave analyb defaults unchanged.

- Use `font.family: serif`, `font.serif: XCharter, STIXGeneral`,
  `mathtext.fontset: custom` with `rm`, `it` and `bf` set to XCharter,
  `mathtext.fallback: stix` and `pdf.fonttype: 3`. Type 42 causes a Poppler
  font mismatch with XCharter's OpenType CFF.
- Fit log-y headroom to the label and legend, up to 2.5 decades.
  If the legend needs more, add columns or shorten names and key them
  in the page note. (2026-11-18)
- When saving through analyb, run `ab.set_figure_check("raise")` and
  `ab.set_figure_layout_rules(inside_axes=True, log_headroom_cap=2.5)`.
