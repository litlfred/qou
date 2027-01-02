import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsPlus
import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsMinusValue
import QOU.Transcendental.QCalculus.FiveTwoConnection.MinusDefs
import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsMinus
import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsRing
import QOU.Transcendental.QCalculus.FiveTwoConnection.MatrixDefs
import QCalculus.FiveTwoStokesColumn

/-!
# The Stokes matrix `S⁻`, as convergent series

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 connection_value_minus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries Complex.Faddeev ArrayThree
open QCalculus.FiveTwoStokesQSeries (y z E2 stokesMinus stokesMinus_connection map_stokesMinus leftMinus rightMinus
  stokesForm rowsMinus signMinus flip)

/-- **The matrix `S⁻`, evaluated**: its entries have integer coefficients and converge for `|κ| < 1`, and it relates the
rows of the solution matrix of the mirror image. -/
theorem connection_value_minus {κ : ℂ} (h0 : κ ≠ 0) (h1 : ‖κ‖ < 1) : ∃ s : Mat3 ℂ, HasValue κ (stokesMinus ℤ) s ∧
    Mat3.mul (Mat3.tr (Mat3.mul ⟨0, -1, 0, -1, -1, 0, 0, 0, 1⟩ s)) (serMinus κ) =
      Mat3.mul (Mat3.mul ⟨-1, 3, 0, 0, -1, 0, 0, 0, 1⟩ (serMinus κ)) ⟨1, 0, 0, 0, -1, 0, 0, 0, 1⟩ := by
  have r0 := norm_nonneg κ
  obtain ⟨S, φ, hS, hφ⟩ := evals_ring r0 (le_refl ‖κ‖)
  -- the value, as a function on all power series
  obtain ⟨ψ, hψ⟩ : ∃ ψ : PowerSeries ℂ → ℂ, ψ = fun p => ∑' n, PowerSeries.coeff n p * κ ^ n := ⟨_, rfl⟩
  have ψφ : ∀ {p} (h : p ∈ S), ψ p = φ ⟨p, h⟩ := fun {p} h => by rw [hψ]; exact (hφ ⟨p, h⟩).tsum_eq
  have ev : ∀ {p M v}, Evals ‖κ‖ κ p M v → p ∈ S ∧ ψ p = v := fun h => by
    obtain ⟨m, e⟩ := hS _ _ _ h
    exact ⟨m, (ψφ m).trans e⟩
  let In : Mat3 (PowerSeries ℂ) → Prop := fun m =>
    (m.a00 ∈ S ∧ m.a01 ∈ S ∧ m.a02 ∈ S) ∧ (m.a10 ∈ S ∧ m.a11 ∈ S ∧ m.a12 ∈ S) ∧ m.a20 ∈ S ∧ m.a21 ∈ S ∧ m.a22 ∈ S
  have dot : ∀ {u v w u' v' w' : PowerSeries ℂ}, u ∈ S → v ∈ S → w ∈ S → u' ∈ S → v' ∈ S → w' ∈ S →
      u * u' + v * v' + w * w' ∈ S := fun h1 h2 h3 h4 h5 h6 =>
    S.add_mem (S.add_mem (S.mul_mem h1 h4) (S.mul_mem h2 h5)) (S.mul_mem h3 h6)
  have dotv : ∀ {u v w u' v' w' : PowerSeries ℂ}, u ∈ S → v ∈ S → w ∈ S → u' ∈ S → v' ∈ S → w' ∈ S →
      ψ (u * u' + v * v' + w * w') = ψ u * ψ u' + ψ v * ψ v' + ψ w * ψ w' := fun h1 h2 h3 h4 h5 h6 => by
    rw [ψφ (dot h1 h2 h3 h4 h5 h6), ψφ h1, ψφ h2, ψφ h3, ψφ h4, ψφ h5, ψφ h6, ← map_mul, ← map_mul, ← map_mul,
      ← map_add, ← map_add]
    rfl
  have mulS : ∀ {a b}, In a → In b → In (Mat3.mul a b) := by
    rintro a b ⟨⟨p1, p2, p3⟩, ⟨p4, p5, p6⟩, p7, p8, p9⟩ ⟨⟨q1, q2, q3⟩, ⟨q4, q5, q6⟩, q7, q8, q9⟩
    exact ⟨⟨dot p1 p2 p3 q1 q4 q7, dot p1 p2 p3 q2 q5 q8, dot p1 p2 p3 q3 q6 q9⟩,
      ⟨dot p4 p5 p6 q1 q4 q7, dot p4 p5 p6 q2 q5 q8, dot p4 p5 p6 q3 q6 q9⟩,
      dot p7 p8 p9 q1 q4 q7, dot p7 p8 p9 q2 q5 q8, dot p7 p8 p9 q3 q6 q9⟩
  have mulV : ∀ {a b}, In a → In b → Mat3.map ψ (Mat3.mul a b) = Mat3.mul (Mat3.map ψ a) (Mat3.map ψ b) := by
    rintro a b ⟨⟨p1, p2, p3⟩, ⟨p4, p5, p6⟩, p7, p8, p9⟩ ⟨⟨q1, q2, q3⟩, ⟨q4, q5, q6⟩, q7, q8, q9⟩
    apply Mat3.ext
    · exact dotv p1 p2 p3 q1 q4 q7
    · exact dotv p1 p2 p3 q2 q5 q8
    · exact dotv p1 p2 p3 q3 q6 q9
    · exact dotv p4 p5 p6 q1 q4 q7
    · exact dotv p4 p5 p6 q2 q5 q8
    · exact dotv p4 p5 p6 q3 q6 q9
    · exact dotv p7 p8 p9 q1 q4 q7
    · exact dotv p7 p8 p9 q2 q5 q8
    · exact dotv p7 p8 p9 q3 q6 q9
  -- the rows
  obtain ⟨M0, v0, a00, a10, a20, e0⟩ := evals_minus_value r0 h1 le_rfl h0 0
  obtain ⟨M1, v1, a01, a11, a21, e1⟩ := evals_minus_value r0 h1 le_rfl h0 1
  obtain ⟨M2, v2, a02, a12, a22, e2⟩ := evals_minus_value r0 h1 le_rfl h0 2
  rw [pow_zero, one_mul] at a00 a10 e0
  rw [pow_one, mul_inv_cancel₀ h0] at a01 a11 e1
  rw [show κ ^ 2 * κ⁻¹ = κ by field_simp] at a02 a12 e2
  rw [show ((0 : ℕ) - 1 : ℂ) = -1 by push_cast; ring] at a10 e0
  rw [show ((1 : ℕ) - 1 : ℂ) = 0 by push_cast; ring] at a11 e1
  rw [show ((2 : ℕ) - 1 : ℂ) = 1 by push_cast; ring] at a12 e2
  obtain ⟨m00, f00⟩ := ev a00
  obtain ⟨m10, f10⟩ := ev a10
  obtain ⟨m20, f20⟩ := ev a20
  obtain ⟨m01, f01⟩ := ev a01
  obtain ⟨m11, f11⟩ := ev a11
  obtain ⟨m21, f21⟩ := ev a21
  obtain ⟨m02, f02⟩ := ev a02
  obtain ⟨m12, f12⟩ := ev a12
  obtain ⟨m22, f22⟩ := ev a22
  have yy : ∀ m, y ℂ 0 m ∈ S ∧ y ℂ 1 m ∈ S ∧ y ℂ 2 m ∈ S := fun m => by
    obtain ⟨M, v, k0, k1, k2, -⟩ := evals_plus r0 h1 le_rfl h0 m
    exact ⟨(ev k0).1, (ev k1).1, (ev k2).1⟩
  have E : E2 ℂ 0 ∈ S := by
    obtain ⟨N, -, h⟩ := evals_tail r0 h1 (le_refl ‖κ‖)
    exact (ev (h 0).2).1
  have T3 : (3 : PowerSeries ℂ) ∈ S := ofNat_mem S 3
  have o := S.one_mem
  have o0 := S.zero_mem
  have o1 := S.neg_mem o
  have IB : In (QCalculus.FiveTwoStokesQSeries.B ℂ 0) := ⟨⟨m00, m10, m20⟩, ⟨m01, m11, m21⟩, m02, m12, m22⟩
  have IF : In (Mat3.mul (flip ℂ) (rightMinus ℂ)) :=
    mulS ⟨⟨o0, o0, o⟩, ⟨o0, o, o0⟩, o, o0, o0⟩ ⟨⟨o0, o0, o⟩, ⟨T3, o1, o0⟩, o1, o0, o0⟩
  have IS : In (stokesMinus ℂ) := by
    unfold stokesMinus
    exact mulS ⟨⟨o0, T3, o1⟩, ⟨o0, o1, o0⟩, o, o0, o0⟩ (mulS ⟨yy _, yy _, yy _⟩
      (mulS ⟨⟨S.mul_mem T3 E, o0, o⟩, ⟨o0, o, o0⟩, o, o0, o0⟩ (mulS ⟨⟨m00, m01, m02⟩, ⟨m10, m11, m12⟩, m20, m21, m22⟩ IF)))
  have IT : In (rowsMinus ℂ) := ⟨⟨o0, o1, o0⟩, ⟨o1, o1, o0⟩, o0, o0, o⟩
  have IN : In (signMinus ℂ) := ⟨⟨o, o, o0⟩, ⟨o0, o1, o0⟩, o0, o0, o⟩
  have It : ∀ {m}, In m → In (Mat3.tr m) := fun ⟨⟨a, b, c⟩, ⟨d, e, f⟩, g, h, i⟩ => ⟨⟨a, d, g⟩, ⟨b, e, h⟩, c, f, i⟩
  have w0 : ψ 0 = 0 := by rw [ψφ o0]; exact map_zero φ
  have w1 : ψ 1 = 1 := by rw [ψφ o]; exact map_one φ
  have w1' : ψ (-1) = -1 := by rw [ψφ o1]; exact (map_neg φ 1).trans (by rw [map_one])
  have w3 : ψ 3 = 3 := by rw [ψφ T3]; exact map_ofNat φ 3
  have FR : Mat3.tr (Mat3.mul (flip ℂ) (rightMinus ℂ)) = ⟨-1, 3, 0, 0, -1, 0, 0, 0, 1⟩ := by
    apply Mat3.ext <;> simp only [Mat3.tr, Mat3.mul, QCalculus.FiveTwoStokesQSeries.flip, rightMinus] <;> ring1
  have C := congrArg (Mat3.map ψ) (stokesMinus_connection ℂ)
  rw [mulV (It (mulS IT IS)) IB, mulV (mulS (It IF) IB) IN, mulV (It IF) IB,
    show Mat3.map ψ (Mat3.tr (Mat3.mul (rowsMinus ℂ) (stokesMinus ℂ))) =
      Mat3.tr (Mat3.map ψ (Mat3.mul (rowsMinus ℂ) (stokesMinus ℂ))) from rfl, mulV IT IS, FR,
    show Mat3.map ψ (rowsMinus ℂ) = ⟨0, -1, 0, -1, -1, 0, 0, 0, 1⟩ by simp only [rowsMinus, Mat3.map, w0, w1, w1'],
    show Mat3.map ψ ⟨-1, 3, 0, 0, -1, 0, 0, 0, 1⟩ = ⟨-1, 3, 0, 0, -1, 0, 0, 0, 1⟩ by
      simp only [Mat3.map, w0, w1, w1', w3],
    show Mat3.map ψ (signMinus ℂ) = ⟨1, 1, 0, 0, -1, 0, 0, 0, 1⟩ by simp only [signMinus, Mat3.map, w0, w1, w1'],
    show Mat3.map ψ (QCalculus.FiveTwoStokesQSeries.B ℂ 0) = ⟨jetZero 1 κ κ⁻¹,
        serOne 1 (-1) κ κ⁻¹ + 1 / 2 * jetZero 1 κ κ⁻¹, v0, jetZero 1 κ 1, serOne 1 0 κ 1 + 1 / 2 * jetZero 1 κ 1, v1,
        jetZero 1 κ κ, serOne 1 1 κ κ + 1 / 2 * jetZero 1 κ κ, v2⟩ by
      simp only [QCalculus.FiveTwoStokesQSeries.B, Mat3.map, zero_add, f00, f10, f20, f01, f11, f21, f02, f12, f22]] at C
  have U : serMinus κ = Mat3.mul ⟨jetZero 1 κ κ⁻¹, serOne 1 (-1) κ κ⁻¹ + 1 / 2 * jetZero 1 κ κ⁻¹, v0,
      jetZero 1 κ 1, serOne 1 0 κ 1 + 1 / 2 * jetZero 1 κ 1, v1,
      jetZero 1 κ κ, serOne 1 1 κ κ + 1 / 2 * jetZero 1 κ κ, v2⟩ ⟨1, -1 / 2, 2 * lamTwoInf κ + 1 / 6, 0, 1, 0, 0, 0, 2⟩ := by
    apply Mat3.ext <;> simp only [serMinus, Mat3.mul] <;>
      first | ring1 | linear_combination -e0 | linear_combination -e1 | linear_combination -e2
  have P := map_stokesMinus (Int.castRingHom ℂ)
  have q : ∀ {p : PowerSeries ℤ} {p' : PowerSeries ℂ}, p' ∈ S → PowerSeries.map (Int.castRingHom ℂ) p = p' →
      HasSum (fun n => ((PowerSeries.coeff n p : ℤ) : ℂ) * κ ^ n) (ψ p') := by
    intro p p' h e
    subst e
    rw [ψφ h]
    simpa using hφ ⟨_, h⟩
  obtain ⟨⟨i1, i2, i3⟩, ⟨i4, i5, i6⟩, i7, i8, i9⟩ := IS
  refine ⟨Mat3.map ψ (stokesMinus ℂ), ⟨⟨q i1 (congrArg Mat3.a00 P), q i2 (congrArg Mat3.a01 P), q i3 (congrArg Mat3.a02 P)⟩,
    ⟨q i4 (congrArg Mat3.a10 P), q i5 (congrArg Mat3.a11 P), q i6 (congrArg Mat3.a12 P)⟩, q i7 (congrArg Mat3.a20 P),
    q i8 (congrArg Mat3.a21 P), q i9 (congrArg Mat3.a22 P)⟩, ?_⟩
  rw [U, ← Mat3.mul_assoc, C]
  apply Mat3.ext <;> simp only [Mat3.mul] <;> ring1

end QOU.QCalculus.FiveTwoConnection
