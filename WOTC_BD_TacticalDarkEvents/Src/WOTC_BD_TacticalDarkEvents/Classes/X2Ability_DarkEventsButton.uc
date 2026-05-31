class X2Ability_DarkEventsButton extends X2Ability;

static function array<X2DataTemplate> CreateTemplates()
{
    local array<X2DataTemplate> Templates;
    Templates.AddItem(CreateDarkEventsButtonAbility());
    return Templates;
}

static function X2AbilityTemplate CreateDarkEventsButtonAbility()
{
    local X2AbilityTemplate             Template;
    local X2AbilityCost_ActionPoints    ActionPointCost;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'DarkEventsButton');

    Template.RemoveTemplateAvailablility(Template.BITFIELD_GAMEAREA_Multiplayer);

    Template.Hostility = eHostility_Neutral;
    Template.bCommanderAbility = true;
    Template.bDontDisplayInAbilitySummary = true;
    Template.bCrossClassEligible = false;
    Template.bUniqueSource = true;
    Template.DisplayTargetHitChance = false;
    Template.ShotHUDPriority = 1000 + class'UIUtilities_Tactical'.const.PLACE_EVAC_PRIORITY;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;    
	Template.bBypassAbilityConfirm = true;
    Template.IconImage = "UILibrary_XPACK_Common.PerkIcons.UIPerk_chosendazed";
    Template.AbilitySourceName = 'eAbilitySource_Commander';

    ActionPointCost = new class'X2AbilityCost_ActionPoints';
    ActionPointCost.iNumPoints = 1;
    ActionPointCost.bFreeCost = true;
    Template.AbilityCosts.AddItem(ActionPointCost);

    Template.AbilityToHitCalc = default.DeadEye;
    Template.AbilityTargetStyle = default.SelfTarget;
    Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = BuildVisualization;

    return Template;
}

simulated function BuildVisualization(XComGameState VisualizeGameState)
{
    local VisualizationActionMetadata   ActionMetadata;
    local VisualizationActionMetadata   EmptyMetadata;
    local XComGameStateContext_Ability  Context;
    local XComGameStateHistory          History;

    History = `XCOMHISTORY;
    Context = XComGameStateContext_Ability(VisualizeGameState.GetContext());

    ActionMetadata = EmptyMetadata;
    ActionMetadata.StateObject_OldState = History.GetGameStateForObjectID(Context.InputContext.SourceObject.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
    ActionMetadata.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(Context.InputContext.SourceObject.ObjectID);
    ActionMetadata.VisualizeActor = History.GetVisualizer(Context.InputContext.SourceObject.ObjectID);

    class'X2Action_OpenDarkEventsScreen'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded);
}
