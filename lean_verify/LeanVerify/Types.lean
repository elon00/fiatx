-- Grounded in fiatx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fiatxUnitCostWei : Nat := 1
def fiatxMaxCap : Nat := 10000
def fiatxDecimals : Nat := 9
inductive FiatxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
