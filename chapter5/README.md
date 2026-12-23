# Chapter 5 - Basic Drawing

### devcaps1 (DEVCAPS1)
Shows `GetDeviceCaps()` information for the video display: physical size in millimeters,
resolution in pixels, color depth, palette size, logical DPI, pixel aspect ratio and so on.

### Concepts
* **Device contexts** - the same `HDC` obtained from `BeginPaint` is queried with
  `GetDeviceCaps`; a DC describes the device it draws on, not just a drawing surface.
* **Device-independent layout** - the columns are positioned in system-font character
  units (`cxChar`, `cxCaps`, `cyChar`) computed in `WM_CREATE`, as in Chapter 4.
* **Text output** - `TextOut`, `wsprintf` and `SetTextAlign` for a right-aligned value column.

Note that on modern Windows several values (`NUMCOLORS`, `SIZEPALETTE`, `NUMRESERVED`,
`PDEVICESIZE`) are legacy and report `-1` or `0` on true-color displays, and that
`LOGPIXELSX/Y` reflect the process's DPI awareness (these examples are not DPI-aware, so
expect 96).
