class UIScreenListener_DarkEventsTactical extends UIScreenListener;

var UIAdventOperations PendingScreen;

event OnInit(UIScreen Screen)
{
    if (`TACTICALGRI == none)
        return;

    if (!Screen.IsA('UIAdventOperations'))
        return;

    PendingScreen = UIAdventOperations(Screen);
    if (PendingScreen == none)
        return;

    PendingScreen.SetTimer(0.05f, false, nameof(ClearTitlePanel), self);
}

event OnReceiveFocus(UIScreen Screen)
{
    if (`TACTICALGRI == none)
        return;

    if (!Screen.IsA('UIAdventOperations'))
        return;

    PendingScreen = UIAdventOperations(Screen);
    if (PendingScreen == none)
        return;

    ClearTitlePanel();
}

simulated function ClearTitlePanel()
{
    if (PendingScreen == none)
        return;

    PendingScreen.MC.BeginFunctionOp("UpdateDarkEventData");
    PendingScreen.MC.QueueString(PendingScreen.m_strTitle);
    PendingScreen.MC.QueueString(PendingScreen.m_strTitleHelpActive);
    // Alien Facility countdown — empty
    PendingScreen.MC.QueueString("");
    PendingScreen.MC.QueueString("");
    PendingScreen.MC.QueueString("");
    // Retaliation countdown — empty
    PendingScreen.MC.QueueString("");
    PendingScreen.MC.QueueString("");
    PendingScreen.MC.QueueString("");
    PendingScreen.MC.EndOp();

    PendingScreen = none;
}

defaultproperties
{
    ScreenClass = none;
}
