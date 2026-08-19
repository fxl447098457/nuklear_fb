/' nuklear - 1.32.0 - public domain
 * FreeBasic Translation
 *'/

/' Build: fbc32 main.bas nuklear_gdi.bas overview_helpers.bas (see buildfb.bat)
 * - nuklear_gdi.bas       pure FB GDI backend (translation of nuklear_gdi.h)
 * - overview_helpers.bas  nk_context internal field accessors
 * - overview.bas          translated overview.c, included below
 * The nuklear core itself comes from the prebuilt libnuklear.a. '/

#define WINDOW_WIDTH 800
#define WINDOW_HEIGHT 600

#include once "nuklear.bi"
#include once "nuklear_gdi.bi"

/' ===============================================================
 *
 *                          EXAMPLE
 *
 * =============================================================== '/
/' This are some code examples to provide a small overview of what can be
 * done with this library. To try out an example uncomment the defines '/
/'#define INCLUDE_ALL '/
/'#define INCLUDE_STYLE '/
/'#define INCLUDE_CALCULATOR '/
/'#define INCLUDE_CANVAS '/
#define INCLUDE_OVERVIEW
/'#define INCLUDE_CONFIGURATOR '/
/'#define INCLUDE_NODE_EDITOR '/

#ifdef INCLUDE_ALL
  #define INCLUDE_STYLE
  #define INCLUDE_CALCULATOR
  #define INCLUDE_CANVAS
  #define INCLUDE_OVERVIEW
  #define INCLUDE_CONFIGURATOR
  #define INCLUDE_NODE_EDITOR
#endif

#ifdef INCLUDE_STYLE
  #include once "style.bas"
#endif
#ifdef INCLUDE_CALCULATOR
  #include once "calculator.bas"
#endif
#ifdef INCLUDE_CANVAS
  #include once "canvas.bas"
#endif
#ifdef INCLUDE_OVERVIEW
  #include once "overview.bas"
#endif
#ifdef INCLUDE_CONFIGURATOR
  #include once "style_configurator.bas"
#endif
#ifdef INCLUDE_NODE_EDITOR
  #include once "node_editor.bas"
#endif

/' ===============================================================
 *
 *                          DEMO
 *
 * =============================================================== '/

function WindowProc(byval wnd as HWND, byval msg as UINT, byval wparam as WPARAM, byval lparam as LPARAM) as LRESULT
    select case msg
    case WM_DESTROY
        PostQuitMessage(0)
        return 0
    end select

    if nk_gdi_handle_event(wnd, msg, wparam, lparam) then
        return 0
    end if

    return DefWindowProcW(wnd, msg, wparam, lparam)
end function

/' 主程序 '/
dim as GdiFont ptr font
dim as nk_context ptr ctx

dim as WNDCLASSW wc
dim as ATOM atom
dim as RECT rect = (0, 0, WINDOW_WIDTH, WINDOW_HEIGHT)
dim as DWORD style = WS_OVERLAPPEDWINDOW
dim as DWORD exstyle = WS_EX_APPWINDOW
dim as HWND wnd
dim as HDC dc
dim as long running = 1
dim as long needs_refresh = 1

#ifdef INCLUDE_CONFIGURATOR
static as nk_color color_table(0 to NK_COLOR_COUNT - 1)
memcpy(@color_table(0), @nk_default_color_style(0), sizeof(nk_color) * NK_COLOR_COUNT)
#endif

/' Win32 '/
memset(@wc, 0, sizeof(wc))
wc.style = CS_DBLCLKS
wc.lpfnWndProc = @WindowProc
wc.hInstance = GetModuleHandleW(0)
wc.hIcon = LoadIcon(NULL, IDI_APPLICATION)
wc.hCursor = LoadCursor(NULL, IDC_ARROW)
wc.lpszClassName = @wstr("NuklearWindowClass")
atom = RegisterClassW(@wc)

AdjustWindowRectEx(@rect, style, FALSE, exstyle)
wnd = CreateWindowExW(exstyle, wc.lpszClassName, @wstr("Nuklear GDI Demo"), _
    style or WS_VISIBLE, CW_USEDEFAULT, CW_USEDEFAULT, _
    rect.right - rect.left, rect.bottom - rect.top, _
    NULL, NULL, wc.hInstance, NULL)
dc = GetDC(wnd)

/' GUI '/
font = nk_gdifont_create("Arial", 14)
ctx = nk_gdi_init(font, dc, WINDOW_WIDTH, WINDOW_HEIGHT)

while running
    /' Input '/
    dim as MSG msg
    nk_input_begin(ctx)
    if needs_refresh = 0 then
        if GetMessageW(@msg, NULL, 0, 0) <= 0 then
            running = 0
        elseif msg.message = WM_SYSKEYDOWN andalso msg.wParam = asc("Q") andalso (GetKeyState(VK_CONTROL) and (&h1 shl 15)) then
            running = 0
        else
            TranslateMessage(@msg)
            DispatchMessageW(@msg)
        end if
        needs_refresh = 1
    else
        needs_refresh = 0
    end if

    while PeekMessageW(@msg, NULL, 0, 0, PM_REMOVE)
        if msg.message = WM_QUIT then
            running = 0
        end if
        TranslateMessage(@msg)
        DispatchMessageW(@msg)
        needs_refresh = 1
    wend
    nk_input_end(ctx)

    /' GUI '/
    if nk_begin(ctx, "Demo", nk_rect(50, 50, 200, 200), _
        NK_WINDOW_BORDER or NK_WINDOW_MOVABLE or NK_WINDOW_SCALABLE or _
        NK_WINDOW_CLOSABLE or NK_WINDOW_MINIMIZABLE or NK_WINDOW_TITLE) then

        enum
            EASY
            HARD
        end enum
        static as long op = EASY
        static as long compression = 20

        nk_layout_row_static(ctx, 30, 80, 1)
        if nk_button_label(ctx, "button") then
            print "button pressed"
        end if
        nk_layout_row_dynamic(ctx, 30, 2)
        if nk_option_label(ctx, "easy", op = EASY) then op = EASY
        if nk_option_label(ctx, "hard", op = HARD) then op = HARD
        nk_layout_row_dynamic(ctx, 22, 1)
        nk_property_int(ctx, "Compression:", 0, @compression, 100, 10, 1)
    end if
    nk_end(ctx)

    /' -------------- EXAMPLES ---------------- '/
    #ifdef INCLUDE_CALCULATOR
      calculator(ctx)
    #endif
    #ifdef INCLUDE_CANVAS
      canvas(ctx)
    #endif
    #ifdef INCLUDE_OVERVIEW
      overview(ctx)
    #endif
    #ifdef INCLUDE_CONFIGURATOR
      style_configurator(ctx, @color_table(0))
    #endif
    #ifdef INCLUDE_NODE_EDITOR
      node_editor(ctx)
    #endif
    /' ----------------------------------------- '/

    /' Draw '/
    nk_gdi_render(nk_rgb(30, 30, 30))
wend

nk_gdifont_del(font)
ReleaseDC(wnd, dc)
UnregisterClassW(wc.lpszClassName, wc.hInstance)