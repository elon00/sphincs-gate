import LeanVerify.Correctness
namespace LeanVerify
def sphincs_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sphincs_gateMint sphincs_gateInit 2 (2 * sphincs_gateUnitCostWei)).isSome = true := by decide
example : sphincs_gateMint { sphincs_gateInit with locked := 2 } 1 sphincs_gateUnitCostWei = none := by decide
example : sphincs_gateAcceptOwner sphincs_gateInit 0 = none := by decide
end LeanVerify
