/*
 * Program displays the width and height of the video display in pixel
 * va_start, va_end macros are defined in STDARG.H (pulled in by windows.h).
 * Programming Windows, 5th Edition, Chapter 2.
 */

#include <windows.h>
#include <strsafe.h>

int CDECL MessageBoxPrintf (const TCHAR * szCaption, const TCHAR * szFormat, ...)
{
	TCHAR szBuffer [1024];
	va_list pArgList;

	va_start(pArgList, szFormat);

	// StringCchVPrintf always NUL-terminates (the book uses _vsntprintf,
	// which does not when the output is truncated).
	StringCchVPrintf(szBuffer, ARRAYSIZE(szBuffer), szFormat, pArgList);

	va_end(pArgList);

	return MessageBox(NULL, szBuffer, szCaption, 0);
}

int WINAPI WinMain (HINSTANCE hInstance, HINSTANCE hPrevInstance,
		    PSTR szCmdLine, int iCmdShow)
{
	int cxScreen, cyScreen;

	UNREFERENCED_PARAMETER(hInstance);
	UNREFERENCED_PARAMETER(hPrevInstance);
	UNREFERENCED_PARAMETER(szCmdLine);
	UNREFERENCED_PARAMETER(iCmdShow);

	cxScreen = GetSystemMetrics(SM_CXSCREEN);
	cyScreen = GetSystemMetrics(SM_CYSCREEN);

	MessageBoxPrintf(TEXT("ScreenSize"),
			 TEXT("This screen is %i pixels wide by %i pixels high."),
			 cxScreen, cyScreen);
	return 0;
}
