-- Grounded in sphincs-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sphincs_gateUnitCostWei : Nat := 100000
def sphincs_gateMaxCap : Nat := 10000
def sphincs_gateDecimals : Nat := 18
inductive SphincsGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
