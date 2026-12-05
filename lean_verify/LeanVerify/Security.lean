import LeanVerify.Invariants
namespace LeanVerify
theorem andreas_vesalius_ai_curve_price_nonzero (supply : Nat) :
    andreas_vesalius_aiCurvePrice supply > 0 := by
  unfold andreas_vesalius_aiCurvePrice andreas_vesalius_aiInitialPrice
  omega

theorem andreas_vesalius_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : andreas_vesalius_aiDisburse st caller amt = none := by
  simp [andreas_vesalius_aiDisburse, hAuth]

theorem andreas_vesalius_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : andreas_vesalius_aiDisburse st caller amt = none := by
  unfold andreas_vesalius_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
