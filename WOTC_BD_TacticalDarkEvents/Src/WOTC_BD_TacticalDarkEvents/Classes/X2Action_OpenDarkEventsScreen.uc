class X2Action_OpenDarkEventsScreen extends X2Action;

simulated state Executing
{
    simulated function BeginState(name PrevStateName)
    {
        local XComPresentationLayer     Pres;
        local UIAdventOperations        Screen;
        local class<UIAdventOperations> ScreenClass;

        Pres = `PRES;

        if (Pres != none && !Pres.ScreenStack.IsInStack(class'UIDarkEventsTactical'))
        {
            if (class'X2DownloadableContentInfo_WOTC_BD_TacticalDarkEvents'.static.IsModLoaded('GrimHorizonFix'))
            {
                ScreenClass = class<UIAdventOperations>(DynamicLoadObject("GrimHorizonFix.UIAdventOperations_LW", class'Class'));
            }

            if (ScreenClass == none)
            {
                ScreenClass = class'UIDarkEventsTactical';
            }

            Screen = Pres.Spawn(ScreenClass, Pres);
            Screen.bShowActiveEvents = true;
            Pres.ScreenStack.Push(Screen);
        }

        CompleteAction();
    }
}
