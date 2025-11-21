using Godot;
using System;

public partial class Main : Node2D
{
    public CharacterBody2D Player = null;
    public Node BulletManager = null;




    public override void _Ready()
    {
        Player = GetNode<CharacterBody2D>("Player");
        BulletManager = GetNode<Node>("BulletManager");

    }

    public void OnBulletFired(Area2D bullet)
    {      
    BulletManager.AddChild(bullet);
    }
    
}
