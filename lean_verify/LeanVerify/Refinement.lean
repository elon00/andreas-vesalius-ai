import LeanVerify.Correctness
namespace LeanVerify
def andreas_vesalius_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (andreas_vesalius_aiDisburse andreas_vesalius_aiInitReserve 7 200).isSome = true := by decide
example : andreas_vesalius_aiDisburse andreas_vesalius_aiInitReserve 9 200 = none := by decide
example : andreas_vesalius_aiDisburse andreas_vesalius_aiInitReserve 7 600 = none := by decide
end LeanVerify
