/'
 * nuklear_gdi.bi - FreeBasic declarations for the Nuklear GDI backend.
 *
 * The backend itself is implemented in pure FreeBASIC in nuklear_gdi.bas
 * (translation of demo/gdi/nuklear_gdi.h, Nuklear 1.32.0, public domain).
 *
 * This file also publishes:
 *   - nk_user_font (layout depends on NK_INCLUDE_VERTEX_BUFFER_OUTPUT)
 *   - nk_context internal field offsets, used by nuklear_gdi.bas and
 *     overview_helpers.bas. They are valid for the 32-bit build of
 *     libnuklear.a (config: FIXED_TYPES, DEFAULT_ALLOCATOR, STANDARD_BOOL,
 *     VERTEX_BUFFER_OUTPUT, FONT_BAKING, DEFAULT_FONT, STANDARD_IO,
 *     STANDARD_VARARGS; no COMMAND_USERDATA, no BUTTON_TRIGGER_ON_RELEASE).
 *     Regenerate with offsetof() if the library is rebuilt with a different
 *     configuration or architecture.
'/

#ifndef NK_GDI_BI
#define NK_GDI_BI

#include once "windows.bi"
#include once "nuklear.bi"

' ==============================================================
'                          types
' ==============================================================

' float (*)(nk_handle, float, const char*, int)
type nk_text_width_f as function cdecl (byval userdata as nk_handle, byval height as single, byval txt as const zstring ptr, byval len as long) as single

' struct nk_user_font - 20 bytes on 32-bit with VERTEX_BUFFER_OUTPUT
type nk_user_font
    userdata as nk_handle        ' user provided font handle
    height as single             ' max height of the font
    width as nk_text_width_f     ' string width callback
    query as any ptr             ' nk_query_font_glyph_f (unused by GDI)
    texture as nk_handle         ' font atlas texture handle (unused by GDI)
end type

' GDI font
type GdiFont_
    nk as nk_user_font
    height as long
    handle as HFONT
    dc as HDC
end type

type GdiFont as GdiFont_

' ==============================================================
'              nk_context internal layout (32-bit)
' ==============================================================

const NK_CTX_SIZE              as uinteger = 14892  ' sizeof(struct nk_context)
const NK_CTX_INPUT             as uinteger = 0      ' offsetof(..., input)
const NK_CTX_STYLE             as uinteger = 496    ' offsetof(..., style)
const NK_CTX_CLIP_PASTE        as uinteger = 7620   ' offsetof(..., clip.paste)
const NK_CTX_CLIP_COPY         as uinteger = 7624   ' offsetof(..., clip.copy)
const NK_CTX_DELTA_TIME        as uinteger = 9264   ' offsetof(..., delta_time_seconds)

' absolute offsets within nk_context (style base 496 already added)
const NK_OFF_STYLE_FONT        as uinteger = 496 + 0     ' style.font (const nk_user_font *)
const NK_OFF_BUTTON_NORMAL     as uinteger = 496 + 64    ' style.button.normal
const NK_OFF_BUTTON_ACTIVE     as uinteger = 496 + 120   ' style.button.active
const NK_OFF_BUTTON_ROUNDING   as uinteger = 496 + 184   ' style.button.rounding (float)
const NK_OFF_BUTTON_PADDING    as uinteger = 496 + 188   ' style.button.padding (nk_vec2)
const NK_OFF_CHART_MARKERS     as uinteger = 496 + 4188  ' style.chart.show_markers (nk_bool)
const NK_OFF_HEADER_ALIGN      as uinteger = 496 + 6812  ' style.window.header.align
const NK_OFF_WINDOW_SPACING    as uinteger = 496 + 6964  ' style.window.spacing (nk_vec2)

' offsets relative to nk_input (which starts at NK_CTX_INPUT)
const NK_IN_MOUSE_DELTA        as uinteger = 476    ' offsetof(nk_input, mouse.delta)
const NK_IN_MOUSE_SCROLL_DELTA as uinteger = 484    ' offsetof(nk_input, mouse.scroll_delta)

' ==============================================================
'                          API
' ==============================================================

extern "C"
    declare function nk_gdi_init cdecl alias "nk_gdi_init" (byval font as GdiFont ptr, byval window_dc as HDC, byval width_ as ulong, byval height_ as ulong) as nk_context ptr
    declare function nk_gdi_handle_event cdecl alias "nk_gdi_handle_event" (byval hwnd as HWND, byval msg as UINT, byval wparam as WPARAM, byval lparam as LPARAM) as long
    declare sub nk_gdi_render cdecl alias "nk_gdi_render" (byval clear_ as nk_color)
    declare sub nk_gdi_shutdown cdecl alias "nk_gdi_shutdown" ()

    declare function nk_gdifont_create cdecl alias "nk_gdifont_create" (byval font_name as const zstring ptr, byval size as long) as GdiFont ptr
    declare sub nk_gdifont_del cdecl alias "nk_gdifont_del" (byval font as GdiFont ptr)
    declare sub nk_gdi_set_font cdecl alias "nk_gdi_set_font" (byval font as GdiFont ptr)
end extern

#endif ' NK_GDI_BI
