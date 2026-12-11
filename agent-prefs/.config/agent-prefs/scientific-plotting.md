# scientific-plotting: Jairo's preferences

- Plots are read in the plotbook before the report, so they must stand on
  their own.
- matplotlib face, set after importing analyb (which applies its own style on
  import), in the study's shared plot module; analyb's default stays:
  `font.family: serif`, `font.serif: XCharter, STIXGeneral`,
  `mathtext.fontset: custom` with `rm`/`it`/`bf` set to XCharter,
  `mathtext.fallback: stix`, and `pdf.fonttype: 3` (XCharter is an OpenType
  CFF font; as Type 42 Poppler reports "Mismatch between font type and embedded
  font file").
- On a log y axis the empty space above the data is fitted to the label and
  legend, at most 2.5 decades. A legend that needs more is shrunk (short names
  keyed in the page note, more columns), never given a taller axis.
  (2026-11-18)
- Figures saved through analyb run `ab.set_figure_check("raise")` with
  `ab.set_figure_layout_rules(inside_axes=True, log_headroom_cap=2.5)`.
