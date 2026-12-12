extends Control
## Ruh seçimi: KARA RUH, KAYIP RUH, BİLİNMEYEN ve kilitli GİZLİ VARLIK.

const ORDER := ["kara", "kayip", "bilinmeyen", "gizli"]


func _ready() -> void:
	theme = UITheme.get_theme()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(MenuBackdrop.new(true))

	var box := VBoxContainer.new()
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	box.offset_left = 70
	box.offset_right = -70
	box.offset_top = 150
	box.offset_bottom = -110
	box.add_theme_constant_override("separation", 22)
	add_child(box)

	var title := UITheme.label(Loc.t("sel_title"), UITheme.fit_size(Loc.t("sel_title"), 74, 940), Color(0.92, 0.58, 0.32), UITheme.FONT_TITLE)
	title.add_theme_color_override("font_shadow_color", Color(0.75, 0.12, 0.03, 0.5))
	title.add_theme_constant_override("shadow_outline_size", 24)
	box.add_child(title)

	for id in ORDER:
		box.add_child(_card(id))

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(spacer)

	var rnd := UITheme.button(Loc.t("sel_random"), 130)
	rnd.pressed.connect(func() -> void: _choose("rastgele"))
	box.add_child(rnd)
	var back := UITheme.button(Loc.t("back"), 110)
	back.pressed.connect(func() -> void: SceneRouter.go(SceneRouter.MENU, 0.5, 0.6))
	box.add_child(back)

	AudioManager.play_music("menu_theme.ogg", 2.0, -3.0)


func _card(id: String) -> Control:
	var d: Dictionary = SpiritContent.SPIRITS[Loc.lang][id]
	var unlocked := SpiritMemory.is_unlocked(id)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	var b := UITheme.button(d["ad"] if unlocked else Loc.t("locked") + "  ·  " + str(d["ad"]), 130)
	b.add_theme_font_size_override("font_size", 52)
	b.disabled = not unlocked
	if id == "gizli" and unlocked:
		b.add_theme_color_override("font_color", Color(1.0, 0.35, 0.3))
	b.pressed.connect(func() -> void: _choose(id))
	v.add_child(b)
	var info := ""
	if unlocked:
		info = str(d["aciklama"])
		var calls := SpiritMemory.calls(id)
		if calls > 0:
			info += "\n" + (Loc.t("called_1") if calls == 1 else Loc.t("called_n") % calls)
			if SpiritMemory.name_known(id):
				var nm: String = str(d.get("gercek_ad", "")) if id == "kara" else ("ZEYNEP" if SpiritMemory.get_text(id, "cinsiyet", "f") == "f" else "YUSUF")
				info += "  ·  " + Loc.t("know_name") % nm
	else:
		info = Loc.t("unlock_req") % [SpiritContent.UNLOCK_SEANCES, mini(SpiritMemory.completed_seances(), SpiritContent.UNLOCK_SEANCES), SpiritContent.UNLOCK_SEANCES]
	v.add_child(UITheme.label(info, 38, UITheme.COL_DIM, UITheme.FONT_ITALIC))
	return v


func _choose(id: String) -> void:
	SceneRouter.selected_spirit = id
	AudioManager.play_sfx("ui_bell.ogg", -4.0)
	AudioManager.stop_music(1.5)
	SceneRouter.go(SceneRouter.SEANCE, 1.2, 2.0)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		SceneRouter.go(SceneRouter.MENU, 0.5, 0.6)
