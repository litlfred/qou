import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IHtpTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsConjTwistSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.IsConjTwistTrans

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `unique`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `unique`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **The degree is defined modulo `2 gcd (p, q, r)`.** -/
theorem IsConjTwist.unique (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (hp : HasDegs G p) {n m : ℤ} (h : IsConjTwist D G G' n) (h' : IsConjTwist D G G' m) :
    ∃ a : Fin 3 → ℤ, n - m = 2 * ∑ i, a i * p i := by
  obtain ⟨w, hw, e, H⟩ := h.trans hD (h'.symm hD)
  obtain ⟨cG, pG, uG⟩ := hp.umap
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := H.symm
  obtain ⟨W, cW, pW, W1, W0, WG⟩ := exists_lift_homotopy (w := w) (G := G) hw.cont hw.per hw.unit cH pH (fun q => (uH q).unit) (fun q => (uH q).sq) fun x => by
    rw [H0, mul_assoc (w x * G x), star_mul_self_of_norm (hw.unit x), mul_one]
  have u1 : UMap fun x => W (1, x) := ⟨cW.comp (continuous_const.prodMk continuous_id), pW 1, fun x => W1 _⟩
  obtain ⟨a, ψ, cψ, pψ, hψ⟩ := exists_angle_comm cG pG uG u1 fun x => by
    have := WG 1 (right_mem_Icc.2 zero_le_one) x
    rwa [H1] at this
  have h1 : D w = D fun x => W (1, x) := hD.htp ⟨W, cW, pW, W1, W0, fun _ => rfl⟩
  have cA : Continuous fun q : ℝ × E3 => linAng a q.2 + (1 - q.1) * ψ q.2 :=
    ((contDiff_linAng a).continuous.comp continuous_snd).add ((continuous_const.sub continuous_fst).mul (cψ.comp continuous_snd))
  have h2 : D (fun x => W (1, x)) = D (expMap a G) := hD.htp
    ⟨fun q => circ (cos (linAng a q.2 + (1 - q.1) * ψ q.2)) (sin (linAng a q.2 + (1 - q.1) * ψ q.2)) (G q.2),
      continuous_circ cA (cG.comp continuous_snd), fun t x i => by
        simp only [pG x i, pψ x i, linAng_add_single, add_right_comm _ ((a i : ℝ) * (2 * π)), cos_add_int_mul_two_pi, sin_add_int_mul_two_pi],
      fun q => norm_circ (uG _).im (uG _).unit (cos_sq_add_sin_sq _), fun x => by simp only [sub_zero, one_mul]; exact (hψ x).symm,
      fun x => by simp only [sub_self, zero_mul, add_zero]; rfl⟩
  exact ⟨a, by rw [sub_eq_add_neg, ← e, h1, h2, hp.degree hD]⟩

end QOU.TripleLinking
