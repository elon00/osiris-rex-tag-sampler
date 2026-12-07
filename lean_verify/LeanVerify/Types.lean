-- Grounded in osiris-rex-tag-sampler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def osiris_rex_tag_samplerUnitCostWei : Nat := 100000
def osiris_rex_tag_samplerMaxCap : Nat := 10000
def osiris_rex_tag_samplerDecimals : Nat := 18
inductive OsirisRexTagSamplerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
