-- Grounded in qmoosa-lending-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_lending_engineUnitCostWei : Nat := 100000
def qmoosa_lending_engineMaxCap : Nat := 10000
def qmoosa_lending_engineDecimals : Nat := 18
inductive QmoosaLendingEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
