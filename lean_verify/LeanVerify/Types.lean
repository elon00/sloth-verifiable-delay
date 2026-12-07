-- Grounded in sloth-verifiable-delay (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sloth_verifiable_delayUnitCostWei : Nat := 100000
def sloth_verifiable_delayMaxCap : Nat := 10000
def sloth_verifiable_delayDecimals : Nat := 18
inductive SlothVerifiableDelayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
