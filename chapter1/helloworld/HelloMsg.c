/*
 * HelloMsg.c -- Displays "Hello, World!" in a message box.
 * Programming Windows, 5th Edition, Chapter 1.
 */

#include <windows.h>

int WINAPI WinMain (HINSTANCE hInstance, HINSTANCE hPrevInstance,
		    PSTR szCmdLine, int iCmdShow)
{
	UNREFERENCED_PARAMETER(hInstance);
	UNREFERENCED_PARAMETER(hPrevInstance);
	UNREFERENCED_PARAMETER(szCmdLine);
	UNREFERENCED_PARAMETER(iCmdShow);

	MessageBox(NULL, TEXT("Hello, World!"), TEXT("HelloMsg"), 0);
	return 0;
}
