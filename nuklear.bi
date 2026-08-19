' nuklear.bi - FreeBasic bindings for nuklear
' C config   : NK_INCLUDE_FONT_BAKING + NK_INCLUDE_DEFAULT_FONT + NK_INCLUDE_VERTEX_BUFFER_OUTPUT
' Usage      : #include once "nuklear.bi"
'            : link with libnuklear.a
#ifndef __NUKLEAR_BI__
#define __NUKLEAR_BI__

#inclib "nuklear"

#include once "nuklear_types.bi"
#include once "nuklear_enums.bi"
#include once "nuklear_declares.bi"

extern "C"
    declare function nk_fb_context_create cdecl alias "nk_fb_context_create" () as any ptr
    declare sub nk_fb_context_free cdecl alias "nk_fb_context_free" (byval ctx as any ptr)
    declare function nk_fb_font_atlas_new cdecl alias "nk_fb_font_atlas_new" () as any ptr
    declare sub nk_fb_font_atlas_free cdecl alias "nk_fb_font_atlas_free" (byval atlas as any ptr)
    declare function nk_fb_font_atlas_userfont cdecl alias "nk_fb_font_atlas_userfont" (byval atlas as any ptr) as any ptr
    declare function nk_fb_buffer_new cdecl alias "nk_fb_buffer_new" () as any ptr
    declare sub nk_fb_buffer_free cdecl alias "nk_fb_buffer_free" (byval b as any ptr)
end extern

#endif
