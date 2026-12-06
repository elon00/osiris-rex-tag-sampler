import LeanVerify.Invariants
namespace LeanVerify
theorem osiris_rex_tag_sampler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : osiris_rex_tag_samplerMint st amt val = none := by
  simp [osiris_rex_tag_samplerMint, hLock]

theorem osiris_rex_tag_sampler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * osiris_rex_tag_samplerUnitCostWei) : osiris_rex_tag_samplerMint st amt val = none := by
  unfold osiris_rex_tag_samplerMint
  simp [Nat.not_le_of_lt hUnder]

theorem osiris_rex_tag_sampler_zero_owner_rejected (st : ContractState) :
    osiris_rex_tag_samplerAcceptOwner st 0 = none := by
  simp [osiris_rex_tag_samplerAcceptOwner]
end LeanVerify
