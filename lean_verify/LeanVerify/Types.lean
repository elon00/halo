-- Grounded in halo (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def haloUnitCostWei : Nat := 1
def haloMaxCap : Nat := 10000
def haloDecimals : Nat := 9
inductive HaloErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
