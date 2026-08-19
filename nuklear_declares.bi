extern "C"
declare function nk_init_default cdecl alias "nk_init_default" (byval as any ptr, byval as any ptr) as Boolean
declare function nk_init_fixed cdecl alias "nk_init_fixed" (byval as any ptr, byval as any ptr, byval as UInteger, byval as any ptr) as Boolean
declare function nk_init cdecl alias "nk_init" (byval as any ptr, byval as any ptr, byval as any ptr) as Boolean
declare function nk_init_custom cdecl alias "nk_init_custom" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr) as Boolean
declare sub nk_clear cdecl alias "nk_clear" (byval as any ptr)
declare sub nk_free cdecl alias "nk_free" (byval as any ptr)
declare sub nk_set_user_data cdecl alias "nk_set_user_data" (byval as any ptr, byval as nk_handle)
declare sub nk_input_begin cdecl alias "nk_input_begin" (byval as any ptr)
declare sub nk_input_motion cdecl alias "nk_input_motion" (byval as any ptr, byval as Long, byval as Long)
declare sub nk_input_key cdecl alias "nk_input_key" (byval as any ptr, byval as Long, byval as Boolean)
declare sub nk_input_button cdecl alias "nk_input_button" (byval as any ptr, byval as Long, byval as Long, byval as Long, byval as Boolean)
declare sub nk_input_scroll cdecl alias "nk_input_scroll" (byval as any ptr, byval as nk_vec2)
declare sub nk_input_char cdecl alias "nk_input_char" (byval as any ptr, byval as any ptr)
declare sub nk_input_glyph cdecl alias "nk_input_glyph" (byval as any ptr, byval as any ptr)
declare sub nk_input_unicode cdecl alias "nk_input_unicode" (byval as any ptr, byval as ULong)
declare sub nk_input_end cdecl alias "nk_input_end" (byval as any ptr)
declare function nk__begin cdecl alias "nk__begin" (byval as any ptr) as any ptr
declare function nk__next cdecl alias "nk__next" (byval as any ptr, byval as any ptr) as any ptr
declare function nk_convert cdecl alias "nk_convert" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr) as ULong
declare function nk__draw_begin cdecl alias "nk__draw_begin" (byval as any ptr, byval as any ptr) as any ptr
declare function nk__draw_end cdecl alias "nk__draw_end" (byval as any ptr, byval as any ptr) as any ptr
declare function nk__draw_next cdecl alias "nk__draw_next" (byval as any ptr, byval as any ptr, byval as any ptr) as any ptr
declare function nk_begin cdecl alias "nk_begin" (byval as any ptr, byval as const zstring ptr, byval as nk_rect, byval as ULong) as Boolean
declare function nk_begin_titled cdecl alias "nk_begin_titled" (byval as any ptr, byval as const zstring ptr, byval as const zstring ptr, byval as nk_rect, byval as ULong) as Boolean
declare sub nk_end cdecl alias "nk_end" (byval as any ptr)
declare function nk_window_find cdecl alias "nk_window_find" (byval as any ptr, byval as const zstring ptr) as any ptr
declare function nk_window_get_bounds cdecl alias "nk_window_get_bounds" (byval as any ptr) as nk_rect
declare function nk_window_get_position cdecl alias "nk_window_get_position" (byval as any ptr) as nk_vec2
declare function nk_window_get_size cdecl alias "nk_window_get_size" (byval as any ptr) as nk_vec2
declare function nk_window_get_width cdecl alias "nk_window_get_width" (byval as any ptr) as Single
declare function nk_window_get_height cdecl alias "nk_window_get_height" (byval as any ptr) as Single
declare function nk_window_get_panel cdecl alias "nk_window_get_panel" (byval as any ptr) as any ptr
declare function nk_window_get_content_region cdecl alias "nk_window_get_content_region" (byval as any ptr) as nk_rect
declare function nk_window_get_content_region_min cdecl alias "nk_window_get_content_region_min" (byval as any ptr) as nk_vec2
declare function nk_window_get_content_region_max cdecl alias "nk_window_get_content_region_max" (byval as any ptr) as nk_vec2
declare function nk_window_get_content_region_size cdecl alias "nk_window_get_content_region_size" (byval as any ptr) as nk_vec2
declare function nk_window_get_canvas cdecl alias "nk_window_get_canvas" (byval as any ptr) as any ptr
declare sub nk_window_get_scroll cdecl alias "nk_window_get_scroll" (byval as any ptr, byval as any ptr, byval as any ptr)
declare function nk_window_has_focus cdecl alias "nk_window_has_focus" (byval as any ptr) as Boolean
declare function nk_window_is_hovered cdecl alias "nk_window_is_hovered" (byval as any ptr) as Boolean
declare function nk_window_is_collapsed cdecl alias "nk_window_is_collapsed" (byval as any ptr, byval as const zstring ptr) as Boolean
declare function nk_window_is_closed cdecl alias "nk_window_is_closed" (byval as any ptr, byval as const zstring ptr) as Boolean
declare function nk_window_is_hidden cdecl alias "nk_window_is_hidden" (byval as any ptr, byval as const zstring ptr) as Boolean
declare function nk_window_is_active cdecl alias "nk_window_is_active" (byval as any ptr, byval as const zstring ptr) as Boolean
declare function nk_window_is_any_hovered cdecl alias "nk_window_is_any_hovered" (byval as any ptr) as Boolean
declare function nk_item_is_any_active cdecl alias "nk_item_is_any_active" (byval as any ptr) as Boolean
declare sub nk_window_set_bounds cdecl alias "nk_window_set_bounds" (byval as any ptr, byval as const zstring ptr, byval as nk_rect)
declare sub nk_window_set_position cdecl alias "nk_window_set_position" (byval as any ptr, byval as const zstring ptr, byval as nk_vec2)
declare sub nk_window_set_size cdecl alias "nk_window_set_size" (byval as any ptr, byval as const zstring ptr, byval as nk_vec2)
declare sub nk_window_set_focus cdecl alias "nk_window_set_focus" (byval as any ptr, byval as const zstring ptr)
declare sub nk_window_set_scroll cdecl alias "nk_window_set_scroll" (byval as any ptr, byval as ULong, byval as ULong)
declare sub nk_window_close cdecl alias "nk_window_close" (byval as any ptr, byval as const zstring ptr)
declare sub nk_window_collapse cdecl alias "nk_window_collapse" (byval as any ptr, byval as const zstring ptr, byval as Long)
declare sub nk_window_collapse_if cdecl alias "nk_window_collapse_if" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long)
declare sub nk_window_show cdecl alias "nk_window_show" (byval as any ptr, byval as const zstring ptr, byval as Long)
declare sub nk_window_show_if cdecl alias "nk_window_show_if" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long)
declare sub nk_rule_horizontal cdecl alias "nk_rule_horizontal" (byval as any ptr, byval as nk_color, byval as Boolean)
declare sub nk_layout_set_min_row_height cdecl alias "nk_layout_set_min_row_height" (byval as any ptr, byval as Single)
declare sub nk_layout_reset_min_row_height cdecl alias "nk_layout_reset_min_row_height" (byval as any ptr)
declare function nk_layout_widget_bounds cdecl alias "nk_layout_widget_bounds" (byval as any ptr) as nk_rect
declare function nk_layout_ratio_from_pixel cdecl alias "nk_layout_ratio_from_pixel" (byval as any ptr, byval as Single) as Single
declare sub nk_layout_row_dynamic cdecl alias "nk_layout_row_dynamic" (byval as any ptr, byval as Single, byval as Long)
declare sub nk_layout_row_static cdecl alias "nk_layout_row_static" (byval as any ptr, byval as Single, byval as Long, byval as Long)
declare sub nk_layout_row_begin cdecl alias "nk_layout_row_begin" (byval as any ptr, byval as Long, byval as Single, byval as Long)
declare sub nk_layout_row_push cdecl alias "nk_layout_row_push" (byval as any ptr, byval as Single)
declare sub nk_layout_row_end cdecl alias "nk_layout_row_end" (byval as any ptr)
declare sub nk_layout_row cdecl alias "nk_layout_row" (byval as any ptr, byval as Long, byval as Single, byval as Long, byval as any ptr)
declare sub nk_layout_row_template_begin cdecl alias "nk_layout_row_template_begin" (byval as any ptr, byval as Single)
declare sub nk_layout_row_template_push_dynamic cdecl alias "nk_layout_row_template_push_dynamic" (byval as any ptr)
declare sub nk_layout_row_template_push_variable cdecl alias "nk_layout_row_template_push_variable" (byval as any ptr, byval as Single)
declare sub nk_layout_row_template_push_static cdecl alias "nk_layout_row_template_push_static" (byval as any ptr, byval as Single)
declare sub nk_layout_row_template_end cdecl alias "nk_layout_row_template_end" (byval as any ptr)
declare sub nk_layout_space_begin cdecl alias "nk_layout_space_begin" (byval as any ptr, byval as Long, byval as Single, byval as Long)
declare sub nk_layout_space_push cdecl alias "nk_layout_space_push" (byval as any ptr, byval as nk_rect)
declare sub nk_layout_space_end cdecl alias "nk_layout_space_end" (byval as any ptr)
declare function nk_layout_space_bounds cdecl alias "nk_layout_space_bounds" (byval as any ptr) as nk_rect
declare function nk_layout_space_to_screen cdecl alias "nk_layout_space_to_screen" (byval as any ptr, byval as nk_vec2) as nk_vec2
declare function nk_layout_space_to_local cdecl alias "nk_layout_space_to_local" (byval as any ptr, byval as nk_vec2) as nk_vec2
declare function nk_layout_space_rect_to_screen cdecl alias "nk_layout_space_rect_to_screen" (byval as any ptr, byval as nk_rect) as nk_rect
declare function nk_layout_space_rect_to_local cdecl alias "nk_layout_space_rect_to_local" (byval as any ptr, byval as nk_rect) as nk_rect
declare sub nk_spacer cdecl alias "nk_spacer" (byval as any ptr)
declare function nk_group_begin cdecl alias "nk_group_begin" (byval as any ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_group_begin_titled cdecl alias "nk_group_begin_titled" (byval as any ptr, byval as const zstring ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare sub nk_group_end cdecl alias "nk_group_end" (byval as any ptr)
declare function nk_group_scrolled_offset_begin cdecl alias "nk_group_scrolled_offset_begin" (byval as any ptr, byval as any ptr, byval as any ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_group_scrolled_begin cdecl alias "nk_group_scrolled_begin" (byval as any ptr, byval as any ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare sub nk_group_scrolled_end cdecl alias "nk_group_scrolled_end" (byval as any ptr)
declare sub nk_group_get_scroll cdecl alias "nk_group_get_scroll" (byval as any ptr, byval as const zstring ptr, byval as any ptr, byval as any ptr)
declare sub nk_group_set_scroll cdecl alias "nk_group_set_scroll" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as ULong)
declare function nk_tree_push_hashed cdecl alias "nk_tree_push_hashed" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as Long) as Boolean
declare function nk_tree_image_push_hashed cdecl alias "nk_tree_image_push_hashed" (byval as any ptr, byval as Long, byval as nk_image, byval as const zstring ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as Long) as Boolean
declare sub nk_tree_pop cdecl alias "nk_tree_pop" (byval as any ptr)
declare function nk_tree_state_push cdecl alias "nk_tree_state_push" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as any ptr) as Boolean
declare function nk_tree_state_image_push cdecl alias "nk_tree_state_image_push" (byval as any ptr, byval as Long, byval as nk_image, byval as const zstring ptr, byval as any ptr) as Boolean
declare sub nk_tree_state_pop cdecl alias "nk_tree_state_pop" (byval as any ptr)
declare function nk_tree_element_push_hashed cdecl alias "nk_tree_element_push_hashed" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long) as Boolean
declare function nk_tree_element_image_push_hashed cdecl alias "nk_tree_element_image_push_hashed" (byval as any ptr, byval as Long, byval as nk_image, byval as const zstring ptr, byval as Long, byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long) as Boolean
declare sub nk_tree_element_pop cdecl alias "nk_tree_element_pop" (byval as any ptr)
declare function nk_list_view_begin cdecl alias "nk_list_view_begin" (byval as any ptr, byval as any ptr, byval as const zstring ptr, byval as ULong, byval as Long, byval as Long) as Boolean
declare sub nk_list_view_end cdecl alias "nk_list_view_end" (byval as any ptr)
declare function nk_widget cdecl alias "nk_widget" (byval as any ptr, byval as any ptr) as Long
declare function nk_widget_bounds cdecl alias "nk_widget_bounds" (byval as any ptr) as nk_rect
declare function nk_widget_position cdecl alias "nk_widget_position" (byval as any ptr) as nk_vec2
declare function nk_widget_size cdecl alias "nk_widget_size" (byval as any ptr) as nk_vec2
declare function nk_widget_width cdecl alias "nk_widget_width" (byval as any ptr) as Single
declare function nk_widget_height cdecl alias "nk_widget_height" (byval as any ptr) as Single
declare function nk_widget_is_hovered cdecl alias "nk_widget_is_hovered" (byval as any ptr) as Boolean
declare function nk_widget_is_mouse_clicked cdecl alias "nk_widget_is_mouse_clicked" (byval as any ptr, byval as Long) as Boolean
declare function nk_widget_has_mouse_click_down cdecl alias "nk_widget_has_mouse_click_down" (byval as any ptr, byval as Long, byval as Boolean) as Boolean
declare sub nk_spacing cdecl alias "nk_spacing" (byval as any ptr, byval as Long)
declare sub nk_widget_disable_begin cdecl alias "nk_widget_disable_begin" (byval as any ptr)
declare sub nk_widget_disable_end cdecl alias "nk_widget_disable_end" (byval as any ptr)
declare sub nk_text cdecl alias "nk_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong)
declare sub nk_text_colored cdecl alias "nk_text_colored" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as nk_color)
declare sub nk_text_wrap cdecl alias "nk_text_wrap" (byval as any ptr, byval as const zstring ptr, byval as Long)
declare sub nk_text_wrap_colored cdecl alias "nk_text_wrap_colored" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as nk_color)
declare sub nk_label cdecl alias "nk_label" (byval as any ptr, byval as const zstring ptr, byval as ULong)
declare sub nk_label_colored cdecl alias "nk_label_colored" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as nk_color)
declare sub nk_label_wrap cdecl alias "nk_label_wrap" (byval as any ptr, byval as const zstring ptr)
declare sub nk_label_colored_wrap cdecl alias "nk_label_colored_wrap" (byval as any ptr, byval as const zstring ptr, byval as nk_color)
declare sub nk_image cdecl alias "nk_image" (byval as any ptr, byval as nk_image)
declare sub nk_image_color cdecl alias "nk_image_color" (byval as any ptr, byval as nk_image, byval as nk_color)
declare sub nk_labelf cdecl alias "nk_labelf" (byval as any ptr, byval as ULong, byval as const zstring ptr, ...)
declare sub nk_labelf_colored cdecl alias "nk_labelf_colored" (byval as any ptr, byval as ULong, byval as nk_color, byval as const zstring ptr, ...)
declare sub nk_labelf_wrap cdecl alias "nk_labelf_wrap" (byval as any ptr, byval as const zstring ptr, ...)
declare sub nk_labelf_colored_wrap cdecl alias "nk_labelf_colored_wrap" (byval as any ptr, byval as nk_color, byval as const zstring ptr, ...)
declare sub nk_labelfv cdecl alias "nk_labelfv" (byval as any ptr, byval as ULong, byval as const zstring ptr)
declare sub nk_labelfv_colored cdecl alias "nk_labelfv_colored" (byval as any ptr, byval as ULong, byval as nk_color, byval as const zstring ptr)
declare sub nk_labelfv_wrap cdecl alias "nk_labelfv_wrap" (byval as any ptr, byval as const zstring ptr)
declare sub nk_labelfv_colored_wrap cdecl alias "nk_labelfv_colored_wrap" (byval as any ptr, byval as nk_color, byval as const zstring ptr)
declare sub nk_value_bool cdecl alias "nk_value_bool" (byval as any ptr, byval as const zstring ptr, byval as Long)
declare sub nk_value_int cdecl alias "nk_value_int" (byval as any ptr, byval as const zstring ptr, byval as Long)
declare sub nk_value_uint cdecl alias "nk_value_uint" (byval as any ptr, byval as const zstring ptr, byval as ULong)
declare sub nk_value_float cdecl alias "nk_value_float" (byval as any ptr, byval as const zstring ptr, byval as Single)
declare sub nk_value_color_byte cdecl alias "nk_value_color_byte" (byval as any ptr, byval as const zstring ptr, byval as nk_color)
declare sub nk_value_color_float cdecl alias "nk_value_color_float" (byval as any ptr, byval as const zstring ptr, byval as nk_color)
declare sub nk_value_color_hex cdecl alias "nk_value_color_hex" (byval as any ptr, byval as const zstring ptr, byval as nk_color)
declare function nk_button_text cdecl alias "nk_button_text" (byval as any ptr, byval as const zstring ptr, byval as Long) as Boolean
declare function nk_button_label cdecl alias "nk_button_label" (byval as any ptr, byval as const zstring ptr) as Boolean
declare function nk_button_color cdecl alias "nk_button_color" (byval as any ptr, byval as nk_color) as Boolean
declare function nk_button_symbol cdecl alias "nk_button_symbol" (byval as any ptr, byval as Long) as Boolean
declare function nk_button_image cdecl alias "nk_button_image" (byval as any ptr, byval as nk_image) as Boolean
declare function nk_button_symbol_label cdecl alias "nk_button_symbol_label" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_button_symbol_text cdecl alias "nk_button_symbol_text" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_button_image_label cdecl alias "nk_button_image_label" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_button_image_text cdecl alias "nk_button_image_text" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_button_text_styled cdecl alias "nk_button_text_styled" (byval as any ptr, byval as any ptr, byval as const zstring ptr, byval as Long) as Boolean
declare function nk_button_label_styled cdecl alias "nk_button_label_styled" (byval as any ptr, byval as any ptr, byval as const zstring ptr) as Boolean
declare function nk_button_symbol_styled cdecl alias "nk_button_symbol_styled" (byval as any ptr, byval as any ptr, byval as Long) as Boolean
declare function nk_button_image_styled cdecl alias "nk_button_image_styled" (byval as any ptr, byval as any ptr, byval as nk_image) as Boolean
declare function nk_button_symbol_text_styled cdecl alias "nk_button_symbol_text_styled" (byval as any ptr, byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_button_symbol_label_styled cdecl alias "nk_button_symbol_label_styled" (byval as any ptr, byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_button_image_label_styled cdecl alias "nk_button_image_label_styled" (byval as any ptr, byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_button_image_text_styled cdecl alias "nk_button_image_text_styled" (byval as any ptr, byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare sub nk_button_set_behavior cdecl alias "nk_button_set_behavior" (byval as any ptr, byval as Long)
declare function nk_button_push_behavior cdecl alias "nk_button_push_behavior" (byval as any ptr, byval as Long) as Boolean
declare function nk_button_pop_behavior cdecl alias "nk_button_pop_behavior" (byval as any ptr) as Boolean
declare function nk_check_label cdecl alias "nk_check_label" (byval as any ptr, byval as const zstring ptr, byval as Boolean) as Boolean
declare function nk_check_text cdecl alias "nk_check_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Boolean) as Boolean
declare function nk_check_text_align cdecl alias "nk_check_text_align" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Boolean, byval as ULong, byval as ULong) as Boolean
declare function nk_check_flags_label cdecl alias "nk_check_flags_label" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as ULong) as ULong
declare function nk_check_flags_text cdecl alias "nk_check_flags_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as ULong) as ULong
declare function nk_checkbox_label cdecl alias "nk_checkbox_label" (byval as any ptr, byval as const zstring ptr, byval as any ptr) as Boolean
declare function nk_checkbox_label_align cdecl alias "nk_checkbox_label_align" (byval as any ptr, byval as const zstring ptr, byval as any ptr, byval as ULong, byval as ULong) as Boolean
declare function nk_checkbox_text cdecl alias "nk_checkbox_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr) as Boolean
declare function nk_checkbox_text_align cdecl alias "nk_checkbox_text_align" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr, byval as ULong, byval as ULong) as Boolean
declare function nk_checkbox_flags_label cdecl alias "nk_checkbox_flags_label" (byval as any ptr, byval as const zstring ptr, byval as any ptr, byval as ULong) as Boolean
declare function nk_checkbox_flags_text cdecl alias "nk_checkbox_flags_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr, byval as ULong) as Boolean
declare function nk_radio_label cdecl alias "nk_radio_label" (byval as any ptr, byval as const zstring ptr, byval as any ptr) as Boolean
declare function nk_radio_label_align cdecl alias "nk_radio_label_align" (byval as any ptr, byval as const zstring ptr, byval as any ptr, byval as ULong, byval as ULong) as Boolean
declare function nk_radio_text cdecl alias "nk_radio_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr) as Boolean
declare function nk_radio_text_align cdecl alias "nk_radio_text_align" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr, byval as ULong, byval as ULong) as Boolean
declare function nk_option_label cdecl alias "nk_option_label" (byval as any ptr, byval as const zstring ptr, byval as Boolean) as Boolean
declare function nk_option_label_align cdecl alias "nk_option_label_align" (byval as any ptr, byval as const zstring ptr, byval as Boolean, byval as ULong, byval as ULong) as Boolean
declare function nk_option_text cdecl alias "nk_option_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Boolean) as Boolean
declare function nk_option_text_align cdecl alias "nk_option_text_align" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Boolean, byval as ULong, byval as ULong) as Boolean
declare function nk_selectable_label cdecl alias "nk_selectable_label" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as any ptr) as Boolean
declare function nk_selectable_text cdecl alias "nk_selectable_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as any ptr) as Boolean
declare function nk_selectable_image_label cdecl alias "nk_selectable_image_label" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong, byval as any ptr) as Boolean
declare function nk_selectable_image_text cdecl alias "nk_selectable_image_text" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong, byval as any ptr) as Boolean
declare function nk_selectable_symbol_label cdecl alias "nk_selectable_symbol_label" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong, byval as any ptr) as Boolean
declare function nk_selectable_symbol_text cdecl alias "nk_selectable_symbol_text" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong, byval as any ptr) as Boolean
declare function nk_select_label cdecl alias "nk_select_label" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as Boolean) as Boolean
declare function nk_select_text cdecl alias "nk_select_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as Boolean) as Boolean
declare function nk_select_image_label cdecl alias "nk_select_image_label" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong, byval as Boolean) as Boolean
declare function nk_select_image_text cdecl alias "nk_select_image_text" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong, byval as Boolean) as Boolean
declare function nk_select_symbol_label cdecl alias "nk_select_symbol_label" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong, byval as Boolean) as Boolean
declare function nk_select_symbol_text cdecl alias "nk_select_symbol_text" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong, byval as Boolean) as Boolean
declare function nk_slide_float cdecl alias "nk_slide_float" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single) as Single
declare function nk_slide_int cdecl alias "nk_slide_int" (byval as any ptr, byval as Long, byval as Long, byval as Long, byval as Long) as Long
declare function nk_slider_float cdecl alias "nk_slider_float" (byval as any ptr, byval as Single, byval as any ptr, byval as Single, byval as Single) as Boolean
declare function nk_slider_int cdecl alias "nk_slider_int" (byval as any ptr, byval as Long, byval as any ptr, byval as Long, byval as Long) as Boolean
declare function nk_knob_float cdecl alias "nk_knob_float" (byval as any ptr, byval as Single, byval as any ptr, byval as Single, byval as Single, byval as Long, byval as Single) as Boolean
declare function nk_knob_int cdecl alias "nk_knob_int" (byval as any ptr, byval as Long, byval as any ptr, byval as Long, byval as Long, byval as Long, byval as Single) as Boolean
declare function nk_progress cdecl alias "nk_progress" (byval as any ptr, byval as any ptr, byval as UInteger, byval as Boolean) as Boolean
declare function nk_prog cdecl alias "nk_prog" (byval as any ptr, byval as UInteger, byval as UInteger, byval as Boolean) as UInteger
declare function nk_color_picker cdecl alias "nk_color_picker" (byval as any ptr, byval as nk_colorf, byval as Long) as nk_colorf
declare function nk_color_pick cdecl alias "nk_color_pick" (byval as any ptr, byval as any ptr, byval as Long) as Boolean
declare function nk_property_int cdecl alias "nk_property_int" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr, byval as Long, byval as Long, byval as Single) as Boolean
declare function nk_property_float cdecl alias "nk_property_float" (byval as any ptr, byval as const zstring ptr, byval as Single, byval as any ptr, byval as Single, byval as Single, byval as Single) as Boolean
declare function nk_property_double cdecl alias "nk_property_double" (byval as any ptr, byval as const zstring ptr, byval as Double, byval as any ptr, byval as Double, byval as Double, byval as Single) as Boolean
declare function nk_propertyi cdecl alias "nk_propertyi" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long, byval as Long, byval as Long, byval as Single) as Long
declare function nk_propertyf cdecl alias "nk_propertyf" (byval as any ptr, byval as const zstring ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single) as Single
declare function nk_propertyd cdecl alias "nk_propertyd" (byval as any ptr, byval as const zstring ptr, byval as Double, byval as Double, byval as Double, byval as Double, byval as Single) as Double
declare function nk_edit_string cdecl alias "nk_edit_string" (byval as any ptr, byval as ULong, byval as const zstring ptr, byval as any ptr, byval as Long, byval as any ptr) as ULong
declare function nk_edit_string_zero_terminated cdecl alias "nk_edit_string_zero_terminated" (byval as any ptr, byval as ULong, byval as const zstring ptr, byval as Long, byval as any ptr) as ULong
declare function nk_edit_buffer cdecl alias "nk_edit_buffer" (byval as any ptr, byval as ULong, byval as any ptr, byval as any ptr) as ULong
declare sub nk_edit_focus cdecl alias "nk_edit_focus" (byval as any ptr, byval as ULong)
declare sub nk_edit_unfocus cdecl alias "nk_edit_unfocus" (byval as any ptr)
declare function nk_chart_begin cdecl alias "nk_chart_begin" (byval as any ptr, byval as Long, byval as Long, byval as Single, byval as Single) as Boolean
declare function nk_chart_begin_colored cdecl alias "nk_chart_begin_colored" (byval as any ptr, byval as Long, byval as nk_color, byval as nk_color, byval as Long, byval as Single, byval as Single) as Boolean
declare sub nk_chart_add_slot cdecl alias "nk_chart_add_slot" (byval as any ptr, byval as Long, byval as Long, byval as Single, byval as Single)
declare sub nk_chart_add_slot_colored cdecl alias "nk_chart_add_slot_colored" (byval as any ptr, byval as Long, byval as nk_color, byval as nk_color, byval as Long, byval as Single, byval as Single)
declare function nk_chart_push cdecl alias "nk_chart_push" (byval as any ptr, byval as Single) as ULong
declare function nk_chart_push_slot cdecl alias "nk_chart_push_slot" (byval as any ptr, byval as Single, byval as Long) as ULong
declare sub nk_chart_end cdecl alias "nk_chart_end" (byval as any ptr)
declare sub nk_plot cdecl alias "nk_plot" (byval as any ptr, byval as Long, byval as any ptr, byval as Long, byval as Long)
declare sub nk_plot_function cdecl alias "nk_plot_function" (byval as any ptr, byval as Long, byval as any ptr, byval as any ptr, byval as Long, byval as Long)
declare function nk_popup_begin cdecl alias "nk_popup_begin" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong, byval as nk_rect) as Boolean
declare sub nk_popup_close cdecl alias "nk_popup_close" (byval as any ptr)
declare sub nk_popup_end cdecl alias "nk_popup_end" (byval as any ptr)
declare sub nk_popup_get_scroll cdecl alias "nk_popup_get_scroll" (byval as any ptr, byval as any ptr, byval as any ptr)
declare sub nk_popup_set_scroll cdecl alias "nk_popup_set_scroll" (byval as any ptr, byval as ULong, byval as ULong)
declare function nk_combo cdecl alias "nk_combo" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long, byval as Long, byval as nk_vec2) as Long
declare function nk_combo_separator cdecl alias "nk_combo_separator" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long, byval as Long, byval as Long, byval as nk_vec2) as Long
declare function nk_combo_string cdecl alias "nk_combo_string" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long, byval as Long, byval as nk_vec2) as Long
declare function nk_combo_callback cdecl alias "nk_combo_callback" (byval as any ptr, byval as any ptr, byval as any ptr, byval as Long, byval as Long, byval as Long, byval as nk_vec2) as Long
declare function nk_combobox cdecl alias "nk_combobox" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combobox_string cdecl alias "nk_combobox_string" (byval as any ptr, byval as const zstring ptr, byval as any ptr, byval as Long, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combobox_separator cdecl alias "nk_combobox_separator" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as any ptr, byval as Long, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combobox_callback cdecl alias "nk_combobox_callback" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as Long, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combo_begin_text cdecl alias "nk_combo_begin_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combo_begin_label cdecl alias "nk_combo_begin_label" (byval as any ptr, byval as const zstring ptr, byval as nk_vec2) as Boolean
declare function nk_combo_begin_color cdecl alias "nk_combo_begin_color" (byval as any ptr, byval as nk_color, byval as nk_vec2) as Boolean
declare function nk_combo_begin_symbol cdecl alias "nk_combo_begin_symbol" (byval as any ptr, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combo_begin_symbol_label cdecl alias "nk_combo_begin_symbol_label" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combo_begin_symbol_text cdecl alias "nk_combo_begin_symbol_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as Long, byval as nk_vec2) as Boolean
declare function nk_combo_begin_image cdecl alias "nk_combo_begin_image" (byval as any ptr, byval as nk_image, byval as nk_vec2) as Boolean
declare function nk_combo_begin_image_label cdecl alias "nk_combo_begin_image_label" (byval as any ptr, byval as const zstring ptr, byval as nk_image, byval as nk_vec2) as Boolean
declare function nk_combo_begin_image_text cdecl alias "nk_combo_begin_image_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as nk_image, byval as nk_vec2) as Boolean
declare function nk_combo_item_label cdecl alias "nk_combo_item_label" (byval as any ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_combo_item_text cdecl alias "nk_combo_item_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_combo_item_image_label cdecl alias "nk_combo_item_image_label" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_combo_item_image_text cdecl alias "nk_combo_item_image_text" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_combo_item_symbol_label cdecl alias "nk_combo_item_symbol_label" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_combo_item_symbol_text cdecl alias "nk_combo_item_symbol_text" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare sub nk_combo_close cdecl alias "nk_combo_close" (byval as any ptr)
declare sub nk_combo_end cdecl alias "nk_combo_end" (byval as any ptr)
declare function nk_contextual_begin cdecl alias "nk_contextual_begin" (byval as any ptr, byval as ULong, byval as nk_vec2, byval as nk_rect) as Boolean
declare function nk_contextual_item_text cdecl alias "nk_contextual_item_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_contextual_item_label cdecl alias "nk_contextual_item_label" (byval as any ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_contextual_item_image_label cdecl alias "nk_contextual_item_image_label" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_contextual_item_image_text cdecl alias "nk_contextual_item_image_text" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_contextual_item_symbol_label cdecl alias "nk_contextual_item_symbol_label" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_contextual_item_symbol_text cdecl alias "nk_contextual_item_symbol_text" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare sub nk_contextual_close cdecl alias "nk_contextual_close" (byval as any ptr)
declare sub nk_contextual_end cdecl alias "nk_contextual_end" (byval as any ptr)
declare sub nk_tooltip cdecl alias "nk_tooltip" (byval as any ptr, byval as const zstring ptr)
declare sub nk_tooltip_offset cdecl alias "nk_tooltip_offset" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as nk_vec2)
declare sub nk_do_tooltip cdecl alias "nk_do_tooltip" (byval as any ptr, byval as const zstring ptr, byval as nk_rect)
declare sub nk_do_tooltip_delay cdecl alias "nk_do_tooltip_delay" (byval as any ptr, byval as const zstring ptr, byval as nk_rect, byval as any ptr)
declare sub nk_do_tooltip_delay_clicked cdecl alias "nk_do_tooltip_delay_clicked" (byval as any ptr, byval as const zstring ptr, byval as nk_rect, byval as any ptr, byval as any ptr)
declare sub nk_tooltipf cdecl alias "nk_tooltipf" (byval as any ptr, byval as const zstring ptr, ...)
declare sub nk_tooltipfv cdecl alias "nk_tooltipfv" (byval as any ptr, byval as const zstring ptr)
declare sub nk_tooltipf_offset cdecl alias "nk_tooltipf_offset" (byval as any ptr, byval as Long, byval as nk_vec2, byval as const zstring ptr, ...)
declare sub nk_tooltipfv_offset cdecl alias "nk_tooltipfv_offset" (byval as any ptr, byval as Long, byval as nk_vec2, byval as const zstring ptr)
declare function nk_tooltip_begin cdecl alias "nk_tooltip_begin" (byval as any ptr, byval as Single) as Boolean
declare function nk_tooltip_begin_offset cdecl alias "nk_tooltip_begin_offset" (byval as any ptr, byval as Single, byval as Long, byval as nk_vec2) as Boolean
declare sub nk_tooltip_end cdecl alias "nk_tooltip_end" (byval as any ptr)
declare sub nk_menubar_begin cdecl alias "nk_menubar_begin" (byval as any ptr)
declare sub nk_menubar_end cdecl alias "nk_menubar_end" (byval as any ptr)
declare function nk_menu_begin_text cdecl alias "nk_menu_begin_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as nk_vec2) as Boolean
declare function nk_menu_begin_label cdecl alias "nk_menu_begin_label" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as nk_vec2) as Boolean
declare function nk_menu_begin_image cdecl alias "nk_menu_begin_image" (byval as any ptr, byval as const zstring ptr, byval as nk_image, byval as nk_vec2) as Boolean
declare function nk_menu_begin_image_text cdecl alias "nk_menu_begin_image_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as nk_image, byval as nk_vec2) as Boolean
declare function nk_menu_begin_image_label cdecl alias "nk_menu_begin_image_label" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as nk_image, byval as nk_vec2) as Boolean
declare function nk_menu_begin_symbol cdecl alias "nk_menu_begin_symbol" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as nk_vec2) as Boolean
declare function nk_menu_begin_symbol_text cdecl alias "nk_menu_begin_symbol_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong, byval as Long, byval as nk_vec2) as Boolean
declare function nk_menu_begin_symbol_label cdecl alias "nk_menu_begin_symbol_label" (byval as any ptr, byval as const zstring ptr, byval as ULong, byval as Long, byval as nk_vec2) as Boolean
declare function nk_menu_item_text cdecl alias "nk_menu_item_text" (byval as any ptr, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_menu_item_label cdecl alias "nk_menu_item_label" (byval as any ptr, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_menu_item_image_label cdecl alias "nk_menu_item_image_label" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as ULong) as Boolean
declare function nk_menu_item_image_text cdecl alias "nk_menu_item_image_text" (byval as any ptr, byval as nk_image, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_menu_item_symbol_text cdecl alias "nk_menu_item_symbol_text" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long, byval as ULong) as Boolean
declare function nk_menu_item_symbol_label cdecl alias "nk_menu_item_symbol_label" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as ULong) as Boolean
declare sub nk_menu_close cdecl alias "nk_menu_close" (byval as any ptr)
declare sub nk_menu_end cdecl alias "nk_menu_end" (byval as any ptr)
declare sub nk_style_default cdecl alias "nk_style_default" (byval as any ptr)
declare sub nk_style_from_table cdecl alias "nk_style_from_table" (byval as any ptr, byval as any ptr)
declare sub nk_style_load_cursor cdecl alias "nk_style_load_cursor" (byval as any ptr, byval as Long, byval as any ptr)
declare sub nk_style_load_all_cursors cdecl alias "nk_style_load_all_cursors" (byval as any ptr, byval as any ptr)
declare function nk_style_get_color_by_name cdecl alias "nk_style_get_color_by_name" (byval as Long) as const zstring ptr
declare sub nk_style_set_font cdecl alias "nk_style_set_font" (byval as any ptr, byval as any ptr)
declare function nk_style_set_cursor cdecl alias "nk_style_set_cursor" (byval as any ptr, byval as Long) as Boolean
declare sub nk_style_show_cursor cdecl alias "nk_style_show_cursor" (byval as any ptr)
declare sub nk_style_hide_cursor cdecl alias "nk_style_hide_cursor" (byval as any ptr)
declare function nk_style_push_font cdecl alias "nk_style_push_font" (byval as any ptr, byval as any ptr) as Boolean
declare function nk_style_push_float cdecl alias "nk_style_push_float" (byval as any ptr, byval as any ptr, byval as Single) as Boolean
declare function nk_style_push_vec2 cdecl alias "nk_style_push_vec2" (byval as any ptr, byval as any ptr, byval as nk_vec2) as Boolean
declare function nk_style_push_style_item cdecl alias "nk_style_push_style_item" (byval as any ptr, byval as any ptr, byval as nk_style_item) as Boolean
declare function nk_style_push_flags cdecl alias "nk_style_push_flags" (byval as any ptr, byval as any ptr, byval as ULong) as Boolean
declare function nk_style_push_color cdecl alias "nk_style_push_color" (byval as any ptr, byval as any ptr, byval as nk_color) as Boolean
declare function nk_style_pop_font cdecl alias "nk_style_pop_font" (byval as any ptr) as Boolean
declare function nk_style_pop_float cdecl alias "nk_style_pop_float" (byval as any ptr) as Boolean
declare function nk_style_pop_vec2 cdecl alias "nk_style_pop_vec2" (byval as any ptr) as Boolean
declare function nk_style_pop_style_item cdecl alias "nk_style_pop_style_item" (byval as any ptr) as Boolean
declare function nk_style_pop_flags cdecl alias "nk_style_pop_flags" (byval as any ptr) as Boolean
declare function nk_style_pop_color cdecl alias "nk_style_pop_color" (byval as any ptr) as Boolean
declare function nk_rgb cdecl alias "nk_rgb" (byval as Long, byval as Long, byval as Long) as nk_color
declare function nk_rgb_iv cdecl alias "nk_rgb_iv" (byval as any ptr) as nk_color
declare function nk_rgb_bv cdecl alias "nk_rgb_bv" (byval as any ptr) as nk_color
declare function nk_rgb_f cdecl alias "nk_rgb_f" (byval as Single, byval as Single, byval as Single) as nk_color
declare function nk_rgb_fv cdecl alias "nk_rgb_fv" (byval as any ptr) as nk_color
declare function nk_rgb_cf cdecl alias "nk_rgb_cf" (byval as nk_colorf) as nk_color
declare function nk_rgb_hex cdecl alias "nk_rgb_hex" (byval as const zstring ptr) as nk_color
declare function nk_rgb_factor cdecl alias "nk_rgb_factor" (byval as nk_color, byval as Single) as nk_color
declare function nk_rgba cdecl alias "nk_rgba" (byval as Long, byval as Long, byval as Long, byval as Long) as nk_color
declare function nk_rgba_u32 cdecl alias "nk_rgba_u32" (byval as ULong) as nk_color
declare function nk_rgba_iv cdecl alias "nk_rgba_iv" (byval as any ptr) as nk_color
declare function nk_rgba_bv cdecl alias "nk_rgba_bv" (byval as any ptr) as nk_color
declare function nk_rgba_f cdecl alias "nk_rgba_f" (byval as Single, byval as Single, byval as Single, byval as Single) as nk_color
declare function nk_rgba_fv cdecl alias "nk_rgba_fv" (byval as any ptr) as nk_color
declare function nk_rgba_cf cdecl alias "nk_rgba_cf" (byval as nk_colorf) as nk_color
declare function nk_rgba_hex cdecl alias "nk_rgba_hex" (byval as const zstring ptr) as nk_color
declare function nk_hsva_colorf cdecl alias "nk_hsva_colorf" (byval as Single, byval as Single, byval as Single, byval as Single) as nk_colorf
declare function nk_hsva_colorfv cdecl alias "nk_hsva_colorfv" (byval as any ptr) as nk_colorf
declare sub nk_colorf_hsva_f cdecl alias "nk_colorf_hsva_f" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_colorf)
declare sub nk_colorf_hsva_fv cdecl alias "nk_colorf_hsva_fv" (byval as any ptr, byval as nk_colorf)
declare function nk_hsv cdecl alias "nk_hsv" (byval as Long, byval as Long, byval as Long) as nk_color
declare function nk_hsv_iv cdecl alias "nk_hsv_iv" (byval as any ptr) as nk_color
declare function nk_hsv_bv cdecl alias "nk_hsv_bv" (byval as any ptr) as nk_color
declare function nk_hsv_f cdecl alias "nk_hsv_f" (byval as Single, byval as Single, byval as Single) as nk_color
declare function nk_hsv_fv cdecl alias "nk_hsv_fv" (byval as any ptr) as nk_color
declare function nk_hsva cdecl alias "nk_hsva" (byval as Long, byval as Long, byval as Long, byval as Long) as nk_color
declare function nk_hsva_iv cdecl alias "nk_hsva_iv" (byval as any ptr) as nk_color
declare function nk_hsva_bv cdecl alias "nk_hsva_bv" (byval as any ptr) as nk_color
declare function nk_hsva_f cdecl alias "nk_hsva_f" (byval as Single, byval as Single, byval as Single, byval as Single) as nk_color
declare function nk_hsva_fv cdecl alias "nk_hsva_fv" (byval as any ptr) as nk_color
declare sub nk_color_f cdecl alias "nk_color_f" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_fv cdecl alias "nk_color_fv" (byval as any ptr, byval as nk_color)
declare function nk_color_cf cdecl alias "nk_color_cf" (byval as nk_color) as nk_colorf
declare sub nk_color_d cdecl alias "nk_color_d" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_dv cdecl alias "nk_color_dv" (byval as any ptr, byval as nk_color)
declare function nk_color_u32 cdecl alias "nk_color_u32" (byval as nk_color) as ULong
declare sub nk_color_hex_rgba cdecl alias "nk_color_hex_rgba" (byval as const zstring ptr, byval as nk_color)
declare sub nk_color_hex_rgb cdecl alias "nk_color_hex_rgb" (byval as const zstring ptr, byval as nk_color)
declare sub nk_color_hsv_i cdecl alias "nk_color_hsv_i" (byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_hsv_b cdecl alias "nk_color_hsv_b" (byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_hsv_iv cdecl alias "nk_color_hsv_iv" (byval as any ptr, byval as nk_color)
declare sub nk_color_hsv_bv cdecl alias "nk_color_hsv_bv" (byval as any ptr, byval as nk_color)
declare sub nk_color_hsv_f cdecl alias "nk_color_hsv_f" (byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_hsv_fv cdecl alias "nk_color_hsv_fv" (byval as any ptr, byval as nk_color)
declare sub nk_color_hsva_i cdecl alias "nk_color_hsva_i" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_hsva_b cdecl alias "nk_color_hsva_b" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_hsva_iv cdecl alias "nk_color_hsva_iv" (byval as any ptr, byval as nk_color)
declare sub nk_color_hsva_bv cdecl alias "nk_color_hsva_bv" (byval as any ptr, byval as nk_color)
declare sub nk_color_hsva_f cdecl alias "nk_color_hsva_f" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as nk_color)
declare sub nk_color_hsva_fv cdecl alias "nk_color_hsva_fv" (byval as any ptr, byval as nk_color)
declare function nk_handle_ptr cdecl alias "nk_handle_ptr" (byval as any ptr) as nk_handle
declare function nk_handle_id cdecl alias "nk_handle_id" (byval as Long) as nk_handle
declare function nk_image_handle cdecl alias "nk_image_handle" (byval as nk_handle) as nk_image
declare function nk_image_ptr cdecl alias "nk_image_ptr" (byval as any ptr) as nk_image
declare function nk_image_id cdecl alias "nk_image_id" (byval as Long) as nk_image
declare function nk_image_is_subimage cdecl alias "nk_image_is_subimage" (byval as any ptr) as Boolean
declare function nk_subimage_ptr cdecl alias "nk_subimage_ptr" (byval as any ptr, byval as UShort, byval as UShort, byval as nk_rect) as nk_image
declare function nk_subimage_id cdecl alias "nk_subimage_id" (byval as Long, byval as UShort, byval as UShort, byval as nk_rect) as nk_image
declare function nk_subimage_handle cdecl alias "nk_subimage_handle" (byval as nk_handle, byval as UShort, byval as UShort, byval as nk_rect) as nk_image
declare function nk_nine_slice_handle cdecl alias "nk_nine_slice_handle" (byval as nk_handle, byval as UShort, byval as UShort, byval as UShort, byval as UShort) as nk_nine_slice
declare function nk_nine_slice_ptr cdecl alias "nk_nine_slice_ptr" (byval as any ptr, byval as UShort, byval as UShort, byval as UShort, byval as UShort) as nk_nine_slice
declare function nk_nine_slice_id cdecl alias "nk_nine_slice_id" (byval as Long, byval as UShort, byval as UShort, byval as UShort, byval as UShort) as nk_nine_slice
declare function nk_nine_slice_is_sub9slice cdecl alias "nk_nine_slice_is_sub9slice" (byval as any ptr) as Long
declare function nk_sub9slice_ptr cdecl alias "nk_sub9slice_ptr" (byval as any ptr, byval as UShort, byval as UShort, byval as nk_rect, byval as UShort, byval as UShort, byval as UShort, byval as UShort) as nk_nine_slice
declare function nk_sub9slice_id cdecl alias "nk_sub9slice_id" (byval as Long, byval as UShort, byval as UShort, byval as nk_rect, byval as UShort, byval as UShort, byval as UShort, byval as UShort) as nk_nine_slice
declare function nk_sub9slice_handle cdecl alias "nk_sub9slice_handle" (byval as nk_handle, byval as UShort, byval as UShort, byval as nk_rect, byval as UShort, byval as UShort, byval as UShort, byval as UShort) as nk_nine_slice
declare function nk_murmur_hash cdecl alias "nk_murmur_hash" (byval as any ptr, byval as Long, byval as ULong) as ULong
declare sub nk_triangle_from_direction cdecl alias "nk_triangle_from_direction" (byval as any ptr, byval as nk_rect, byval as Single, byval as Single, byval as Long)
declare function nk_vec2 cdecl alias "nk_vec2" (byval as Single, byval as Single) as nk_vec2
declare function nk_vec2i cdecl alias "nk_vec2i" (byval as Long, byval as Long) as nk_vec2
declare function nk_vec2v cdecl alias "nk_vec2v" (byval as any ptr) as nk_vec2
declare function nk_vec2iv cdecl alias "nk_vec2iv" (byval as any ptr) as nk_vec2
declare function nk_get_null_rect cdecl alias "nk_get_null_rect" () as nk_rect
declare function nk_rect cdecl alias "nk_rect" (byval as Single, byval as Single, byval as Single, byval as Single) as nk_rect
declare function nk_recti cdecl alias "nk_recti" (byval as Long, byval as Long, byval as Long, byval as Long) as nk_rect
declare function nk_recta cdecl alias "nk_recta" (byval as nk_vec2, byval as nk_vec2) as nk_rect
declare function nk_rectv cdecl alias "nk_rectv" (byval as any ptr) as nk_rect
declare function nk_rectiv cdecl alias "nk_rectiv" (byval as any ptr) as nk_rect
declare function nk_rect_pos cdecl alias "nk_rect_pos" (byval as nk_rect) as nk_vec2
declare function nk_rect_size cdecl alias "nk_rect_size" (byval as nk_rect) as nk_vec2
declare function nk_strlen cdecl alias "nk_strlen" (byval as const zstring ptr) as Long
declare function nk_stricmp cdecl alias "nk_stricmp" (byval as const zstring ptr, byval as const zstring ptr) as Long
declare function nk_stricmpn cdecl alias "nk_stricmpn" (byval as const zstring ptr, byval as const zstring ptr, byval as Long) as Long
declare function nk_strtoi cdecl alias "nk_strtoi" (byval as const zstring ptr, byval as const zstring ptr) as Long
declare function nk_strtof cdecl alias "nk_strtof" (byval as const zstring ptr, byval as const zstring ptr) as Single
declare function nk_strtod cdecl alias "nk_strtod" (byval as const zstring ptr, byval as const zstring ptr) as Double
declare function nk_strfilter cdecl alias "nk_strfilter" (byval as const zstring ptr, byval as const zstring ptr) as Long
declare function nk_strmatch_fuzzy_string cdecl alias "nk_strmatch_fuzzy_string" (byval as const zstring ptr, byval as const zstring ptr, byval as any ptr) as Long
declare function nk_strmatch_fuzzy_text cdecl alias "nk_strmatch_fuzzy_text" (byval as const zstring ptr, byval as Long, byval as const zstring ptr, byval as any ptr) as Long
declare function nk_utf_decode cdecl alias "nk_utf_decode" (byval as const zstring ptr, byval as any ptr, byval as Long) as Long
declare function nk_utf_encode cdecl alias "nk_utf_encode" (byval as ULong, byval as const zstring ptr, byval as Long) as Long
declare function nk_utf_len cdecl alias "nk_utf_len" (byval as const zstring ptr, byval as Long) as Long
declare function nk_utf_at cdecl alias "nk_utf_at" (byval as const zstring ptr, byval as Long, byval as Long, byval as any ptr, byval as any ptr) as const zstring ptr
declare function nk_font_default_glyph_ranges cdecl alias "nk_font_default_glyph_ranges" () as any ptr
declare function nk_font_chinese_glyph_ranges cdecl alias "nk_font_chinese_glyph_ranges" () as any ptr
declare function nk_font_cyrillic_glyph_ranges cdecl alias "nk_font_cyrillic_glyph_ranges" () as any ptr
declare function nk_font_korean_glyph_ranges cdecl alias "nk_font_korean_glyph_ranges" () as any ptr
declare sub nk_font_atlas_init_default cdecl alias "nk_font_atlas_init_default" (byval as any ptr)
declare sub nk_font_atlas_init cdecl alias "nk_font_atlas_init" (byval as any ptr, byval as any ptr)
declare sub nk_font_atlas_init_custom cdecl alias "nk_font_atlas_init_custom" (byval as any ptr, byval as any ptr, byval as any ptr)
declare sub nk_font_atlas_begin cdecl alias "nk_font_atlas_begin" (byval as any ptr)
' declare function nk_font_config cdecl alias "nk_font_config" (byval as Single) as nk_font_config
declare function nk_font_atlas_add cdecl alias "nk_font_atlas_add" (byval as any ptr, byval as any ptr) as any ptr
declare function nk_font_atlas_add_default cdecl alias "nk_font_atlas_add_default" (byval as any ptr, byval as Single, byval as any ptr) as any ptr
declare function nk_font_atlas_add_from_memory cdecl alias "nk_font_atlas_add_from_memory" (byval as any ptr, byval as any ptr, byval as UInteger, byval as Single, byval as any ptr) as any ptr
declare function nk_font_atlas_add_from_file cdecl alias "nk_font_atlas_add_from_file" (byval as any ptr, byval as const zstring ptr, byval as Single, byval as any ptr) as any ptr
declare function nk_font_atlas_add_compressed cdecl alias "nk_font_atlas_add_compressed" (byval as any ptr, byval as any ptr, byval as UInteger, byval as Single, byval as any ptr) as any ptr
declare function nk_font_atlas_add_compressed_base85 cdecl alias "nk_font_atlas_add_compressed_base85" (byval as any ptr, byval as const zstring ptr, byval as Single, byval as any ptr) as any ptr
declare function nk_font_atlas_bake cdecl alias "nk_font_atlas_bake" (byval as any ptr, byval as any ptr, byval as any ptr, byval as Long) as any ptr
declare sub nk_font_atlas_end cdecl alias "nk_font_atlas_end" (byval as any ptr, byval as nk_handle, byval as any ptr)
declare function nk_font_find_glyph cdecl alias "nk_font_find_glyph" (byval as any ptr, byval as ULong) as any ptr
declare sub nk_font_atlas_cleanup cdecl alias "nk_font_atlas_cleanup" (byval as any ptr)
declare sub nk_font_atlas_clear cdecl alias "nk_font_atlas_clear" (byval as any ptr)
declare sub nk_buffer_init_default cdecl alias "nk_buffer_init_default" (byval as any ptr)
declare sub nk_buffer_init cdecl alias "nk_buffer_init" (byval as any ptr, byval as any ptr, byval as UInteger)
declare sub nk_buffer_init_fixed cdecl alias "nk_buffer_init_fixed" (byval as any ptr, byval as any ptr, byval as UInteger)
declare sub nk_buffer_info cdecl alias "nk_buffer_info" (byval as any ptr, byval as any ptr)
declare sub nk_buffer_push cdecl alias "nk_buffer_push" (byval as any ptr, byval as Long, byval as any ptr, byval as UInteger, byval as UInteger)
declare sub nk_buffer_mark cdecl alias "nk_buffer_mark" (byval as any ptr, byval as Long)
declare sub nk_buffer_reset cdecl alias "nk_buffer_reset" (byval as any ptr, byval as Long)
declare sub nk_buffer_clear cdecl alias "nk_buffer_clear" (byval as any ptr)
declare sub nk_buffer_free cdecl alias "nk_buffer_free" (byval as any ptr)
declare function nk_buffer_memory cdecl alias "nk_buffer_memory" (byval as any ptr) as any ptr
declare function nk_buffer_memory_const cdecl alias "nk_buffer_memory_const" (byval as any ptr) as any ptr
declare function nk_buffer_total cdecl alias "nk_buffer_total" (byval as any ptr) as UInteger
declare sub nk_str_init_default cdecl alias "nk_str_init_default" (byval as any ptr)
declare sub nk_str_init cdecl alias "nk_str_init" (byval as any ptr, byval as any ptr, byval as UInteger)
declare sub nk_str_init_fixed cdecl alias "nk_str_init_fixed" (byval as any ptr, byval as any ptr, byval as UInteger)
declare sub nk_str_clear cdecl alias "nk_str_clear" (byval as any ptr)
declare sub nk_str_free cdecl alias "nk_str_free" (byval as any ptr)
declare function nk_str_append_text_char cdecl alias "nk_str_append_text_char" (byval as any ptr, byval as const zstring ptr, byval as Long) as Long
declare function nk_str_append_str_char cdecl alias "nk_str_append_str_char" (byval as any ptr, byval as const zstring ptr) as Long
declare function nk_str_append_text_utf8 cdecl alias "nk_str_append_text_utf8" (byval as any ptr, byval as const zstring ptr, byval as Long) as Long
declare function nk_str_append_str_utf8 cdecl alias "nk_str_append_str_utf8" (byval as any ptr, byval as const zstring ptr) as Long
declare function nk_str_append_text_runes cdecl alias "nk_str_append_text_runes" (byval as any ptr, byval as any ptr, byval as Long) as Long
declare function nk_str_append_str_runes cdecl alias "nk_str_append_str_runes" (byval as any ptr, byval as any ptr) as Long
declare function nk_str_insert_at_char cdecl alias "nk_str_insert_at_char" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long) as Long
declare function nk_str_insert_at_rune cdecl alias "nk_str_insert_at_rune" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long) as Long
declare function nk_str_insert_text_char cdecl alias "nk_str_insert_text_char" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long) as Long
declare function nk_str_insert_str_char cdecl alias "nk_str_insert_str_char" (byval as any ptr, byval as Long, byval as const zstring ptr) as Long
declare function nk_str_insert_text_utf8 cdecl alias "nk_str_insert_text_utf8" (byval as any ptr, byval as Long, byval as const zstring ptr, byval as Long) as Long
declare function nk_str_insert_str_utf8 cdecl alias "nk_str_insert_str_utf8" (byval as any ptr, byval as Long, byval as const zstring ptr) as Long
declare function nk_str_insert_text_runes cdecl alias "nk_str_insert_text_runes" (byval as any ptr, byval as Long, byval as any ptr, byval as Long) as Long
declare function nk_str_insert_str_runes cdecl alias "nk_str_insert_str_runes" (byval as any ptr, byval as Long, byval as any ptr) as Long
declare sub nk_str_remove_chars cdecl alias "nk_str_remove_chars" (byval as any ptr, byval as Long)
declare sub nk_str_remove_runes cdecl alias "nk_str_remove_runes" (byval as any ptr, byval as Long)
declare sub nk_str_delete_chars cdecl alias "nk_str_delete_chars" (byval as any ptr, byval as Long, byval as Long)
declare sub nk_str_delete_runes cdecl alias "nk_str_delete_runes" (byval as any ptr, byval as Long, byval as Long)
declare function nk_str_at_char cdecl alias "nk_str_at_char" (byval as any ptr, byval as Long) as const zstring ptr
declare function nk_str_at_rune cdecl alias "nk_str_at_rune" (byval as any ptr, byval as Long, byval as any ptr, byval as any ptr) as const zstring ptr
declare function nk_str_rune_at cdecl alias "nk_str_rune_at" (byval as any ptr, byval as Long) as ULong
declare function nk_str_at_char_const cdecl alias "nk_str_at_char_const" (byval as any ptr, byval as Long) as const zstring ptr
declare function nk_str_at_const cdecl alias "nk_str_at_const" (byval as any ptr, byval as Long, byval as any ptr, byval as any ptr) as const zstring ptr
declare function nk_str_get cdecl alias "nk_str_get" (byval as any ptr) as const zstring ptr
declare function nk_str_get_const cdecl alias "nk_str_get_const" (byval as any ptr) as const zstring ptr
declare function nk_str_len cdecl alias "nk_str_len" (byval as any ptr) as Long
declare function nk_str_len_char cdecl alias "nk_str_len_char" (byval as any ptr) as Long
declare function nk_filter_default cdecl alias "nk_filter_default" (byval as any ptr, byval as ULong) as Boolean
declare function nk_filter_ascii cdecl alias "nk_filter_ascii" (byval as any ptr, byval as ULong) as Boolean
declare function nk_filter_float cdecl alias "nk_filter_float" (byval as any ptr, byval as ULong) as Boolean
declare function nk_filter_decimal cdecl alias "nk_filter_decimal" (byval as any ptr, byval as ULong) as Boolean
declare function nk_filter_hex cdecl alias "nk_filter_hex" (byval as any ptr, byval as ULong) as Boolean
declare function nk_filter_oct cdecl alias "nk_filter_oct" (byval as any ptr, byval as ULong) as Boolean
declare function nk_filter_binary cdecl alias "nk_filter_binary" (byval as any ptr, byval as ULong) as Boolean
declare sub nk_textedit_init_default cdecl alias "nk_textedit_init_default" (byval as any ptr)
declare sub nk_textedit_init cdecl alias "nk_textedit_init" (byval as any ptr, byval as any ptr, byval as UInteger)
declare sub nk_textedit_init_fixed cdecl alias "nk_textedit_init_fixed" (byval as any ptr, byval as any ptr, byval as UInteger)
declare sub nk_textedit_free cdecl alias "nk_textedit_free" (byval as any ptr)
declare sub nk_textedit_text cdecl alias "nk_textedit_text" (byval as any ptr, byval as const zstring ptr, byval as Long)
declare sub nk_textedit_delete cdecl alias "nk_textedit_delete" (byval as any ptr, byval as Long, byval as Long)
declare sub nk_textedit_delete_selection cdecl alias "nk_textedit_delete_selection" (byval as any ptr)
declare sub nk_textedit_select_all cdecl alias "nk_textedit_select_all" (byval as any ptr)
declare function nk_textedit_cut cdecl alias "nk_textedit_cut" (byval as any ptr) as Boolean
declare function nk_textedit_paste cdecl alias "nk_textedit_paste" (byval as any ptr, byval as const zstring ptr, byval as Long) as Boolean
declare sub nk_textedit_undo cdecl alias "nk_textedit_undo" (byval as any ptr)
declare sub nk_textedit_redo cdecl alias "nk_textedit_redo" (byval as any ptr)
declare sub nk_stroke_line cdecl alias "nk_stroke_line" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as nk_color)
declare sub nk_stroke_curve cdecl alias "nk_stroke_curve" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as nk_color)
declare sub nk_stroke_rect cdecl alias "nk_stroke_rect" (byval as any ptr, byval as nk_rect, byval as Single, byval as Single, byval as nk_color)
declare sub nk_stroke_circle cdecl alias "nk_stroke_circle" (byval as any ptr, byval as nk_rect, byval as Single, byval as nk_color)
declare sub nk_stroke_arc cdecl alias "nk_stroke_arc" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as nk_color)
declare sub nk_stroke_triangle cdecl alias "nk_stroke_triangle" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as nk_color)
declare sub nk_stroke_polyline cdecl alias "nk_stroke_polyline" (byval as any ptr, byval as any ptr, byval as Long, byval as Single, byval as nk_color)
declare sub nk_stroke_polygon cdecl alias "nk_stroke_polygon" (byval as any ptr, byval as any ptr, byval as Long, byval as Single, byval as nk_color)
declare sub nk_fill_rect cdecl alias "nk_fill_rect" (byval as any ptr, byval as nk_rect, byval as Single, byval as nk_color)
declare sub nk_fill_rect_multi_color cdecl alias "nk_fill_rect_multi_color" (byval as any ptr, byval as nk_rect, byval as nk_color, byval as nk_color, byval as nk_color, byval as nk_color)
declare sub nk_fill_circle cdecl alias "nk_fill_circle" (byval as any ptr, byval as nk_rect, byval as nk_color)
declare sub nk_fill_arc cdecl alias "nk_fill_arc" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as nk_color)
declare sub nk_fill_triangle cdecl alias "nk_fill_triangle" (byval as any ptr, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as Single, byval as nk_color)
declare sub nk_fill_polygon cdecl alias "nk_fill_polygon" (byval as any ptr, byval as any ptr, byval as Long, byval as nk_color)
declare sub nk_draw_image cdecl alias "nk_draw_image" (byval as any ptr, byval as nk_rect, byval as any ptr, byval as nk_color)
declare sub nk_draw_nine_slice cdecl alias "nk_draw_nine_slice" (byval as any ptr, byval as nk_rect, byval as any ptr, byval as nk_color)
declare sub nk_draw_text cdecl alias "nk_draw_text" (byval as any ptr, byval as nk_rect, byval as const zstring ptr, byval as Long, byval as any ptr, byval as nk_color, byval as nk_color)
declare sub nk_push_scissor cdecl alias "nk_push_scissor" (byval as any ptr, byval as nk_rect)
declare sub nk_push_custom cdecl alias "nk_push_custom" (byval as any ptr, byval as nk_rect, byval as any ptr, byval as nk_handle)
declare function nk_input_has_mouse_click cdecl alias "nk_input_has_mouse_click" (byval as any ptr, byval as Long) as Boolean
declare function nk_input_has_mouse_click_in_rect cdecl alias "nk_input_has_mouse_click_in_rect" (byval as any ptr, byval as Long, byval as nk_rect) as Boolean
declare function nk_input_has_mouse_click_in_button_rect cdecl alias "nk_input_has_mouse_click_in_button_rect" (byval as any ptr, byval as Long, byval as nk_rect) as Boolean
declare function nk_input_has_mouse_click_down_in_rect cdecl alias "nk_input_has_mouse_click_down_in_rect" (byval as any ptr, byval as Long, byval as nk_rect, byval as Boolean) as Boolean
declare function nk_input_is_mouse_click_in_rect cdecl alias "nk_input_is_mouse_click_in_rect" (byval as any ptr, byval as Long, byval as nk_rect) as Boolean
declare function nk_input_is_mouse_click_down_in_rect cdecl alias "nk_input_is_mouse_click_down_in_rect" (byval as any ptr, byval as Long, byval as nk_rect, byval as Boolean) as Boolean
declare function nk_input_any_mouse_click_in_rect cdecl alias "nk_input_any_mouse_click_in_rect" (byval as any ptr, byval as nk_rect) as Boolean
declare function nk_input_is_mouse_prev_hovering_rect cdecl alias "nk_input_is_mouse_prev_hovering_rect" (byval as any ptr, byval as nk_rect) as Boolean
declare function nk_input_is_mouse_hovering_rect cdecl alias "nk_input_is_mouse_hovering_rect" (byval as any ptr, byval as nk_rect) as Boolean
declare function nk_input_is_mouse_hovering_still_rect cdecl alias "nk_input_is_mouse_hovering_still_rect" (byval as any ptr, byval as nk_rect) as Boolean
declare function nk_input_is_mouse_hovering_delay_rect cdecl alias "nk_input_is_mouse_hovering_delay_rect" (byval as any ptr, byval as nk_rect, byval as any ptr, byval as Single) as Boolean
declare function nk_input_is_mouse_hovering_still_delay_rect cdecl alias "nk_input_is_mouse_hovering_still_delay_rect" (byval as any ptr, byval as nk_rect, byval as any ptr, byval as Single) as Boolean
declare function nk_input_is_mouse_hovering_still_delay_clicked_rect cdecl alias "nk_input_is_mouse_hovering_still_delay_clicked_rect" (byval as any ptr, byval as nk_rect, byval as any ptr, byval as Single, byval as any ptr) as Boolean
declare function nk_input_is_mouse_moved cdecl alias "nk_input_is_mouse_moved" (byval as any ptr) as Boolean
declare function nk_input_mouse_clicked cdecl alias "nk_input_mouse_clicked" (byval as any ptr, byval as Long, byval as nk_rect) as Boolean
declare function nk_input_is_mouse_down cdecl alias "nk_input_is_mouse_down" (byval as any ptr, byval as Long) as Boolean
declare function nk_input_is_mouse_pressed cdecl alias "nk_input_is_mouse_pressed" (byval as any ptr, byval as Long) as Boolean
declare function nk_input_is_mouse_released cdecl alias "nk_input_is_mouse_released" (byval as any ptr, byval as Long) as Boolean
declare function nk_input_is_key_pressed cdecl alias "nk_input_is_key_pressed" (byval as any ptr, byval as Long) as Boolean
declare function nk_input_is_key_released cdecl alias "nk_input_is_key_released" (byval as any ptr, byval as Long) as Boolean
declare function nk_input_is_key_down cdecl alias "nk_input_is_key_down" (byval as any ptr, byval as Long) as Boolean
declare sub nk_draw_list_init cdecl alias "nk_draw_list_init" (byval as any ptr)
declare sub nk_draw_list_setup cdecl alias "nk_draw_list_setup" (byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as any ptr, byval as Long, byval as Long)
declare function nk__draw_list_begin cdecl alias "nk__draw_list_begin" (byval as any ptr, byval as any ptr) as any ptr
declare function nk__draw_list_next cdecl alias "nk__draw_list_next" (byval as any ptr, byval as any ptr, byval as any ptr) as any ptr
declare function nk__draw_list_end cdecl alias "nk__draw_list_end" (byval as any ptr, byval as any ptr) as any ptr
declare sub nk_draw_list_path_clear cdecl alias "nk_draw_list_path_clear" (byval as any ptr)
declare sub nk_draw_list_path_line_to cdecl alias "nk_draw_list_path_line_to" (byval as any ptr, byval as nk_vec2)
declare sub nk_draw_list_path_arc_to_fast cdecl alias "nk_draw_list_path_arc_to_fast" (byval as any ptr, byval as nk_vec2, byval as Single, byval as Long, byval as Long)
declare sub nk_draw_list_path_arc_to cdecl alias "nk_draw_list_path_arc_to" (byval as any ptr, byval as nk_vec2, byval as Single, byval as Single, byval as Single, byval as ULong)
declare sub nk_draw_list_path_rect_to cdecl alias "nk_draw_list_path_rect_to" (byval as any ptr, byval as nk_vec2, byval as nk_vec2, byval as Single)
declare sub nk_draw_list_path_curve_to cdecl alias "nk_draw_list_path_curve_to" (byval as any ptr, byval as nk_vec2, byval as nk_vec2, byval as nk_vec2, byval as ULong)
declare sub nk_draw_list_path_fill cdecl alias "nk_draw_list_path_fill" (byval as any ptr, byval as nk_color)
declare sub nk_draw_list_path_stroke cdecl alias "nk_draw_list_path_stroke" (byval as any ptr, byval as nk_color, byval as Long, byval as Single)
declare sub nk_draw_list_stroke_line cdecl alias "nk_draw_list_stroke_line" (byval as any ptr, byval as nk_vec2, byval as nk_vec2, byval as nk_color, byval as Single)
declare sub nk_draw_list_stroke_rect cdecl alias "nk_draw_list_stroke_rect" (byval as any ptr, byval as nk_rect, byval as nk_color, byval as Single, byval as Single)
declare sub nk_draw_list_stroke_triangle cdecl alias "nk_draw_list_stroke_triangle" (byval as any ptr, byval as nk_vec2, byval as nk_vec2, byval as nk_vec2, byval as nk_color, byval as Single)
declare sub nk_draw_list_stroke_circle cdecl alias "nk_draw_list_stroke_circle" (byval as any ptr, byval as nk_vec2, byval as Single, byval as nk_color, byval as ULong, byval as Single)
declare sub nk_draw_list_stroke_curve cdecl alias "nk_draw_list_stroke_curve" (byval as any ptr, byval as nk_vec2, byval as nk_vec2, byval as nk_vec2, byval as nk_vec2, byval as nk_color, byval as ULong, byval as Single)
declare sub nk_draw_list_stroke_poly_line cdecl alias "nk_draw_list_stroke_poly_line" (byval as any ptr, byval as any ptr, byval as ULong, byval as nk_color, byval as Long, byval as Single, byval as Long)
declare sub nk_draw_list_fill_rect cdecl alias "nk_draw_list_fill_rect" (byval as any ptr, byval as nk_rect, byval as nk_color, byval as Single)
declare sub nk_draw_list_fill_rect_multi_color cdecl alias "nk_draw_list_fill_rect_multi_color" (byval as any ptr, byval as nk_rect, byval as nk_color, byval as nk_color, byval as nk_color, byval as nk_color)
declare sub nk_draw_list_fill_triangle cdecl alias "nk_draw_list_fill_triangle" (byval as any ptr, byval as nk_vec2, byval as nk_vec2, byval as nk_vec2, byval as nk_color)
declare sub nk_draw_list_fill_circle cdecl alias "nk_draw_list_fill_circle" (byval as any ptr, byval as nk_vec2, byval as Single, byval as nk_color, byval as ULong)
declare sub nk_draw_list_fill_poly_convex cdecl alias "nk_draw_list_fill_poly_convex" (byval as any ptr, byval as any ptr, byval as ULong, byval as nk_color, byval as Long)
declare sub nk_draw_list_add_image cdecl alias "nk_draw_list_add_image" (byval as any ptr, byval as nk_image, byval as nk_rect, byval as nk_color)
declare sub nk_draw_list_add_text cdecl alias "nk_draw_list_add_text" (byval as any ptr, byval as any ptr, byval as nk_rect, byval as const zstring ptr, byval as Long, byval as Single, byval as nk_color)
declare sub nk_draw_list_push_userdata cdecl alias "nk_draw_list_push_userdata" (byval as any ptr, byval as nk_handle)
declare function nk_style_item_color cdecl alias "nk_style_item_color" (byval as nk_color) as nk_style_item
declare function nk_style_item_image cdecl alias "nk_style_item_image" (byval as nk_image) as nk_style_item
declare function nk_style_item_nine_slice cdecl alias "nk_style_item_nine_slice" (byval as nk_nine_slice) as nk_style_item
declare function nk_style_item_hide cdecl alias "nk_style_item_hide" () as nk_style_item
end extern
