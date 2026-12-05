import LeanVerify.Correctness
namespace LeanVerify
def algobharat_supplychain_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_supplychain_aiMint algobharat_supplychain_aiInit 2 (2 * algobharat_supplychain_aiUnitCostWei)).isSome = true := by decide
example : algobharat_supplychain_aiMint { algobharat_supplychain_aiInit with locked := 2 } 1 algobharat_supplychain_aiUnitCostWei = none := by decide
example : algobharat_supplychain_aiAcceptOwner algobharat_supplychain_aiInit 0 = none := by decide
end LeanVerify
