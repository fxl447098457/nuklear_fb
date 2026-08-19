/'
 * overview_helpers.bas - FreeBasic replacement for overview_helpers.c
 *
 * Small accessors for nk_context internals that the FB binding keeps
 * opaque. Field offsets come from nuklear_gdi.bi (see the notes there
 * for the libnuklear.a build configuration they belong to).
'/

#include once "nuklear_gdi.bi"

' ctx->style.window.header.align = align_
sub fb_set_header_align(byval ctx as any ptr, byval align_ as long)
    *cptr(long ptr, cptr(ubyte ptr, ctx) + NK_OFF_HEADER_ALIGN) = align_
end sub

' ctx->style.chart.show_markers = v
sub fb_set_chart_show_markers(byval ctx as any ptr, byval v as long)
    *cptr(ubyte ptr, cptr(ubyte ptr, ctx) + NK_OFF_CHART_MARKERS) = cubyte(v)
end sub

' &ctx->input
function fb_input_ptr(byval ctx as any ptr) as any ptr
    return cptr(ubyte ptr, ctx) + NK_CTX_INPUT
end function

' ctx->delta_time_seconds
function fb_delta_time_seconds(byval ctx as any ptr) as single
    return *cptr(single ptr, cptr(ubyte ptr, ctx) + NK_CTX_DELTA_TIME)
end function

' in->mouse.delta
function fb_mouse_delta(byval in_ as any ptr) as nk_vec2
    return *cptr(nk_vec2 ptr, cptr(ubyte ptr, in_) + NK_IN_MOUSE_DELTA)
end function

' in->mouse.scroll_delta
function fb_mouse_scroll_delta(byval in_ as any ptr) as nk_vec2
    return *cptr(nk_vec2 ptr, cptr(ubyte ptr, in_) + NK_IN_MOUSE_SCROLL_DELTA)
end function

' &ctx->style.button.rounding
function fb_button_rounding(byval ctx as any ptr) as single ptr
    return cptr(single ptr, cptr(ubyte ptr, ctx) + NK_OFF_BUTTON_ROUNDING)
end function

' &ctx->style.window.spacing
function fb_window_spacing(byval ctx as any ptr) as nk_vec2 ptr
    return cptr(nk_vec2 ptr, cptr(ubyte ptr, ctx) + NK_OFF_WINDOW_SPACING)
end function

' &ctx->style.button.padding
function fb_button_padding(byval ctx as any ptr) as nk_vec2 ptr
    return cptr(nk_vec2 ptr, cptr(ubyte ptr, ctx) + NK_OFF_BUTTON_PADDING)
end function

' &ctx->style.button.normal / .active
function fb_button_normal(byval ctx as any ptr) as nk_style_item ptr
    return cptr(nk_style_item ptr, cptr(ubyte ptr, ctx) + NK_OFF_BUTTON_NORMAL)
end function

function fb_button_active(byval ctx as any ptr) as nk_style_item ptr
    return cptr(nk_style_item ptr, cptr(ubyte ptr, ctx) + NK_OFF_BUTTON_ACTIVE)
end function

' ctx->style.font->width(font->userdata, font->height, text, len)
function fb_font_text_width(byval ctx as any ptr, byval txt as const zstring ptr, byval len_ as long) as single
    dim as nk_user_font ptr f = *cptr(nk_user_font ptr ptr, cptr(ubyte ptr, ctx) + NK_OFF_STYLE_FONT)
    if (f = NULL) or (f->width = NULL) then
        return 0
    end if
    return f->width(f->userdata, f->height, txt, len_)
end function
