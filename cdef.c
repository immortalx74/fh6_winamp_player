typedef const char* LPCSTR;
typedef void* HWND;
typedef void* HANDLE;
typedef HANDLE HWND;
typedef unsigned int UINT;
typedef intptr_t WPARAM;
typedef intptr_t LPARAM;
typedef intptr_t LRESULT;
typedef int BOOL;
static const int WM_COMMAND = 0x0111;
static const int WM_USER = 0x0400;

short GetAsyncKeyState( int vKey );

HWND FindWindowA(
	LPCSTR lpClassName,
	LPCSTR lpWindowName
);

LRESULT SendMessageA(
	HWND   hWnd,
	UINT   Msg,
	WPARAM wParam,
	LPARAM lParam
);

BOOL PostMessageA(
	HWND   hWnd,
	UINT   Msg,
	WPARAM wParam,
	LPARAM lParam
);