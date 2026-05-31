// Subclass of UIAdventOperations that strips out strategy-layer dependencies
// so it can be safely pushed onto the screen stack during tactical missions.
class UIDarkEventsTactical extends UIAdventOperations;

// Override InitScreen to skip the HQPRES camera/map calls.
// BuildScreen() reads only from XComGameState_HeadquartersAlien and
// XComGameState_DarkEvent, both of which exist in tactical.
simulated function InitScreen(XComPlayerController InitController, UIMovie InitMovie, optional name InitName)
{
    // Call the base UIX2SimpleScreen init, skipping UIAdventOperations' version
    // entirely to avoid HQPRES.StrategyMap2D references.
    super(UIX2SimpleScreen).InitScreen(InitController, InitMovie, InitName);

    BuildScreen(true);
}

// Override RefreshNav to use the tactical presentation layer's NavHelp
// instead of HQPRES.m_kAvengerHUD.NavHelp.
simulated function RefreshNav()
{
    local UINavigationHelp NavHelp;

    NavHelp = `PRES.GetNavHelp();
    if (NavHelp == none)
        return;

    NavHelp.ClearButtonHelp();
    NavHelp.AddBackButton(OnContinueClicked);

    if (ALIENHQ().ActiveDarkEvents.Length > 0)
    {
        if (bShowActiveEvents)
        {
            NavHelp.AddCenterHelp(m_strShowPendingButton,, FlipScreenMode);
        }
        else
        {
            NavHelp.AddCenterHelp(m_strShowActiveButton,, FlipScreenMode);
        }
    }
}

// Override CloseScreen to skip HQPRES strategy calls (UIStrategyPolicy,
// geoscape resume etc.) — just clear nav help and close.
simulated function CloseScreen()
{
    local UINavigationHelp NavHelp;

    NavHelp = `PRES.GetNavHelp();
    if (NavHelp != none)
        NavHelp.ClearButtonHelp();

    super(UIX2SimpleScreen).CloseScreen();
}

defaultproperties
{
    // Inherit the Flash package from UIAdventOperations so the same SWF is used.
    Package = "/ package/gfxDarkEvents/DarkEvents";
    bConsumeMouseEvents = true;
    DisplayTag = "UIDisplay_Council_DarkEvents"
    CameraTag = "UIDisplayCam_ResistanceScreen_ChosenEvents"
}
