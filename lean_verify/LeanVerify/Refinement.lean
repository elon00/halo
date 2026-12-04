import LeanVerify.Correctness
namespace LeanVerify
def haloInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (haloMint haloInit 2 (2 * haloUnitCostWei)).isSome = true := by decide
example : haloMint { haloInit with locked := 2 } 1 haloUnitCostWei = none := by decide
example : haloAcceptOwner haloInit 0 = none := by decide
end LeanVerify
