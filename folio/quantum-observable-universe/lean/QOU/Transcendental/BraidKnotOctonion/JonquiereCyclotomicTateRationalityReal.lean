import BraidKnotOctonion.JonquiereCyclotomicTateRationality
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.ZetaValues

/-!
# Archimedean Specialisation of `JonquiereCyclotomicTateRationality`

The algebraic module proves the Tate-rational factorisation over any field of
characteristic zero. This file states the complex-analytic form: Jonquière's
polylogarithm inversion formula at the root `ζ_K = e^{2πi/K}`, with the formal
Tate period `τ` specialised to `2πi`.
-/

namespace QOU.Transcendental.BraidKnotOctonion.JonquiereCyclotomicTateRationalityReal

open Complex Real

/-- The polylogarithm on the unit circle, `Li_n(z) = Σ_{m ≥ 1} z^m / mⁿ`. -/
noncomputable def polylogSeries (n : ℕ) (z : ℂ) : ℂ :=
  ∑' m : ℕ, z ^ (m + 1) / ((m : ℂ) + 1) ^ n

/-- **Proposition (`prop:jonquiere-cyclotomic-tate-rationality`, analytic form).**
    For `n ≥ 2`, `K ≥ 2` and `ζ_K = e^{2πi/K}`,
    `Li_n(ζ_K) - (-1)^{n-1} Li_n(ζ_K⁻¹) = -((2πi)ⁿ / n!) · B_n(1/K)`.
    Proved from Mathlib's Fourier series of the Bernoulli functions
    (`hasSum_one_div_nat_pow_mul_fourier`): the `m`-th Fourier coefficient at
    `x = 1/K` is `ζ_K^m`, and the two summands are the polylogarithm at `ζ_K`
    and, with sign `(-1)ⁿ`, at `ζ_K⁻¹`. -/
theorem jonquiere_tate_rationality_complex
    (n K : ℕ) (_hn : 2 ≤ n) (_hK : 2 ≤ K) :
    polylogSeries n (exp (2 * π * I / K)) -
        (-1) ^ (n - 1) * polylogSeries n (exp (2 * π * I / K))⁻¹ =
      -((2 * π * I) ^ n / (n.factorial : ℂ)) *
        Polynomial.aeval (1 / (K : ℂ)) (Polynomial.bernoulli n) := by
  -- Ref: [lewin1981] Lewin, Polylogarithms and Associated Functions, §7.2 (Jonquière inversion)
  have hK1 : (1 : ℝ) ≤ K := by exact_mod_cast (by omega : 1 ≤ K)
  have hx : (1 / (K : ℝ)) ∈ Set.Icc (0 : ℝ) 1 :=
    ⟨by positivity, by rw [div_le_one (by linarith)]; exact hK1⟩
  have h := hasSum_one_div_nat_pow_mul_fourier _hn hx
  -- the shifted series (the `m = 0` term vanishes since `n ≥ 2`)
  have h0 : HasSum (fun m : ℕ => (1 : ℂ) / ((m + 1 : ℕ) : ℂ) ^ n *
      (fourier ((m + 1 : ℕ) : ℤ) ((1 / (K : ℝ) : ℝ) : UnitAddCircle) +
        (-1 : ℂ) ^ n * fourier (-((m + 1 : ℕ) : ℤ)) ((1 / (K : ℝ) : ℝ) : UnitAddCircle)))
      (-(2 * π * I) ^ n / (n.factorial : ℂ) * bernoulliFun n (1 / (K : ℝ))) := by
    have := (hasSum_nat_add_iff' 1).mpr h
    simpa [zero_pow (by omega : n ≠ 0)] using this
  set ζ : ℂ := exp (2 * π * I / K) with hζ
  have hK0 : (K : ℂ) ≠ 0 := by exact_mod_cast (by omega : K ≠ 0)
  have hfp : ∀ m : ℕ, fourier ((m + 1 : ℕ) : ℤ) ((1 / (K : ℝ) : ℝ) : UnitAddCircle) = ζ ^ (m + 1) := by
    intro m
    rw [fourier_coe_apply, hζ, ← Complex.exp_nat_mul]
    congr 1
    push_cast
    field_simp
  have hfn : ∀ m : ℕ, fourier (-((m + 1 : ℕ) : ℤ)) ((1 / (K : ℝ) : ℝ) : UnitAddCircle) =
      ζ⁻¹ ^ (m + 1) := by
    intro m
    rw [fourier_coe_apply, hζ, ← Complex.exp_neg, ← Complex.exp_nat_mul]
    congr 1
    push_cast
    field_simp
  simp only [hfp, hfn] at h0
  have hnorm : ∀ w : ℂ, ‖w‖ = 1 → Summable (fun m : ℕ => w ^ (m + 1) / ((m : ℂ) + 1) ^ n) := by
    intro w hw
    refine Summable.of_norm ?_
    have hs : Summable (fun m : ℕ => (1 : ℝ) / ((m : ℝ) + 1) ^ n) := by
      have := (Real.summable_one_div_nat_pow (p := n)).mpr (by omega)
      simpa using (summable_nat_add_iff 1).mpr this
    refine hs.congr fun m => ?_
    simp [norm_pow, hw]
    norm_cast
  have hζn : ‖ζ‖ = 1 := by
    rw [hζ, Complex.norm_exp]
    simp
  have hζi : ‖ζ⁻¹‖ = 1 := by rw [norm_inv, hζn, inv_one]
  have hA := hnorm ζ hζn
  have hB := hnorm ζ⁻¹ hζi
  have hsum := (hA.hasSum.add (hB.hasSum.mul_left ((-1 : ℂ) ^ n)))
  have heq : (fun m : ℕ => ζ ^ (m + 1) / ((m : ℂ) + 1) ^ n +
      (-1 : ℂ) ^ n * (ζ⁻¹ ^ (m + 1) / ((m : ℂ) + 1) ^ n)) = fun m : ℕ => (1 : ℂ) / ((m + 1 : ℕ) : ℂ) ^ n *
      (ζ ^ (m + 1) + (-1 : ℂ) ^ n * ζ⁻¹ ^ (m + 1)) := by
    ext m; push_cast; ring
  rw [heq] at hsum
  have hval := hsum.unique h0
  have hbern : (bernoulliFun n (1 / (K : ℝ)) : ℂ) =
      Polynomial.aeval (1 / (K : ℂ)) (Polynomial.bernoulli n) := by
    have h1 : (1 / (K : ℂ)) = algebraMap ℝ ℂ (1 / (K : ℝ)) := by simp
    rw [h1, Polynomial.aeval_algebraMap_apply]
    rw [bernoulliFun, Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map,
      Polynomial.eval_map_algebraMap]
    rfl
  have hsgn : -((-1 : ℂ) ^ (n - 1)) = (-1) ^ n := by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    simp [pow_succ]
  unfold polylogSeries
  have hL : ∑' m : ℕ, ζ ^ (m + 1) / ((m : ℂ) + 1) ^ n -
      (-1 : ℂ) ^ (n - 1) * ∑' m : ℕ, ζ⁻¹ ^ (m + 1) / ((m : ℂ) + 1) ^ n =
      ∑' m : ℕ, ζ ^ (m + 1) / ((m : ℂ) + 1) ^ n +
        (-1 : ℂ) ^ n * ∑' m : ℕ, ζ⁻¹ ^ (m + 1) / ((m : ℂ) + 1) ^ n := by
    rw [← hsgn]; ring
  rw [hL, hval, ← hbern]
  ring

end QOU.Transcendental.BraidKnotOctonion.JonquiereCyclotomicTateRationalityReal
