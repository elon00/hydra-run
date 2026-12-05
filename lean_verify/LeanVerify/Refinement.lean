import LeanVerify.Correctness
namespace LeanVerify
def hydra_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hydra_runMint hydra_runInit 2 (2 * hydra_runUnitCostWei)).isSome = true := by decide
example : hydra_runMint { hydra_runInit with locked := 2 } 1 hydra_runUnitCostWei = none := by decide
example : hydra_runAcceptOwner hydra_runInit 0 = none := by decide
end LeanVerify
