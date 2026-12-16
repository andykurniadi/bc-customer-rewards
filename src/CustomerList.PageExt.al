pageextension 50101 CustomerList extends "Customer List"
{
    actions
    {
        addfirst("&Customer")
        {
            action(RewardLevels)
            {
                ApplicationArea = All;
                Caption = 'Reward Levels';
                Image = CustomerRating;
                ToolTip = 'Open the list of reward levels.';

                trigger OnAction();
                var
                    CustomerRewardsExtMgt: Codeunit "Customer Rewards Ext Mgt";
                begin
                    if CustomerRewardsExtMgt.IsCustomerRewardsActivated then
                        CustomerRewardsExtMgt.OpenRewardsLevelPage
                    else
                        CustomerRewardsExtMgt.OpenCustomerRewardsWizard;
                end;
            }
        }

        addfirst(Promoted)
        {
            actionref(RewardLevelsPromoted; RewardLevels)
            {
            }
        }
    }
}