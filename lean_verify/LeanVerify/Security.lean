import LeanVerify.Invariants
namespace LeanVerify
theorem sloth_verifiable_delay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sloth_verifiable_delayMint st amt val = none := by
  simp [sloth_verifiable_delayMint, hLock]

theorem sloth_verifiable_delay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sloth_verifiable_delayUnitCostWei) : sloth_verifiable_delayMint st amt val = none := by
  unfold sloth_verifiable_delayMint
  simp [Nat.not_le_of_lt hUnder]

theorem sloth_verifiable_delay_zero_owner_rejected (st : ContractState) :
    sloth_verifiable_delayAcceptOwner st 0 = none := by
  simp [sloth_verifiable_delayAcceptOwner]
end LeanVerify
