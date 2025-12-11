extends Node
class_name DarkGothicThemeCreator

# ===========================================================
#  STYLEBOX HELPERS – MODERN DARK UI (Godot 4.5 SAFE)
# ===========================================================

func box(bg: Color, border: Color, border_w := 1, radius := 10, pad := 6) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.set_border_width_all(border_w)
	sb.border_color = border

	sb.corner_radius_top_left = radius
	sb.corner_radius_top_right = radius
	sb.corner_radius_bottom_left = radius
	sb.corner_radius_bottom_right = radius

	sb.content_margin_left = pad
	sb.content_margin_right = pad
	sb.content_margin_top = pad
	sb.content_margin_bottom = pad
	return sb


func box_shadow(
	bg: Color,
	border: Color,
	border_w := 1,
	radius := 10,
	pad := 6,
	shadow_color := Color(0,0,0,0.45),
	shadow_size := 8,
	shadow_offset := Vector2(0,4)
) -> StyleBoxFlat:

	var sb := box(bg, border, border_w, radius, pad)
	sb.shadow_color = shadow_color
	sb.shadow_size = shadow_size
	sb.shadow_offset = shadow_offset
	return sb


# ===========================================================
#                       MAIN THEME
# ===========================================================

func _ready():
	var theme := Theme.new()

	# PALETA GÓTICA MODERNA
	var BG         := Color8(10, 8, 14)
	var PANEL_DARK := Color8(18, 16, 25)
	var PANEL_ALT  := Color8(26, 22, 35)

	var PURPLE     := Color(0.263, 0.129, 0.392)
	var PURPLE_HI  := PURPLE.lerp(Color(1,1,1), 0.45)
	var PURPLE_LO  := PURPLE.lerp(Color(0,0,0), 0.45)

	var TEXT       := Color8(235, 230, 240)
	var TEXT_MUTE  := Color8(165, 160, 175)
	var BORDER     := Color8(55, 45, 75)

	theme.set_color("background_color", "CanvasItem", BG)


	# ===========================================================
	# LABEL
	# ===========================================================
	theme.set_color("font_color", "Label", TEXT)


	# ===========================================================
	# BUTTONS – MODERN PURPLE GOTHIC
	# ===========================================================
	var btn_normal   := box_shadow(PANEL_ALT, BORDER, 1, 12, 12, Color(0,0,0,0.55), 10, Vector2(0,4))
	var btn_hover    := box_shadow(PANEL_ALT.lerp(PURPLE,0.3), PURPLE_HI, 1, 12, 12, Color(0,0,0,0.45), 12, Vector2(0,4))
	var btn_pressed  := box_shadow(PURPLE_LO, PURPLE_HI, 1, 12, 12, Color(0,0,0,0.65), 6, Vector2(0,2))
	var btn_disabled := box(PANEL_DARK, BORDER, 1, 12, 12)

	theme.set_stylebox("normal",   "Button", btn_normal)
	theme.set_stylebox("hover",    "Button", btn_hover)
	theme.set_stylebox("pressed",  "Button", btn_pressed)
	theme.set_stylebox("disabled", "Button", btn_disabled)

	theme.set_color("font_color",         "Button", TEXT)
	theme.set_color("font_hover_color",   "Button", PURPLE_HI)
	theme.set_color("font_disabled_color","Button", TEXT_MUTE)


	# ===========================================================
	# OPTIONBUTTON
	# ===========================================================
	theme.set_stylebox("normal",  "OptionButton", btn_normal)
	theme.set_stylebox("hover",   "OptionButton", btn_hover)
	theme.set_stylebox("pressed", "OptionButton", btn_pressed)
	theme.set_stylebox("focus",   "OptionButton", btn_hover)
	theme.set_color("font_color", "OptionButton", TEXT)


	# ===========================================================
	# CHECKBOX / CHECKBUTTON (somente texto estilizado)
	# ===========================================================

	var empty := StyleBoxFlat.new()
	empty.set_border_width_all(0)
	empty.bg_color = Color(0,0,0,0)

	for cls in ["CheckBox", "CheckButton"]:
		theme.set_stylebox("normal",  cls, empty)
		theme.set_stylebox("hover",   cls, empty)
		theme.set_stylebox("pressed", cls, empty)
		theme.set_stylebox("disabled",cls, empty)

		theme.set_color("font_color",      cls, TEXT)
		theme.set_color("font_hover_color",cls, PURPLE_HI)


	# ===========================================================
	# LINEEDIT / TEXTEDIT
	# ===========================================================

	var line_bg   := box(PANEL_ALT, BORDER, 1, 8, 8)
	var line_focus:= box(PANEL_ALT, PURPLE_HI, 1, 8, 8)

	theme.set_stylebox("normal","LineEdit", line_bg)
	theme.set_stylebox("focus", "LineEdit", line_focus)

	theme.set_color("font_color","LineEdit", TEXT)
	theme.set_color("caret_color","LineEdit", PURPLE_HI)
	theme.set_color("selection_color","LineEdit", PURPLE_HI.darkened(0.4))

	theme.set_stylebox("normal","TextEdit", line_bg)
	theme.set_stylebox("focus", "TextEdit", line_focus)
	theme.set_color("font_color","TextEdit", TEXT)


	# ===========================================================
	# PANEL / PANELCONTAINER – MODERNO COM SOMBRA ELEGANTE
	# ===========================================================

	var panel_bg := box_shadow(PANEL_DARK, BORDER, 1, 14, 14, Color(0,0,0,0.6), 20, Vector2(0,6))
	theme.set_stylebox("panel","Panel", panel_bg)
	theme.set_stylebox("panel","PanelContainer", panel_bg)


	# ===========================================================
	# SLIDERS
	# ===========================================================

	var slider_bg   := box(PANEL_ALT, BORDER, 1, 999, 4)
	var slider_grab := box(PURPLE, PURPLE_HI, 1, 999, 6)

	for cls in ["HSlider","VSlider"]:
		theme.set_stylebox("slider",       cls, slider_bg)
		theme.set_stylebox("grabber",      cls, slider_grab)
		theme.set_stylebox("grabber_area", cls, slider_bg)


	# ===========================================================
	# SCROLLBARS
	# ===========================================================

	var sb_bg     := box(PANEL_ALT, BORDER, 1, 6, 2)
	var sb_handle := box(PURPLE, PURPLE_HI, 1, 6, 2)

	for cls in ["VScrollBar","HScrollBar"]:
		theme.set_stylebox("scroll",         cls, sb_bg)
		theme.set_stylebox("grabber",        cls, sb_handle)
		theme.set_stylebox("grabber_hover",  cls, sb_handle)
		theme.set_stylebox("grabber_pressed",cls, sb_handle)


	# ===========================================================
	# POPUP MENU
	# ===========================================================

	var popup_bg := box_shadow(PANEL_DARK, BORDER, 1, 10, 10, Color(0,0,0,0.55), 14, Vector2(0,4))
	theme.set_stylebox("panel","PopupMenu", popup_bg)
	theme.set_color("font_color","PopupMenu", TEXT)


	# ===========================================================
	# TABS – MODERN PILL STYLE (COM SOMBRA ELEGANTE)
	# ===========================================================

	var tab_sel := box_shadow(PANEL_ALT.lerp(PURPLE,0.3), PURPLE_HI, 1, 16, 10, Color(0,0,0,0.5), 10, Vector2(0,4))
	var tab_uns := box_shadow(PANEL_DARK, BORDER, 1, 16, 10, Color(0,0,0,0.4), 10, Vector2(0,4))
	var tab_hov := box_shadow(PANEL_ALT.lerp(PURPLE,0.15), PURPLE_HI, 1, 16, 10, Color(0,0,0,0.45), 10, Vector2(0,4))

	for cls in ["TabBar", "TabContainer"]:
		theme.set_stylebox("tab_selected", cls, tab_sel)
		theme.set_stylebox("tab_unselected", cls, tab_uns)
		theme.set_stylebox("tab_hovered", cls, tab_hov)
		theme.set_stylebox("tab_disabled", cls, tab_uns)

		theme.set_color("font_color",        cls, TEXT)
		theme.set_color("font_hovered_color",cls, PURPLE_HI)
		theme.set_color("font_selected_color",cls, PURPLE_HI)

		theme.set_constant("h_separation", cls, 16)
		theme.set_constant("side_margin",  cls, 18)
		theme.set_constant("icon_separation", cls, 6)

	# Painel interno do TabContainer
	theme.set_stylebox("panel", "TabContainer", panel_bg)


	# ===========================================================
	# SAVE THEME
	# ===========================================================
	var path := "res://__ui/themes/tema-v4.tres"
	var ok := ResourceSaver.save(theme, path)

	if ok == OK:
		print("💜 Tema gótico moderno salvo em:", path)
	else:
		push_error("Falha ao salvar tema:", ok)

	get_tree().quit()
