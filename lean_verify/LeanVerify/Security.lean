import LeanVerify.Invariants
namespace LeanVerify
theorem algobharat_supplychain_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algobharat_supplychain_aiMint st amt val = none := by
  simp [algobharat_supplychain_aiMint, hLock]

theorem algobharat_supplychain_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algobharat_supplychain_aiUnitCostWei) : algobharat_supplychain_aiMint st amt val = none := by
  unfold algobharat_supplychain_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algobharat_supplychain_ai_zero_owner_rejected (st : ContractState) :
    algobharat_supplychain_aiAcceptOwner st 0 = none := by
  simp [algobharat_supplychain_aiAcceptOwner]
end LeanVerify
