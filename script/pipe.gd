#CREEN NÀY DÙNG ĐỂ GỌI PIPE LIÊN TỤC CHO MAIN_GAME
extends Area2D
signal hit
signal scored

func _on_body_entered(body: Node2D) -> void:
	hit.emit()


func _on_scro_area_body_entered(body: Node2D) -> void:
	scored.emit()
