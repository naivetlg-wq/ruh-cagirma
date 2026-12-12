extends Control
## Demo sonu ekranı ve tekrar oynama seçeneği.

func _ready() -> void:
	theme = UITheme.get_theme()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_tree().paused = false

	var bd := MenuBackdrop.new(false)
	add_child(bd)

	var box := VBoxContainer.new()
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	box.offset_left = 110
	box.offset_right = -110
	box.offset_top = 300
	box.offset_bottom = -220
	box.add_theme_constant_override("separation", 34)
	add_child(box)

	var title := UITheme.label(Loc.t("end_title"), 96, Color(0.9, 0.5, 0.28), UITheme.FONT_TITLE)
	title.add_theme_color_override("font_shadow_color", Color(0.7, 0.1, 0.02, 0.55))
	title.add_theme_constant_override("shadow_outline_size", 30)
	box.add_child(title)

	box.add_child(UITheme.label(Loc.t("end_sub"), 56, UITheme.COL_TEXT, UITheme.FONT_ITALIC))

	var r: Dictionary = SceneRouter.last_result
	var info: String = Loc.t("end_stats") % [str(r.get("ruh", "?")), int(r.get("sorular", 0)), int(r.get("olaylar", 0))]
	box.add_child(UITheme.label(info, 46, UITheme.COL_DIM))
	if r.get("yeni_kilit", false):
		var un := UITheme.label(Loc.t("unlocked") % str(SpiritContent.SPIRITS[Loc.lang]["gizli"]["ad"]), 52, Color(1.0, 0.35, 0.3), UITheme.FONT_TITLE)
		box.add_child(un)
		AudioManager.play_sfx("demonic_laugh.ogg", -6.0)
	else:
		var left := SpiritContent.UNLOCK_SEANCES - SpiritMemory.completed_seances()
		if left > 0:
			box.add_child(UITheme.label(Loc.t("seances_left") % left, 38, Color(0.6, 0.3, 0.28), UITheme.FONT_ITALIC))

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(spacer)

	box.add_child(UITheme.label(Loc.t("full_version"), 38, Color(0.6, 0.54, 0.48), UITheme.FONT_ITALIC))

	var again := UITheme.button(Loc.t("again"), 150)
	again.add_theme_font_size_override("font_size", 56)
	again.pressed.connect(func() -> void: SceneRouter.go(SceneRouter.SPIRIT_SELECT, 0.8, 1.0))
	box.add_child(again)

	var menu := UITheme.button(Loc.t("main_menu"))
	menu.pressed.connect(func() -> void: SceneRouter.go(SceneRouter.MENU))
	box.add_child(menu)

	AudioManager.play_music("menu_theme.ogg", 3.0, -4.0)
	AudioManager.play_loop("wind", "wind_loop.ogg", -16.0, 2.0)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		SceneRouter.go(SceneRouter.MENU)
