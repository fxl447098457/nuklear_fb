/' nuklear - 1.32.0 - public domain
 * FreeBasic Translation of demo/gdi/overview.c
 *'/

#include once "crt/stdio.bi"
#include once "crt/string.bi"
#include once "crt/time.bi"
#include once "crt/math.bi"

/' helpers implemented in overview_helpers.bas (plain FB modules, no C) '/
declare sub fb_set_header_align (byval ctx as any ptr, byval align_ as long)
declare sub fb_set_chart_show_markers (byval ctx as any ptr, byval v as long)
declare function fb_input_ptr (byval ctx as any ptr) as any ptr
declare function fb_delta_time_seconds (byval ctx as any ptr) as single
declare function fb_mouse_delta (byval in_ as any ptr) as nk_vec2
declare function fb_mouse_scroll_delta (byval in_ as any ptr) as nk_vec2
declare function fb_button_rounding (byval ctx as any ptr) as single ptr
declare function fb_window_spacing (byval ctx as any ptr) as nk_vec2 ptr
declare function fb_button_padding (byval ctx as any ptr) as nk_vec2 ptr
declare function fb_button_normal (byval ctx as any ptr) as nk_style_item ptr
declare function fb_button_active (byval ctx as any ptr) as nk_style_item ptr
declare function fb_font_text_width (byval ctx as any ptr, byval txt as const zstring ptr, byval ln as long) as single

const INT_MIN_ = &h80000000
const INT_MAX_ = &h7FFFFFFF

/' C macro nk_tree_push -> nk_tree_push_hashed '/
#define nk_tree_push(c, t, title, state) _
    nk_tree_push_hashed(c, t, title, state, "overview.bas", 14, -1)
#define nk_tree_element_push(c, t, title, state, sel) _
    nk_tree_element_push_hashed(c, t, title, state, sel, "overview.bas", 14, -1)

/' ===============================================================
 *
 *                          OVERVIEW
 *
 * =============================================================== '/

function overview(byval ctx as nk_context ptr) as long

    /' window flags '/
    static as Boolean show_menu = true
    static as ulong window_flags = NK_WINDOW_TITLE or NK_WINDOW_BORDER or NK_WINDOW_SCALABLE _
        or NK_WINDOW_MOVABLE or NK_WINDOW_MINIMIZABLE or NK_WINDOW_SCROLL_AUTO_HIDE
    dim as ulong actual_window_flags = 0

    /' widget flags '/
    static as Boolean disable_widgets = false

    /' popups '/
    static as long header_align = NK_HEADER_RIGHT
    static as Boolean show_app_about = false

    enum menu_state_t
        MENU_NONE = 0
        MENU_FILE
        MENU_EDIT
        MENU_VIEW
        MENU_CHART
    end enum

    /' window flags '/
    fb_set_header_align(ctx, header_align)

    actual_window_flags = window_flags
    if (actual_window_flags and NK_WINDOW_TITLE) = 0 then
        actual_window_flags andalso= not (NK_WINDOW_MINIMIZABLE or NK_WINDOW_CLOSABLE)
    end if

    if nk_begin(ctx, "Overview", nk_rect(10, 10, 400, 600), actual_window_flags) then

        if show_menu then
            /' menubar '/
            static as uinteger mprog = 60
            static as long mslider = 10
            static as Boolean mcheck = true
            nk_menubar_begin(ctx)

            /' menu #1 '/
            nk_layout_row_begin(ctx, NK_STATIC, 25, 5)
            nk_layout_row_push(ctx, 45)
            if nk_menu_begin_label(ctx, "MENU", NK_TEXT_LEFT, nk_vec2(120, 200)) then
                static as uinteger prog = 40
                static as long slider = 10
                static as Boolean check = true
                nk_layout_row_dynamic(ctx, 25, 1)
                if nk_menu_item_label(ctx, "Hide", NK_TEXT_LEFT) then
                    show_menu = false
                end if
                if nk_menu_item_label(ctx, "About", NK_TEXT_LEFT) then
                    show_app_about = true
                end if
                nk_progress(ctx, @prog, 100, true)
                nk_slider_int(ctx, 0, @slider, 16, 1)
                nk_checkbox_label(ctx, "check", @check)
                nk_menu_end(ctx)
            end if

            /' menu #2 '/
            nk_layout_row_push(ctx, 60)
            if nk_menu_begin_label(ctx, "ADVANCED", NK_TEXT_LEFT, nk_vec2(200, 600)) then
                static as long menu_state = MENU_NONE
                dim as long state

                state = iif(menu_state = MENU_FILE, NK_MAXIMIZED, NK_MINIMIZED)
                if nk_tree_state_push(ctx, NK_TREE_TAB, "FILE", @state) then
                    menu_state = MENU_FILE
                    nk_menu_item_label(ctx, "New", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Open", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Save", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Close", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Exit", NK_TEXT_LEFT)
                    nk_tree_pop(ctx)
                else
                    if menu_state = MENU_FILE then menu_state = MENU_NONE
                end if

                state = iif(menu_state = MENU_EDIT, NK_MAXIMIZED, NK_MINIMIZED)
                if nk_tree_state_push(ctx, NK_TREE_TAB, "EDIT", @state) then
                    menu_state = MENU_EDIT
                    nk_menu_item_label(ctx, "Copy", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Delete", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Cut", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Paste", NK_TEXT_LEFT)
                    nk_tree_pop(ctx)
                else
                    if menu_state = MENU_EDIT then menu_state = MENU_NONE
                end if

                state = iif(menu_state = MENU_VIEW, NK_MAXIMIZED, NK_MINIMIZED)
                if nk_tree_state_push(ctx, NK_TREE_TAB, "VIEW", @state) then
                    menu_state = MENU_VIEW
                    nk_menu_item_label(ctx, "About", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Options", NK_TEXT_LEFT)
                    nk_menu_item_label(ctx, "Customize", NK_TEXT_LEFT)
                    nk_tree_pop(ctx)
                else
                    if menu_state = MENU_VIEW then menu_state = MENU_NONE
                end if

                state = iif(menu_state = MENU_CHART, NK_MAXIMIZED, NK_MINIMIZED)
                if nk_tree_state_push(ctx, NK_TREE_TAB, "CHART", @state) then
                    dim as long i
                    static as const single values(0 to 11) = {26.0!, 13.0!, 30.0!, 15.0!, 25.0!, 10.0!, _
                        20.0!, 40.0!, 12.0!, 8.0!, 22.0!, 28.0!}
                    menu_state = MENU_CHART
                    nk_layout_row_dynamic(ctx, 150, 1)
                    nk_chart_begin(ctx, NK_CHART_COLUMN, 12, 0, 50)
                    for i = 0 to 11
                        nk_chart_push(ctx, values(i))
                    next
                    nk_chart_end(ctx)
                    nk_tree_pop(ctx)
                else
                    if menu_state = MENU_CHART then menu_state = MENU_NONE
                end if
                nk_menu_end(ctx)
            end if

            /' menu widgets '/
            nk_layout_row_push(ctx, 70)
            nk_progress(ctx, @mprog, 100, true)
            nk_slider_int(ctx, 0, @mslider, 16, 1)
            nk_checkbox_label(ctx, "check", @mcheck)
            nk_menubar_end(ctx)
        end if

        if show_app_about then
            /' about popup '/
            static as nk_rect s = type(20, 100, 300, 190)
            if nk_popup_begin(ctx, NK_POPUP_STATIC, "About", NK_WINDOW_CLOSABLE, s) then
                nk_layout_row_dynamic(ctx, 20, 1)
                nk_label(ctx, "Nuklear", NK_TEXT_LEFT)
                nk_label(ctx, "By Micha Mettke", NK_TEXT_LEFT)
                nk_label(ctx, "nuklear is licensed under the public domain License.", NK_TEXT_LEFT)
                nk_popup_end(ctx)
            else
                show_app_about = false
            end if
        end if

        /' window flags '/
        if nk_tree_push(ctx, NK_TREE_TAB, "Window", NK_MINIMIZED) then
            nk_layout_row_dynamic(ctx, 30, 2)
            nk_checkbox_label(ctx, "Menu", @show_menu)
            nk_checkbox_flags_label(ctx, "Titlebar", @window_flags, NK_WINDOW_TITLE)
            nk_checkbox_flags_label(ctx, "Border", @window_flags, NK_WINDOW_BORDER)
            nk_checkbox_flags_label(ctx, "Resizable", @window_flags, NK_WINDOW_SCALABLE)
            nk_checkbox_flags_label(ctx, "Movable", @window_flags, NK_WINDOW_MOVABLE)
            nk_checkbox_flags_label(ctx, "No Scrollbar", @window_flags, NK_WINDOW_NO_SCROLLBAR)
            nk_checkbox_flags_label(ctx, "Minimizable", @window_flags, NK_WINDOW_MINIMIZABLE)
            nk_checkbox_flags_label(ctx, "Scale Left", @window_flags, NK_WINDOW_SCALE_LEFT)
            nk_checkbox_label(ctx, "Disable widgets", @disable_widgets)
            nk_tree_pop(ctx)
        end if

        if disable_widgets then
            nk_widget_disable_begin(ctx)
        end if

        if nk_tree_push(ctx, NK_TREE_TAB, "Widgets", NK_MINIMIZED) then
            enum
                OPT_A = 0
                OPT_B
                OPT_C
            end enum
            static as Boolean checkbox_left_text_left
            static as Boolean checkbox_centered_text_right
            static as Boolean checkbox_right_text_right
            static as Boolean checkbox_right_text_left
            static as long option_left
            static as long option_right

            if nk_tree_push(ctx, NK_TREE_NODE, "Text", NK_MINIMIZED) then
                /' Text Widgets '/
                nk_layout_row_dynamic(ctx, 20, 1)
                nk_label(ctx, "Label aligned left", NK_TEXT_LEFT)
                nk_label(ctx, "Label aligned centered", NK_TEXT_CENTERED)
                nk_label(ctx, "Label aligned right", NK_TEXT_RIGHT)
                nk_label_colored(ctx, "Blue text", NK_TEXT_LEFT, nk_rgb(0, 0, 255))
                nk_label_colored(ctx, "Yellow text", NK_TEXT_LEFT, nk_rgb(255, 255, 0))
                nk_text(ctx, "Text without /0", 15, NK_TEXT_RIGHT)

                nk_layout_row_static(ctx, 100, 200, 1)
                nk_label_wrap(ctx, "This is a very long line to hopefully get this text to be wrapped into multiple lines to show line wrapping")
                nk_layout_row_dynamic(ctx, 100, 1)
                nk_label_wrap(ctx, "This is another long text to show dynamic window changes on multiline text")
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Button", NK_MINIMIZED) then
                /' Buttons Widgets '/
                nk_layout_row_static(ctx, 30, 100, 3)
                if nk_button_label(ctx, "Button") then
                    print "Button pressed!"
                end if
                nk_button_set_behavior(ctx, NK_BUTTON_REPEATER)
                if nk_button_label(ctx, "Repeater") then
                    print "Repeater is being pressed!"
                end if
                nk_button_set_behavior(ctx, NK_BUTTON_DEFAULT)
                nk_button_color(ctx, nk_rgb(0, 0, 255))

                nk_layout_row_static(ctx, 25, 25, 8)
                nk_button_symbol(ctx, NK_SYMBOL_CIRCLE_SOLID)
                nk_button_symbol(ctx, NK_SYMBOL_RECT_SOLID)
                nk_button_symbol(ctx, NK_SYMBOL_CIRCLE_OUTLINE)
                nk_button_symbol(ctx, NK_SYMBOL_RECT_OUTLINE)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_UP)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_RIGHT)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_DOWN)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_LEFT)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_UP_OUTLINE)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_RIGHT_OUTLINE)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_DOWN_OUTLINE)
                nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_LEFT_OUTLINE)
                nk_button_symbol(ctx, NK_SYMBOL_CHEVRON_UP)
                nk_button_symbol(ctx, NK_SYMBOL_CHEVRON_RIGHT)
                nk_button_symbol(ctx, NK_SYMBOL_CHEVRON_DOWN)
                nk_button_symbol(ctx, NK_SYMBOL_CHEVRON_LEFT)
                nk_button_symbol(ctx, NK_SYMBOL_HAMBURGER)
                nk_button_symbol(ctx, NK_SYMBOL_X)
                nk_button_symbol(ctx, NK_SYMBOL_UNDERSCORE)
                nk_button_symbol(ctx, NK_SYMBOL_PLUS)
                nk_button_symbol(ctx, NK_SYMBOL_MINUS)

                nk_layout_row_static(ctx, 30, 100, 2)
                nk_button_symbol_label(ctx, NK_SYMBOL_TRIANGLE_LEFT, "prev", NK_TEXT_RIGHT)
                nk_button_symbol_label(ctx, NK_SYMBOL_TRIANGLE_RIGHT, "next", NK_TEXT_LEFT)

                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Basic", NK_MINIMIZED) then
                /' Basic widgets '/
                static as long int_slider = 5
                static as single float_slider = 2.5!
                static as long int_knob = 5
                static as single float_knob = 2.5!
                static as uinteger prog_value = 40
                static as single property_float = 2
                static as long property_int = 10
                static as long property_neg = 10

                static as single range_float_min = 0
                static as single range_float_max = 100
                static as single range_float_value = 50
                static as long range_int_min = 0
                static as long range_int_value = 2048
                static as long range_int_max = 4096
                static as single ratio(0 to 1) = {120.0!, 150.0!}
                static as long range_int_value_hidden = 2048

                nk_layout_row_dynamic(ctx, 0, 1)
                nk_checkbox_label(ctx, "CheckLeft TextLeft", @checkbox_left_text_left)
                nk_checkbox_label_align(ctx, "CheckCenter TextRight", @checkbox_centered_text_right, _
                    NK_WIDGET_ALIGN_CENTERED or NK_WIDGET_ALIGN_MIDDLE, NK_TEXT_RIGHT)
                nk_checkbox_label_align(ctx, "CheckRight TextRight", @checkbox_right_text_right, _
                    NK_WIDGET_LEFT, NK_TEXT_RIGHT)
                nk_checkbox_label_align(ctx, "CheckRight TextLeft", @checkbox_right_text_left, _
                    NK_WIDGET_RIGHT, NK_TEXT_LEFT)

                nk_layout_row_static(ctx, 30, 80, 3)
                if nk_option_label(ctx, "optionA", option_left = OPT_A) then option_left = OPT_A
                if nk_option_label(ctx, "optionB", option_left = OPT_B) then option_left = OPT_B
                if nk_option_label(ctx, "optionC", option_left = OPT_C) then option_left = OPT_C

                nk_layout_row_static(ctx, 30, 80, 3)
                if nk_option_label_align(ctx, "optionA", option_right = OPT_A, NK_WIDGET_RIGHT, NK_TEXT_RIGHT) then option_right = OPT_A
                if nk_option_label_align(ctx, "optionB", option_right = OPT_B, NK_WIDGET_RIGHT, NK_TEXT_RIGHT) then option_right = OPT_B
                if nk_option_label_align(ctx, "optionC", option_right = OPT_C, NK_WIDGET_RIGHT, NK_TEXT_RIGHT) then option_right = OPT_C

                nk_layout_row(ctx, NK_STATIC, 30, 2, @ratio(0))
                nk_labelf(ctx, NK_TEXT_LEFT, "Slider int")
                nk_slider_int(ctx, 0, @int_slider, 10, 1)

                nk_label(ctx, "Slider float", NK_TEXT_LEFT)
                nk_slider_float(ctx, 0, @float_slider, 5.0!, 0.5!)
                nk_labelf(ctx, NK_TEXT_LEFT, "Progressbar: %u", prog_value)
                nk_progress(ctx, @prog_value, 100, true)

                nk_layout_row(ctx, NK_STATIC, 40, 2, @ratio(0))
                nk_labelf(ctx, NK_TEXT_LEFT, "Knob int: %d", int_knob)
                nk_knob_int(ctx, 0, @int_knob, 10, 1, NK_DOWN, 60.0!)
                nk_labelf(ctx, NK_TEXT_LEFT, "Knob float: %.2f", float_knob)
                nk_knob_float(ctx, 0, @float_knob, 5.0!, 0.5!, NK_DOWN, 60.0!)

                nk_layout_row(ctx, NK_STATIC, 25, 2, @ratio(0))
                nk_label(ctx, "Property float:", NK_TEXT_LEFT)
                nk_property_float(ctx, "Float:", 0, @property_float, 64.0!, 0.1!, 0.2!)
                nk_label(ctx, "Property int:", NK_TEXT_LEFT)
                nk_property_int(ctx, "Int:", 0, @property_int, 100, 1, 1)
                nk_label(ctx, "Property neg:", NK_TEXT_LEFT)
                nk_property_int(ctx, "Neg:", -10, @property_neg, 10, 1, 1)

                nk_layout_row_dynamic(ctx, 25, 1)
                nk_label(ctx, "Range:", NK_TEXT_LEFT)
                nk_layout_row_dynamic(ctx, 25, 3)
                nk_property_float(ctx, "#min:", 0, @range_float_min, range_float_max, 1.0!, 0.2!)
                nk_property_float(ctx, "#float:", range_float_min, @range_float_value, range_float_max, 1.0!, 0.2!)
                nk_property_float(ctx, "#max:", range_float_min, @range_float_max, 100, 1.0!, 0.2!)

                nk_property_int(ctx, "#min:", INT_MIN_, @range_int_min, range_int_max, 1, 10)
                nk_property_int(ctx, "#neg:", range_int_min, @range_int_value, range_int_max, 1, 10)
                nk_property_int(ctx, "#max:", range_int_min, @range_int_max, INT_MAX_, 1, 10)

                nk_layout_row_dynamic(ctx, 0, 2)
                nk_label(ctx, "Hidden Label:", NK_TEXT_LEFT)
                nk_property_int(ctx, "##Hidden Label", range_int_min, @range_int_value_hidden, INT_MAX_, 1, 10)

                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Inactive", NK_MINIMIZED) then
                static as Boolean inactive = true
                nk_layout_row_dynamic(ctx, 30, 1)
                nk_checkbox_label(ctx, "Inactive", @inactive)

                nk_layout_row_static(ctx, 30, 80, 1)
                if inactive then
                    nk_widget_disable_begin(ctx)
                end if

                if nk_button_label(ctx, "button") then
                    print "button pressed"
                end if

                nk_widget_disable_end(ctx)

                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Selectable", NK_MINIMIZED) then
                if nk_tree_push(ctx, NK_TREE_NODE, "List", NK_MINIMIZED) then
                    static as Boolean selected_list(0 to 3) = {false, false, true, false}
                    nk_layout_row_static(ctx, 18, 100, 1)
                    nk_selectable_label(ctx, "Selectable", NK_TEXT_LEFT, @selected_list(0))
                    nk_selectable_label(ctx, "Selectable", NK_TEXT_LEFT, @selected_list(1))
                    nk_label(ctx, "Not Selectable", NK_TEXT_LEFT)
                    nk_selectable_label(ctx, "Selectable", NK_TEXT_LEFT, @selected_list(2))
                    nk_selectable_label(ctx, "Selectable", NK_TEXT_LEFT, @selected_list(3))
                    nk_tree_pop(ctx)
                end if
                if nk_tree_push(ctx, NK_TREE_NODE, "Grid", NK_MINIMIZED) then
                    dim as long i
                    dim as long x, y
                    static as Boolean selected_grid(0 to 15) = {true, false, false, false, _
                        false, true, false, false, false, false, true, false, false, false, false, true}
                    nk_layout_row_static(ctx, 50, 50, 4)
                    for i = 0 to 15
                        if nk_selectable_label(ctx, "Z", NK_TEXT_CENTERED, @selected_grid(i)) then
                            x = i mod 4
                            y = i \ 4
                            if x > 0 then selected_grid(i - 1) = not selected_grid(i - 1)
                            if x < 3 then selected_grid(i + 1) = not selected_grid(i + 1)
                            if y > 0 then selected_grid(i - 4) = not selected_grid(i - 4)
                            if y < 3 then selected_grid(i + 4) = not selected_grid(i + 4)
                        end if
                    next
                    nk_tree_pop(ctx)
                end if
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Combo", NK_MINIMIZED) then
                static as single chart_selection = 8.0!
                static as long current_weapon = 0
                static as Boolean check_values(0 to 4)
                static as single position(0 to 2)
                static as nk_color combo_color = type(130, 50, 50, 255)
                static as nk_colorf combo_color2 = type(0.509!, 0.705!, 0.2!, 1.0!)
                static as uinteger prog_a = 20, prog_b = 40, prog_c = 10, prog_d = 90
                static as const zstring ptr weapons(0 to 4) = _
                    {@"Fist", @"Pistol", @"Shotgun", @"Plasma", @"BFG"}

                dim as zstring * 64 buffer
                dim as uinteger sum = 0

                /' default combobox '/
                nk_layout_row_static(ctx, 25, 200, 1)
                current_weapon = nk_combo(ctx, cast(any ptr, @weapons(0)), 5, current_weapon, 25, nk_vec2(200, 200))

                /' slider color combobox '/
                if nk_combo_begin_color(ctx, combo_color, nk_vec2(200, 200)) then
                    dim as single ratios(0 to 1) = {0.15!, 0.85!}
                    nk_layout_row(ctx, NK_DYNAMIC, 30, 2, @ratios(0))
                    nk_label(ctx, "R:", NK_TEXT_LEFT)
                    combo_color.r = cubyte(nk_slide_int(ctx, 0, combo_color.r, 255, 5))
                    nk_label(ctx, "G:", NK_TEXT_LEFT)
                    combo_color.g = cubyte(nk_slide_int(ctx, 0, combo_color.g, 255, 5))
                    nk_label(ctx, "B:", NK_TEXT_LEFT)
                    combo_color.b = cubyte(nk_slide_int(ctx, 0, combo_color.b, 255, 5))
                    nk_label(ctx, "A:", NK_TEXT_LEFT)
                    combo_color.a = cubyte(nk_slide_int(ctx, 0, combo_color.a, 255, 5))
                    nk_combo_end(ctx)
                end if

                /' complex color combobox '/
                if nk_combo_begin_color(ctx, nk_rgb_cf(combo_color2), nk_vec2(200, 400)) then
                    enum
                        COL_RGB = 0
                        COL_HSV
                    end enum
                    static as long col_mode = COL_RGB
                    nk_layout_row_dynamic(ctx, 120, 1)
                    combo_color2 = nk_color_picker(ctx, combo_color2, 1) /' NK_RGBA '/

                    nk_layout_row_dynamic(ctx, 25, 2)
                    if nk_option_label(ctx, "RGB", col_mode = COL_RGB) then col_mode = COL_RGB
                    if nk_option_label(ctx, "HSV", col_mode = COL_HSV) then col_mode = COL_HSV

                    nk_layout_row_dynamic(ctx, 25, 1)
                    if col_mode = COL_RGB then
                        combo_color2.r = nk_propertyf(ctx, "#R:", 0, combo_color2.r, 1.0!, 0.01!, 0.005!)
                        combo_color2.g = nk_propertyf(ctx, "#G:", 0, combo_color2.g, 1.0!, 0.01!, 0.005!)
                        combo_color2.b = nk_propertyf(ctx, "#B:", 0, combo_color2.b, 1.0!, 0.01!, 0.005!)
                        combo_color2.a = nk_propertyf(ctx, "#A:", 0, combo_color2.a, 1.0!, 0.01!, 0.005!)
                    else
                        dim as single hsva(0 to 3)
                        nk_colorf_hsva_fv(@hsva(0), combo_color2)
                        hsva(0) = nk_propertyf(ctx, "#H:", 0, hsva(0), 1.0!, 0.01!, 0.05!)
                        hsva(1) = nk_propertyf(ctx, "#S:", 0, hsva(1), 1.0!, 0.01!, 0.05!)
                        hsva(2) = nk_propertyf(ctx, "#V:", 0, hsva(2), 1.0!, 0.01!, 0.05!)
                        hsva(3) = nk_propertyf(ctx, "#A:", 0, hsva(3), 1.0!, 0.01!, 0.05!)
                        combo_color2 = nk_hsva_colorfv(@hsva(0))
                    end if
                    nk_combo_end(ctx)
                end if

                /' progressbar combobox '/
                sum = prog_a + prog_b + prog_c + prog_d
                sprintf(@buffer, "%lu", sum)
                if nk_combo_begin_label(ctx, @buffer, nk_vec2(200, 200)) then
                    nk_layout_row_dynamic(ctx, 30, 1)
                    nk_progress(ctx, @prog_a, 100, true)
                    nk_progress(ctx, @prog_b, 100, true)
                    nk_progress(ctx, @prog_c, 100, true)
                    nk_progress(ctx, @prog_d, 100, true)
                    nk_combo_end(ctx)
                end if

                /' checkbox combobox '/
                sum = cuint(check_values(0)) + cuint(check_values(1)) + cuint(check_values(2)) _
                    + cuint(check_values(3)) + cuint(check_values(4))
                sprintf(@buffer, "%lu", sum)
                if nk_combo_begin_label(ctx, @buffer, nk_vec2(200, 200)) then
                    nk_layout_row_dynamic(ctx, 30, 1)
                    nk_checkbox_label(ctx, *weapons(0), @check_values(0))
                    nk_checkbox_label(ctx, *weapons(1), @check_values(1))
                    nk_checkbox_label(ctx, *weapons(2), @check_values(2))
                    nk_checkbox_label(ctx, *weapons(3), @check_values(3))
                    nk_combo_end(ctx)
                end if

                /' complex text combobox '/
                sprintf(@buffer, "%.2f, %.2f, %.2f", position(0), position(1), position(2))
                if nk_combo_begin_label(ctx, @buffer, nk_vec2(200, 200)) then
                    nk_layout_row_dynamic(ctx, 25, 1)
                    nk_property_float(ctx, "#X:", -1024.0!, @position(0), 1024.0!, 1, 0.5!)
                    nk_property_float(ctx, "#Y:", -1024.0!, @position(1), 1024.0!, 1, 0.5!)
                    nk_property_float(ctx, "#Z:", -1024.0!, @position(2), 1024.0!, 1, 0.5!)
                    nk_combo_end(ctx)
                end if

                /' chart combobox '/
                sprintf(@buffer, "%.1f", chart_selection)
                if nk_combo_begin_label(ctx, @buffer, nk_vec2(200, 250)) then
                    dim as long i
                    static as const single values(0 to 12) = {26.0!, 13.0!, 30.0!, 15.0!, 25.0!, 10.0!, _
                        20.0!, 40.0!, 12.0!, 8.0!, 22.0!, 28.0!, 5.0!}
                    nk_layout_row_dynamic(ctx, 150, 1)
                    nk_chart_begin(ctx, NK_CHART_COLUMN, 13, 0, 50)
                    for i = 0 to 12
                        dim as ulong res = nk_chart_push(ctx, values(i))
                        if (res and NK_CHART_CLICKED) then
                            chart_selection = values(i)
                            nk_combo_close(ctx)
                        end if
                    next
                    nk_chart_end(ctx)
                    nk_combo_end(ctx)
                end if

                /' time and date comboboxes '/
                scope
                    static as long time_selected = 0
                    static as long date_selected = 0
                    static as tm sel_time
                    static as tm sel_date
                    if (time_selected = 0) or (date_selected = 0) then
                        /' keep time and date updated if nothing is selected '/
                        dim as time_t cur_time = time_(0)
                        dim as tm ptr n = localtime(@cur_time)
                        if time_selected = 0 then
                            memcpy(@sel_time, n, sizeof(tm))
                        end if
                        if date_selected = 0 then
                            memcpy(@sel_date, n, sizeof(tm))
                        end if
                    end if

                    /' time combobox '/
                    sprintf(@buffer, "%02d:%02d:%02d", sel_time.tm_hour, sel_time.tm_min, sel_time.tm_sec)
                    if nk_combo_begin_label(ctx, @buffer, nk_vec2(200, 250)) then
                        time_selected = 1
                        nk_layout_row_dynamic(ctx, 25, 1)
                        sel_time.tm_sec = nk_propertyi(ctx, "#S:", 0, sel_time.tm_sec, 60, 1, 1)
                        sel_time.tm_min = nk_propertyi(ctx, "#M:", 0, sel_time.tm_min, 60, 1, 1)
                        sel_time.tm_hour = nk_propertyi(ctx, "#H:", 0, sel_time.tm_hour, 23, 1, 1)
                        nk_combo_end(ctx)
                    end if

                    /' date combobox '/
                    sprintf(@buffer, "%02d-%02d-%02d", sel_date.tm_mday, sel_date.tm_mon + 1, sel_date.tm_year + 1900)
                    if nk_combo_begin_label(ctx, @buffer, nk_vec2(350, 400)) then
                        dim as long i
                        dim as const zstring ptr month(0 to 11) = {@"January", @"February", @"March", _
                            @"April", @"May", @"June", @"July", @"August", @"September", _
                            @"October", @"November", @"December"}
                        dim as const zstring ptr week_days(0 to 6) = _
                            {@"SUN", @"MON", @"TUE", @"WED", @"THU", @"FRI", @"SAT"}
                        dim as const long month_days(0 to 11) = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}
                        dim as long year = sel_date.tm_year + 1900
                        dim as long leap_year = 0
                        if (((year mod 4 = 0) andalso (year mod 100 <> 0)) orelse (year mod 400 = 0)) then leap_year = 1
                        dim as long days = iif(sel_date.tm_mon = 1, _
                            month_days(sel_date.tm_mon) + leap_year, month_days(sel_date.tm_mon))

                        /' header with month and year '/
                        date_selected = 1
                        nk_layout_row_begin(ctx, NK_DYNAMIC, 20, 3)
                        nk_layout_row_push(ctx, 0.05!)
                        if nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_LEFT) then
                            if sel_date.tm_mon = 0 then
                                sel_date.tm_mon = 11
                                sel_date.tm_year = iif(sel_date.tm_year - 1 < 0, 0, sel_date.tm_year - 1)
                            else
                                sel_date.tm_mon -= 1
                            end if
                        end if
                        nk_layout_row_push(ctx, 0.9!)
                        sprintf(@buffer, "%s %d", *month(sel_date.tm_mon), year)
                        nk_label(ctx, @buffer, NK_TEXT_CENTERED)
                        nk_layout_row_push(ctx, 0.05!)
                        if nk_button_symbol(ctx, NK_SYMBOL_TRIANGLE_RIGHT) then
                            if sel_date.tm_mon = 11 then
                                sel_date.tm_mon = 0
                                sel_date.tm_year += 1
                            else
                                sel_date.tm_mon += 1
                            end if
                        end if
                        nk_layout_row_end(ctx)

                        /' good old week day formula (double because precision) '/
                        scope
                            dim as long year_n = iif(sel_date.tm_mon < 2, year - 1, year)
                            dim as long y = year_n mod 100
                            dim as long c = year_n \ 100
                            dim as long y4 = clng(cdbl(y) / 4.0)
                            dim as long c4 = clng(cdbl(c) / 4.0)
                            dim as long m = clng(2.6 * cdbl(((sel_date.tm_mon + 10) mod 12) + 1) - 0.2)
                            dim as long week_day = (((1 + m + y + y4 + c4 - 2 * c) mod 7) + 7) mod 7

                            /' weekdays '/
                            nk_layout_row_dynamic(ctx, 35, 7)
                            for i = 0 to 6
                                nk_label(ctx, *week_days(i), NK_TEXT_CENTERED)
                            next

                            /' days '/
                            if week_day > 0 then nk_spacing(ctx, week_day)
                            for i = 1 to days
                                sprintf(@buffer, "%d", i)
                                if nk_button_label(ctx, @buffer) then
                                    sel_date.tm_mday = i
                                    nk_combo_close(ctx)
                                end if
                            next
                        end scope
                        nk_combo_end(ctx)
                    end if
                end scope

                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Input", NK_MINIMIZED) then
                static as single ratio(0 to 1) = {120.0!, 150.0!}
                static as zstring * 64 field_buffer
                static as zstring * 64 field_w_overwrite_buf
                static as zstring * 64 text(0 to 8)
                static as long text_len(0 to 8)
                static as zstring * 512 box_buffer
                static as long field_len
                static as long field_ow_len
                static as long box_len
                dim as ulong active

                nk_layout_row(ctx, NK_STATIC, 25, 2, @ratio(0))
                nk_label(ctx, "Default:", NK_TEXT_LEFT)

                nk_edit_string(ctx, NK_EDIT_SIMPLE, @text(0), @text_len(0), 64, @nk_filter_default)
                nk_label(ctx, "Int:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_SIMPLE, @text(1), @text_len(1), 64, @nk_filter_decimal)
                nk_label(ctx, "Float:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_SIMPLE, @text(2), @text_len(2), 64, @nk_filter_float)
                nk_label(ctx, "Hex:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_SIMPLE, @text(4), @text_len(4), 64, @nk_filter_hex)
                nk_label(ctx, "Octal:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_SIMPLE, @text(5), @text_len(5), 64, @nk_filter_oct)
                nk_label(ctx, "Binary:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_SIMPLE, @text(6), @text_len(6), 64, @nk_filter_binary)

                nk_label(ctx, "Password:", NK_TEXT_LEFT)
                scope
                    dim as long i
                    dim as long old_len = text_len(8)
                    dim as zstring * 64 buffer
                    for i = 0 to text_len(8) - 1
                        buffer[i] = asc("*")
                    next
                    nk_edit_string(ctx, NK_EDIT_FIELD, @buffer, @text_len(8), 64, @nk_filter_default)
                    if old_len < text_len(8) then
                        memcpy(cast(any ptr, @text(8))+old_len, cast(any ptr, @buffer)+old_len, text_len(8) - old_len)
                    end if
                end scope

                nk_label(ctx, "Field:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_FIELD, @field_buffer, @field_len, 64, @nk_filter_default)

                nk_label(ctx, "Field 2:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_SELECTABLE or NK_EDIT_CLIPBOARD, @field_w_overwrite_buf, @field_ow_len, 64, @nk_filter_default)

                nk_label(ctx, "Box:", NK_TEXT_LEFT)
                nk_layout_row_static(ctx, 180, 278, 1)
                nk_edit_string(ctx, NK_EDIT_BOX, @box_buffer, @box_len, 512, @nk_filter_default)

                nk_layout_row(ctx, NK_STATIC, 25, 2, @ratio(0))
                active = nk_edit_string(ctx, NK_EDIT_FIELD or NK_EDIT_SIG_ENTER, @text(7), @text_len(7), 64, @nk_filter_ascii)
                if nk_button_label(ctx, "Submit") orElse ((active and NK_EDIT_COMMITTED) <> 0) then
                    text(7)[text_len(7)] = 10 /' \n '/
                    text_len(7) += 1
                    memcpy(cast(any ptr, @box_buffer)+box_len, cast(any ptr, @text(7)), text_len(7))
                    box_len += text_len(7)
                    text_len(7) = 0
                end if
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Horizontal Rule", NK_MINIMIZED) then
                nk_layout_row_dynamic(ctx, 12, 1)
                nk_label(ctx, "Use this to subdivide spaces visually", NK_TEXT_LEFT)
                nk_layout_row_dynamic(ctx, 4, 1)
                nk_rule_horizontal(ctx, nk_rgb(255, 255, 255), true)
                nk_layout_row_dynamic(ctx, 75, 1)
                nk_label_wrap(ctx, "Best used in 'Card'-like layouts, with a bigger title font on top. Takes on the size of the previous layout definition. Rounding optional.")
                nk_tree_pop(ctx)
            end if

            nk_tree_pop(ctx)
        end if

        if nk_tree_push(ctx, NK_TREE_TAB, "Chart", NK_MINIMIZED) then
            dim as single id = 0
            static as long col_index = -1
            static as long line_index = -1
            static as Boolean show_markers = true
            dim as single step_v = (2 * 3.141592654!) / 32

            dim as long i
            dim as long index = -1

            /' line chart '/
            id = 0
            index = -1
            nk_layout_row_dynamic(ctx, 15, 1)
            nk_checkbox_label(ctx, "Show markers", @show_markers)
            nk_layout_row_dynamic(ctx, 100, 1)
            fb_set_chart_show_markers(ctx, show_markers)
            if nk_chart_begin(ctx, NK_CHART_LINES, 32, -1.0!, 1.0!) then
                for i = 0 to 31
                    dim as ulong res = nk_chart_push(ctx, csng(cos(id)))
                    if (res and NK_CHART_HOVERING) then index = i
                    if (res and NK_CHART_CLICKED) then line_index = i
                    id += step_v
                next
                nk_chart_end(ctx)
            end if

            if index <> -1 then
                nk_tooltipf(ctx, "Value: %.2f", csng(cos(index * step_v)))
            end if
            if line_index <> -1 then
                nk_layout_row_dynamic(ctx, 20, 1)
                nk_labelf(ctx, NK_TEXT_LEFT, "Selected value: %.2f", csng(cos(index * step_v)))
            end if

            /' column chart '/
            nk_layout_row_dynamic(ctx, 100, 1)
            if nk_chart_begin(ctx, NK_CHART_COLUMN, 32, 0.0!, 1.0!) then
                for i = 0 to 31
                    dim as ulong res = nk_chart_push(ctx, csng(abs(sin(id))))
                    if (res and NK_CHART_HOVERING) then index = i
                    if (res and NK_CHART_CLICKED) then col_index = i
                    id += step_v
                next
                nk_chart_end(ctx)
            end if
            if index <> -1 then
                nk_tooltipf(ctx, "Value: %.2f", csng(abs(sin(step_v * index))))
            end if
            if col_index <> -1 then
                nk_layout_row_dynamic(ctx, 20, 1)
                nk_labelf(ctx, NK_TEXT_LEFT, "Selected value: %.2f", csng(abs(sin(step_v * col_index))))
            end if

            /' mixed chart '/
            nk_layout_row_dynamic(ctx, 100, 1)
            if nk_chart_begin(ctx, NK_CHART_COLUMN, 32, 0.0!, 1.0!) then
                nk_chart_add_slot(ctx, NK_CHART_LINES, 32, -1.0!, 1.0!)
                nk_chart_add_slot(ctx, NK_CHART_LINES, 32, -1.0!, 1.0!)
                id = 0
                for i = 0 to 31
                    nk_chart_push_slot(ctx, csng(abs(sin(id))), 0)
                    nk_chart_push_slot(ctx, csng(cos(id)), 1)
                    nk_chart_push_slot(ctx, csng(sin(id)), 2)
                    id += step_v
                next
            end if
            nk_chart_end(ctx)

            /' mixed colored chart '/
            nk_layout_row_dynamic(ctx, 100, 1)
            if nk_chart_begin_colored(ctx, NK_CHART_LINES, nk_rgb(255, 0, 0), nk_rgb(150, 0, 0), 32, 0.0!, 1.0!) then
                nk_chart_add_slot_colored(ctx, NK_CHART_LINES, nk_rgb(0, 0, 255), nk_rgb(0, 0, 150), 32, -1.0!, 1.0!)
                nk_chart_add_slot_colored(ctx, NK_CHART_LINES, nk_rgb(0, 255, 0), nk_rgb(0, 150, 0), 32, -1.0!, 1.0!)
                id = 0
                for i = 0 to 31
                    nk_chart_push_slot(ctx, csng(abs(sin(id))), 0)
                    nk_chart_push_slot(ctx, csng(cos(id)), 1)
                    nk_chart_push_slot(ctx, csng(sin(id)), 2)
                    id += step_v
                next
            end if
            nk_chart_end(ctx)
            nk_tree_pop(ctx)
        end if

        if nk_tree_push(ctx, NK_TREE_TAB, "Popup", NK_MINIMIZED) then
            static as nk_color popup_color = type(255, 0, 0, 255)
            static as Boolean select_(0 to 3)
            static as Boolean popup_active
            dim as any ptr in_ = fb_input_ptr(ctx)
            dim as nk_rect bounds

            /' seconds '/
            static as single delay_timer = 0.0!
            static as Boolean clicked = false

            /' menu contextual '/
            nk_layout_row_static(ctx, 30, 160, 1)
            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Right click me for menu", NK_TEXT_LEFT)

            if nk_contextual_begin(ctx, 0, nk_vec2(100, 300), bounds) then
                static as uinteger prog = 40
                static as long slider = 10

                nk_layout_row_dynamic(ctx, 25, 1)
                nk_checkbox_label(ctx, "Menu", @show_menu)
                nk_progress(ctx, @prog, 100, true)
                nk_slider_int(ctx, 0, @slider, 16, 1)
                if nk_contextual_item_label(ctx, "About", NK_TEXT_CENTERED) then
                    show_app_about = true
                end if
                nk_selectable_label(ctx, iif(select_(0), "Unselect", "Select"), NK_TEXT_LEFT, @select_(0))
                nk_selectable_label(ctx, iif(select_(1), "Unselect", "Select"), NK_TEXT_LEFT, @select_(1))
                nk_selectable_label(ctx, iif(select_(2), "Unselect", "Select"), NK_TEXT_LEFT, @select_(2))
                nk_selectable_label(ctx, iif(select_(3), "Unselect", "Select"), NK_TEXT_LEFT, @select_(3))
                nk_contextual_end(ctx)
            end if

            /' color contextual '/
            nk_layout_row_begin(ctx, NK_STATIC, 30, 2)
            nk_layout_row_push(ctx, 120)
            nk_label(ctx, "Right Click here:", NK_TEXT_LEFT)
            nk_layout_row_push(ctx, 50)
            bounds = nk_widget_bounds(ctx)
            nk_button_color(ctx, popup_color)
            nk_layout_row_end(ctx)

            if nk_contextual_begin(ctx, 0, nk_vec2(350, 60), bounds) then
                nk_layout_row_dynamic(ctx, 30, 4)
                popup_color.r = cubyte(nk_propertyi(ctx, "#r", 0, popup_color.r, 255, 1, 1))
                popup_color.g = cubyte(nk_propertyi(ctx, "#g", 0, popup_color.g, 255, 1, 1))
                popup_color.b = cubyte(nk_propertyi(ctx, "#b", 0, popup_color.b, 255, 1, 1))
                popup_color.a = cubyte(nk_propertyi(ctx, "#a", 0, popup_color.a, 255, 1, 1))
                nk_contextual_end(ctx)
            end if

            /' popup '/
            nk_layout_row_begin(ctx, NK_STATIC, 30, 2)
            nk_layout_row_push(ctx, 120)
            nk_label(ctx, "Popup:", NK_TEXT_LEFT)
            nk_layout_row_push(ctx, 50)
            if nk_button_label(ctx, "Popup") then
                popup_active = true
            end if
            nk_layout_row_end(ctx)

            if popup_active then
                static as nk_rect s = type(20, 100, 220, 90)
                if nk_popup_begin(ctx, NK_POPUP_STATIC, "Error", 0, s) then
                    nk_layout_row_dynamic(ctx, 25, 1)
                    nk_label(ctx, "A terrible error as occurred", NK_TEXT_LEFT)
                    nk_layout_row_dynamic(ctx, 25, 2)
                    if nk_button_label(ctx, "OK") then
                        popup_active = false
                        nk_popup_close(ctx)
                    end if
                    if nk_button_label(ctx, "Cancel") then
                        popup_active = false
                        nk_popup_close(ctx)
                    end if
                    nk_popup_end(ctx)
                else
                    popup_active = false
                end if
            end if

            /' tooltips '/
            nk_layout_row_static(ctx, 30, 400, 1)
            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Hover for default tooltip", NK_TEXT_LEFT)
            if nk_input_is_mouse_hovering_rect(in_, bounds) then
                nk_tooltip(ctx, "This is a default tooltip")
            end if

            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Hover motionless for a default delayed tooltip", NK_TEXT_LEFT)
            nk_do_tooltip_delay(ctx, "This is a delayed tooltip", bounds, @delay_timer)

            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Hover motionless longer a custom delayed tooltip", NK_TEXT_LEFT)
            if nk_input_is_mouse_hovering_still_delay_rect(in_, bounds, @delay_timer, 1.5!) then
                nk_tooltip(ctx, "This is a custom delayed tooltip")
            end if

            bounds = nk_widget_bounds(ctx)
            if nk_button_label(ctx, "Delayed tooltip with click sensitivity") then
                clicked = true
            end if
            nk_do_tooltip_delay_clicked(ctx, "disappears when clicked, timer starts when you move again", bounds, @delay_timer, @clicked)

            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Hover for Gnome-like tooltip", NK_TEXT_LEFT)
            if nk_input_is_mouse_hovering_rect(in_, bounds) then
                dim as nk_vec2 offset = type(0.0!, -15.0!)
                nk_tooltip_offset(ctx, "Gnome bottom centers plus a -y offset", NK_BOTTOM_CENTER, offset)
            end if
            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Hover for a bottom left tooltip", NK_TEXT_LEFT)
            if nk_input_is_mouse_hovering_rect(in_, bounds) then
                dim as nk_vec2 offset = type(0.0!, 0.0!)
                nk_tooltip_offset(ctx, "Bottom left positioning", NK_BOTTOM_LEFT, offset)
            end if
            bounds = nk_widget_bounds(ctx)
            nk_label(ctx, "Hover for MAGIC!", NK_TEXT_LEFT)
            if nk_input_is_mouse_hovering_rect(in_, bounds) then
                static as double accum_time_seconds = 0.0
                const as double speed = 3.0, radius = 50.0
                dim as nk_vec2 offset
                offset.x = csng(radius * cos(accum_time_seconds * speed))
                offset.y = csng(radius * sin(accum_time_seconds * speed))
                nk_tooltip_offset(ctx, "WOW!", NK_MIDDLE_CENTER, offset)
                accum_time_seconds += fb_delta_time_seconds(ctx)
            end if

            /' editor for custom tooltip '/
            scope
                static as zstring * 64 text_buf
                static as long text_len = 0
                static as long text_initialized = 0
                static as nk_vec2 offset = type(0.0!, 0.0!)
                static as const zstring ptr tooltip_positions(0 to 8) = _
                    { _
                    @"TOP_LEFT", _
                    @"TOP_CENTER", _
                    @"TOP_RIGHT", _
                    @"MIDDLE_LEFT", _
                    @"MIDDLE_CENTER", _
                    @"MIDDLE_RIGHT", _
                    @"BOTTOM_LEFT", _
                    @"BOTTOM_CENTER", _
                    @"BOTTOM_RIGHT" _
                    }
                dim as long cur_pos = NK_TOP_LEFT

                if text_initialized = 0 then
                    const text_default as string = "you can customize this!"
                    memcpy(@text_buf, strptr(text_default), len(text_default) + 1)
                    text_len = len(text_default)
                    text_initialized = 1
                end if
                bounds = nk_widget_bounds(ctx)
                nk_label(ctx, "Hover for custom tooltip (you can customize it below)", NK_TEXT_LEFT)
                if nk_input_is_mouse_hovering_rect(in_, bounds) then
                    nk_tooltip_offset(ctx, @text_buf, cur_pos, offset)
                end if
                nk_layout_row_dynamic(ctx, 1, 1)
                nk_rule_horizontal(ctx, nk_rgb(255, 255, 255), true)
                nk_layout_row_dynamic(ctx, 30, 2)
                nk_label(ctx, "custom tooltip text:", NK_TEXT_LEFT)
                nk_edit_string(ctx, NK_EDIT_FIELD, @text_buf, @text_len, sizeof(text_buf), @nk_filter_default)
                text_buf[text_len] = 0 /' TODO: why nk_edit_string is NOT setting this on its own? '/
                nk_layout_row_dynamic(ctx, 30, 1)
                cur_pos = nk_combo(ctx, cast(any ptr, @tooltip_positions(0)), 9, cur_pos, 25, nk_vec2(200, 200))

                nk_layout_row_dynamic(ctx, 30, 2)
                nk_label(ctx, "custom tooltip offset", NK_TEXT_LEFT)
                nk_property_float(ctx, "x", -100.0!, @offset.x, 100.0!, 5.0!, 0.5!)
                nk_label(ctx, "custom tooltip offset", NK_TEXT_LEFT)
                nk_property_float(ctx, "y", -100.0!, @offset.y, 100.0!, 5.0!, 0.5!)
            end scope

            nk_tree_pop(ctx)
        end if

        if nk_tree_push(ctx, NK_TREE_TAB, "Layout", NK_MINIMIZED) then
            if nk_tree_push(ctx, NK_TREE_NODE, "Widget", NK_MINIMIZED) then
                dim as single ratio_two(0 to 2) = {0.2!, 0.6!, 0.2!}
                dim as single width_two(0 to 2) = {100.0!, 200.0!, 50.0!}

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Dynamic fixed column layout with generated position and size:", NK_TEXT_LEFT)
                nk_layout_row_dynamic(ctx, 30, 3)
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "static fixed column layout with generated position and size:", NK_TEXT_LEFT)
                nk_layout_row_static(ctx, 30, 100, 3)
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Dynamic array-based custom column layout with generated position and custom size:", NK_TEXT_LEFT)
                nk_layout_row(ctx, NK_DYNAMIC, 30, 3, @ratio_two(0))
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Static array-based custom column layout with generated position and custom size:", NK_TEXT_LEFT)
                nk_layout_row(ctx, NK_STATIC, 30, 3, @width_two(0))
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Dynamic immediate mode custom column layout with generated position and custom size:", NK_TEXT_LEFT)
                nk_layout_row_begin(ctx, NK_DYNAMIC, 30, 3)
                nk_layout_row_push(ctx, 0.2!)
                nk_button_label(ctx, "button")
                nk_layout_row_push(ctx, 0.6!)
                nk_button_label(ctx, "button")
                nk_layout_row_push(ctx, 0.2!)
                nk_button_label(ctx, "button")
                nk_layout_row_end(ctx)

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Static immediate mode custom column layout with generated position and custom size:", NK_TEXT_LEFT)
                nk_layout_row_begin(ctx, NK_STATIC, 30, 3)
                nk_layout_row_push(ctx, 100)
                nk_button_label(ctx, "button")
                nk_layout_row_push(ctx, 200)
                nk_button_label(ctx, "button")
                nk_layout_row_push(ctx, 50)
                nk_button_label(ctx, "button")
                nk_layout_row_end(ctx)

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Static free space with custom position and custom size:", NK_TEXT_LEFT)
                nk_layout_space_begin(ctx, NK_STATIC, 60, 4)
                nk_layout_space_push(ctx, nk_rect(100, 0, 100, 30))
                nk_button_label(ctx, "button")
                nk_layout_space_push(ctx, nk_rect(0, 15, 100, 30))
                nk_button_label(ctx, "button")
                nk_layout_space_push(ctx, nk_rect(200, 15, 100, 30))
                nk_button_label(ctx, "button")
                nk_layout_space_push(ctx, nk_rect(100, 30, 100, 30))
                nk_button_label(ctx, "button")
                nk_layout_space_end(ctx)

                nk_layout_row_dynamic(ctx, 30, 1)
                nk_label(ctx, "Row template:", NK_TEXT_LEFT)
                nk_layout_row_template_begin(ctx, 30)
                nk_layout_row_template_push_dynamic(ctx)
                nk_layout_row_template_push_variable(ctx, 80)
                nk_layout_row_template_push_static(ctx, 80)
                nk_layout_row_template_end(ctx)
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")
                nk_button_label(ctx, "button")

                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Group", NK_MINIMIZED) then
                static as Boolean group_titlebar = false
                static as Boolean group_border = true
                static as Boolean group_no_scrollbar = false
                static as long group_width = 320
                static as long group_height = 200

                dim as ulong group_flags = 0
                if group_border then group_flags or= NK_WINDOW_BORDER
                if group_no_scrollbar then group_flags or= NK_WINDOW_NO_SCROLLBAR
                if group_titlebar then group_flags or= NK_WINDOW_TITLE

                nk_layout_row_dynamic(ctx, 30, 3)
                nk_checkbox_label(ctx, "Titlebar", @group_titlebar)
                nk_checkbox_label(ctx, "Border", @group_border)
                nk_checkbox_label(ctx, "No Scrollbar", @group_no_scrollbar)

                nk_layout_row_begin(ctx, NK_STATIC, 22, 3)
                nk_layout_row_push(ctx, 50)
                nk_label(ctx, "size:", NK_TEXT_LEFT)
                nk_layout_row_push(ctx, 130)
                nk_property_int(ctx, "#Width:", 100, @group_width, 500, 10, 1)
                nk_layout_row_push(ctx, 130)
                nk_property_int(ctx, "#Height:", 100, @group_height, 500, 10, 1)
                nk_layout_row_end(ctx)

                nk_layout_row_static(ctx, group_height, group_width, 2)
                if nk_group_begin(ctx, "Group", group_flags) then
                    dim as long i
                    static as Boolean selected(0 to 15)
                    nk_layout_row_static(ctx, 18, 100, 1)
                    for i = 0 to 15
                        nk_selectable_label(ctx, iif(selected(i), "Selected", "Unselected"), NK_TEXT_CENTERED, @selected(i))
                    next
                    nk_group_end(ctx)
                end if
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Tree", NK_MINIMIZED) then
                static as Boolean root_selected = false
                dim as Boolean sel = root_selected
                if nk_tree_element_push(ctx, NK_TREE_NODE, "Root", NK_MINIMIZED, @sel) then
                    static as Boolean selected(0 to 7)
                    dim as long i
                    dim as Boolean node_select = selected(0)
                    if sel <> root_selected then
                        root_selected = sel
                        for i = 0 to 7
                            selected(i) = sel
                        next
                    end if
                    if nk_tree_element_push(ctx, NK_TREE_NODE, "Node", NK_MINIMIZED, @node_select) then
                        dim as long j
                        static as Boolean sel_nodes(0 to 3)
                        if node_select <> selected(0) then
                            selected(0) = node_select
                            for i = 0 to 3
                                sel_nodes(i) = node_select
                            next
                        end if
                        nk_layout_row_static(ctx, 18, 100, 1)
                        for j = 0 to 3
                            nk_selectable_symbol_label(ctx, NK_SYMBOL_CIRCLE_SOLID, _
                                iif(sel_nodes(j), "Selected", "Unselected"), NK_TEXT_RIGHT, @sel_nodes(j))
                        next
                        nk_tree_element_pop(ctx)
                    end if
                    nk_layout_row_static(ctx, 18, 100, 1)
                    for i = 1 to 7
                        nk_selectable_symbol_label(ctx, NK_SYMBOL_CIRCLE_SOLID, _
                            iif(selected(i), "Selected", "Unselected"), NK_TEXT_RIGHT, @selected(i))
                    next
                    nk_tree_element_pop(ctx)
                end if
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Notebook", NK_MINIMIZED) then
                static as long current_tab = 0
                dim as single step_v = (2 * 3.141592654!) / 32
                enum
                    CHART_LINE = 0
                    CHART_HISTO
                    CHART_MIXED
                end enum
                dim as const zstring ptr names(0 to 2) = {@"Lines", @"Columns", @"Mixed"}
                dim as single id = 0
                dim as long i

                /' Header '/
                nk_style_push_vec2(ctx, fb_window_spacing(ctx), nk_vec2(0, 0))
                nk_style_push_float(ctx, fb_button_rounding(ctx), 0)
                nk_layout_row_begin(ctx, NK_STATIC, 20, 3)
                for i = 0 to 2
                    /' make sure button perfectly fits text '/
                    dim as single text_width = fb_font_text_width(ctx, names(i), len(*names(i)))
                    dim as single widget_width = text_width + 3 * fb_button_padding(ctx)->x
                    nk_layout_row_push(ctx, widget_width)
                    if current_tab = i then
                        /' active tab gets highlighted '/
                        dim as nk_style_item button_color = *fb_button_normal(ctx)
                        *fb_button_normal(ctx) = *fb_button_active(ctx)
                        if nk_button_label(ctx, names(i)) then current_tab = i
                        *fb_button_normal(ctx) = button_color
                    else
                        if nk_button_label(ctx, names(i)) then current_tab = i
                    end if
                next
                nk_style_pop_float(ctx)

                /' Body '/
                nk_layout_row_dynamic(ctx, 140, 1)
                if nk_group_begin(ctx, "Notebook", NK_WINDOW_BORDER) then
                    nk_style_pop_vec2(ctx)
                    select case current_tab
                    case CHART_LINE
                        nk_layout_row_dynamic(ctx, 100, 1)
                        if nk_chart_begin_colored(ctx, NK_CHART_LINES, nk_rgb(255, 0, 0), nk_rgb(150, 0, 0), 32, 0.0!, 1.0!) then
                            nk_chart_add_slot_colored(ctx, NK_CHART_LINES, nk_rgb(0, 0, 255), nk_rgb(0, 0, 150), 32, -1.0!, 1.0!)
                            id = 0
                            for i = 0 to 31
                                nk_chart_push_slot(ctx, csng(abs(sin(id))), 0)
                                nk_chart_push_slot(ctx, csng(cos(id)), 1)
                                id += step_v
                            next
                        end if
                        nk_chart_end(ctx)
                    case CHART_HISTO
                        nk_layout_row_dynamic(ctx, 100, 1)
                        if nk_chart_begin_colored(ctx, NK_CHART_COLUMN, nk_rgb(255, 0, 0), nk_rgb(150, 0, 0), 32, 0.0!, 1.0!) then
                            id = 0
                            for i = 0 to 31
                                nk_chart_push_slot(ctx, csng(abs(sin(id))), 0)
                                id += step_v
                            next
                        end if
                        nk_chart_end(ctx)
                    case CHART_MIXED
                        nk_layout_row_dynamic(ctx, 100, 1)
                        if nk_chart_begin_colored(ctx, NK_CHART_LINES, nk_rgb(255, 0, 0), nk_rgb(150, 0, 0), 32, 0.0!, 1.0!) then
                            nk_chart_add_slot_colored(ctx, NK_CHART_LINES, nk_rgb(0, 0, 255), nk_rgb(0, 0, 150), 32, -1.0!, 1.0!)
                            nk_chart_add_slot_colored(ctx, NK_CHART_COLUMN, nk_rgb(0, 255, 0), nk_rgb(0, 150, 0), 32, 0.0!, 1.0!)
                            id = 0
                            for i = 0 to 31
                                nk_chart_push_slot(ctx, csng(abs(sin(id))), 0)
                                nk_chart_push_slot(ctx, csng(abs(cos(id))), 1)
                                nk_chart_push_slot(ctx, csng(abs(sin(id))), 2)
                                id += step_v
                            next
                        end if
                        nk_chart_end(ctx)
                    end select
                    nk_group_end(ctx)
                else
                    nk_style_pop_vec2(ctx)
                end if
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Simple", NK_MINIMIZED) then
                nk_layout_row_dynamic(ctx, 300, 2)
                if nk_group_begin(ctx, "Group_Without_Border", 0) then
                    dim as long i
                    dim as zstring * 64 buffer
                    nk_layout_row_static(ctx, 18, 150, 1)
                    for i = 0 to 63
                        sprintf(@buffer, "0x%02x", i)
                        nk_labelf(ctx, NK_TEXT_LEFT, "%s: scrollable region", @buffer)
                    next
                    nk_group_end(ctx)
                end if
                if nk_group_begin(ctx, "Group_With_Border", NK_WINDOW_BORDER) then
                    dim as long i
                    dim as zstring * 64 buffer
                    nk_layout_row_dynamic(ctx, 25, 2)
                    for i = 0 to 63
                        sprintf(@buffer, "%08d", (((i mod 7) * 10) xor 32) + (64 + (i mod 2) * 2))
                        nk_button_label(ctx, @buffer)
                    next
                    nk_group_end(ctx)
                end if
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Complex", NK_MINIMIZED) then
                dim as long i
                nk_layout_space_begin(ctx, NK_STATIC, 500, 64)
                nk_layout_space_push(ctx, nk_rect(0, 0, 150, 500))
                if nk_group_begin(ctx, "Group_left", NK_WINDOW_BORDER) then
                    static as Boolean selected(0 to 31)
                    nk_layout_row_static(ctx, 18, 100, 1)
                    for i = 0 to 31
                        nk_selectable_label(ctx, iif(selected(i), "Selected", "Unselected"), NK_TEXT_CENTERED, @selected(i))
                    next
                    nk_group_end(ctx)
                end if

                nk_layout_space_push(ctx, nk_rect(160, 0, 150, 240))
                if nk_group_begin(ctx, "Group_top", NK_WINDOW_BORDER) then
                    nk_layout_row_dynamic(ctx, 25, 1)
                    nk_button_label(ctx, "#FFAA")
                    nk_button_label(ctx, "#FFBB")
                    nk_button_label(ctx, "#FFCC")
                    nk_button_label(ctx, "#FFDD")
                    nk_button_label(ctx, "#FFEE")
                    nk_button_label(ctx, "#FFFF")
                    nk_group_end(ctx)
                end if

                nk_layout_space_push(ctx, nk_rect(160, 250, 150, 250))
                if nk_group_begin(ctx, "Group_buttom", NK_WINDOW_BORDER) then
                    nk_layout_row_dynamic(ctx, 25, 1)
                    nk_button_label(ctx, "#FFAA")
                    nk_button_label(ctx, "#FFBB")
                    nk_button_label(ctx, "#FFCC")
                    nk_button_label(ctx, "#FFDD")
                    nk_button_label(ctx, "#FFEE")
                    nk_button_label(ctx, "#FFFF")
                    nk_group_end(ctx)
                end if

                nk_layout_space_push(ctx, nk_rect(320, 0, 150, 150))
                if nk_group_begin(ctx, "Group_right_top", NK_WINDOW_BORDER) then
                    static as Boolean selected4a(0 to 3)
                    nk_layout_row_static(ctx, 18, 100, 1)
                    for i = 0 to 3
                        nk_selectable_label(ctx, iif(selected4a(i), "Selected", "Unselected"), NK_TEXT_CENTERED, @selected4a(i))
                    next
                    nk_group_end(ctx)
                end if

                nk_layout_space_push(ctx, nk_rect(320, 160, 150, 150))
                if nk_group_begin(ctx, "Group_right_center", NK_WINDOW_BORDER) then
                    static as Boolean selected4b(0 to 3)
                    nk_layout_row_static(ctx, 18, 100, 1)
                    for i = 0 to 3
                        nk_selectable_label(ctx, iif(selected4b(i), "Selected", "Unselected"), NK_TEXT_CENTERED, @selected4b(i))
                    next
                    nk_group_end(ctx)
                end if

                nk_layout_space_push(ctx, nk_rect(320, 320, 150, 150))
                if nk_group_begin(ctx, "Group_right_bottom", NK_WINDOW_BORDER) then
                    static as Boolean selected4c(0 to 3)
                    nk_layout_row_static(ctx, 18, 100, 1)
                    for i = 0 to 3
                        nk_selectable_label(ctx, iif(selected4c(i), "Selected", "Unselected"), NK_TEXT_CENTERED, @selected4c(i))
                    next
                    nk_group_end(ctx)
                end if
                nk_layout_space_end(ctx)
                nk_tree_pop(ctx)
            end if

            if nk_tree_push(ctx, NK_TREE_NODE, "Splitter", NK_MINIMIZED) then
                dim as any ptr in_ = fb_input_ptr(ctx)
                dim as nk_rect bounds

                nk_layout_row_static(ctx, 20, 320, 1)
                nk_label(ctx, "Use slider and spinner to change tile size", NK_TEXT_LEFT)
                nk_label(ctx, "Drag the space between tiles to change tile ratio", NK_TEXT_LEFT)

                if nk_tree_push(ctx, NK_TREE_NODE, "Vertical", NK_MINIMIZED) then
                    static as single a = 100, b = 100, c = 100

                    dim as single row_layout(0 to 4)
                    row_layout(0) = a
                    row_layout(1) = 8
                    row_layout(2) = b
                    row_layout(3) = 8
                    row_layout(4) = c

                    /' header '/
                    nk_layout_row_static(ctx, 30, 100, 2)
                    nk_label(ctx, "left:", NK_TEXT_LEFT)
                    nk_slider_float(ctx, 10.0!, @a, 200.0!, 10.0!)

                    nk_label(ctx, "middle:", NK_TEXT_LEFT)
                    nk_slider_float(ctx, 10.0!, @b, 200.0!, 10.0!)

                    nk_label(ctx, "right:", NK_TEXT_LEFT)
                    nk_slider_float(ctx, 10.0!, @c, 200.0!, 10.0!)

                    /' tiles '/
                    nk_layout_row(ctx, NK_STATIC, 200, 5, @row_layout(0))

                    /' left space '/
                    if nk_group_begin(ctx, "left", NK_WINDOW_NO_SCROLLBAR or NK_WINDOW_BORDER or NK_WINDOW_NO_SCROLLBAR) then
                        nk_layout_row_dynamic(ctx, 25, 1)
                        nk_button_label(ctx, "#FFAA")
                        nk_button_label(ctx, "#FFBB")
                        nk_button_label(ctx, "#FFCC")
                        nk_button_label(ctx, "#FFDD")
                        nk_button_label(ctx, "#FFEE")
                        nk_button_label(ctx, "#FFFF")
                        nk_group_end(ctx)
                    end if

                    /' scaler '/
                    bounds = nk_widget_bounds(ctx)
                    nk_spacing(ctx, 1)
                    if (nk_input_is_mouse_hovering_rect(in_, bounds) _
                        orElse nk_input_is_mouse_prev_hovering_rect(in_, bounds)) _
                        andalso nk_input_is_mouse_down(in_, NK_BUTTON_LEFT) then
                        dim as nk_vec2 delta = fb_mouse_delta(in_)
                        a = row_layout(0) + delta.x
                        b = row_layout(2) - delta.x
                    end if

                    /' middle space '/
                    if nk_group_begin(ctx, "center", NK_WINDOW_BORDER or NK_WINDOW_NO_SCROLLBAR) then
                        nk_layout_row_dynamic(ctx, 25, 1)
                        nk_button_label(ctx, "#FFAA")
                        nk_button_label(ctx, "#FFBB")
                        nk_button_label(ctx, "#FFCC")
                        nk_button_label(ctx, "#FFDD")
                        nk_button_label(ctx, "#FFEE")
                        nk_button_label(ctx, "#FFFF")
                        nk_group_end(ctx)
                    end if

                    /' scaler '/
                    bounds = nk_widget_bounds(ctx)
                    nk_spacing(ctx, 1)
                    if (nk_input_is_mouse_hovering_rect(in_, bounds) _
                        orElse nk_input_is_mouse_prev_hovering_rect(in_, bounds)) _
                        andalso nk_input_is_mouse_down(in_, NK_BUTTON_LEFT) then
                        dim as nk_vec2 delta = fb_mouse_delta(in_)
                        b = (row_layout(2) + delta.x)
                        c = (row_layout(4) - delta.x)
                    end if

                    /' right space '/
                    if nk_group_begin(ctx, "right", NK_WINDOW_BORDER or NK_WINDOW_NO_SCROLLBAR) then
                        nk_layout_row_dynamic(ctx, 25, 1)
                        nk_button_label(ctx, "#FFAA")
                        nk_button_label(ctx, "#FFBB")
                        nk_button_label(ctx, "#FFCC")
                        nk_button_label(ctx, "#FFDD")
                        nk_button_label(ctx, "#FFEE")
                        nk_button_label(ctx, "#FFFF")
                        nk_group_end(ctx)
                    end if

                    nk_tree_pop(ctx)
                end if

                if nk_tree_push(ctx, NK_TREE_NODE, "Horizontal", NK_MINIMIZED) then
                    static as single a = 100, b = 100, c = 100

                    /' header '/
                    nk_layout_row_static(ctx, 30, 100, 2)
                    nk_label(ctx, "top:", NK_TEXT_LEFT)
                    nk_slider_float(ctx, 10.0!, @a, 200.0!, 10.0!)

                    nk_label(ctx, "middle:", NK_TEXT_LEFT)
                    nk_slider_float(ctx, 10.0!, @b, 200.0!, 10.0!)

                    nk_label(ctx, "bottom:", NK_TEXT_LEFT)
                    nk_slider_float(ctx, 10.0!, @c, 200.0!, 10.0!)

                    /' top space '/
                    nk_layout_row_dynamic(ctx, a, 1)
                    if nk_group_begin(ctx, "top", NK_WINDOW_NO_SCROLLBAR or NK_WINDOW_BORDER) then
                        nk_layout_row_dynamic(ctx, 25, 3)
                        nk_button_label(ctx, "#FFAA")
                        nk_button_label(ctx, "#FFBB")
                        nk_button_label(ctx, "#FFCC")
                        nk_button_label(ctx, "#FFDD")
                        nk_button_label(ctx, "#FFEE")
                        nk_button_label(ctx, "#FFFF")
                        nk_group_end(ctx)
                    end if

                    /' scaler '/
                    nk_layout_row_dynamic(ctx, 8, 1)
                    bounds = nk_widget_bounds(ctx)
                    nk_spacing(ctx, 1)
                    if (nk_input_is_mouse_hovering_rect(in_, bounds) _
                        orElse nk_input_is_mouse_prev_hovering_rect(in_, bounds)) _
                        andalso nk_input_is_mouse_down(in_, NK_BUTTON_LEFT) then
                        dim as nk_vec2 delta = fb_mouse_delta(in_)
                        a = a + delta.y
                        b = b - delta.y
                    end if

                    /' middle space '/
                    nk_layout_row_dynamic(ctx, b, 1)
                    if nk_group_begin(ctx, "middle", NK_WINDOW_NO_SCROLLBAR or NK_WINDOW_BORDER) then
                        nk_layout_row_dynamic(ctx, 25, 3)
                        nk_button_label(ctx, "#FFAA")
                        nk_button_label(ctx, "#FFBB")
                        nk_button_label(ctx, "#FFCC")
                        nk_button_label(ctx, "#FFDD")
                        nk_button_label(ctx, "#FFEE")
                        nk_button_label(ctx, "#FFFF")
                        nk_group_end(ctx)
                    end if

                    /' scaler '/
                    nk_layout_row_dynamic(ctx, 8, 1)
                    bounds = nk_widget_bounds(ctx)
                    if (nk_input_is_mouse_hovering_rect(in_, bounds) _
                        orElse nk_input_is_mouse_prev_hovering_rect(in_, bounds)) _
                        andalso nk_input_is_mouse_down(in_, NK_BUTTON_LEFT) then
                        dim as nk_vec2 delta = fb_mouse_delta(in_)
                        b = b + delta.y
                        c = c - delta.y
                    end if

                    /' bottom space '/
                    nk_layout_row_dynamic(ctx, c, 1)
                    if nk_group_begin(ctx, "bottom", NK_WINDOW_NO_SCROLLBAR or NK_WINDOW_BORDER) then
                        nk_layout_row_dynamic(ctx, 25, 3)
                        nk_button_label(ctx, "#FFAA")
                        nk_button_label(ctx, "#FFBB")
                        nk_button_label(ctx, "#FFCC")
                        nk_button_label(ctx, "#FFDD")
                        nk_button_label(ctx, "#FFEE")
                        nk_button_label(ctx, "#FFFF")
                        nk_group_end(ctx)
                    end if
                    nk_tree_pop(ctx)
                end if
                nk_tree_pop(ctx)
            end if
            nk_tree_pop(ctx)
        end if

        /' Input '/
        if nk_tree_push(ctx, NK_TREE_TAB, "Input", NK_MINIMIZED) then
            dim as any ptr in_ = fb_input_ptr(ctx)
            static as const zstring ptr button_names(0 to NK_BUTTON_MAX - 1) = _
                {@"Left", @"Middle", @"Right", @"Double Click", @"X1", @"X2"}
            dim as long i

            /' Mouse Buttons '/
            nk_layout_row_dynamic(ctx, 30, 1)
            nk_label(ctx, "Mouse Buttons", NK_TEXT_LEFT)
            nk_layout_row_dynamic(ctx, 20, 2)
            for i = 0 to NK_BUTTON_MAX - 1
                nk_label(ctx, *button_names(i), NK_TEXT_LEFT)
                if nk_input_is_mouse_pressed(in_, i) then
                    nk_label(ctx, "Pressed", NK_TEXT_LEFT)
                elseif nk_input_is_mouse_down(in_, i) then
                    nk_label(ctx, "Down", NK_TEXT_LEFT)
                elseif nk_input_is_mouse_released(in_, i) then
                    nk_label(ctx, "Released", NK_TEXT_LEFT)
                else
                    nk_label(ctx, "Up", NK_TEXT_LEFT)
                end if
            next

            /' Mouse Wheel '/
            nk_layout_row_dynamic(ctx, 30, 1)
            nk_label(ctx, "Mouse Wheel", NK_TEXT_LEFT)
            nk_layout_row_dynamic(ctx, 20, 2)
            dim as nk_vec2 scroll_delta = fb_mouse_scroll_delta(in_)
            nk_labelf(ctx, NK_TEXT_LEFT, "X: %.2f", scroll_delta.x)
            nk_labelf(ctx, NK_TEXT_LEFT, "Y: %.2f", scroll_delta.y)
            nk_tree_pop(ctx)
        end if

        if disable_widgets then
            nk_widget_disable_end(ctx)
        end if
    end if
    nk_end(ctx)
    return iif(nk_window_is_closed(ctx, "Overview"), 0, 1)
end function
