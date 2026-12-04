-- Grounded in clonx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def clonxUnitCostWei : Nat := 1
def clonxMaxCap : Nat := 10000
def clonxDecimals : Nat := 9
inductive ClonxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
