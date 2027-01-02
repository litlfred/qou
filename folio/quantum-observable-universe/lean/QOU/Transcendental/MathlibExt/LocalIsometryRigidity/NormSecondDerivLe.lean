import QOU.Transcendental.MathlibExt.KillingRigidity.NormLeOfSymm

/-!
# The second derivative of a local isometry is bounded by its distance from the identity

This is the estimate behind `MathlibExt.LocalAction.isometry_eq_id`. Here `D` and `A` are the first
and second derivative of a local isometry `h` at `u`, `k` is the metric at `h u`, and `P` and `Q`
are the derivatives of the metric at `u` and `h u`.

Archimedean step: T3 `MathlibExt.LocalAction.norm_second_deriv_le`
-/

namespace MathlibExt.LocalAction

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [NormedAddCommGroup H]
  [NormedSpace ℝ H] {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- **The second derivative of a local isometry is bounded by its distance from the identity.** -/
theorem norm_second_deriv_le (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {k : H} {P Q : E →L[ℝ] H} {A : E →L[ℝ] E →L[ℝ] E} {D : E →L[ℝ] E} {c B K n : ℝ} (hc : 0 < c)
    (hB : 0 < B) (n0 : 0 ≤ n) (hsymm : ∀ v w, T k v w = T k w v)
    (hlow : ∀ w, c * ‖w‖ ^ 2 ≤ T k w w) (hA : ∀ z v, A z v = A v z)
    (eq : ∀ z v w, T (Q (D z)) (D v) (D w) + T k (A z v) (D w) + T k (D v) (A z w) = T (P z) v w)
    (hk : ‖k‖ ≤ B) (hQ : ‖Q‖ ≤ B) (hAB : ‖A‖ ≤ B) (hD : ‖D‖ ≤ 2)
    (hD1 : ‖D - ContinuousLinearMap.id ℝ E‖ ≤ n) (hPQ : ‖P - Q‖ ≤ K * n) (z v : E) :
    ‖A z v‖ ≤ 3 * (C * (K + 7 * B + 2 * (B * B)) * n) / (2 * c) * ‖z‖ * ‖v‖ := by
  have hK : 0 ≤ K * n := (norm_nonneg _).trans hPQ
  have hD2 (z : E) : ‖D z‖ ≤ 2 * ‖z‖ := (D.le_opNorm z).trans (by gcongr)
  have hDz (z : E) : ‖D z - z‖ ≤ n * ‖z‖ :=
    ((D - ContinuousLinearMap.id ℝ E).le_opNorm z).trans (by gcongr)
  have hGG (z v w : E) : |T (Q z) v w| ≤ C * (B * ‖z‖) * ‖v‖ * ‖w‖ :=
    (hT _ v w).trans (by gcongr; exact (Q.le_opNorm z).trans (by gcongr))
  have hAA (z v : E) : ‖A z v‖ ≤ B * ‖z‖ * ‖v‖ := (A.le_opNorm₂ z v).trans (by gcongr)
  refine norm_le_of_symm hsymm hc hlow (S := fun z v => A z v) hA (fun z v w => ?_) z v
  have e := eq z v w
  have t1 : |T ((P - Q) z) v w| ≤ C * (K * n * ‖z‖) * ‖v‖ * ‖w‖ :=
    (hT _ v w).trans (by gcongr; exact ((P - Q).le_opNorm z).trans (by gcongr))
  have t2 : |T (Q (D z - z)) v w| ≤ C * (B * (n * ‖z‖)) * ‖v‖ * ‖w‖ :=
    (hGG _ _ _).trans (by gcongr; exact hDz z)
  have t3 : |T (Q (D z)) (D v - v) w| ≤ C * (B * (2 * ‖z‖)) * (n * ‖v‖) * ‖w‖ :=
    (hGG _ _ _).trans (by gcongr; exacts [hD2 z, hDz v])
  have t4 : |T (Q (D z)) (D v) (D w - w)| ≤ C * (B * (2 * ‖z‖)) * (2 * ‖v‖) * (n * ‖w‖) :=
    (hGG _ _ _).trans (by gcongr; exacts [hD2 z, hD2 v, hDz w])
  have t5 : |T k (A z v) (D w - w)| ≤ C * B * (B * ‖z‖ * ‖v‖) * (n * ‖w‖) :=
    (hT _ _ _).trans (by gcongr; exacts [hAA z v, hDz w])
  have t6 : |T k (D v - v) (A z w)| ≤ C * B * (n * ‖v‖) * (B * ‖z‖ * ‖w‖) :=
    (hT _ _ _).trans (by gcongr; exacts [hDz v, hAA z w])
  simp only [map_sub, ContinuousLinearMap.sub_apply] at t1 t2 t3 t4 t5 t6
  have i1 := abs_le.mp t1
  have i2 := abs_le.mp t2
  have i3 := abs_le.mp t3
  have i4 := abs_le.mp t4
  have i5 := abs_le.mp t5
  have i6 := abs_le.mp t6
  refine abs_le.mpr ⟨?_, ?_⟩
  · linarith [i1.1, i2.2, i3.2, i4.2, i5.2, i6.2]
  · linarith [i1.2, i2.1, i3.1, i4.1, i5.1, i6.1]

end MathlibExt.LocalAction
