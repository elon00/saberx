import LeanVerify.Invariants
namespace LeanVerify
theorem saberx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : saberxMint st amt val = none := by
  simp [saberxMint, hLock]

theorem saberx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * saberxUnitCostWei) : saberxMint st amt val = none := by
  unfold saberxMint
  simp [Nat.not_le_of_lt hUnder]

theorem saberx_zero_owner_rejected (st : ContractState) :
    saberxAcceptOwner st 0 = none := by
  simp [saberxAcceptOwner]
end LeanVerify
