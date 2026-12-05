-- Grounded in algobharat-supplychain-ai (contracts/ABSUPPLYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def algobharat_supplychain_aiUnitCostWei : Nat := 100000
def algobharat_supplychain_aiMaxCap : Nat := 10000
def algobharat_supplychain_aiDecimals : Nat := 9
inductive AlgobharatSupplychainAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
