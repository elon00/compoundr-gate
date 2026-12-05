import LeanVerify.Correctness
namespace LeanVerify
def compoundr_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compoundr_gateMint compoundr_gateInit 2 (2 * compoundr_gateUnitCostWei)).isSome = true := by decide
example : compoundr_gateMint { compoundr_gateInit with locked := 2 } 1 compoundr_gateUnitCostWei = none := by decide
example : compoundr_gateAcceptOwner compoundr_gateInit 0 = none := by decide
end LeanVerify
