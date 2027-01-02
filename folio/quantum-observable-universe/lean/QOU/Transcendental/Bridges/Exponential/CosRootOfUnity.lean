import QOU.Core.VolumeConjectureCuts
import QOU.Transcendental.Realisation.AlgebraicRootRealisation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# QOU.Transcendental.Bridges.Exponential.CosRootOfUnity — `cosCut N` names `cos(2π/N)`

Bean `qou-tnz2`; owner rulings 2026-12-04 (21:01Z conjectures on cuts; 21:56Z
"Cuts and or solutions to algebraic eqns?": algebraic numbers stay algebraic and
reach the real place by root isolation). Exponential family (`cos` is a value of
`exp`); `cos(2π/N)` itself is algebraic. Only another bridge or the root imports
this file.

Human statement (`realise_cosCut`): *for `N ≥ 4`, the root-isolation cut of the
Chebyshev polynomial `cosRootPoly N` on `[1 − 25/N², 1]` has real point
`cos(2π/N)`.*

Proof. With `P = cosRootPoly N`, `P(cos θ)·sin θ = sin(Nθ/2)·w(θ)` where `w = 1`
for even `N` (`U_{N/2−1}`) and `w = 2cos(θ/2) > 0` for odd `N` (`U_m + U_{m−1}`).
The interval sits strictly between `cos(4π/N)` and `cos(2π/N)`
(`1 − 2π²/N² ≤ cos(2π/N)` and `cos(4π/N) ≤ 1 − 32/N²`), so `P(left) < 0 < P(1)`,
bisection applies, and the only zero of `sin(Nθ/2)` with `0 < θ < 4π/N` is
`θ = 2π/N`.

Archimedean step: T2 realise_cosCut

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Exponential.CosRootOfUnity

open QOU.Core.LawvereCut QOU.Core.AlgebraicRootCut QOU.Core.VolumeConjectureCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AlgebraicRootRealisation Polynomial Real

/-- `P(cos θ)·sin θ = sin(Nθ/2)·w` with `w > 0` on `[0, π)`. -/
theorem cosRootPoly_eval_cos (N : ℕ) (θ : ℝ) (h0 : 0 ≤ θ) (hπ : θ < π) :
    ∃ w : ℝ, 0 < w ∧ ((cosRootPoly N).map (algebraMap ℚ ℝ)).eval (cos θ) * sin θ =
      sin (N * θ / 2) * w := by
  unfold cosRootPoly
  split_ifs with hpar
  · refine ⟨1, one_pos, ?_⟩
    rw [Chebyshev.map_U, Chebyshev.U_real_cos, mul_one]
    congr 1
    have hN2 : (N : ℝ) = 2 * ((N / 2 : ℕ) : ℝ) := by
      have := Nat.div_add_mod N 2; rw [hpar] at this; exact_mod_cast this.symm
    simp only [Int.cast_sub, Int.cast_natCast, Int.cast_one]; rw [hN2]; ring
  · refine ⟨2 * cos (θ / 2), ?_, ?_⟩
    · have : cos (θ / 2) > 0 := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], by linarith⟩
      linarith
    rw [Polynomial.map_add, Chebyshev.map_U, Chebyshev.map_U, eval_add, add_mul,
      Chebyshev.U_real_cos, Chebyshev.U_real_cos]
    have hN2 : (N : ℝ) = 2 * ((N / 2 : ℕ) : ℝ) + 1 := by
      have := Nat.div_add_mod N 2
      have h1 : N % 2 = 1 := by omega
      rw [h1] at this; exact_mod_cast this.symm
    simp only [Int.cast_sub, Int.cast_natCast, Int.cast_one]
    set m : ℝ := ((N / 2 : ℕ) : ℝ)
    have e1 : (m + 1) * θ = N * θ / 2 + θ / 2 := by rw [hN2]; ring
    have e2 : (m - 1 + 1) * θ = N * θ / 2 - θ / 2 := by rw [hN2]; ring
    rw [e1, e2, sin_add, sin_sub]; ring

theorem four_pi_div_le_pi (N : ℕ) (hN : 4 ≤ N) : 4 * π / N ≤ π := by
  have hN' : (4 : ℝ) ≤ N := by exact_mod_cast hN
  rw [div_le_iff₀ (by linarith)]; nlinarith [pi_pos]

/-- The isolating interval lies strictly inside `(cos(4π/N), cos(2π/N))`. -/
theorem cosLeft_bounds (N : ℕ) (hN : 4 ≤ N) :
    cos (4 * π / N) < (cosLeft N : ℝ) ∧ (cosLeft N : ℝ) < cos (2 * π / N) := by
  have hN' : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hL : (cosLeft N : ℝ) = 1 - 25 / (N : ℝ) ^ 2 := by unfold cosLeft; push_cast; ring
  rw [hL]
  constructor
  · have h := cos_le_one_sub_mul_cos_sq (x := 4 * π / N)
      (by rw [abs_of_nonneg (by positivity)]; exact four_pi_div_le_pi N hN)
    have : 2 / π ^ 2 * (4 * π / N) ^ 2 = 32 / (N : ℝ) ^ 2 := by
      field_simp; norm_num
    rw [this] at h
    have : 25 / (N : ℝ) ^ 2 < 32 / (N : ℝ) ^ 2 :=
      div_lt_div_of_pos_right (by norm_num) (by positivity)
    linarith
  · have h := one_sub_sq_div_two_le_cos (x := 2 * π / N)
    have : (2 * π / N) ^ 2 / 2 = 2 * π ^ 2 / (N : ℝ) ^ 2 := by field_simp
    rw [this] at h
    have hp : 2 * π ^ 2 < 25 := by nlinarith [pi_lt_d2, pi_pos]
    have : 2 * π ^ 2 / (N : ℝ) ^ 2 < 25 / (N : ℝ) ^ 2 :=
      div_lt_div_of_pos_right hp (by positivity)
    linarith

theorem eval_cast (P : ℚ[X]) (q : ℚ) :
    (P.map (algebraMap ℚ ℝ)).eval (q : ℝ) = ((P.eval q : ℚ) : ℝ) := by
  rw [eval_map]; exact Polynomial.eval₂_at_apply (algebraMap ℚ ℝ) q

theorem cosRootPoly_eval_one_pos (N : ℕ) (hN : 2 ≤ N) : 0 < (cosRootPoly N).eval 1 := by
  unfold cosRootPoly
  have h1 : 1 ≤ N / 2 := by omega
  have h1' : (1 : ℚ) ≤ ((N / 2 : ℕ) : ℚ) := by exact_mod_cast h1
  split_ifs
  · rw [Chebyshev.U_eval_one]; simp only [Int.cast_sub, Int.cast_natCast, Int.cast_one]; linarith
  · rw [eval_add, Chebyshev.U_eval_one, Chebyshev.U_eval_one]
    simp only [Int.cast_sub, Int.cast_natCast, Int.cast_one]; linarith

/-- Zeros of `P ∘ cos` on `[0, 4π/N)`: only `2π/N` (`P(1) ≠ 0`). -/
theorem eq_of_eval_cos_eq_zero (N : ℕ) (hN : 4 ≤ N) (θ : ℝ) (h0 : 0 ≤ θ)
    (h4 : θ < 4 * π / N)
    (hz : ((cosRootPoly N).map (algebraMap ℚ ℝ)).eval (cos θ) = 0) : θ = 2 * π / N := by
  have hN' : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hθπ : θ < π := lt_of_lt_of_le h4 (four_pi_div_le_pi N hN)
  rcases h0.lt_or_eq with hpos | h0'
  · obtain ⟨w, hw, hg⟩ := cosRootPoly_eval_cos N θ h0 hθπ
    rw [hz, zero_mul] at hg
    have hs : sin (N * θ / 2) = 0 := by
      rcases mul_eq_zero.mp hg.symm with h | h
      · exact h
      · exact absurd h hw.ne'
    have hlt : N * θ / 2 < 2 * π := by
      rw [lt_div_iff₀ hNpos] at h4; linarith
    have hgt : 0 < N * θ / 2 := by positivity
    have hs' : sin (N * θ / 2 - π) = 0 := by rw [sin_sub_pi, hs, neg_zero]
    have := (sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith)).mp hs'
    rw [eq_div_iff hNpos.ne']; linarith
  · exfalso
    subst h0'
    rw [cos_zero, show (1 : ℝ) = ((1 : ℚ) : ℝ) by norm_num, eval_cast] at hz
    have h1 := cosRootPoly_eval_one_pos N (by omega)
    have : (((cosRootPoly N).eval 1 : ℚ) : ℝ) > 0 := by exact_mod_cast h1
    linarith

/-- The left end has `P < 0`. -/
theorem cosRootPoly_eval_left_neg (N : ℕ) (hN : 4 ≤ N) :
    (cosRootPoly N).eval (cosLeft N) < 0 := by
  have hN' : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  obtain ⟨hlo, hhi⟩ := cosLeft_bounds N hN
  have h4π := four_pi_div_le_pi N hN
  have ha1 : -1 ≤ (cosLeft N : ℝ) := le_trans (neg_one_le_cos _) hlo.le
  have ha2 : (cosLeft N : ℝ) ≤ 1 := le_trans hhi.le (cos_le_one _)
  set θ := arccos (cosLeft N : ℝ)
  have hc : cos θ = (cosLeft N : ℝ) := cos_arccos ha1 ha2
  have hθ0 : 0 ≤ θ := arccos_nonneg _
  have hθπ : θ ≤ π := arccos_le_pi _
  have h2le : 2 * π / N ≤ π := le_trans (by gcongr; norm_num) h4π
  have hlt1 : 2 * π / N < θ := by
    by_contra h; push_neg at h
    have := strictAntiOn_cos.antitoneOn ⟨hθ0, hθπ⟩ ⟨by positivity, h2le⟩ h
    linarith
  have hlt2 : θ < 4 * π / N := by
    by_contra h; push_neg at h
    have := strictAntiOn_cos.antitoneOn ⟨by positivity, h4π⟩ ⟨hθ0, hθπ⟩ h
    linarith
  have hθpos : 0 < θ := lt_of_le_of_lt (by positivity) hlt1
  have hθπ' : θ < π := lt_of_lt_of_le hlt2 h4π
  obtain ⟨w, hw, hg⟩ := cosRootPoly_eval_cos N θ hθ0 hθπ'
  have hsinθ : 0 < sin θ := sin_pos_of_pos_of_lt_pi hθpos hθπ'
  have hsN : sin (N * θ / 2) < 0 := by
    have e : sin (N * θ / 2) = - sin (N * θ / 2 - π) := by rw [sin_sub_pi, neg_neg]
    have h1 : 0 < N * θ / 2 - π := by
      rw [div_lt_iff₀ hNpos] at hlt1; linarith
    have h2 : N * θ / 2 - π < π := by
      rw [lt_div_iff₀ hNpos] at hlt2; linarith
    rw [e]; linarith [sin_pos_of_pos_of_lt_pi h1 h2]
  rw [hc, eval_cast] at hg
  have hneg : (((cosRootPoly N).eval (cosLeft N) : ℚ) : ℝ) * sin θ < 0 := by
    rw [hg]; exact mul_neg_of_neg_of_pos hsN hw
  have : (((cosRootPoly N).eval (cosLeft N) : ℚ) : ℝ) < 0 := by
    by_contra h; push_neg at h
    linarith [mul_nonneg h hsinθ.le]
  exact_mod_cast this

/-- **Bridge.** For `N ≥ 4`, the real point of `cosCut N` is `cos(2π/N)`. -/
theorem realise_cosCut (N : ℕ) (hN : 4 ≤ N) :
    realise (cosCut N) (rootCut_located _ (cosLeft_le_one N)) = cos (2 * π / N) := by
  have h4π := four_pi_div_le_pi N hN
  have hs := realise_spec (cosCut N) (rootCut_located _ (cosLeft_le_one N))
  have hxa : ((cosLeft N : ℚ) : ℝ) ≤ realise (cosCut N) (rootCut_located _ (cosLeft_le_one N)) :=
    hs.1 _ ⟨0, le_rfl⟩
  have hx1 : realise (cosCut N) (rootCut_located _ (cosLeft_le_one N)) ≤ ((1 : ℚ) : ℝ) :=
    hs.2 _ ⟨0, le_rfl⟩
  have hsign : (cosRootPoly N).eval (cosLeft N) * (cosRootPoly N).eval 1 ≤ 0 :=
    (mul_neg_of_neg_of_pos (cosRootPoly_eval_left_neg N hN)
      (cosRootPoly_eval_one_pos N (by omega))).le
  set x := realise (cosCut N) (rootCut_located _ (cosLeft_le_one N)) with hxdef
  have hz : ((cosRootPoly N).map (algebraMap ℚ ℝ)).eval x = 0 :=
    eval_realise_rootCut (cosRootPoly N) (cosLeft_le_one N) hsign
  push_cast at hx1
  obtain ⟨hlo, -⟩ := cosLeft_bounds N hN
  have hx1' : -1 ≤ x := by linarith [neg_one_le_cos (4 * π / N)]
  have hc : cos (arccos x) = x := cos_arccos hx1' hx1
  have hθ0 : 0 ≤ arccos x := arccos_nonneg x
  have hθπ : arccos x ≤ π := arccos_le_pi x
  have hlt : arccos x < 4 * π / N := by
    by_contra h; push_neg at h
    have := strictAntiOn_cos.antitoneOn ⟨by positivity, h4π⟩ ⟨hθ0, hθπ⟩ h
    linarith
  rw [← hc] at hz
  rw [← hc, eq_of_eval_cos_eq_zero N hN _ hθ0 hlt hz]

end QOU.Transcendental.Bridges.Exponential.CosRootOfUnity
