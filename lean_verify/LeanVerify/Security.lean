import LeanVerify.Invariants
namespace LeanVerify
theorem keyguard_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : keyguard_gateMint st amt val = none := by
  simp [keyguard_gateMint, hLock]

theorem keyguard_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * keyguard_gateUnitCostWei) : keyguard_gateMint st amt val = none := by
  unfold keyguard_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem keyguard_gate_zero_owner_rejected (st : ContractState) :
    keyguard_gateAcceptOwner st 0 = none := by
  simp [keyguard_gateAcceptOwner]
end LeanVerify
