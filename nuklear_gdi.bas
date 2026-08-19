/'
 * nuklear_gdi.bas - FreeBasic translation of demo/gdi/nuklear_gdi.h
 * Nuklear - 1.32.0 - public domain
 * authored from 2015-2016 by Micha Mettke
 *
 * Pure FreeBASIC implementation of the GDI backend. Links against the
 * prebuilt libnuklear.a (see nuklear.bi) - no C source needed here.
 *
 * The nk_context is allocated with callocate() and stays opaque; internal
 * fields are reached through the offset constants from nuklear_gdi.bi.
'/

#include once "crt/string.bi"
#include once "nuklear_gdi.bi"

#inclib "msimg32"   ' AlphaBlend

' ==============================================================
'                    command buffer structs
' ==============================================================

' enum nkc_command_type values (NK_COMMAND_*) are in nuklear_enums.bi

type nkc_command
    type_ as long        ' enum nkc_command_type
    next_ as uinteger    ' nk_size: offset of next command
end type

type nkc_command_scissor
    header as nkc_command
    x as short
    y as short
    w as ushort
    h as ushort
end type

type nkc_command_line
    header as nkc_command
    line_thickness as ushort
    begin_pt as nk_vec2i
    end_pt as nk_vec2i
    col as nk_color
end type

type nkc_command_curve
    header as nkc_command
    line_thickness as ushort
    begin_pt as nk_vec2i
    end_pt as nk_vec2i
    ctrl(0 to 1) as nk_vec2i
    col as nk_color
end type

type nkc_command_rect
    header as nkc_command
    rounding as ushort
    line_thickness as ushort
    x as short
    y as short
    w as ushort
    h as ushort
    col as nk_color
end type

type nkc_command_rect_filled
    header as nkc_command
    rounding as ushort
    x as short
    y as short
    w as ushort
    h as ushort
    col as nk_color
end type

type nkc_command_rect_multi_color
    header as nkc_command
    x as short
    y as short
    w as ushort
    h as ushort
    col_left as nk_color
    col_top as nk_color
    col_bottom as nk_color
    col_right as nk_color
end type

type nkc_command_triangle
    header as nkc_command
    line_thickness as ushort
    a as nk_vec2i
    b as nk_vec2i
    c as nk_vec2i
    col as nk_color
end type

type nkc_command_triangle_filled
    header as nkc_command
    a as nk_vec2i
    b as nk_vec2i
    c as nk_vec2i
    col as nk_color
end type

type nkc_command_circle
    header as nkc_command
    x as short
    y as short
    line_thickness as ushort
    w as ushort
    h as ushort
    col as nk_color
end type

type nkc_command_circle_filled
    header as nkc_command
    x as short
    y as short
    w as ushort
    h as ushort
    col as nk_color
end type

type nkc_command_arc
    header as nkc_command
    cx as short
    cy as short
    r as ushort
    line_thickness as ushort
    a(0 to 1) as single
    col as nk_color
end type

type nkc_command_arc_filled
    header as nkc_command
    cx as short
    cy as short
    r as ushort
    a(0 to 1) as single
    col as nk_color
end type

type nkc_command_polygon
    header as nkc_command
    col as nk_color
    line_thickness as ushort
    point_count as ushort
    points(0 to 0) as nk_vec2i   ' variable length
end type

type nkc_command_polygon_filled
    header as nkc_command
    col as nk_color
    point_count as ushort
    points(0 to 0) as nk_vec2i   ' variable length
end type

type nkc_command_polyline
    header as nkc_command
    col as nk_color
    line_thickness as ushort
    point_count as ushort
    points(0 to 0) as nk_vec2i   ' variable length
end type

type nkc_command_text
    header as nkc_command
    font as nk_user_font ptr
    background as nk_color
    foreground as nk_color
    x as short
    y as short
    w as ushort
    h as ushort
    height as single
    length as long
    string_(0 to 1) as byte      ' variable length utf8 text
end type

type nkc_command_image
    header as nkc_command
    x as short
    y as short
    w as ushort
    h as ushort
    img as nk_image
    col as nk_color
end type

' internal library functions exported by libnuklear.a
extern "C"
    declare function nk_cos cdecl alias "nk_cos" (byval x as single) as single
    declare function nk_sin cdecl alias "nk_sin" (byval x as single) as single
end extern

' ==============================================================
'                          state
' ==============================================================

type GdiState
    bitmap as HBITMAP
    window_dc as HDC
    memory_dc as HDC
    width as ulong
    height as ulong
    ctx as nk_context ptr
end type

dim shared as GdiState gdi

' ==============================================================
'                       image helpers
' ==============================================================

sub nk_create_image(byref image as nk_image, byval frame_buffer as const zstring ptr, byval width_ as long, byval height_ as long)
    if (frame_buffer <> NULL) andalso (width_ > 0) andalso (height_ > 0) then
        dim as const ubyte ptr src = cptr(const ubyte ptr, frame_buffer)
        dim as long row = ((width * 3 + 3) and not 3)
        dim as LPBYTE lpBuf, pb
        dim as BITMAPINFO bi
        dim as HBITMAP hbm
        dim as long v, i

        image.w = cushort(width_)
        image.h = cushort(height_)
        image.region(0) = 0
        image.region(1) = 0
        image.region(2) = cushort(width_)
        image.region(3) = cushort(height_)

        memset(@bi, 0, sizeof(BITMAPINFO))
        bi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER)
        bi.bmiHeader.biWidth = width_
        bi.bmiHeader.biHeight = height_
        bi.bmiHeader.biPlanes = 1
        bi.bmiHeader.biBitCount = 24
        bi.bmiHeader.biCompression = BI_RGB
        bi.bmiHeader.biSizeImage = row * height_

        hbm = CreateDIBSection(NULL, @bi, DIB_RGB_COLORS, cast(any ptr ptr, @lpBuf), NULL, 0)

        pb = lpBuf + row * height_
        for v = 0 to height_ - 1
            pb -= row
            for i = 0 to row - 1 step 3
                pb[i + 0] = src[0]
                pb[i + 1] = src[1]
                pb[i + 2] = src[2]
                src += 3
            next
        next
        SetDIBits(NULL, hbm, 0, height_, lpBuf, @bi, DIB_RGB_COLORS)
        image.handle.ptr = hbm
    end if
end sub

sub nk_delete_image(byref image as nk_image)
    if image.handle.id <> 0 then
        dim as HBITMAP hbm = cptr(HBITMAP, image.handle.ptr)
        DeleteObject(hbm)
        memset(@image, 0, sizeof(nk_image))
    end if
end sub

sub nk_gdi_draw_image(byval x as short, byval y as short, byval w as ushort, byval h as ushort, _
    byval img as nk_image, byval col as nk_color)

    dim as HBITMAP hbm = cptr(HBITMAP, img.handle.ptr)
    dim as HDC hDCBits
    dim as BITMAP bm

    if (gdi.memory_dc = NULL) orelse (hbm = NULL) then
        exit sub
    end if

    hDCBits = CreateCompatibleDC(gdi.memory_dc)
    GetObject(hbm, sizeof(BITMAP), cast(LPSTR, @bm))
    SelectObject(hDCBits, hbm)
    StretchBlt(gdi.memory_dc, x, y, w, h, hDCBits, 0, 0, bm.bmWidth, bm.bmHeight, SRCCOPY)
    DeleteDC(hDCBits)
end sub

' ==============================================================
'                         drawing
' ==============================================================

function convert_color(byval c as nk_color) as COLORREF
    return culng(c.r) or (culng(c.g) shl 8) or (culng(c.b) shl 16)
end function

sub nk_gdi_scissor(byval dc as HDC, byval x as single, byval y as single, byval w as single, byval h as single)
    SelectClipRgn(dc, NULL)
    IntersectClipRect(dc, cint(x), cint(y), cint(x + w + 1), cint(y + h + 1))
end sub

sub nk_gdi_stroke_line(byval dc as HDC, byval x0 as short, byval y0 as short, _
    byval x1 as short, byval y1 as short, byval line_thickness as uinteger, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as HPEN pen = NULL

    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    MoveToEx(dc, x0, y0, NULL)
    LineTo(dc, x1, y1)

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_stroke_rect(byval dc as HDC, byval x as short, byval y as short, byval w as ushort, _
    byval h as ushort, byval r as ushort, byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as HGDIOBJ br
    dim as HPEN pen = NULL

    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    br = SelectObject(dc, GetStockObject(NULL_BRUSH))
    if r = 0 then
        Rectangle(dc, x, y, x + w, y + h)
    else
        RoundRect(dc, x, y, x + w, y + h, r, r)
    end if
    SelectObject(dc, br)

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_fill_rect(byval dc as HDC, byval x as short, byval y as short, byval w as ushort, _
    byval h as ushort, byval r as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)

    if r = 0 then
        dim as RECT rect
        SetRect(@rect, x, y, x + w, y + h)
        SetBkColor(dc, color_)
        ExtTextOutW(dc, 0, 0, ETO_OPAQUE, @rect, NULL, 0, NULL)
    else
        SetDCPenColor(dc, color_)
        SetDCBrushColor(dc, color_)
        RoundRect(dc, x, y, x + w, y + h, r, r)
    end if
end sub

sub nk_gdi_set_vertexColor(byval tri as PTRIVERTEX, byval col as nk_color)
    tri->Red = cushort(cuint(col.r) shl 8)
    tri->Green = cushort(cuint(col.g) shl 8)
    tri->Blue = cushort(cuint(col.b) shl 8)
    tri->Alpha = cushort(&hff shl 8)
end sub

sub nk_gdi_rect_multi_color(byval dc as HDC, byval x as short, byval y as short, byval w as ushort, _
    byval h as ushort, byval left_col as nk_color, byval top_col as nk_color, _
    byval right_col as nk_color, byval bottom_col as nk_color)

    dim as BLENDFUNCTION alphaFunction
    dim as GRADIENT_TRIANGLE gTri(0 to 1)
    dim as TRIVERTEX vt(0 to 3)

    alphaFunction.BlendOp = AC_SRC_OVER
    alphaFunction.BlendFlags = 0
    alphaFunction.SourceConstantAlpha = 0
    alphaFunction.AlphaFormat = AC_SRC_ALPHA

    /' TODO: This Case Needs Repair.'/
    /' Top Left Corner '/
    vt(0).x = x
    vt(0).y = y
    nk_gdi_set_vertexColor(@vt(0), left_col)
    /' Top Right Corner '/
    vt(1).x = x + w
    vt(1).y = y
    nk_gdi_set_vertexColor(@vt(1), top_col)
    /' Bottom Left Corner '/
    vt(2).x = x
    vt(2).y = y + h
    nk_gdi_set_vertexColor(@vt(2), right_col)

    /' Bottom Right Corner '/
    vt(3).x = x + w
    vt(3).y = y + h
    nk_gdi_set_vertexColor(@vt(3), bottom_col)

    gTri(0).Vertex1 = 0
    gTri(0).Vertex2 = 1
    gTri(0).Vertex3 = 2
    gTri(1).Vertex1 = 2
    gTri(1).Vertex2 = 1
    gTri(1).Vertex3 = 3
    GdiGradientFill(dc, @vt(0), 4, @gTri(0), 2, GRADIENT_FILL_TRIANGLE)
    AlphaBlend(gdi.window_dc, x, y, x + w, y + h, gdi.memory_dc, x, y, x + w, y + h, alphaFunction)
end sub

sub SetPoint(byval p as POINT ptr, byval x as LONG, byval y as LONG)
    if p = NULL then
        exit sub
    end if
    p->x = x
    p->y = y
end sub

sub nk_gdi_fill_triangle(byval dc as HDC, byval x0 as short, byval y0 as short, byval x1 as short, _
    byval y1 as short, byval x2 as short, byval y2 as short, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as POINT points(0 to 2)

    SetPoint(@points(0), x0, y0)
    SetPoint(@points(1), x1, y1)
    SetPoint(@points(2), x2, y2)

    SetDCPenColor(dc, color_)
    SetDCBrushColor(dc, color_)
    Polygon(dc, @points(0), 3)
end sub

sub nk_gdi_stroke_triangle(byval dc as HDC, byval x0 as short, byval y0 as short, byval x1 as short, _
    byval y1 as short, byval x2 as short, byval y2 as short, byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as POINT points(0 to 3)
    dim as HPEN pen = NULL

    SetPoint(@points(0), x0, y0)
    SetPoint(@points(1), x1, y1)
    SetPoint(@points(2), x2, y2)
    SetPoint(@points(3), x0, y0)

    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    Polyline(dc, @points(0), 4)

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

#define MAX_GDI_POINTS 64

sub nk_gdi_fill_polygon(byval dc as HDC, byval pnts as const nk_vec2i ptr, byval count as long, byval col as nk_color)
    dim as POINT points(0 to MAX_GDI_POINTS - 1)
    dim as COLORREF color_ = convert_color(col)
    dim as long i = 0
    SetDCBrushColor(dc, color_)
    SetDCPenColor(dc, color_)
    while (i < count) andalso (i < MAX_GDI_POINTS)
        points(i).x = pnts[i].x
        points(i).y = pnts[i].y
        i += 1
    wend
    Polygon(dc, @points(0), i)
end sub

sub nk_gdi_stroke_polygon(byval dc as HDC, byval pnts as const nk_vec2i ptr, byval count as long, _
    byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as HPEN pen = NULL
    dim as long i

    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    if count > 0 then
        MoveToEx(dc, pnts[0].x, pnts[0].y, NULL)
        for i = 1 to count - 1
            LineTo(dc, pnts[i].x, pnts[i].y)
        next
        LineTo(dc, pnts[0].x, pnts[0].y)
    end if

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_stroke_polyline(byval dc as HDC, byval pnts as const nk_vec2i ptr, byval count as long, _
    byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as HPEN pen = NULL
    dim as long i

    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    if count > 0 then
        MoveToEx(dc, pnts[0].x, pnts[0].y, NULL)
        for i = 1 to count - 1
            LineTo(dc, pnts[i].x, pnts[i].y)
        next
    end if

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_stroke_arc(byval dc as HDC, byval cx as short, byval cy as short, byval r as ushort, _
    byval amin as single, byval adelta as single, byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)

    /' setup pen '/
    dim as HPEN pen = NULL
    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        /' the flat endcap makes thick arcs look better '/
        dim as DWORD pen_style = PS_SOLID or PS_ENDCAP_FLAT or PS_GEOMETRIC
        dim as LOGBRUSH brush
        brush.lbStyle = BS_SOLID
        brush.lbColor = color_
        brush.lbHatch = 0

        pen = ExtCreatePen(pen_style, line_thickness, @brush, 0, NULL)
        SelectObject(dc, pen)
    end if

    /' calculate arc and draw '/
    dim as long start_x = cx + cint(csng(r) * nk_cos(amin + adelta))
    dim as long start_y = cy + cint(csng(r) * nk_sin(amin + adelta))
    dim as long end_x = cx + cint(csng(r) * nk_cos(amin))
    dim as long end_y = cy + cint(csng(r) * nk_sin(amin))

    dim as HGDIOBJ br = SelectObject(dc, GetStockObject(NULL_BRUSH))
    SetArcDirection(dc, AD_COUNTERCLOCKWISE)
    Pie(dc, cx - r, cy - r, cx + r, cy + r, start_x, start_y, end_x, end_y)
    SelectObject(dc, br)

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_fill_arc(byval dc as HDC, byval cx as short, byval cy as short, byval r as ushort, _
    byval amin as single, byval adelta as single, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    SetDCBrushColor(dc, color_)
    SetDCPenColor(dc, color_)

    dim as long start_x = cx + cint(csng(r) * nk_cos(amin + adelta))
    dim as long start_y = cy + cint(csng(r) * nk_sin(amin + adelta))
    dim as long end_x = cx + cint(csng(r) * nk_cos(amin))
    dim as long end_y = cy + cint(csng(r) * nk_sin(amin))

    Pie(dc, cx - r, cy - r, cx + r, cy + r, start_x, start_y, end_x, end_y)
end sub

sub nk_gdi_fill_circle(byval dc as HDC, byval x as short, byval y as short, byval w as ushort, _
    byval h as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    SetDCBrushColor(dc, color_)
    SetDCPenColor(dc, color_)
    Ellipse(dc, x, y, x + w, y + h)
end sub

sub nk_gdi_stroke_circle(byval dc as HDC, byval x as short, byval y as short, byval w as ushort, _
    byval h as ushort, byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as HPEN pen = NULL
    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    dim as HGDIOBJ br = SelectObject(dc, GetStockObject(NULL_BRUSH))
    SetDCBrushColor(dc, OPAQUE)
    Ellipse(dc, x, y, x + w, y + h)
    SelectObject(dc, br)

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_stroke_curve(byval dc as HDC, byval p1 as nk_vec2i, byval p2 as nk_vec2i, _
    byval p3 as nk_vec2i, byval p4 as nk_vec2i, byval line_thickness as ushort, byval col as nk_color)

    dim as COLORREF color_ = convert_color(col)
    dim as POINT p(0 to 3)
    dim as HPEN pen = NULL

    SetPoint(@p(0), p1.x, p1.y)
    SetPoint(@p(1), p2.x, p2.y)
    SetPoint(@p(2), p3.x, p3.y)
    SetPoint(@p(3), p4.x, p4.y)

    if line_thickness = 1 then
        SetDCPenColor(dc, color_)
    else
        pen = CreatePen(PS_SOLID, line_thickness, color_)
        SelectObject(dc, pen)
    end if

    SetDCBrushColor(dc, OPAQUE)
    PolyBezier(dc, @p(0), 4)

    if pen then
        SelectObject(dc, GetStockObject(DC_PEN))
        DeleteObject(pen)
    end if
end sub

sub nk_gdi_draw_text(byval dc as HDC, byval x as short, byval y as short, byval w as ushort, _
    byval h as ushort, byval text as const zstring ptr, byval len_ as long, _
    byval font as GdiFont ptr, byval cbg as nk_color, byval cfg as nk_color)

    dim as long wsize
    dim as wstring ptr wbuf

    if (text = NULL) orelse (font = NULL) orelse (len_ = 0) then
        exit sub
    end if

    wsize = MultiByteToWideChar(CP_UTF8, 0, cast(LPCSTR, text), len_, NULL, 0)
    wbuf = allocate((wsize + 1) * 2)
    MultiByteToWideChar(CP_UTF8, 0, cast(LPCSTR, text), len_, cast(LPWSTR, wbuf), wsize)

    SetBkMode(dc, TRANSPARENT) /' Transparent Text Background '/
    SetBkColor(dc, convert_color(cbg))
    SetTextColor(dc, convert_color(cfg))

    SelectObject(dc, font->handle)
    ExtTextOutW(dc, x, y, ETO_OPAQUE, NULL, cast(LPCWSTR, wbuf), wsize, NULL)
    deallocate(wbuf)
end sub

sub nk_gdi_clear(byval dc as HDC, byval col as nk_color)
    dim as COLORREF color_ = convert_color(col)
    dim as RECT rect
    SetRect(@rect, 0, 0, gdi.width, gdi.height)
    SetBkColor(dc, color_)
    ExtTextOutW(dc, 0, 0, ETO_OPAQUE, @rect, NULL, 0, NULL)
end sub

sub nk_gdi_blit(byval dc as HDC)
    BitBlt(dc, 0, 0, gdi.width, gdi.height, gdi.memory_dc, 0, 0, SRCCOPY)
end sub

' ==============================================================
'                           font
' ==============================================================

function nk_gdifont_create(byval font_name as const zstring ptr, byval size as long) as GdiFont ptr
    dim as TEXTMETRICW metric
    dim as GdiFont ptr font = callocate(sizeof(GdiFont_))
    if font = NULL then
        return NULL
    end if
    font->dc = CreateCompatibleDC(0)
    font->handle = CreateFontA(size, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE, DEFAULT_CHARSET, _
        OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH or FF_DONTCARE, _
        cast(LPCSTR, font_name))
    SelectObject(font->dc, font->handle)
    GetTextMetricsW(font->dc, @metric)
    font->height = metric.tmHeight
    return font
end function

function nk_gdifont_get_text_width cdecl (byval handle_ as nk_handle, byval height as single, _
    byval text as const zstring ptr, byval len_ as long) as single

    dim as GdiFont ptr font = cptr(GdiFont ptr, handle_.ptr)
    dim as SIZE sz
    dim as long wsize
    dim as wstring ptr wbuf

    if (font = NULL) orelse (text = NULL) then
        return 0
    end if

    wsize = MultiByteToWideChar(CP_UTF8, 0, cast(LPCSTR, text), len_, NULL, 0)
    if wsize <= 0 then
        return 0
    end if
    wbuf = allocate((wsize + 1) * 2)
    MultiByteToWideChar(CP_UTF8, 0, cast(LPCSTR, text), len_, cast(LPWSTR, wbuf), wsize)
    if GetTextExtentPoint32W(font->dc, cast(LPCWSTR, wbuf), wsize, @sz) then
        deallocate(wbuf)
        return csng(sz.cx)
    end if
    deallocate(wbuf)
    return -1.0
end function

sub nk_gdifont_del(byval font as GdiFont ptr)
    if font = NULL then
        exit sub
    end if
    DeleteObject(font->handle)
    DeleteDC(font->dc)
    deallocate(font)
end sub

' ==============================================================
'                         clipboard
' ==============================================================

sub nk_gdi_clipboard_paste cdecl (byval usr as nk_handle, byval edit as any ptr)
    if IsClipboardFormatAvailable(CF_UNICODETEXT) andalso OpenClipboard(NULL) then
        dim as HGLOBAL mem = GetClipboardData(CF_UNICODETEXT)
        if mem then
            dim as SIZE_T size_ = GlobalSize(mem) - 1
            if size_ then
                dim as LPCWSTR wbuf = cptr(LPCWSTR, GlobalLock(mem))
                if wbuf then
                    dim as long utf8size = WideCharToMultiByte(CP_UTF8, 0, wbuf, cint(size_ \ 2), NULL, 0, NULL, NULL)
                    if utf8size then
                        dim as zstring ptr utf8 = allocate(utf8size)
                        if utf8 then
                            WideCharToMultiByte(CP_UTF8, 0, wbuf, cint(size_ \ 2), utf8, utf8size, NULL, NULL)
                            nk_textedit_paste(edit, utf8, utf8size)
                            deallocate(utf8)
                        end if
                    end if
                    GlobalUnlock(mem)
                end if
            end if
        end if
        CloseClipboard()
    end if
end sub

sub nk_gdi_clipboard_copy cdecl (byval usr as nk_handle, byval text as const zstring ptr, byval len_ as long)
    if OpenClipboard(NULL) then
        dim as long wsize = MultiByteToWideChar(CP_UTF8, 0, cast(LPCSTR, text), len_, NULL, 0)
        if wsize then
            dim as HGLOBAL mem = GlobalAlloc(GMEM_MOVEABLE, (wsize + 1) * 2)
            if mem then
                dim as wstring ptr wbuf = cptr(wstring ptr, GlobalLock(mem))
                if wbuf then
                    MultiByteToWideChar(CP_UTF8, 0, cast(LPCSTR, text), len_, cast(LPWSTR, wbuf), wsize)
                    wbuf[wsize] = 0
                    GlobalUnlock(mem)
                    SetClipboardData(CF_UNICODETEXT, mem)
                end if
            end if
        end if
        CloseClipboard()
    end if
end sub

' ==============================================================
'                     setup / teardown
' ==============================================================

function nk_gdi_init(byval gdifont as GdiFont ptr, byval window_dc as HDC, _
    byval width_ as ulong, byval height_ as ulong) as nk_context ptr

    dim as nk_user_font ptr font = @gdifont->nk
    font->userdata = nk_handle_ptr(gdifont)
    font->height = csng(gdifont->height)
    font->width = @nk_gdifont_get_text_width

    gdi.bitmap = CreateCompatibleBitmap(window_dc, width_, height_)
    gdi.window_dc = window_dc
    gdi.memory_dc = CreateCompatibleDC(window_dc)
    gdi.width = width_
    gdi.height = height_
    SelectObject(gdi.memory_dc, gdi.bitmap)

    gdi.ctx = callocate(NK_CTX_SIZE)
    if gdi.ctx = NULL then
        return NULL
    end if
    nk_init_default(gdi.ctx, font)

    /' ctx->clip.paste / ctx->clip.copy '/
    dim as ubyte ptr base_ = cptr(ubyte ptr, gdi.ctx)
    *cptr(any ptr ptr, base_ + NK_CTX_CLIP_PASTE) = cptr(any ptr, @nk_gdi_clipboard_paste)
    *cptr(any ptr ptr, base_ + NK_CTX_CLIP_COPY) = cptr(any ptr, @nk_gdi_clipboard_copy)
    return gdi.ctx
end function

sub nk_gdi_set_font(byval gdifont as GdiFont ptr)
    dim as nk_user_font ptr font = @gdifont->nk
    font->userdata = nk_handle_ptr(gdifont)
    font->height = csng(gdifont->height)
    font->width = @nk_gdifont_get_text_width
    nk_style_set_font(gdi.ctx, font)
end sub

' ==============================================================
'                        input events
' ==============================================================

function nk_gdi_handle_event(byval wnd as HWND, byval msg as UINT, _
    byval wparam as WPARAM, byval lparam as LPARAM) as long

    static as long insert_toggle = 0

    select case msg
    case WM_SIZE
        scope
            dim as ulong width_ = LOWORD(lparam)
            dim as ulong height_ = HIWORD(lparam)
            if (width_ <> gdi.width) or (height_ <> gdi.height) then
                DeleteObject(gdi.bitmap)
                gdi.bitmap = CreateCompatibleBitmap(gdi.window_dc, width_, height_)
                gdi.width = width_
                gdi.height = height_
                SelectObject(gdi.memory_dc, gdi.bitmap)
            end if
        end scope
        exit select ' break

    case WM_PAINT
        scope
            dim as PAINTSTRUCT ps
            dim as HDC dc = BeginPaint(wnd, @ps)
            nk_gdi_blit(dc)
            EndPaint(wnd, @ps)
        end scope
        return 1

    case WM_KEYDOWN, WM_KEYUP, WM_SYSKEYDOWN, WM_SYSKEYUP
        scope
            dim as long down = iif(((culng(lparam) shr 31) and 1) = 0, 1, 0)
            dim as long ctrl = GetKeyState(VK_CONTROL) and &h8000

            select case culng(wparam)
            case VK_SHIFT, VK_LSHIFT, VK_RSHIFT
                nk_input_key(gdi.ctx, NK_KEY_SHIFT, down)
                return 1

            case VK_DELETE
                nk_input_key(gdi.ctx, NK_KEY_DEL, down)
                return 1

            case VK_RETURN, VK_SEPARATOR
                nk_input_key(gdi.ctx, NK_KEY_ENTER, down)
                return 1

            case VK_TAB
                nk_input_key(gdi.ctx, NK_KEY_TAB, down)
                return 1

            case VK_LEFT
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_WORD_LEFT, down)
                else
                    nk_input_key(gdi.ctx, NK_KEY_LEFT, down)
                end if
                return 1

            case VK_RIGHT
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_WORD_RIGHT, down)
                else
                    nk_input_key(gdi.ctx, NK_KEY_RIGHT, down)
                end if
                return 1

            case VK_BACK
                nk_input_key(gdi.ctx, NK_KEY_BACKSPACE, down)
                return 1

            case VK_HOME
                nk_input_key(gdi.ctx, NK_KEY_TEXT_START, down)
                nk_input_key(gdi.ctx, NK_KEY_SCROLL_START, down)
                return 1

            case VK_END
                nk_input_key(gdi.ctx, NK_KEY_TEXT_END, down)
                nk_input_key(gdi.ctx, NK_KEY_SCROLL_END, down)
                return 1

            case VK_NEXT
                nk_input_key(gdi.ctx, NK_KEY_SCROLL_DOWN, down)
                return 1

            case VK_PRIOR
                nk_input_key(gdi.ctx, NK_KEY_SCROLL_UP, down)
                return 1

            case VK_ESCAPE
                nk_input_key(gdi.ctx, NK_KEY_TEXT_RESET_MODE, down)
                return 1

            case VK_MENU
                nk_input_key(gdi.ctx, NK_KEY_ALT, down)
                return 1

            case VK_F1
                nk_input_key(gdi.ctx, NK_KEY_F1, down)
                return 1
            case VK_F2
                nk_input_key(gdi.ctx, NK_KEY_F2, down)
                return 1
            case VK_F3
                nk_input_key(gdi.ctx, NK_KEY_F3, down)
                return 1
            case VK_F4
                nk_input_key(gdi.ctx, NK_KEY_F4, down)
                return 1
            case VK_F5
                nk_input_key(gdi.ctx, NK_KEY_F5, down)
                return 1
            case VK_F6
                nk_input_key(gdi.ctx, NK_KEY_F6, down)
                return 1
            case VK_F7
                nk_input_key(gdi.ctx, NK_KEY_F7, down)
                return 1
            case VK_F8
                nk_input_key(gdi.ctx, NK_KEY_F8, down)
                return 1
            case VK_F9
                nk_input_key(gdi.ctx, NK_KEY_F9, down)
                return 1
            case VK_F10
                nk_input_key(gdi.ctx, NK_KEY_F10, down)
                return 1
            case VK_F11
                nk_input_key(gdi.ctx, NK_KEY_F11, down)
                return 1
            case VK_F12
                nk_input_key(gdi.ctx, NK_KEY_F12, down)
                return 1

            case VK_INSERT
                /' Only switch on release to avoid repeat issues
                 * kind of confusing since we have to negate it but we're already
                 * hacking it since Nuklear treats them as two separate keys rather
                 * than a single toggle state '/
                if down = 0 then
                    insert_toggle = 1 - insert_toggle
                    if insert_toggle then
                        nk_input_key(gdi.ctx, NK_KEY_TEXT_INSERT_MODE, 1)
                        /' nk_input_key(gdi.ctx, NK_KEY_TEXT_REPLACE_MODE, down) '/
                    else
                        nk_input_key(gdi.ctx, NK_KEY_TEXT_REPLACE_MODE, 1)
                        /' nk_input_key(gdi.ctx, NK_KEY_TEXT_INSERT_MODE, down) '/
                    end if
                end if
                return 1

            case asc("A")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_SELECT_ALL, down)
                    return 1
                end if

            case asc("B")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_LINE_START, down)
                    return 1
                end if

            case asc("E")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_LINE_END, down)
                    return 1
                end if

            case asc("C")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_COPY, down)
                    return 1
                end if

            case asc("V")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_PASTE, down)
                    return 1
                end if

            case asc("X")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_CUT, down)
                    return 1
                end if

            case asc("Z")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_UNDO, down)
                    return 1
                end if

            case asc("R")
                if ctrl then
                    nk_input_key(gdi.ctx, NK_KEY_TEXT_REDO, down)
                    return 1
                end if
            end select
        end scope
        return 0

    case WM_CHAR
        if culng(wparam) >= 32 then
            nk_input_unicode(gdi.ctx, culng(wparam))
            return 1
        end if
        exit select ' break

    case WM_LBUTTONDOWN
        nk_input_button(gdi.ctx, NK_BUTTON_LEFT, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(1))
        SetCapture(wnd)
        return 1

    case WM_LBUTTONUP
        nk_input_button(gdi.ctx, NK_BUTTON_DOUBLE, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(0))
        nk_input_button(gdi.ctx, NK_BUTTON_LEFT, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(0))
        ReleaseCapture()
        return 1

    case WM_RBUTTONDOWN
        nk_input_button(gdi.ctx, NK_BUTTON_RIGHT, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(1))
        SetCapture(wnd)
        return 1

    case WM_RBUTTONUP
        nk_input_button(gdi.ctx, NK_BUTTON_RIGHT, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(0))
        ReleaseCapture()
        return 1

    case WM_MBUTTONDOWN
        nk_input_button(gdi.ctx, NK_BUTTON_MIDDLE, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(1))
        SetCapture(wnd)
        return 1

    case WM_MBUTTONUP
        nk_input_button(gdi.ctx, NK_BUTTON_MIDDLE, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(0))
        ReleaseCapture()
        return 1

    case WM_XBUTTONDOWN
        select case GET_XBUTTON_WPARAM(wparam)
        case XBUTTON1
            nk_input_button(gdi.ctx, NK_BUTTON_X1, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(1))
        case XBUTTON2
            nk_input_button(gdi.ctx, NK_BUTTON_X2, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(1))
        end select
        SetCapture(wnd)
        return 1

    case WM_XBUTTONUP
        select case GET_XBUTTON_WPARAM(wparam)
        case XBUTTON1
            nk_input_button(gdi.ctx, NK_BUTTON_X1, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(0))
        case XBUTTON2
            nk_input_button(gdi.ctx, NK_BUTTON_X2, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(0))
        end select
        ReleaseCapture()
        return 1

    case WM_MOUSEWHEEL
        nk_input_scroll(gdi.ctx, nk_vec2(0, csng(cshort(HIWORD(wparam))) / WHEEL_DELTA))
        return 1

    case WM_MOUSEMOVE
        nk_input_motion(gdi.ctx, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)))
        return 1

    case WM_LBUTTONDBLCLK
        nk_input_button(gdi.ctx, NK_BUTTON_DOUBLE, cshort(LOWORD(lparam)), cshort(HIWORD(lparam)), cbool(1))
        return 1
    end select

    return 0
end function

sub nk_gdi_shutdown()
    DeleteObject(gdi.memory_dc)
    DeleteObject(gdi.bitmap)
    if gdi.ctx then
        nk_free(gdi.ctx)
        deallocate(gdi.ctx)
        gdi.ctx = NULL
    end if
end sub

' ==============================================================
'                          render
' ==============================================================

sub nk_gdi_render(byval clear_ as nk_color)
    dim as nkc_command ptr cmd

    dim as HDC memory_dc = gdi.memory_dc
    SelectObject(memory_dc, GetStockObject(DC_PEN))
    SelectObject(memory_dc, GetStockObject(DC_BRUSH))
    nk_gdi_clear(memory_dc, clear_)

    cmd = nk__begin(gdi.ctx)
    while cmd <> NULL
        select case cmd->type_
        case NK_COMMAND_NOP
        case NK_COMMAND_SCISSOR
            dim as nkc_command_scissor ptr s = cptr(nkc_command_scissor ptr, cmd)
            nk_gdi_scissor(memory_dc, s->x, s->y, s->w, s->h)
        case NK_COMMAND_LINE
            dim as nkc_command_line ptr l = cptr(nkc_command_line ptr, cmd)
            nk_gdi_stroke_line(memory_dc, l->begin_pt.x, l->begin_pt.y, l->end_pt.x, l->end_pt.y, _
                l->line_thickness, l->col)
        case NK_COMMAND_RECT
            dim as nkc_command_rect ptr r = cptr(nkc_command_rect ptr, cmd)
            nk_gdi_stroke_rect(memory_dc, r->x, r->y, r->w, r->h, r->rounding, r->line_thickness, r->col)
        case NK_COMMAND_RECT_FILLED
            dim as nkc_command_rect_filled ptr r = cptr(nkc_command_rect_filled ptr, cmd)
            nk_gdi_fill_rect(memory_dc, r->x, r->y, r->w, r->h, r->rounding, r->col)
        case NK_COMMAND_CIRCLE
            dim as nkc_command_circle ptr c = cptr(nkc_command_circle ptr, cmd)
            nk_gdi_stroke_circle(memory_dc, c->x, c->y, c->w, c->h, c->line_thickness, c->col)
        case NK_COMMAND_CIRCLE_FILLED
            dim as nkc_command_circle_filled ptr c = cptr(nkc_command_circle_filled ptr, cmd)
            nk_gdi_fill_circle(memory_dc, c->x, c->y, c->w, c->h, c->col)
        case NK_COMMAND_ARC
            dim as nkc_command_arc ptr q = cptr(nkc_command_arc ptr, cmd)
            nk_gdi_stroke_arc(memory_dc, q->cx, q->cy, q->r, q->a(0), q->a(1), q->line_thickness, q->col)
        case NK_COMMAND_ARC_FILLED
            dim as nkc_command_arc_filled ptr q = cptr(nkc_command_arc_filled ptr, cmd)
            nk_gdi_fill_arc(memory_dc, q->cx, q->cy, q->r, q->a(0), q->a(1), q->col)
        case NK_COMMAND_TRIANGLE
            dim as nkc_command_triangle ptr t = cptr(nkc_command_triangle ptr, cmd)
            nk_gdi_stroke_triangle(memory_dc, t->a.x, t->a.y, t->b.x, t->b.y, t->c.x, t->c.y, _
                t->line_thickness, t->col)
        case NK_COMMAND_TRIANGLE_FILLED
            dim as nkc_command_triangle_filled ptr t = cptr(nkc_command_triangle_filled ptr, cmd)
            nk_gdi_fill_triangle(memory_dc, t->a.x, t->a.y, t->b.x, t->b.y, t->c.x, t->c.y, t->col)
        case NK_COMMAND_POLYGON
            dim as nkc_command_polygon ptr p = cptr(nkc_command_polygon ptr, cmd)
            nk_gdi_stroke_polygon(memory_dc, @p->points(0), p->point_count, p->line_thickness, p->col)
        case NK_COMMAND_POLYGON_FILLED
            dim as nkc_command_polygon_filled ptr p = cptr(nkc_command_polygon_filled ptr, cmd)
            nk_gdi_fill_polygon(memory_dc, @p->points(0), p->point_count, p->col)
        case NK_COMMAND_POLYLINE
            dim as nkc_command_polyline ptr p = cptr(nkc_command_polyline ptr, cmd)
            nk_gdi_stroke_polyline(memory_dc, @p->points(0), p->point_count, p->line_thickness, p->col)
        case NK_COMMAND_TEXT
            dim as nkc_command_text ptr t = cptr(nkc_command_text ptr, cmd)
            dim as GdiFont ptr gfont = cptr(GdiFont ptr, t->font->userdata.ptr)
            nk_gdi_draw_text(memory_dc, t->x, t->y, t->w, t->h, _
                cptr(const zstring ptr, @t->string_(0)), t->length, _
                gfont, t->background, t->foreground)
        case NK_COMMAND_CURVE
            dim as nkc_command_curve ptr q = cptr(nkc_command_curve ptr, cmd)
            nk_gdi_stroke_curve(memory_dc, q->begin_pt, q->ctrl(0), q->ctrl(1), q->end_pt, _
                q->line_thickness, q->col)
        case NK_COMMAND_RECT_MULTI_COLOR
            dim as nkc_command_rect_multi_color ptr r = cptr(nkc_command_rect_multi_color ptr, cmd)
            nk_gdi_rect_multi_color(memory_dc, r->x, r->y, r->w, r->h, _
                r->col_left, r->col_top, r->col_right, r->col_bottom)
        case NK_COMMAND_IMAGE
            dim as nkc_command_image ptr i = cptr(nkc_command_image ptr, cmd)
            nk_gdi_draw_image(i->x, i->y, i->w, i->h, i->img, i->col)
        case NK_COMMAND_CUSTOM
        case else
        end select

        cmd = nk__next(gdi.ctx, cmd)
    wend

    nk_gdi_blit(gdi.window_dc)
    nk_clear(gdi.ctx)
end sub
