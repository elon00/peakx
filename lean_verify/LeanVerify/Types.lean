-- Grounded in peakx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def peakxUnitCostWei : Nat := 1
def peakxMaxCap : Nat := 10000
def peakxDecimals : Nat := 9
inductive PeakxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
