import LeanVerify.Correctness
namespace LeanVerify
def pica_smart_aggregatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pica_smart_aggregatorMint pica_smart_aggregatorInit 2 (2 * pica_smart_aggregatorUnitCostWei)).isSome = true := by decide
example : pica_smart_aggregatorMint { pica_smart_aggregatorInit with locked := 2 } 1 pica_smart_aggregatorUnitCostWei = none := by decide
example : pica_smart_aggregatorAcceptOwner pica_smart_aggregatorInit 0 = none := by decide
end LeanVerify
