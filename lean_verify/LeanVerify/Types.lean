-- Grounded in hades-shadow-ledger (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hades_shadow_ledgerUnitCostWei : Nat := 100000
def hades_shadow_ledgerMaxCap : Nat := 10000
def hades_shadow_ledgerDecimals : Nat := 18
inductive HadesShadowLedgerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
