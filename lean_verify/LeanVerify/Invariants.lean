import LeanVerify.Transitions
namespace LeanVerify
def bolivia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bolivia_sovereign_aiQuotaCap
end LeanVerify
