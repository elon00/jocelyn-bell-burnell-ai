import LeanVerify.Invariants
namespace LeanVerify
theorem jocelyn_bell_burnell_ai_curve_price_nonzero (supply : Nat) :
    jocelyn_bell_burnell_aiCurvePrice supply > 0 := by
  unfold jocelyn_bell_burnell_aiCurvePrice jocelyn_bell_burnell_aiInitialPrice
  omega

theorem jocelyn_bell_burnell_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : jocelyn_bell_burnell_aiDisburse st caller amt = none := by
  simp [jocelyn_bell_burnell_aiDisburse, hAuth]

theorem jocelyn_bell_burnell_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : jocelyn_bell_burnell_aiDisburse st caller amt = none := by
  unfold jocelyn_bell_burnell_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
