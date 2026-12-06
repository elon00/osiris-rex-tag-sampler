import LeanVerify.State
namespace LeanVerify
def osiris_rex_tag_samplerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * osiris_rex_tag_samplerUnitCostWei then none
  else if st.totalSupply + amount > osiris_rex_tag_samplerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def osiris_rex_tag_samplerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
