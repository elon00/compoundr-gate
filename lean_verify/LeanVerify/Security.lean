import LeanVerify.Invariants
namespace LeanVerify
theorem compoundr_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compoundr_gateMint st amt val = none := by
  simp [compoundr_gateMint, hLock]

theorem compoundr_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compoundr_gateUnitCostWei) : compoundr_gateMint st amt val = none := by
  unfold compoundr_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem compoundr_gate_zero_owner_rejected (st : ContractState) :
    compoundr_gateAcceptOwner st 0 = none := by
  simp [compoundr_gateAcceptOwner]
end LeanVerify
