import LeanVerify.Invariants
namespace LeanVerify
theorem gasless_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasless_kitMint st amt val = none := by
  simp [gasless_kitMint, hLock]

theorem gasless_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasless_kitUnitCostWei) : gasless_kitMint st amt val = none := by
  unfold gasless_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasless_kit_zero_owner_rejected (st : ContractState) :
    gasless_kitAcceptOwner st 0 = none := by
  simp [gasless_kitAcceptOwner]
end LeanVerify
