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

Note that several of these values (`NUMCOLORS`, `SIZEPALETTE`, `NUMRESERVED`, `PDEVICESIZE`,
`NUMPENS`, `NUMBRUSHES`) date from palette-based and plotter-era displays and are mostly
meaningless on a modern true-color display (`NUMCOLORS` reports `-1`, for example). The
`LOGPIXELSX/Y` values reflect the process's DPI awareness; these examples are not DPI-aware,
so expect 96.
