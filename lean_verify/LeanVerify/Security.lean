import LeanVerify.Invariants
namespace LeanVerify
theorem palestine_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : palestine_sovereign_aiExecute st n c sig = none := by
  simp [palestine_sovereign_aiExecute, hP]

theorem palestine_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    palestine_sovereign_aiExecute st n c false = none := by
  simp [palestine_sovereign_aiExecute]

theorem palestine_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : palestine_sovereign_aiExecute st n c sig = none := by
  unfold palestine_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
