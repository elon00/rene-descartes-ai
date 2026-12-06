import LeanVerify.Correctness
namespace LeanVerify
def rene_descartes_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (rene_descartes_aiDisburse rene_descartes_aiInitReserve 7 200).isSome = true := by decide
example : rene_descartes_aiDisburse rene_descartes_aiInitReserve 9 200 = none := by decide
example : rene_descartes_aiDisburse rene_descartes_aiInitReserve 7 600 = none := by decide
end LeanVerify
