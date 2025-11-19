extends Node
class_name DarkGothicThemeCreator

# ==========================
# HELPERS
# ==========================
func make_flat(bg: Color, border: Color, border_width: int, radius: int, extra_margin := 4) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(border_width)
	sb.corner_radius_top_left = radius
	sb.corner_radius_top_right = radius
	sb.corner_radius_bottom_left = radius
	sb.corner_radius_bottom_right = radius
	sb.content_margin_left = extra_margin
	sb.content_margin_right = extra_margin
	sb.content_margin_top = 2
	sb.content_margin_bottom = 2
	return sb


func make_flat_deep(
		bg: Color,
		border: Color,
		border_width: int,
		radius: int,
		extra_margin := 4,
		shadow_size := 6,
		shadow_offset := Vector2(0, 3),
		shadow_color := Color(0, 0, 0, 0.55)
	) -> StyleBoxFlat:
	var sb := make_flat(bg, border, border_width, radius, extra_margin)
	sb.shadow_color = shadow_color
	sb.shadow_size = shadow_size
	sb.shadow_offset = shadow_offset
	return sb


func _ready() -> void:
	var theme := Theme.new()

	# ==========================
	# PALETA GÓTICA COM ROXO
	# ==========================
	var COLOR_BG          := Color8(5, 5, 8)                      # fundo quase preto
	var COLOR_PANEL       := Color8(14, 12, 20)                   # painel escuro
	var COLOR_PANEL_ALT   := Color8(20, 18, 28)                   # painel um pouco mais claro
	var COLOR_ACCENT      := Color(0.263, 0.129, 0.392)           # roxo principal
	var COLOR_ACCENT_SOFT := COLOR_ACCENT.lerp(Color(1, 1, 1), 0.18) # roxo mais claro
	var COLOR_ACCENT_HOVER:= COLOR_ACCENT.lerp(Color(1, 1, 1), 0.30) # hover
	var COLOR_ACCENT_PRES := COLOR_ACCENT.lerp(Color(0, 0, 0), 0.35) # pressionado
	var COLOR_TEXT        := Color8(238, 235, 245)                # quase branco com leve violeta
	var COLOR_TEXT_MUTED  := Color8(170, 166, 190)
	var COLOR_BORDER      := Color8(48, 40, 68)                   # borda escura
	var COLOR_FOCUS       := COLOR_ACCENT_SOFT                    # contorno de foco

	# ==========================
	# CONFIGURAÇÕES GERAIS
	# ==========================
	theme.set_color("font_color", "Label", COLOR_TEXT)
	theme.set_color("background_color", "CanvasItem", COLOR_BG)

	# ==========================
	# BUTTON (com sombra)
	# ==========================
	var btn_normal   := make_flat_deep(COLOR_PANEL_ALT, COLOR_BORDER, 1, 8, 12, 6, Vector2(0, 3))
	var btn_hover    := make_flat_deep(COLOR_PANEL_ALT.lerp(COLOR_ACCENT_SOFT, 0.35), COLOR_ACCENT_SOFT, 1, 8, 12, 8, Vector2(0, 4))
	var btn_pressed  := make_flat(COLOR_ACCENT_PRES, COLOR_ACCENT_SOFT, 1, 8, 12)
	var btn_disabled := make_flat(COLOR_PANEL, COLOR_BORDER, 1, 8, 12)
	var btn_focus    := make_flat_deep(COLOR_PANEL_ALT, COLOR_FOCUS, 2, 10, 12, 10, Vector2(0, 4), Color(0, 0, 0, 0.7))

	theme.set_stylebox("normal", "Button", btn_normal)
	theme.set_stylebox("hover", "Button", btn_hover)
	theme.set_stylebox("pressed", "Button", btn_pressed)
	theme.set_stylebox("disabled", "Button", btn_disabled)
	theme.set_stylebox("focus", "Button", btn_focus)

	theme.set_color("font_color", "Button", COLOR_TEXT)
	theme.set_color("font_hover_color", "Button", COLOR_ACCENT_HOVER)
	theme.set_color("font_disabled_color", "Button", COLOR_TEXT_MUTED)
	theme.set_constant("h_separation", "Button", 10)

	# ==========================
	# PANEL / PANELCONTAINER (com sombra)
	# ==========================
	var panel_sb := make_flat_deep(
		COLOR_PANEL,
		COLOR_BORDER,
		1,
		14,
		14,
		12,
		Vector2(0, 6),
		Color(0, 0, 0, 0.75)
	)
	theme.set_stylebox("panel", "Panel", panel_sb)
	theme.set_stylebox("panel", "PanelContainer", panel_sb)

	# ==========================
	# LINEEDIT / TEXTEDIT
	# ==========================
	var line_normal   := make_flat(Color8(10, 10, 14), COLOR_BORDER, 1, 6, 8)
	var line_focus    := make_flat(Color8(10, 10, 14), COLOR_ACCENT_SOFT, 1, 6, 8)
	var line_readonly := make_flat(COLOR_PANEL, COLOR_BORDER, 1, 6, 8)

	theme.set_stylebox("normal", "LineEdit", line_normal)
	theme.set_stylebox("focus", "LineEdit", line_focus)
	theme.set_stylebox("read_only", "LineEdit", line_readonly)
	theme.set_color("font_color", "LineEdit", COLOR_TEXT)
	theme.set_color("caret_color", "LineEdit", COLOR_ACCENT)
	theme.set_color("selection_color", "LineEdit", COLOR_ACCENT_SOFT.darkened(0.4))

	theme.set_stylebox("normal", "TextEdit", line_normal)
	theme.set_stylebox("focus", "TextEdit", line_focus)
	theme.set_color("font_color", "TextEdit", COLOR_TEXT)
	theme.set_color("selection_color", "TextEdit", COLOR_ACCENT_SOFT.darkened(0.4))

	# ==========================
	# SCROLLBARS
	# ==========================
	var sb_bg := make_flat(Color8(6, 6, 10, 160), Color(0, 0, 0, 0), 0, 4, 0)
	var sb_grab := make_flat_deep(COLOR_PANEL_ALT, COLOR_BORDER, 1, 4, 0, 5, Vector2(0, 2))
	var sb_grab_hover := make_flat_deep(COLOR_ACCENT_SOFT, COLOR_ACCENT_SOFT, 1, 4, 0, 7, Vector2(0, 3))

	for c in ["VScrollBar", "HScrollBar"]:
		theme.set_stylebox("scroll", c, sb_bg)
		theme.set_stylebox("grabber", c, sb_grab)
		theme.set_stylebox("grabber_hover", c, sb_grab_hover)
		theme.set_stylebox("grabber_pressed", c, sb_grab_hover)

	# ==========================
	# SLIDERS
	# ==========================
	var slider_bg := make_flat(Color8(18, 18, 26), COLOR_BORDER, 1, 999, 0)
	slider_bg.content_margin_left = 0
	slider_bg.content_margin_right = 0
	slider_bg.content_margin_top = 0
	slider_bg.content_margin_bottom = 0

	var slider_grab := make_flat_deep(COLOR_ACCENT, COLOR_ACCENT_SOFT, 1, 999, 0, 6, Vector2(0, 2))

	for c in ["HSlider", "VSlider"]:
		theme.set_stylebox("slider", c, slider_bg)
		theme.set_stylebox("grabber_area", c, StyleBoxEmpty.new())
		theme.set_stylebox("grabber", c, slider_grab)

	# ==========================
	# CHECKBOX / CHECKBUTTON
	# ==========================
	var check_box := StyleBoxFlat.new()
	check_box.bg_color = Color(0, 0, 0, 0)
	check_box.border_color = Color(0, 0, 0, 0)
	check_box.content_margin_left = 0
	check_box.content_margin_right = 0
	check_box.content_margin_top = 0
	check_box.content_margin_bottom = 0

	theme.set_stylebox("normal", "CheckBox", check_box)
	theme.set_stylebox("hover", "CheckBox", check_box)
	theme.set_stylebox("pressed", "CheckBox", check_box)
	theme.set_stylebox("disabled", "CheckBox", check_box)
	theme.set_color("font_color", "CheckBox", COLOR_TEXT)
	theme.set_color("font_hover_color", "CheckBox", COLOR_ACCENT_HOVER)

	theme.set_color("font_color", "CheckButton", COLOR_TEXT)
	theme.set_color("font_hover_color", "CheckButton", COLOR_ACCENT_HOVER)

	# ==========================
	# OPTIONBUTTON
	# ==========================
	var option_normal := make_flat_deep(COLOR_PANEL_ALT, COLOR_BORDER, 1, 8, 8, 5, Vector2(0, 3))
	var option_hover  := make_flat_deep(COLOR_PANEL_ALT.lerp(COLOR_ACCENT_SOFT, 0.25), COLOR_ACCENT_SOFT, 1, 8, 8, 7, Vector2(0, 4))

	theme.set_stylebox("normal", "OptionButton", option_normal)
	theme.set_stylebox("hover", "OptionButton", option_hover)
	theme.set_stylebox("pressed", "OptionButton", btn_pressed)
	theme.set_stylebox("focus", "OptionButton", btn_focus)
	theme.set_color("font_color", "OptionButton", COLOR_TEXT)

	# ==========================
	# TABS (TabBar + TabContainer)
	# ==========================

	# Painel de conteúdo das tabs (dentro do TabContainer)
	var tabs_panel := make_flat_deep(
		COLOR_PANEL,
		COLOR_BORDER,
		1,
		12,
		14,
		10,
		Vector2(0, 5),
		Color(0, 0, 0, 0.65)
	)
	theme.set_stylebox("panel", "TabContainer", tabs_panel)

	# Tabs visuais
	var tab_selected := make_flat_deep(
		COLOR_PANEL_ALT.lerp(COLOR_ACCENT, 0.35),
		COLOR_ACCENT_SOFT,
		1,
		10,
		12,
		8,
		Vector2(0, 2),
		Color(0, 0, 0, 0.6)
	)
	tab_selected.content_margin_top = 4
	tab_selected.content_margin_bottom = 4

	var tab_unselected := make_flat(
		Color8(14, 12, 20),
		COLOR_BORDER,
		1,
		10,
		12
	)
	tab_unselected.content_margin_top = 4
	tab_unselected.content_margin_bottom = 4

	var tab_hovered := make_flat_deep(
		COLOR_PANEL_ALT.lerp(COLOR_ACCENT_SOFT, 0.25),
		COLOR_ACCENT_SOFT,
		1,
		10,
		12,
		7,
		Vector2(0, 2),
		Color(0, 0, 0, 0.6)
	)
	tab_hovered.content_margin_top = 4
	tab_hovered.content_margin_bottom = 4

	# Aplicar nas duas classes para garantir
	for cls in ["TabBar", "TabContainer"]:
		theme.set_stylebox("tab_selected", cls, tab_selected)
		theme.set_stylebox("tab_unselected", cls, tab_unselected)
		theme.set_stylebox("tab_disabled", cls, tab_unselected)
		theme.set_stylebox("tab_hovered", cls, tab_hovered)

		theme.set_color("font_color", cls, COLOR_TEXT)
		theme.set_color("font_selected_color", cls, COLOR_ACCENT_HOVER)
		theme.set_color("font_hovered_color", cls, COLOR_ACCENT_HOVER)
		theme.set_color("font_disabled_color", cls, COLOR_TEXT_MUTED)

		theme.set_constant("h_separation", cls, 10)
		theme.set_constant("side_margin", cls, 12)
		theme.set_constant("icon_separation", cls, 6)

	# ==========================
	# SALVAR THEME
	# ==========================
	var save_path := "res://__ui/themes/tema_v2.tres"
	var err := ResourceSaver.save(theme, save_path)

	if err == OK:
		print("✅ Dark Gothic Theme (purple tabs) salvo em: ", save_path)
	else:
		push_error("Falha ao salvar theme: " + str(err))

	get_tree().quit()
