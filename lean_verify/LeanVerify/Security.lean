import LeanVerify.Invariants
namespace LeanVerify
theorem sphincs_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sphincs_gateMint st amt val = none := by
  simp [sphincs_gateMint, hLock]

theorem sphincs_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sphincs_gateUnitCostWei) : sphincs_gateMint st amt val = none := by
  unfold sphincs_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem sphincs_gate_zero_owner_rejected (st : ContractState) :
    sphincs_gateAcceptOwner st 0 = none := by
  simp [sphincs_gateAcceptOwner]
end LeanVerify
