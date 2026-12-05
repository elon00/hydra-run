-- Grounded in hydra-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hydra_runUnitCostWei : Nat := 100000
def hydra_runMaxCap : Nat := 10000
def hydra_runDecimals : Nat := 18
inductive HydraRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
