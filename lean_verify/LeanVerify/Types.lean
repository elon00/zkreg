-- Grounded in zkreg (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkregUnitCostWei : Nat := 100000
def zkregMaxCap : Nat := 10000
def zkregDecimals : Nat := 18
inductive ZkregErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
