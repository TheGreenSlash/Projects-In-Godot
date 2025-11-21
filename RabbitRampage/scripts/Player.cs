using Godot;
using System;
using System.Xml;

public partial class Player : CharacterBody2D
{
	[Export]
	public int _speed { get; set; } = 200;
    [Export]
    public PackedScene Bullet;

	[Export]
	public int reload_time = 1;
    [Signal] 
	public delegate void BulletFiredEventHandler(Area2D bullet);

	public Marker2D end_of_gun;
	public Marker2D gun_direction;
	public Timer reload_timer;
	public int bulletChamber = 4;
	


    public override void _Ready()
    {
		base._Ready();
        end_of_gun = GetNode<Marker2D>("EndOfGun");
		gun_direction = GetNode<Marker2D>("GunDirection");
		reload_timer = GetNode<Timer>("ReloadTimer");


    }


    public override void _Process(double delta)
	{
		var  movement_direction  = Vector2.Zero;
		

		if (Input.IsActionPressed("move_up"))
		{
			movement_direction.Y -= 1;
			
		}
		if (Input.IsActionPressed("move_down"))
		{
			movement_direction.Y += 1;
		}
		if (Input.IsActionPressed("move_left"))
		{
			movement_direction.X -= 1;
		}
		if (Input.IsActionPressed("move_right"))
		{
			movement_direction.X += 1;
		}

		if (movement_direction.Length() > 0)
		{
			movement_direction = movement_direction.Normalized() * _speed;
		}
		Position += movement_direction * (float)delta;
		LookAt(GetGlobalMousePosition());

	}


    public override void _UnhandledInput(InputEvent @event)
    {
        if (@event.IsActionReleased("shoot"))
		{
			
			shoot();
		}
    }


	public void shoot()
	{

		if (reload_timer.TimeLeft == 0)
		{
			

            bulletChamber -= 1;
			Area2D bullet_instance = (Area2D)Bullet.Instantiate();
			EmitSignal(SignalName.BulletFired, bullet_instance);

			bullet_instance.GlobalPosition = end_of_gun.GlobalPosition;

			var target = gun_direction.GlobalPosition;
			var direction_to_mouse = bullet_instance.GlobalPosition.DirectionTo(target).Normalized();
			bullet_instance.Call("Set_direction", direction_to_mouse);
			if (bulletChamber < 1)
			{
				reload_timer.Start(reload_time);
				bulletChamber = 4;
			}

		}

			
	}
	
}

