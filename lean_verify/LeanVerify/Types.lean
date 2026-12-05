-- Grounded in keyguard-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def keyguard_gateUnitCostWei : Nat := 100000
def keyguard_gateMaxCap : Nat := 10000
def keyguard_gateDecimals : Nat := 18
inductive KeyguardGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
