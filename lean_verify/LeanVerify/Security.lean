import LeanVerify.Invariants
namespace LeanVerify
theorem bolivia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bolivia_sovereign_aiExecute st n c sig = none := by
  simp [bolivia_sovereign_aiExecute, hP]

theorem bolivia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bolivia_sovereign_aiExecute st n c false = none := by
  simp [bolivia_sovereign_aiExecute]

theorem bolivia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bolivia_sovereign_aiExecute st n c sig = none := by
  unfold bolivia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
