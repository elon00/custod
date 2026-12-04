-- Grounded in custod (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def custodUnitCostWei : Nat := 1
def custodMaxCap : Nat := 10000
def custodDecimals : Nat := 9
inductive CustodErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
