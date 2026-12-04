import LeanVerify.Correctness
namespace LeanVerify
def custodInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (custodMint custodInit 2 (2 * custodUnitCostWei)).isSome = true := by decide
example : custodMint { custodInit with locked := 2 } 1 custodUnitCostWei = none := by decide
example : custodAcceptOwner custodInit 0 = none := by decide
end LeanVerify
