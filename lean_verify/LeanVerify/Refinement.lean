import LeanVerify.Correctness
namespace LeanVerify
def osiris_rex_tag_samplerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (osiris_rex_tag_samplerMint osiris_rex_tag_samplerInit 2 (2 * osiris_rex_tag_samplerUnitCostWei)).isSome = true := by decide
example : osiris_rex_tag_samplerMint { osiris_rex_tag_samplerInit with locked := 2 } 1 osiris_rex_tag_samplerUnitCostWei = none := by decide
example : osiris_rex_tag_samplerAcceptOwner osiris_rex_tag_samplerInit 0 = none := by decide
end LeanVerify
