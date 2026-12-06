import LeanVerify.Invariants
namespace LeanVerify
theorem pica_smart_aggregator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pica_smart_aggregatorMint st amt val = none := by
  simp [pica_smart_aggregatorMint, hLock]

theorem pica_smart_aggregator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pica_smart_aggregatorUnitCostWei) : pica_smart_aggregatorMint st amt val = none := by
  unfold pica_smart_aggregatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem pica_smart_aggregator_zero_owner_rejected (st : ContractState) :
    pica_smart_aggregatorAcceptOwner st 0 = none := by
  simp [pica_smart_aggregatorAcceptOwner]
end LeanVerify
