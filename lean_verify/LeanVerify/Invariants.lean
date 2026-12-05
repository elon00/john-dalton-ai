import LeanVerify.Transitions
namespace LeanVerify
def john_dalton_aiCurvePrice (supply : Nat) : Nat :=
  john_dalton_aiInitialPrice + john_dalton_aiSlope * supply
end LeanVerify
