import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_lending_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_lending_engineMint st amt val = none := by
  simp [qmoosa_lending_engineMint, hLock]

theorem qmoosa_lending_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_lending_engineUnitCostWei) : qmoosa_lending_engineMint st amt val = none := by
  unfold qmoosa_lending_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_lending_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_lending_engineAcceptOwner st 0 = none := by
  simp [qmoosa_lending_engineAcceptOwner]
end LeanVerify
