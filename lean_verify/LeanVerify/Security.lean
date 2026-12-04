import LeanVerify.Invariants
namespace LeanVerify
theorem halo_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : haloMint st amt val = none := by
  simp [haloMint, hLock]

theorem halo_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * haloUnitCostWei) : haloMint st amt val = none := by
  unfold haloMint
  simp [Nat.not_le_of_lt hUnder]

theorem halo_zero_owner_rejected (st : ContractState) :
    haloAcceptOwner st 0 = none := by
  simp [haloAcceptOwner]
end LeanVerify
