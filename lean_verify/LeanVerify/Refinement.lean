import LeanVerify.Correctness
namespace LeanVerify
def keyguard_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (keyguard_gateMint keyguard_gateInit 2 (2 * keyguard_gateUnitCostWei)).isSome = true := by decide
example : keyguard_gateMint { keyguard_gateInit with locked := 2 } 1 keyguard_gateUnitCostWei = none := by decide
example : keyguard_gateAcceptOwner keyguard_gateInit 0 = none := by decide
end LeanVerify
