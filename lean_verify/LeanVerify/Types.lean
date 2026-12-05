-- Grounded in gasless-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasless_kitUnitCostWei : Nat := 100000
def gasless_kitMaxCap : Nat := 10000
def gasless_kitDecimals : Nat := 18
inductive GaslessKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
