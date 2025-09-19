extends Control


func item_popup(d : Rect2i, gubb_price : int, energy_price : int, oxygen_price : int,):
	$CanvasLayer/PopupPanel/PopUpPrices/VBoxContainer/Gubbar/Price.text = str(gubb_price)
	$CanvasLayer/PopupPanel/PopUpPrices/VBoxContainer/Energy/Price.text = str(energy_price)
	$CanvasLayer/PopupPanel/PopUpPrices/VBoxContainer/Oxygen/Price.text = str(oxygen_price)
	$CanvasLayer/PopupPanel.popup(Rect2i(Vector2i(d.position.x, d.position.y - d.size.y), $%PopupPanel.size))
func item_popup_hide():
	$CanvasLayer/PopupPanel.hide()
