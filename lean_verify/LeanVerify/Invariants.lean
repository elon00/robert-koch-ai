import LeanVerify.Transitions
namespace LeanVerify
def robert_koch_aiCurvePrice (supply : Nat) : Nat :=
  robert_koch_aiInitialPrice + robert_koch_aiSlope * supply
end LeanVerify
