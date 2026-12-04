import LeanVerify.Correctness
namespace LeanVerify
def francInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (francMint francInit 2 (2 * francUnitCostWei)).isSome = true := by decide
example : francMint { francInit with locked := 2 } 1 francUnitCostWei = none := by decide
example : francAcceptOwner francInit 0 = none := by decide
end LeanVerify
