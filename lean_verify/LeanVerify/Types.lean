-- Grounded in prunex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prunex_kitUnitCostWei : Nat := 100000
def prunex_kitMaxCap : Nat := 10000
def prunex_kitDecimals : Nat := 18
inductive PrunexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
