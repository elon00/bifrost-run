import LeanVerify.Correctness
namespace LeanVerify
def bifrost_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bifrost_runMint bifrost_runInit 2 (2 * bifrost_runUnitCostWei)).isSome = true := by decide
example : bifrost_runMint { bifrost_runInit with locked := 2 } 1 bifrost_runUnitCostWei = none := by decide
example : bifrost_runAcceptOwner bifrost_runInit 0 = none := by decide
end LeanVerify
