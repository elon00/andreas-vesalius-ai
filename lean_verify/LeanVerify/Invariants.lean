import LeanVerify.Transitions
namespace LeanVerify
def andreas_vesalius_aiCurvePrice (supply : Nat) : Nat :=
  andreas_vesalius_aiInitialPrice + andreas_vesalius_aiSlope * supply
end LeanVerify
