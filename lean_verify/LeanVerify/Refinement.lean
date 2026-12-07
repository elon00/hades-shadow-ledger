import LeanVerify.Correctness
namespace LeanVerify
def hades_shadow_ledgerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hades_shadow_ledgerMint hades_shadow_ledgerInit 2 (2 * hades_shadow_ledgerUnitCostWei)).isSome = true := by decide
example : hades_shadow_ledgerMint { hades_shadow_ledgerInit with locked := 2 } 1 hades_shadow_ledgerUnitCostWei = none := by decide
example : hades_shadow_ledgerAcceptOwner hades_shadow_ledgerInit 0 = none := by decide
end LeanVerify
