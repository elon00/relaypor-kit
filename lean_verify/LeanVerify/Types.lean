-- Grounded in relaypor-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def relaypor_kitUnitCostWei : Nat := 100000
def relaypor_kitMaxCap : Nat := 10000
def relaypor_kitDecimals : Nat := 18
inductive RelayporKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
