' from nuklear.h:455
const nk_false = 0
const nk_true = 1

' from nuklear.h:473
enum nk_heading
  NK_UP = 0
  NK_RIGHT = 1
  NK_DOWN = 2
  NK_LEFT = 3
end enum

' from nuklear.h:474
enum nk_button_behavior
  NK_BUTTON_DEFAULT = 0
  NK_BUTTON_REPEATER = 1
end enum

' from nuklear.h:475
enum nk_modify
  NK_FIXED = 0
  NK_MODIFIABLE = 1
end enum

' from nuklear.h:476
enum nk_orientation
  NK_VERTICAL = 0
  NK_HORIZONTAL = 1
end enum

' from nuklear.h:477
enum nk_collapse_states
  NK_MINIMIZED = 0
  NK_MAXIMIZED = 1
end enum

' from nuklear.h:478
enum nk_show_states
  NK_HIDDEN = 0
  NK_SHOWN = 1
end enum

' from nuklear.h:479
enum nk_chart_type
  NK_CHART_LINES = 0
  NK_CHART_COLUMN = 1
  NK_CHART_MAX = 2
end enum

' from nuklear.h:480
enum nk_chart_event
  NK_CHART_HOVERING = 1
  NK_CHART_CLICKED = 2
end enum

' from nuklear.h:481
enum nk_color_format
  NK_RGB = 0
  NK_RGBA = 1
end enum

' from nuklear.h:482
enum nk_popup_type
  NK_POPUP_STATIC = 0
  NK_POPUP_DYNAMIC = 1
end enum

' from nuklear.h:483
enum nk_layout_format
  NK_DYNAMIC = 0
  NK_STATIC = 1
end enum

' from nuklear.h:484
enum nk_tree_type
  NK_TREE_NODE = 0
  NK_TREE_TAB = 1
end enum

' from nuklear.h:486
enum nk_tooltip_pos
  NK_TOP_LEFT = 0
  NK_TOP_CENTER = 1
  NK_TOP_RIGHT = 2
  NK_MIDDLE_LEFT = 3
  NK_MIDDLE_CENTER = 4
  NK_MIDDLE_RIGHT = 5
  NK_BOTTOM_LEFT = 6
  NK_BOTTOM_CENTER = 7
  NK_BOTTOM_RIGHT = 8
end enum

' from nuklear.h:511
enum nk_symbol_type
  NK_SYMBOL_NONE = 0
  NK_SYMBOL_X = 1
  NK_SYMBOL_UNDERSCORE = 2
  NK_SYMBOL_CIRCLE_SOLID = 3
  NK_SYMBOL_CIRCLE_OUTLINE = 4
  NK_SYMBOL_RECT_SOLID = 5
  NK_SYMBOL_RECT_OUTLINE = 6
  NK_SYMBOL_TRIANGLE_UP = 7
  NK_SYMBOL_TRIANGLE_DOWN = 8
  NK_SYMBOL_TRIANGLE_LEFT = 9
  NK_SYMBOL_TRIANGLE_RIGHT = 10
  NK_SYMBOL_PLUS = 11
  NK_SYMBOL_MINUS = 12
  NK_SYMBOL_TRIANGLE_UP_OUTLINE = 13
  NK_SYMBOL_TRIANGLE_DOWN_OUTLINE = 14
  NK_SYMBOL_TRIANGLE_LEFT_OUTLINE = 15
  NK_SYMBOL_TRIANGLE_RIGHT_OUTLINE = 16
  NK_SYMBOL_CHEVRON_UP = 17
  NK_SYMBOL_CHEVRON_RIGHT = 18
  NK_SYMBOL_CHEVRON_DOWN = 19
  NK_SYMBOL_CHEVRON_LEFT = 20
  NK_SYMBOL_HAMBURGER = 21
  NK_SYMBOL_MAX = 22
end enum

' from nuklear.h:771
enum nk_keys
  NK_KEY_NONE = 0
  NK_KEY_SHIFT = 1
  NK_KEY_CTRL = 2
  NK_KEY_DEL = 3
  NK_KEY_ENTER = 4
  NK_KEY_TAB = 5
  NK_KEY_BACKSPACE = 6
  NK_KEY_COPY = 7
  NK_KEY_CUT = 8
  NK_KEY_PASTE = 9
  NK_KEY_UP = 10
  NK_KEY_DOWN = 11
  NK_KEY_LEFT = 12
  NK_KEY_RIGHT = 13
  NK_KEY_TEXT_INSERT_MODE = 14
  NK_KEY_TEXT_REPLACE_MODE = 15
  NK_KEY_TEXT_RESET_MODE = 16
  NK_KEY_TEXT_LINE_START = 17
  NK_KEY_TEXT_LINE_END = 18
  NK_KEY_TEXT_START = 19
  NK_KEY_TEXT_END = 20
  NK_KEY_TEXT_UNDO = 21
  NK_KEY_TEXT_REDO = 22
  NK_KEY_TEXT_SELECT_ALL = 23
  NK_KEY_TEXT_WORD_LEFT = 24
  NK_KEY_TEXT_WORD_RIGHT = 25
  NK_KEY_SCROLL_START = 26
  NK_KEY_SCROLL_END = 27
  NK_KEY_SCROLL_DOWN = 28
  NK_KEY_SCROLL_UP = 29
  NK_KEY_ALT = 30
  NK_KEY_F1 = 31
  NK_KEY_F2 = 32
  NK_KEY_F3 = 33
  NK_KEY_F4 = 34
  NK_KEY_F5 = 35
  NK_KEY_F6 = 36
  NK_KEY_F7 = 37
  NK_KEY_F8 = 38
  NK_KEY_F9 = 39
  NK_KEY_F10 = 40
  NK_KEY_F11 = 41
  NK_KEY_F12 = 42
  NK_KEY_MAX = 43
end enum

' from nuklear.h:819
enum nk_buttons
  NK_BUTTON_LEFT = 0
  NK_BUTTON_MIDDLE = 1
  NK_BUTTON_RIGHT = 2
  NK_BUTTON_DOUBLE = 3
  NK_BUTTON_X1 = 4
  NK_BUTTON_X2 = 5
  NK_BUTTON_MAX = 6
end enum

' from nuklear.h:1195
enum nk_anti_aliasing
  NK_ANTI_ALIASING_OFF = 0
  NK_ANTI_ALIASING_ON = 1
end enum

' from nuklear.h:1196
enum nk_convert_result
  NK_CONVERT_SUCCESS = 0
  NK_CONVERT_INVALID_PARAM = 1
  NK_CONVERT_COMMAND_BUFFER_FULL = 2
  NK_CONVERT_VERTEX_BUFFER_FULL = 4
  NK_CONVERT_ELEMENT_BUFFER_FULL = 8
end enum

' from nuklear.h:1519
enum nk_panel_flags
  NK_WINDOW_BORDER = 1
  NK_WINDOW_MOVABLE = 2
  NK_WINDOW_SCALABLE = 4
  NK_WINDOW_CLOSABLE = 8
  NK_WINDOW_MINIMIZABLE = 16
  NK_WINDOW_NO_SCROLLBAR = 32
  NK_WINDOW_TITLE = 64
  NK_WINDOW_SCROLL_AUTO_HIDE = 128
  NK_WINDOW_BACKGROUND = 256
  NK_WINDOW_SCALE_LEFT = 512
  NK_WINDOW_NO_INPUT = 1024
end enum

' from nuklear.h:2432
enum nk_widget_align
  NK_WIDGET_ALIGN_LEFT = 1
  NK_WIDGET_ALIGN_CENTERED = 2
  NK_WIDGET_ALIGN_RIGHT = 4
  NK_WIDGET_ALIGN_TOP = 8
  NK_WIDGET_ALIGN_MIDDLE = 16
  NK_WIDGET_ALIGN_BOTTOM = 32
end enum

' from nuklear.h:2440
enum nk_widget_alignment
  NK_WIDGET_LEFT = 17
  NK_WIDGET_CENTERED = 18
  NK_WIDGET_RIGHT = 20
end enum

' from nuklear.h:3303
enum nk_widget_layout_states
  NK_WIDGET_INVALID = 0
  NK_WIDGET_VALID = 1
  NK_WIDGET_ROM = 2
  NK_WIDGET_DISABLED = 3
end enum

' from nuklear.h:3309
enum nk_widget_states
  NK_WIDGET_STATE_MODIFIED = 2
  NK_WIDGET_STATE_INACTIVE = 4
  NK_WIDGET_STATE_ENTERED = 8
  NK_WIDGET_STATE_HOVER = 16
  NK_WIDGET_STATE_ACTIVED = 32
  NK_WIDGET_STATE_LEFT = 64
  NK_WIDGET_STATE_HOVERED = 18
  NK_WIDGET_STATE_ACTIVE = 34
end enum

' from nuklear.h:3337
enum nk_text_align
  NK_TEXT_ALIGN_LEFT = 1
  NK_TEXT_ALIGN_CENTERED = 2
  NK_TEXT_ALIGN_RIGHT = 4
  NK_TEXT_ALIGN_TOP = 8
  NK_TEXT_ALIGN_MIDDLE = 16
  NK_TEXT_ALIGN_BOTTOM = 32
end enum

' from nuklear.h:3345
enum nk_text_alignment
  NK_TEXT_LEFT = 17
  NK_TEXT_CENTERED = 18
  NK_TEXT_RIGHT = 20
end enum

' from nuklear.h:3702
enum nk_edit_flags
  NK_EDIT_DEFAULT = 0
  NK_EDIT_READ_ONLY = 1
  NK_EDIT_AUTO_SELECT = 2
  NK_EDIT_SIG_ENTER = 4
  NK_EDIT_ALLOW_TAB = 8
  NK_EDIT_NO_CURSOR = 16
  NK_EDIT_SELECTABLE = 32
  NK_EDIT_CLIPBOARD = 64
  NK_EDIT_CTRL_ENTER_NEWLINE = 128
  NK_EDIT_NO_HORIZONTAL_SCROLL = 256
  NK_EDIT_ALWAYS_INSERT_MODE = 512
  NK_EDIT_MULTILINE = 1024
  NK_EDIT_GOTO_END_ON_ACTIVATE = 2048
end enum

' from nuklear.h:3717
enum nk_edit_types
  NK_EDIT_SIMPLE = 512
  NK_EDIT_FIELD = 608
  NK_EDIT_BOX = 1640
  NK_EDIT_EDITOR = 1128
end enum

' from nuklear.h:3723
enum nk_edit_events
  NK_EDIT_ACTIVE = 1
  NK_EDIT_INACTIVE = 2
  NK_EDIT_ACTIVATED = 4
  NK_EDIT_DEACTIVATED = 8
  NK_EDIT_COMMITTED = 16
end enum

' from nuklear.h:3861
enum nk_style_colors
  NK_COLOR_TEXT = 0
  NK_COLOR_WINDOW = 1
  NK_COLOR_HEADER = 2
  NK_COLOR_BORDER = 3
  NK_COLOR_BUTTON = 4
  NK_COLOR_BUTTON_HOVER = 5
  NK_COLOR_BUTTON_ACTIVE = 6
  NK_COLOR_TOGGLE = 7
  NK_COLOR_TOGGLE_HOVER = 8
  NK_COLOR_TOGGLE_CURSOR = 9
  NK_COLOR_SELECT = 10
  NK_COLOR_SELECT_ACTIVE = 11
  NK_COLOR_SLIDER = 12
  NK_COLOR_SLIDER_CURSOR = 13
  NK_COLOR_SLIDER_CURSOR_HOVER = 14
  NK_COLOR_SLIDER_CURSOR_ACTIVE = 15
  NK_COLOR_PROPERTY = 16
  NK_COLOR_EDIT = 17
  NK_COLOR_EDIT_CURSOR = 18
  NK_COLOR_COMBO = 19
  NK_COLOR_CHART = 20
  NK_COLOR_CHART_COLOR = 21
  NK_COLOR_CHART_COLOR_HIGHLIGHT = 22
  NK_COLOR_SCROLLBAR = 23
  NK_COLOR_SCROLLBAR_CURSOR = 24
  NK_COLOR_SCROLLBAR_CURSOR_HOVER = 25
  NK_COLOR_SCROLLBAR_CURSOR_ACTIVE = 26
  NK_COLOR_TAB_HEADER = 27
  NK_COLOR_KNOB = 28
  NK_COLOR_KNOB_CURSOR = 29
  NK_COLOR_KNOB_CURSOR_HOVER = 30
  NK_COLOR_KNOB_CURSOR_ACTIVE = 31
  NK_COLOR_COUNT = 32
end enum

' from nuklear.h:3896
enum nk_style_cursor
  NK_CURSOR_ARROW = 0
  NK_CURSOR_TEXT = 1
  NK_CURSOR_MOVE = 2
  NK_CURSOR_RESIZE_VERTICAL = 3
  NK_CURSOR_RESIZE_HORIZONTAL = 4
  NK_CURSOR_RESIZE_TOP_LEFT_DOWN_RIGHT = 5
  NK_CURSOR_RESIZE_TOP_RIGHT_DOWN_LEFT = 6
  NK_CURSOR_COUNT = 7
end enum

' from nuklear.h:4250
enum nk_font_coord_type
  NK_COORD_UV = 0
  NK_COORD_PIXEL = 1
end enum

' from nuklear.h:4305
enum nk_font_atlas_format
  NK_FONT_ATLAS_ALPHA8 = 0
  NK_FONT_ATLAS_RGBA32 = 1
end enum

' from nuklear.h:4405
enum nk_allocation_type
  NK_BUFFER_FIXED = 0
  NK_BUFFER_DYNAMIC = 1
end enum

' from nuklear.h:4410
enum nk_buffer_allocation_type
  NK_BUFFER_FRONT = 0
  NK_BUFFER_BACK = 1
  NK_BUFFER_MAX = 2
end enum

' from nuklear.h:4567
enum nk_text_edit_type
  NK_TEXT_EDIT_SINGLE_LINE = 0
  NK_TEXT_EDIT_MULTI_LINE = 1
end enum

' from nuklear.h:4572
enum nk_text_edit_mode
  NK_TEXT_EDIT_MODE_VIEW = 0
  NK_TEXT_EDIT_MODE_INSERT = 1
  NK_TEXT_EDIT_MODE_REPLACE = 2
end enum

' from nuklear.h:4677
enum nk_command_type
  NK_COMMAND_NOP = 0
  NK_COMMAND_SCISSOR = 1
  NK_COMMAND_LINE = 2
  NK_COMMAND_CURVE = 3
  NK_COMMAND_RECT = 4
  NK_COMMAND_RECT_FILLED = 5
  NK_COMMAND_RECT_MULTI_COLOR = 6
  NK_COMMAND_CIRCLE = 7
  NK_COMMAND_CIRCLE_FILLED = 8
  NK_COMMAND_ARC = 9
  NK_COMMAND_ARC_FILLED = 10
  NK_COMMAND_TRIANGLE = 11
  NK_COMMAND_TRIANGLE_FILLED = 12
  NK_COMMAND_POLYGON = 13
  NK_COMMAND_POLYGON_FILLED = 14
  NK_COMMAND_POLYLINE = 15
  NK_COMMAND_TEXT = 16
  NK_COMMAND_IMAGE = 17
  NK_COMMAND_CUSTOM = 18
end enum

' from nuklear.h:4860
enum nk_command_clipping
  NK_CLIPPING_OFF = 0
  NK_CLIPPING_ON = 1
end enum

' from nuklear.h:4986
enum nk_draw_list_stroke
  NK_STROKE_OPEN = 0
  NK_STROKE_CLOSED = 1
end enum

' from nuklear.h:4991
enum nk_draw_vertex_layout_attribute
  NK_VERTEX_POSITION = 0
  NK_VERTEX_COLOR = 1
  NK_VERTEX_TEXCOORD = 2
  NK_VERTEX_ATTRIBUTE_COUNT = 3
end enum

' from nuklear.h:4998
enum nk_draw_vertex_layout_format
  NK_FORMAT_SCHAR = 0
  NK_FORMAT_SSHORT = 1
  NK_FORMAT_SINT = 2
  NK_FORMAT_UCHAR = 3
  NK_FORMAT_USHORT = 4
  NK_FORMAT_UINT = 5
  NK_FORMAT_FLOAT = 6
  NK_FORMAT_DOUBLE = 7
  NK_FORMAT_COLOR_BEGIN = 8
  NK_FORMAT_R8G8B8 = 8
  NK_FORMAT_R16G15B16 = 9
  NK_FORMAT_R32G32B32 = 10
  NK_FORMAT_R8G8B8A8 = 11
  NK_FORMAT_B8G8R8A8 = 12
  NK_FORMAT_R16G15B16A16 = 13
  NK_FORMAT_R32G32B32A32 = 14
  NK_FORMAT_R32G32B32A32_FLOAT = 15
  NK_FORMAT_R32G32B32A32_DOUBLE = 16
  NK_FORMAT_RGB32 = 17
  NK_FORMAT_RGBA32 = 18
  NK_FORMAT_COLOR_END = 18
  NK_FORMAT_COUNT = 19
end enum

' from nuklear.h:5116
enum nk_style_item_type
  NK_STYLE_ITEM_COLOR = 0
  NK_STYLE_ITEM_IMAGE = 1
  NK_STYLE_ITEM_NINE_SLICE = 2
end enum

' from nuklear.h:5518
enum nk_style_header_align
  NK_HEADER_LEFT = 0
  NK_HEADER_RIGHT = 1
end enum

' from nuklear.h:5630
enum nk_panel_type
  NK_PANEL_NONE = 0
  NK_PANEL_WINDOW = 1
  NK_PANEL_GROUP = 2
  NK_PANEL_POPUP = 4
  NK_PANEL_CONTEXTUAL = 16
  NK_PANEL_COMBO = 32
  NK_PANEL_MENU = 64
  NK_PANEL_TOOLTIP = 128
end enum

' from nuklear.h:5640
enum nk_panel_set
  NK_PANEL_SET_NONBLOCK = 240
  NK_PANEL_SET_POPUP = 244
  NK_PANEL_SET_SUB = 246
end enum

' from nuklear.h:5663
enum nk_panel_row_layout_type
  NK_LAYOUT_DYNAMIC_FIXED = 0
  NK_LAYOUT_DYNAMIC_ROW = 1
  NK_LAYOUT_DYNAMIC_FREE = 2
  NK_LAYOUT_DYNAMIC = 3
  NK_LAYOUT_STATIC_FIXED = 4
  NK_LAYOUT_STATIC_ROW = 5
  NK_LAYOUT_STATIC_FREE = 6
  NK_LAYOUT_STATIC = 7
  NK_LAYOUT_TEMPLATE = 8
  NK_LAYOUT_COUNT = 9
end enum

' from nuklear.h:5731
enum nk_window_flags
  NK_WINDOW_PRIVATE = 2048
  NK_WINDOW_DYNAMIC = 2048
  NK_WINDOW_ROM = 4096
  NK_WINDOW_NOT_INTERACTIVE = 5120
  NK_WINDOW_HIDDEN = 8192
  NK_WINDOW_CLOSED = 16384
  NK_WINDOW_MINIMIZED = 32768
  NK_WINDOW_REMOVE_ROM = 65536
end enum
