import LeanVerify.Correctness
namespace LeanVerify
def mempoolxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mempoolxMint mempoolxInit 2 (2 * mempoolxUnitCostWei)).isSome = true := by decide
example : mempoolxMint { mempoolxInit with locked := 2 } 1 mempoolxUnitCostWei = none := by decide
example : mempoolxAcceptOwner mempoolxInit 0 = none := by decide
end LeanVerify
