extends Node3D

@export var begin      : AudioStreamPlayer
@export var end        : AudioStreamPlayer
@export var bush       : AudioStreamPlayer
@export var objective1 : Label
@export var objective15: Label
@export var objective2 : Label
@export var objective3 : Label
@export var objective4 : Label
@export var objective5 : Label
@export var objective6 : Label
@export var objective7 : Label
@export var objective8 : Label
@export var dale       : Label
@export var dale10     : Label
@export var dale11     : Label
@export var dale12     : Label
@export var dale20     : Label
@export var dale21     : Label
@export var dale22     : Label
@export var dale30     : Label
@export var dale31     : Label
@export var dale32     : Label
@export var conf1      : Label
@export var conf2      : Label
@export var conf3      : Label
@export var conf4      : Label
@export var conf5      : Label
@export var end1       : Label
@export var end2       : Label
@export var end3       : Label
@export var tobe       : Label
@export var chair      : StaticBody3D
@export var knife1     : StaticBody3D
@export var tool1      : StaticBody3D
@export var screen     : MeshInstance2D
@export var hours      : Label
@export var camera1    : Label
@export var camera2    : Label
@export var bedbed     : Label
@export var gojo       : WorldEnvironment
@export var tree       : AnimationPlayer
@export var light      : AnimationPlayer
var timer = 5
var  K =0
var J = 0
var L = 0
var I = 0

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_E) or Input.is_key_pressed(KEY_I) or Input.is_key_pressed(KEY_K) or Input.is_key_pressed(KEY_J) or Input.is_key_pressed(KEY_L):
		$"../clickclick".play()

func _physics_process(_delta: float) -> void:
	
	if timer == 0 :
		gojo.current_time = 8.000
		if objective1:
			objective1.visible = true
			objective1.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective1, "visible_ratio",1.5,2.0)
		if objective2:
			objective2.visible = false
			objective2.visible_ratio = 0.0
		if objective3:
			objective3.visible = false
			objective3.visible_ratio = 0.0
		if objective4:
			objective4.visible = false
			objective4.visible_ratio = 0.0
	
	elif timer == 1 :

		if objective1:
			objective1.visible = false
			objective1.visible_ratio = 0.0
			
		if objective15:
			objective15.visible = true
			objective15.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective15, "visible_ratio",1.5,2.0)
			
		if objective3:
			objective3.visible = false
			objective3.visible_ratio = 0.0
		if objective4:
			objective4.visible = false
			objective4.visible_ratio = 0.0
			
	elif timer == 1.5 :

		if objective1:
			objective1.visible = false
			objective1.visible_ratio = 0.0
			
		if objective15:
			objective15.visible = false
			objective15.visible_ratio = 0.0
		if objective2:
			objective2.visible = true
			objective2.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective2, "visible_ratio",1.5,2.0)
		if objective3:
			objective3.visible = false
			objective3.visible_ratio = 0.0
		if objective4:
			objective4.visible = false
			objective4.visible_ratio = 0.0
			
			

	elif timer == 2:
		if objective1:
			objective1.visible = false
			objective1.visible_ratio = 0.0
			
		if objective2:
			objective2.visible = false
			objective2.visible_ratio = 0.0

		if objective3:
			objective3.visible = true
			objective3.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective3, "visible_ratio",1.5,2.0)
			
		if objective4:
			objective4.visible = false
			objective4.visible_ratio = 0.0
		
			
	elif timer == 3 and chair.chair1 == 1 and K == 0 and J == 0 and L == 0 and I == 0:


		if objective1:
			objective1.visible = false
			objective1.visible_ratio = 0.0
			
		if objective2:
			objective2.visible = false
			objective2.visible_ratio = 0.0
		
			
		if objective3:
			objective3.visible = false
			objective3.visible_ratio = 0.0
			
			
		if objective4:
			objective4.visible = true
			objective4.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective4, "visible_ratio",1.5,2.0)
			begin.play()
		if Input.is_key_pressed(KEY_I):
			I = 1


	elif timer == 3 and K == 0 and J == 0 and L == 0 and I == 1:
		
		if dale:
			dale.visible = true
			var tween = create_tween()
			tween.tween_property(dale,"visible_ratio",1.5,1.0)
			
		if dale10:
			dale10.visible = true
			var tween = create_tween()
			tween.tween_property(dale10,"visible_ratio",1.5,6.0)
			
		if dale11:
			dale11.visible = true
			var tween = create_tween()
			tween.tween_property(dale11,"visible_ratio",1.5,6.0)
			
		if dale12:
			dale12.visible = true
			var tween = create_tween()
			tween.tween_property(dale12,"visible_ratio",1.5,6.0)
			
		if Input.is_key_pressed(KEY_K):
			K = 1
			print("you pressed K")
			
		if Input.is_key_pressed(KEY_J):
			J = 1
			
	elif timer == 3 and K ==1 and J ==0 and L ==0 :

		
		if dale10:
			dale10.visible = false
			dale10.visible_ratio = 0.0
			
		if dale11:
			dale11.visible = false
			dale11.visible_ratio = 0.0
			
		if dale12:
			dale12.visible = false
			dale12.visible_ratio = 0.0
		
		
		
		if dale20:
			dale20.visible = true
			var tween = create_tween()
			tween.tween_property(dale20,"visible_ratio",1.5,6.0)
			
		if dale21:
			dale21.visible = true
			var tween = create_tween()
			tween.tween_property(dale21,"visible_ratio",1.5,6.0)
			
		if dale22:
			dale22.visible = true
			var tween = create_tween()
			tween.tween_property(dale22,"visible_ratio",1.5,6.0)
			
		if Input.is_key_pressed(KEY_K):
			K=2
			print("you pressed K")
		if Input.is_key_pressed(KEY_J):
			K=2
		
	elif timer == 3 and K ==0 and J ==1 and L ==0 :

		if dale10:
			dale10.visible = false
			dale10.visible_ratio = 0.0
			
		if dale11:
			dale11.visible = false
			dale11.visible_ratio = 0.0
			
		if dale12:
			dale12.visible = false
			dale12.visible_ratio = 0.0
		
		
		
		if dale30:
			dale30.visible = true
			var tween = create_tween()
			tween.tween_property(dale30,"visible_ratio",1.5,6.0)
			
		if dale31:
			dale31.visible = true
			var tween = create_tween()
			tween.tween_property(dale31,"visible_ratio",1.5,6.0)
		
		if dale32:
			dale32.visible = true
			var tween = create_tween()
			tween.tween_property(dale32,"visible_ratio",1.5,6.0)
			
		if Input.is_key_pressed(KEY_K):
			J = 2
	
		if Input.is_key_pressed(KEY_J):
			J = 2
			
	elif timer == 3 and K ==0 and J ==2 and L ==0 and I == 1:

			
		if dale20:
			dale20.visible = false
			dale20.visible_ratio = 0.0
				
		if dale21:
			dale21.visible = false
			dale21.visible_ratio = 0.0
			
		if dale22:
			dale22.visible = false
			dale22.visible_ratio = 0.0
		
		if dale30:
			dale30.visible = false
			dale30.visible_ratio = 0.0
			
		if dale31:
			dale31.visible = false
			dale31.visible_ratio = 0.0
				
		if dale32:
			dale32.visible = false
			dale32.visible_ratio = 0.0
		
		if dale:
			dale.visible = false
			dale.visible_ratio = 0.0
			
		if screen:
			screen.visible = true
			
		if hours:
			hours.visible = true
			var tween = create_tween()
			tween.tween_property(hours,"visible_ratio",1.5,0.5)
			
		if Input.is_key_pressed(KEY_I):
			I = 2
			if screen:
				screen.visible = false
		
			if hours:
				hours.visible = false
				hours.visible_ratio = 0.0
			
	elif timer == 3 and K ==2 and J ==0 and L ==0 and I == 1:

			
			
		if dale20:
			dale20.visible = false
			dale20.visible_ratio = 0.0
				
		if dale21:
			dale21.visible = false
			dale21.visible_ratio = 0.0
			
		if dale22:
			dale22.visible = false
			dale22.visible_ratio = 0.0
		
		if dale30:
			dale30.visible = false
			dale30.visible_ratio = 0.0
			
		if dale31:
			dale31.visible = false
			dale31.visible_ratio = 0.0
				
		if dale32:
			dale32.visible = false
			dale32.visible_ratio = 0.0
		
		if dale:
			dale.visible = false
			dale.visible_ratio = 0.0
		end.play()
		if screen:
			screen.visible = true
			
		if hours:
			hours.visible = true
			var tween = create_tween()
			tween.tween_property(hours,"visible_ratio",1.5,0.5)
		
		if Input.is_key_pressed(KEY_I):
			I = 2
			if screen:
				screen.visible = false
		
			if hours:
				hours.visible = false
				hours.visible_ratio = 0.0
	
	elif timer == 3 and I == 2 and K == 2:
		
		gojo.current_time = 19.000
		end.stop()
		if screen:
			screen.visible = false
		
		if hours:
			hours.visible = false
			hours.visible_ratio = 0.0
		
		if camera1:
			camera1.visible = true
			var tween = create_tween()
			tween.tween_property(camera1,"visible_ratio",1.5,1.0)
			
		if Input.is_action_pressed("moveup"):
			camera1.visible = false
			timer = 4
	
	
	elif timer == 3 and I == 2 and J == 2:

		
		if screen:
			screen.visible = false
		
		if hours:
			hours.visible = false
			hours.visible_ratio = 0.0
		
		if camera2:
			camera2.visible = true
			var tween = create_tween()
			tween.tween_property(camera2,"visible_ratio",1.5,3.0)
			
		if Input.is_action_pressed("moveup"):
			camera2.visible = false
			timer = 4
		
	elif timer == 4 :

		if objective4:
			objective4.visible = false
			objective4.visible_ratio = 0.0
			
			
		if objective5:
			objective5.visible = true
			objective5.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective5, "visible_ratio",1.5,2.0)
			
	elif timer == 5 and tool1.tool == 0 and knife1.knife == 0:


		K = 0
		J = 0

		tree.play("SCARE")
		bush.play()
		light.play("lightssss_chapter2")
		if objective5:
			objective5.visible = false
			objective5.visible_ratio = 0.0


		if objective6:
			objective6.visible = true
			objective6.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective6, "visible_ratio",1.5,2.0)


	elif timer == 5 and tool1.tool == 1 and knife1.knife == 1:
		if objective6:
			objective6.visible = false
			objective6.visible_ratio = 0.0
		
		if objective7:
			objective7.visible = true
			objective7.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(objective7, "visible_ratio",1.5,2.0)
		
		if conf1 and K == 0:
			conf1.visible = true
			conf1.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(conf1, "visible_ratio",1.5, 5.0)
			if Input.is_key_pressed(KEY_K):
				K = 1
		
		if conf2 and K == 1:
			conf1.visible = false
			conf1.visible_ratio = 0.0
			conf2.visible = true
			conf2.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(conf2, "visible_ratio",1.5,5.0)
			if Input.is_key_pressed(KEY_J):
				K = 2
		
		if conf3 and K == 2:
			conf2.visible = false
			conf2.visible_ratio = 0.0
			conf3.visible = true
			conf3.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(conf3, "visible_ratio",1.5,5.0)
			if Input.is_key_pressed(KEY_K):
				K = 3


		if conf4 and K == 3:
			conf3.visible = false
			conf3.visible_ratio = 0.0
			conf4.visible = true
			conf4.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(conf4, "visible_ratio",1.5,5.0)
			if Input.is_key_pressed(KEY_J):
				K = 4


		if conf5 and K == 4:
			conf4.visible = false
			conf4.visible_ratio = 0.0
			conf5.visible = true
			conf5.visible_ratio = 0.0
			var tween = create_tween()
			tween.tween_property(conf5, "visible_ratio",1.5,5.0)
			if Input.is_key_pressed(KEY_K):
				print ("KKK")
				timer = 6
				K = 0
				knife1.knife = 0
				print (timer)
				conf5.visible = false
				conf5.visible_ratio = 0.0
				tree.stop()
				bush.stop()
				light.stop()


#	elif timer == 6:
#		
#		if conf5:
#			conf5.visible = false
#			conf5.visible_ratio = 0.0
#		

#		if objective8:
#			objective8.visible = true
#			objective8.visible_ratio = 0.0
#			var tween = create_tween()
#			tween.tween_property(objective8, "visible_ratio",1.5,2.0)

#		if objective7:
#			objective7.visible = false
#			objective7.visible_ratio = 0.0
#		
#		if objective6:
#			objective6.visible = false
#			objective6.visible_ratio = 0.0
#		
#	elif timer == 7:
#		if objective8:
#			objective8.visible = false
#			objective8.visible_ratio = 0.0
#			
#		if bedbed:
#			bedbed.visible = false
#			bedbed.visible_ratio = 0.0
#		
#		if screen:
#			screen.visible = true
#		
#		
#		
#		if K == 4:
#			end1.visible = true
#			end1.visible_ratio = 0.0
#			end2.visible = false
#			end2.visible_ratio = 0.0
#			var tween = create_tween()
#			tween.tween_property(end1, "visible_ratio",1.5,2.0)
#			if Input.is_key_pressed(KEY_J):
#				K = 5
#		
#		if K== 5:
#			end1.visible = false
#			end1.visible_ratio = 0.0
#			end2.visible = true
#			end2.visible_ratio = 0.0
#			var tween = create_tween()
#			tween.tween_property(end2, "visible_ratio",1.5,2.0)
#			if Input.is_key_pressed(KEY_L):
#				K = 6
#		
#		if K == 6:
#			end2.visible = false
#			end2.visible_ratio = 0.0
#			end3.visible = true
#			end3.visible_ratio = 0.0
#			var tween = create_tween()
#			tween.tween_property(end3, "visible_ratio",1.5,2.0)
#			tobe.visible = true
#			tobe.visible_ratio = 1.0
