import QOU.Transcendental.Zeta.AdelicGammaFactor
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.NumberTheory.EulerProduct.DirichletLSeries
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# The adelic functional equation of `ζ`, assembled place by place from located cuts

Real `t > 1`. The functional equation `ζ(1 − t) = 2 (2π)^(-t) cos(π t/2) Γ(t) ζ(t)` is read as
a product over the places of `ℚ`:

* **archimedean place**: `2 (2π)^(-t) cos(π t/2)` (elementary) times `Γ(t) = exp (log Γ (y+m))`,
  where `log Γ(y+m)` is a located cut by the rate `1/(n+1)`
  (`GammaLocatedCut.logGamma_shift_convergesTo`); the archimedean gamma factor itself is
  normalised in `AdelicGammaFactor`;
* **finite places `p`**: the local factor `L_p(t) = (1 − p^(-t))⁻¹`, a geometric cut
  (the second conjunct of `adelic_functional_equation_cut`);
* **assembly**: the Euler partial products over the primes below `n`.

`adelic_functional_equation_cut` states that the product of the archimedean cut sequence and the
Euler partial products is a located cut whose point is `ζ(1 − t)`.

Inputs from Mathlib, named and not re-proved: the continuation and functional equation of
`riemannZeta` (`riemannZeta_one_sub`; this is input H5 of `ContinuationBoundary`) and the Euler
product on `1 < re s` (`riemannZeta_eulerProduct`). Nothing here proves them from located cuts.
The statement is for `t > 1`; the critical strip needs the continuation itself as a cut and is
not claimed.

Literature: Tate (1950/1967) §3; Iwasawa (1952); Mathlib `NumberTheory.LSeries.RiemannZeta`.
Archimedean step: T2 `adelic_functional_equation_cut`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.AdelicFunctionalEquation

open Real Filter Topology QOU.Core.CutLimit QOU.Transcendental.GammaLocatedCut Nat

/-- The local factor at the finite place `p`, at real `t`: `(1 − p^(-t))⁻¹`. -/
noncomputable def localFactor (p : ℕ) (t : ℝ) : ℝ := (1 - (p : ℝ) ^ (-t))⁻¹

/-- The archimedean-times-finite sequence of the assembly. -/
noncomputable def assembled (t y : ℝ) (m : ℕ) (n : ℕ) : ℝ :=
  2 * (2 * π) ^ (-t) * Real.cos (π * t / 2) *
    Real.exp ((∑ j ∈ Finset.range m, Real.log (y + j)) +
      Real.BohrMollerup.logGammaSeq y (n + 1)) *
    ∏ p ∈ primesBelow n, localFactor p t

/-- **The adelic functional equation at real `t > 1`, as located cuts, place by place.**
The first conjunct splits `t = y + m` with `0 < y ≤ 1`. The second says each finite place `p`
contributes its geometric cut. The third says the product of the archimedean cut sequence and
the Euler partial products is a located cut whose point is `ζ(1 − t)`. -/
theorem adelic_functional_equation_cut {t : ℝ} (ht : 1 < t) :
    ∃ (y : ℝ) (m : ℕ), 0 < y ∧ y ≤ 1 ∧ t = y + m ∧
      (∀ p : ℕ, 2 ≤ p →
        ConvergesTo (fun n : ℕ => ∑ k ∈ Finset.range n, ((p : ℝ) ^ (-t)) ^ k)
          (localFactor p t)) ∧
      ∃ L : ℝ, ConvergesTo (assembled t y m) L ∧ riemannZeta (1 - (t : ℂ)) = (L : ℂ) := by
  have ofT : ∀ {a : ℕ → ℝ} {L : ℝ}, Tendsto a atTop (𝓝 L) → ConvergesTo a L := by
    intro a L h
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h ε hε
    exact ⟨N, fun n hn => by simpa [Real.dist_eq] using hN n hn⟩
  have toT : ∀ {a : ℕ → ℝ} {L : ℝ}, ConvergesTo a L → Tendsto a atTop (𝓝 L) := by
    intro a L h
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := tendstoEps_of_convergesTo h ε hε
    exact ⟨N, fun n hn => by simpa [Real.dist_eq] using hN n hn⟩
  obtain ⟨y, m, hy0, hy1, hty⟩ : ∃ (y : ℝ) (m : ℕ), 0 < y ∧ y ≤ 1 ∧ t = y + m := by
    have h1 : 1 ≤ ⌈t⌉₊ := Nat.one_le_iff_ne_zero.2 (Nat.ceil_pos.2 (by linarith : 0 < t)).ne'
    have hlt := Nat.ceil_lt_add_one (by linarith : 0 ≤ t)
    have hle := Nat.le_ceil t
    refine ⟨t - (⌈t⌉₊ - 1 : ℕ), ⌈t⌉₊ - 1, ?_, ?_, by ring⟩
    · rw [Nat.cast_sub h1]; push_cast; linarith
    · rw [Nat.cast_sub h1]; push_cast; linarith
  have hloc : ∀ p : ℕ, 2 ≤ p →
      ConvergesTo (fun n : ℕ => ∑ k ∈ Finset.range n, ((p : ℝ) ^ (-t)) ^ k) (localFactor p t) := by
    intro p hp
    have hp1 : (1 : ℝ) < p := by exact_mod_cast hp
    have h0 : 0 ≤ (p : ℝ) ^ (-t) := by positivity
    have h1 : (p : ℝ) ^ (-t) < 1 := Real.rpow_lt_one_of_one_lt_of_neg hp1 (by linarith)
    exact ofT (hasSum_geometric_of_lt_one h0 h1).tendsto_sum_nat
  refine ⟨y, m, hy0, hy1, hty, hloc, ?_⟩
  -- Euler product, real partial products
  have hre : 1 < ((t : ℂ)).re := by simpa using ht
  have hE := riemannZeta_eulerProduct hre
  have hcast : ∀ n : ℕ, ((∏ p ∈ primesBelow n, localFactor p t : ℝ) : ℂ) =
      ∏ p ∈ primesBelow n, (1 - (p : ℂ) ^ (-(t : ℂ)))⁻¹ := by
    intro n
    push_cast
    refine Finset.prod_congr rfl fun p _ => ?_
    unfold localFactor
    push_cast
    rw [← Complex.ofReal_natCast, ← Complex.ofReal_neg, ← Complex.ofReal_cpow (Nat.cast_nonneg _)]
  have hE' : Tendsto (fun n : ℕ => ((∏ p ∈ primesBelow n, localFactor p t : ℝ) : ℂ)) atTop
      (𝓝 (riemannZeta (t : ℂ))) := by
    simpa only [hcast] using hE
  have hEre : Tendsto (fun n : ℕ => ∏ p ∈ primesBelow n, localFactor p t) atTop
      (𝓝 (riemannZeta (t : ℂ)).re) := by
    have := (Complex.continuous_re.tendsto _).comp hE'
    exact this.congr (fun n => Complex.ofReal_re _)
  have hZ : riemannZeta (t : ℂ) = ((riemannZeta (t : ℂ)).re : ℂ) := by
    have h2 : Tendsto (fun n : ℕ => ((∏ p ∈ primesBelow n, localFactor p t : ℝ) : ℂ)) atTop
        (𝓝 (((riemannZeta (t : ℂ)).re : ℝ) : ℂ)) :=
      (Complex.continuous_ofReal.tendsto _).comp hEre
    exact tendsto_nhds_unique hE' h2
  -- Gamma part
  have hG := toT (logGamma_shift_convergesTo hy0 hy1 m)
  have hGexp : Tendsto (fun n : ℕ => Real.exp ((∑ j ∈ Finset.range m, Real.log (y + j)) +
      Real.BohrMollerup.logGammaSeq y (n + 1))) atTop (𝓝 (Real.Gamma t)) := by
    have := (Real.continuous_exp.tendsto _).comp hG
    rw [hty, Function.comp_def] at *
    simpa [Real.exp_log (Real.Gamma_pos_of_pos (by positivity : 0 < y + m))] using this
  set L : ℝ := 2 * (2 * π) ^ (-t) * Real.cos (π * t / 2) * Real.Gamma t *
    (riemannZeta (t : ℂ)).re with hL
  have hT : Tendsto (assembled t y m) atTop (𝓝 L) := by
    have := (hGexp.const_mul (2 * (2 * π) ^ (-t) * Real.cos (π * t / 2))).mul hEre
    exact this
  refine ⟨L, ofT hT, ?_⟩
  have hs : ∀ n : ℕ, (t : ℂ) ≠ -n := by
    intro n h
    have := congrArg Complex.re h
    simp at this
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  rw [riemannZeta_one_sub hs (by
    intro h; have := congrArg Complex.re h; simp at this; linarith)]
  have e1 : (((2 * π) ^ (-t) : ℝ) : ℂ) = (2 * (π : ℂ)) ^ (-(t : ℂ)) := by
    rw [Complex.ofReal_cpow (by positivity)]
    push_cast
    rfl
  rw [hL]
  push_cast [e1]
  rw [← hZ]
  rw [← Complex.Gamma_ofReal]
  ring

end QOU.Transcendental.Zeta.AdelicFunctionalEquation
