-- Grounded in pica-smart-aggregator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pica_smart_aggregatorUnitCostWei : Nat := 100000
def pica_smart_aggregatorMaxCap : Nat := 10000
def pica_smart_aggregatorDecimals : Nat := 18
inductive PicaSmartAggregatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
