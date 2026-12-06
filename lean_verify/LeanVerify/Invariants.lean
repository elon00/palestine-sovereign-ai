import LeanVerify.Transitions
namespace LeanVerify
def palestine_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= palestine_sovereign_aiQuotaCap
end LeanVerify
