-- Grounded in saberx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def saberxUnitCostWei : Nat := 1
def saberxMaxCap : Nat := 10000
def saberxDecimals : Nat := 9
inductive SaberxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
