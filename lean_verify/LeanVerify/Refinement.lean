import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_lending_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_lending_engineMint qmoosa_lending_engineInit 2 (2 * qmoosa_lending_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_lending_engineMint { qmoosa_lending_engineInit with locked := 2 } 1 qmoosa_lending_engineUnitCostWei = none := by decide
example : qmoosa_lending_engineAcceptOwner qmoosa_lending_engineInit 0 = none := by decide
end LeanVerify
