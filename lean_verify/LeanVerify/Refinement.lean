import LeanVerify.Correctness
namespace LeanVerify
def calmzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (calmzMint calmzInit 2 (2 * calmzUnitCostWei)).isSome = true := by decide
example : calmzMint { calmzInit with locked := 2 } 1 calmzUnitCostWei = none := by decide
example : calmzAcceptOwner calmzInit 0 = none := by decide
end LeanVerify
