' nuklear_types.bi
' Concrete nuklear structs that are passed/returned BY VALUE on the Win64 ABI.
' Every larger nuklear struct (nk_context, nk_buffer, nk_font_atlas, nk_draw_list, ...)
' is only ever used through pointers in this binding and stays opaque.

' opaque nuklear structs (only used through pointers in this binding)
type nk_context as nk_context_

' --- nk_color: struct { nk_byte r,g,b,a } -> 4 bytes ---
type nk_color
    r as ubyte
    g as ubyte
    b as ubyte
    a as ubyte
end type

' --- nk_colorf: struct { float r,g,b,a } -> 16 bytes ---
type nk_colorf
    r as single
    g as single
    b as single
    a as single
end type

' --- nk_vec2: struct { float x,y } -> 8 bytes ---
type nk_vec2
    x as single
    y as single
end type

' --- nk_vec2i: struct { short x,y } -> 4 bytes ---
type nk_vec2i
    x as short
    y as short
end type

' --- nk_rect: struct { float x,y,w,h } -> 16 bytes ---
type nk_rect
    x as single
    y as single
    w as single
    h as single
end type

' --- nk_recti: struct { short x,y,w,h } -> 8 bytes ---
type nk_recti
    x as short
    y as short
    w as short
    h as short
end type

' --- nk_scroll: struct { nk_uint x,y } -> 8 bytes ---
type nk_scroll
    x as ulong
    y as ulong
end type

' --- nk_handle: union { void *ptr; int id; } -> 8 bytes ---
type nk_handle
    union
        ptr as any ptr
        id as long
    end union
end type

' --- nk_image: struct { nk_handle handle; nk_ushort w,h; nk_ushort region[4]; } -> 24 bytes ---
type nk_image
    handle as nk_handle
    w as ushort
    h as ushort
    region(0 to 3) as ushort
end type

' --- nk_nine_slice: struct { nk_image img; nk_ushort l,t,r,b; } -> 32 bytes ---
type nk_nine_slice
    img as nk_image
    l as ushort
    t as ushort
    r as ushort
    b as ushort
end type

' --- nk_draw_null_texture: struct { nk_handle texture; nk_vec2 uv; } -> 16 bytes ---
type nk_draw_null_texture
    texture as nk_handle
    uv as nk_vec2
end type

' --- nk_draw_command: struct { unsigned int elem_count; nk_rect clip_rect; nk_handle texture; } -> 32 bytes ---
type nk_draw_command
    elem_count as ulong
    clip as nk_rect
    texture as nk_handle
end type

' --- nk_draw_vertex_layout_element: struct { enum attribute; enum format; nk_size offset; } -> 16 bytes ---
type nk_draw_vertex_layout_element
    attribute as long
    format as long
    offset as uinteger
end type

' --- nk_style_item_data: union { nk_color; nk_image; nk_nine_slice; } -> 32 bytes ---
type nk_style_item_data
    union
        color as nk_color
        image as nk_image
        slice as nk_nine_slice
    end union
end type

' --- nk_style_item: struct { enum type; union data; } -> 40 bytes ---
type nk_style_item
    style_type as long
    data as nk_style_item_data
end type

' --- nk_convert_config: struct -> 64 bytes ---
type nk_convert_config
    global_alpha as single                      '  0
    line_AA as long                             '  4  enum nk_anti_aliasing
    shape_AA as long                            '  8  enum nk_anti_aliasing
    circle_segment_count as ulong               ' 12  unsigned
    arc_segment_count as ulong                  ' 16  unsigned
    curve_segment_count as ulong                ' 20  unsigned
    tex_null as nk_draw_null_texture            ' 24  (align 8)
    vertex_layout as any ptr                    ' 40  const nk_draw_vertex_layout_element*
    vertex_size as uinteger                     ' 48  nk_size
    vertex_alignment as uinteger                ' 56  nk_size
end type
