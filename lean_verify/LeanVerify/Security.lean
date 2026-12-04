import LeanVerify.Invariants
namespace LeanVerify
theorem swarmx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swarmxMint st amt val = none := by
  simp [swarmxMint, hLock]

theorem swarmx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swarmxUnitCostWei) : swarmxMint st amt val = none := by
  unfold swarmxMint
  simp [Nat.not_le_of_lt hUnder]

theorem swarmx_zero_owner_rejected (st : ContractState) :
    swarmxAcceptOwner st 0 = none := by
  simp [swarmxAcceptOwner]
end LeanVerify
