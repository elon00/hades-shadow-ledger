import LeanVerify.Invariants
namespace LeanVerify
theorem hades_shadow_ledger_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hades_shadow_ledgerMint st amt val = none := by
  simp [hades_shadow_ledgerMint, hLock]

theorem hades_shadow_ledger_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hades_shadow_ledgerUnitCostWei) : hades_shadow_ledgerMint st amt val = none := by
  unfold hades_shadow_ledgerMint
  simp [Nat.not_le_of_lt hUnder]

theorem hades_shadow_ledger_zero_owner_rejected (st : ContractState) :
    hades_shadow_ledgerAcceptOwner st 0 = none := by
  simp [hades_shadow_ledgerAcceptOwner]
end LeanVerify
