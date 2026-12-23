# Chapter 4 - An Exercise in Text Output

### system-metrics-text (SYSMETS)
A scrollable, three-column table of every `GetSystemMetrics()` index the book lists: the
constant name, a description, and the live value for the current machine.

### Concepts
* **Text metrics** - `GetDC` / `GetTextMetrics` / `ReleaseDC` in `WM_CREATE` give the
  average character width (`cxChar`), the width of upper-case characters (`cxCaps`) and line
  height (`cyChar`) for the system font; every layout calculation is in those units.
* **`WM_SIZE`** - records the client area size and sets the scroll ranges/page sizes.
* **Scroll bars** - `WS_VSCROLL | WS_HSCROLL`, `SCROLLINFO`, `SetScrollInfo` / `GetScrollInfo`
  and handling `WM_VSCROLL` / `WM_HSCROLL` (`SB_LINEUP`, `SB_PAGEDOWN`, `SB_THUMBTRACK`, ...).
* **Efficient repainting** - `ScrollWindow` moves existing pixels and invalidates only the
  exposed strip; `WM_PAINT` uses `ps.rcPaint` to draw only the lines that intersect the
  invalid rectangle.
* **Text alignment** - `SetTextAlign(hdc, TA_RIGHT | TA_TOP)` right-aligns the value column.

The table itself lives in [`sysmetrics.h`](system-metrics-text/sysmetrics.h).
