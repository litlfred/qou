import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsPlus
import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsMinus
import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsRing
import QCalculus.FiveTwoStokesColumn

/-!
# The first column of the Stokes matrix, as convergent series

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 column_value
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries Complex.Faddeev
open QCalculus.FiveTwoStokesQSeries (y z E2 stokesPlus stokesPlus_column map_stokesPlus leftPlus rightPlus stokesForm)

/-- **The first column of `S⁺`, evaluated**: the three entries have integer coefficients and converge for `|κ| < 1`. -/
theorem column_value {κ : ℂ} (h0 : κ ≠ 0) (h1 : ‖κ‖ < 1) : ∃ s₁ s₂ s₃ : ℂ,
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a00 : ℤ) : ℂ) * κ ^ n) s₁ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a10 : ℤ) : ℂ) * κ ^ n) s₂ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a20 : ℤ) : ℂ) * κ ^ n) s₃ ∧
    -s₃ * jetZero 2 κ κ⁻¹ + (s₂ - 3 * s₁) * jetZero 2 κ 1 + s₁ * jetZero 2 κ κ = jetZero 2 κ 1 ∧
    -s₃ * serOne 2 (-1) κ κ⁻¹ + (s₂ - 3 * s₁) * serOne 2 0 κ 1 + s₁ * serOne 2 1 κ κ = -serOne 2 0 κ 1 ∧
    -s₃ * serTwo 2 (-1) κ κ⁻¹ + (s₂ - 3 * s₁) * serTwo 2 0 κ 1 + s₁ * serTwo 2 1 κ κ = serTwo 2 0 κ 1 := by
  have r0 := norm_nonneg κ
  obtain ⟨S, φ, hS, hφ⟩ := evals_ring r0 (le_refl ‖κ‖)
  obtain ⟨M0, v0, a00, a10, a20, e0⟩ := evals_plus r0 h1 le_rfl h0 0
  obtain ⟨M1, v1, a01, a11, a21, e1⟩ := evals_plus r0 h1 le_rfl h0 1
  obtain ⟨M2, v2, a02, a12, a22, e2⟩ := evals_plus r0 h1 le_rfl h0 2
  rw [pow_zero, one_mul] at a00 a10 e0
  rw [pow_one, mul_inv_cancel₀ h0] at a01 a11 e1
  rw [show κ ^ 2 * κ⁻¹ = κ by field_simp] at a02 a12 e2
  rw [show ((0 : ℕ) - 1 : ℂ) = -1 by push_cast; ring] at a10 e0
  rw [show ((1 : ℕ) - 1 : ℂ) = 0 by push_cast; ring] at a11 e1
  rw [show ((2 : ℕ) - 1 : ℂ) = 1 by push_cast; ring] at a12 e2
  obtain ⟨m00, f00⟩ := hS _ _ _ a00
  obtain ⟨m10, f10⟩ := hS _ _ _ a10
  obtain ⟨m20, f20⟩ := hS _ _ _ a20
  obtain ⟨m01, f01⟩ := hS _ _ _ a01
  obtain ⟨m11, f11⟩ := hS _ _ _ a11
  obtain ⟨m21, f21⟩ := hS _ _ _ a21
  obtain ⟨m02, f02⟩ := hS _ _ _ a02
  obtain ⟨m12, f12⟩ := hS _ _ _ a12
  obtain ⟨m22, f22⟩ := hS _ _ _ a22
  have Z : ∀ k, k < 3 → ∀ m, z ℂ k m ∈ S := fun k hk m => by
    obtain ⟨M, v, h⟩ := evals_minus r0 h1 (le_refl ‖κ‖) hk m
    exact (hS _ _ _ h).1
  have E : E2 ℂ 0 ∈ S := by
    obtain ⟨N, -, h⟩ := evals_tail r0 h1 (le_refl ‖κ‖)
    exact (hS _ _ _ (h 0).2).1
  have zz : ∀ m, z ℂ 0 m ∈ S ∧ z ℂ 1 m ∈ S ∧ z ℂ 2 m ∈ S := fun m =>
    ⟨Z 0 (by norm_num) m, Z 1 (by norm_num) m, Z 2 (by norm_num) m⟩
  have T3 : (3 : PowerSeries ℂ) ∈ S := ofNat_mem S 3
  let In : ArrayThree.Mat3 (PowerSeries ℂ) → Prop := fun m =>
    (m.a00 ∈ S ∧ m.a01 ∈ S ∧ m.a02 ∈ S) ∧ (m.a10 ∈ S ∧ m.a11 ∈ S ∧ m.a12 ∈ S) ∧ m.a20 ∈ S ∧ m.a21 ∈ S ∧ m.a22 ∈ S
  have dot : ∀ {u v w u' v' w' : PowerSeries ℂ}, u ∈ S → v ∈ S → w ∈ S → u' ∈ S → v' ∈ S → w' ∈ S →
      u * u' + v * v' + w * w' ∈ S := fun h1 h2 h3 h4 h5 h6 =>
    S.add_mem (S.add_mem (S.mul_mem h1 h4) (S.mul_mem h2 h5)) (S.mul_mem h3 h6)
  have mulS : ∀ {a b}, In a → In b → In (ArrayThree.Mat3.mul a b) := by
    rintro a b ⟨⟨p1, p2, p3⟩, ⟨p4, p5, p6⟩, p7, p8, p9⟩ ⟨⟨q1, q2, q3⟩, ⟨q4, q5, q6⟩, q7, q8, q9⟩
    exact ⟨⟨dot p1 p2 p3 q1 q4 q7, dot p1 p2 p3 q2 q5 q8, dot p1 p2 p3 q3 q6 q9⟩,
      ⟨dot p4 p5 p6 q1 q4 q7, dot p4 p5 p6 q2 q5 q8, dot p4 p5 p6 q3 q6 q9⟩,
      dot p7 p8 p9 q1 q4 q7, dot p7 p8 p9 q2 q5 q8, dot p7 p8 p9 q3 q6 q9⟩
  have o := S.one_mem
  have o0 := S.zero_mem
  have o1 := S.neg_mem o
  have N : In (stokesPlus ℂ) := by
    unfold stokesPlus
    refine mulS ⟨⟨o0, o, o0⟩, ⟨o0, o, o⟩, o1, o0, o0⟩ (mulS ⟨⟨o0, o0, o⟩, ⟨o0, o, o0⟩, o, o0, o0⟩ (mulS ⟨zz _, zz _, zz _⟩
      (mulS ⟨⟨S.mul_mem T3 E, o0, o⟩, ⟨o0, o, o0⟩, o, o0, o0⟩ (mulS ?_ ⟨⟨o0, o0, o1⟩, ⟨o, o, o0⟩, o0, o, o0⟩))))
    exact ⟨⟨m00, m01, m02⟩, ⟨m10, m11, m12⟩, m20, m21, m22⟩
  obtain ⟨⟨n1, -, -⟩, ⟨n2, -, -⟩, n3, -, -⟩ := N
  obtain ⟨c0, c1, c2⟩ := stokesPlus_column ℂ
  have ap : ∀ {p p' : PowerSeries ℂ} (h : p ∈ S) (h' : p' ∈ S), p = p' → φ ⟨p, h⟩ = φ ⟨p', h'⟩ := by
    intro p p' h h' e; subst e; rfl
  have lin : ∀ {u v w : PowerSeries ℂ} (hu : u ∈ S) (hv : v ∈ S) (hw : w ∈ S),
      ∃ h : -(stokesPlus ℂ).a20 * u + ((stokesPlus ℂ).a10 - 3 * (stokesPlus ℂ).a00) * v + (stokesPlus ℂ).a00 * w ∈ S,
        φ ⟨_, h⟩ = -φ ⟨_, n3⟩ * φ ⟨u, hu⟩ + (φ ⟨_, n2⟩ - 3 * φ ⟨_, n1⟩) * φ ⟨v, hv⟩ + φ ⟨_, n1⟩ * φ ⟨w, hw⟩ := by
    intro u v w hu hv hw
    refine ⟨S.add_mem (S.add_mem (S.mul_mem (S.neg_mem n3) hu) (S.mul_mem (S.sub_mem n2 (S.mul_mem T3 n1)) hv))
      (S.mul_mem n1 hw), ?_⟩
    have : φ ⟨3, T3⟩ = 3 := map_ofNat φ 3
    rw [← this, ← map_neg, ← map_mul, ← map_mul, ← map_mul, ← map_sub, ← map_mul, ← map_add, ← map_add]
    rfl
  obtain ⟨g0, G0⟩ := lin m00 m01 m02
  obtain ⟨g1, G1⟩ := lin m10 m11 m12
  obtain ⟨g2, G2⟩ := lin m20 m21 m22
  rw [ap g0 m01 c0, f00, f01, f02] at G0
  rw [ap g1 (S.neg_mem m11) c1, show φ ⟨_, S.neg_mem m11⟩ = -φ ⟨_, m11⟩ from map_neg φ ⟨_, m11⟩, f10, f11, f12] at G1
  rw [ap g2 (S.add_mem m11 m21) c2, show φ ⟨_, S.add_mem m11 m21⟩ = φ ⟨_, m11⟩ + φ ⟨_, m21⟩ from map_add φ ⟨_, m11⟩ ⟨_, m21⟩,
    f11, f20, f21, f22] at G2
  have P := map_stokesPlus (Int.castRingHom ℂ)
  have q : ∀ {p : PowerSeries ℤ} {p' : PowerSeries ℂ} (h : p' ∈ S), PowerSeries.map (Int.castRingHom ℂ) p = p' →
      HasSum (fun n => ((PowerSeries.coeff n p : ℤ) : ℂ) * κ ^ n) (φ ⟨p', h⟩) := by
    intro p p' h e
    subst e
    simpa using hφ ⟨_, h⟩
  refine ⟨_, _, _, q n1 (congrArg ArrayThree.Mat3.a00 P), q n2 (congrArg ArrayThree.Mat3.a10 P),
    q n3 (congrArg ArrayThree.Mat3.a20 P), G0.symm, G1.symm, ?_⟩
  linear_combination -φ ⟨_, n3⟩ * (-e0) - (φ ⟨_, n2⟩ - 3 * φ ⟨_, n1⟩) * e1 - φ ⟨_, n1⟩ * e2 - 2 * G2 - G1 -
    (4 * lamTwoInf κ - 1 / 6) * G0 + e1

end QOU.QCalculus.FiveTwoConnection
