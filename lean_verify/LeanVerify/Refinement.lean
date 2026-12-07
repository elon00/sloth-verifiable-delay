import LeanVerify.Correctness
namespace LeanVerify
def sloth_verifiable_delayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sloth_verifiable_delayMint sloth_verifiable_delayInit 2 (2 * sloth_verifiable_delayUnitCostWei)).isSome = true := by decide
example : sloth_verifiable_delayMint { sloth_verifiable_delayInit with locked := 2 } 1 sloth_verifiable_delayUnitCostWei = none := by decide
example : sloth_verifiable_delayAcceptOwner sloth_verifiable_delayInit 0 = none := by decide
end LeanVerify
