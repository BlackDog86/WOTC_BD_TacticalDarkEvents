class X2DownloadableContentInfo_WOTC_BD_TacticalDarkEvents extends X2DownloadableContentInfo;

static event OnPostTemplatesCreated()
{
    local X2CharacterTemplateManager    CharMgr;
    local X2DataTemplate                DataTemplate;
    local X2CharacterTemplate           CharTemplate;

    CharMgr = class'X2CharacterTemplateManager'.static.GetCharacterTemplateManager();

    foreach CharMgr.IterateTemplates(DataTemplate, none)
    {
        CharTemplate = X2CharacterTemplate(DataTemplate);
        if (CharTemplate == none)
            continue;
        if (!CharTemplate.bIsSoldier)
            continue;
        if (CharTemplate.Abilities.Find('DarkEventsButton') != INDEX_NONE)
            continue;
        CharTemplate.Abilities.AddItem('DarkEventsButton');
    }
}

static function bool IsModLoaded(name DLCName)
{
    local XComOnlineEventMgr    EventManager;
    local int                   Index;
    EventManager = `ONLINEEVENTMGR;
    for(Index = EventManager.GetNumDLC() - 1; Index >= 0; Index--)  
    {
        if(EventManager.GetDLCNames(Index) == DLCName)  
        {
            return true;
        }
    }
    return false;
}