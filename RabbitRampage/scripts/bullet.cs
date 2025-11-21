using Godot;
using System;

public partial class bullet : Area2D
{
    [Export]
    public int speed = 20;
    [Export]
    public int duration = 2;

    public Vector2 direction = Vector2.Zero;

    public override void _Ready()
    {
        Timer KillTimer = GetNode<Timer>("KillTimer");
        KillTimer.Start();
    }

    public  override void _PhysicsProcess(double delta)
    {
          
        if(direction != Vector2.Zero)
        {
           var velocity = direction * speed;
           GlobalPosition += velocity;
        }

        
    }
    public void OnKillTimerTimeout()
    {
        QueueFree();
    }

    public void Set_direction(Vector2 direction)
    {
        this.direction = direction;
        Rotation += direction.Angle();
    }
}
