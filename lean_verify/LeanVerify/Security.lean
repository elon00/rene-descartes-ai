import LeanVerify.Invariants
namespace LeanVerify
theorem rene_descartes_ai_curve_price_nonzero (supply : Nat) :
    rene_descartes_aiCurvePrice supply > 0 := by
  unfold rene_descartes_aiCurvePrice rene_descartes_aiInitialPrice
  omega

theorem rene_descartes_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : rene_descartes_aiDisburse st caller amt = none := by
  simp [rene_descartes_aiDisburse, hAuth]

theorem rene_descartes_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : rene_descartes_aiDisburse st caller amt = none := by
  unfold rene_descartes_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
