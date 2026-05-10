OnUpdate {
    Var dx = 0.0
    Var dz = 0.0
    Var is_moving = false
    
    # 收集输入方向
    if KeyDown("w") { dz = 1.0; is_moving = true }
    if KeyDown("s") { dz = -1.0;  is_moving = true }
    if KeyDown("a") { dx = -1.0; is_moving = true }
    if KeyDown("d") { dx = 1.0;  is_moving = true }
    
    if is_moving {
        if !is_walking {
            Var success = Anim.Play("Walk") 
            if success {
                Anim.SetLooping(true)
                Anim.SetSpeed(1.2) 
            }
            is_walking = true
        }
        
        # 转向
        LookTowards(dx, dz)
        
        # 移动 (修改为分离参数传入，规避脚本 VM 对对象的解析问题)
        # 车头已经对准了方向，所以只要让它沿着自身的 Z 轴（正前方）走就行
        Var move_speed = 5.0 # 确保这里有值
        Var dist = 1.0 * move_speed * Time.DeltaTime
        
        Move(0.0, 0.0, dist) # X=0, Y=0, Z=dist
        
    } else {
        if is_walking {
            Anim.Stop() 
            is_walking = false
        }
    }
}