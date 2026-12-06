import LeanVerify.Invariants
namespace LeanVerify
theorem robert_koch_ai_curve_price_nonzero (supply : Nat) :
    robert_koch_aiCurvePrice supply > 0 := by
  unfold robert_koch_aiCurvePrice robert_koch_aiInitialPrice
  omega

theorem robert_koch_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : robert_koch_aiDisburse st caller amt = none := by
  simp [robert_koch_aiDisburse, hAuth]

theorem robert_koch_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : robert_koch_aiDisburse st caller amt = none := by
  unfold robert_koch_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
