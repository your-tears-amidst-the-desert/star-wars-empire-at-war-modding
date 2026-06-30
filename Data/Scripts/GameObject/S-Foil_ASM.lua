--Bullshit(TM) by La Dame Des Araignees
--Derivative of code free released by Kad Venku, muchas gracias

require("PGBase")
require("PGStateMachine")
require("PGStoryMode")
require("PGSpawnUnits")

function Definitions()
    Define_State("State_Init", State_Init)
    Define_State("State_Idle_Flight", State_Idle_Flight)
    Define_State("State_In_Combat", State_In_Combat)

    Deploy_Animation = "deploy"
    Undeploy_Animation = "undeploy"

    Wings_Are_S_Foils = true
    Ship_In_Combat = false

    Wing_Min_Open_Time=8.0;
    Wing_Min_Closed_Time=3.0;
end

function State_Init(message)
    if message == OnEnter then
        if Get_Game_Mode() ~= "Space" then
            ScriptExit()
        end
    
        Sleep(2.0)
        Ship_In_Combat = Disengage_Combat_Mode(Object, Undeploy_Animation, Wings_Are_S_Foils)
        Set_Next_State("State_Idle_Flight")
    end
end

function State_Idle_Flight(message)
    if message == OnEnter then
        Object.Activate_Ability("TURBO", true)
        Sleep(Wing_Min_Closed_Time)
    elseif message == OnUpdate then
        if Object.Has_Attack_Target() then
            Set_Next_State("State_In_Combat")
        end
        if Object.Has_Ability("HUNT") and Object.Is_Ability_Active("HUNT") then
            Set_Next_State("State_In_Combat")
        end
    end
end

function State_In_Combat(message)
    if message == OnEnter then
        Object.Activate_Ability("TURBO", true)
        Sleep(Wing_Min_Closed_Time)
    elseif message == OnUpdate then
        if Object.Has_Attack_Target() then
            Set_Next_State("State_In_Combat")
        end
        if Object.Has_Ability("HUNT") and Object.Is_Ability_Active("HUNT") then
            Set_Next_State("State_In_Combat")
        end
    end
end

function Engage_Combat_Mode(ship, animation, unlock_weapons)
    ship.Play_Animation(animation, false, 0);
    --[[if unlock_weapons~=nil then
        ship.Prevent_All_Fire(false)
    end]]
    return true;
end

function cPlay_Animation(ship, animation, nbr)
    ship.Play_Animation(animation, false, nbr);
end

function Disengage_Combat_Mode(ship, animation, lock_weapons)
    ship.Play_Animation(animation, false, 0);
    --[[if lock_weapons~=nil then
        ship.Prevent_All_Fire(true)
    end]]
    return false;
end