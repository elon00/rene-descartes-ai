import LeanVerify.Transitions
namespace LeanVerify
def rene_descartes_aiCurvePrice (supply : Nat) : Nat :=
  rene_descartes_aiInitialPrice + rene_descartes_aiSlope * supply
end LeanVerify
