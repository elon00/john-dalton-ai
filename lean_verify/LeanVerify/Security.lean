import LeanVerify.Invariants
namespace LeanVerify
theorem john_dalton_ai_curve_price_nonzero (supply : Nat) :
    john_dalton_aiCurvePrice supply > 0 := by
  unfold john_dalton_aiCurvePrice john_dalton_aiInitialPrice
  omega

theorem john_dalton_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : john_dalton_aiDisburse st caller amt = none := by
  simp [john_dalton_aiDisburse, hAuth]

theorem john_dalton_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : john_dalton_aiDisburse st caller amt = none := by
  unfold john_dalton_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
