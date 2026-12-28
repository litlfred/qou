import QOU.Transcendental.BraidsAndKnots.TorusKnotKashaev
import QOU.Transcendental.Observations.PeriodWeight
import QOU.Observations.B1TorusKnotRowsTheorem
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.LinkVolumeTorusLink

/-!
# The torus-knot rows of the depth correspondence

Compiled formalisation of `prop:b1-torus-knot-rows-theorem`. The volume is that of the link
`z^p = w^q` in `S³`, and it is proved to be `0` (`isLinkVolume_torusLink`). One cited theorem enters as a named
hypothesis on the function `cs`: the Chern–Simons value on the component of `k` is `csCoeff p q k · π²` modulo `π²ℤ`. The Kashaev invariants
are those of the closed braid `(σ_0 ⋯ σ_{p-2})^q`, and their growth is proved (`torus_knot_kashaev`).
The placement of the values in the weight filtration is proved.

Archimedean step: T1 b1_torus_knot_rows
-/

namespace QOU.AppendixSurreals.B1TorusKnotRowsTheorem

open QOU.HyperbolicVolume QOU.AppendixSurreals.PeriodWeight QOU.WeightFiltration Complex

/-- **The torus-knot rows.** For coprime `p, q ≥ 2`: the volume lies in every step of the period
filtration; on every component of irreducible characters, every representative of the Chern–Simons
value is a product of two periods of weight `1`, so it lies in step `2`; on the component of `1` it
is non-zero; and the growth rate of the Kashaev invariants,
the values at `q = e^{2πi/N}` of the coloured Jones polynomials of the closed torus braid, is the volume (`N = d + 1`). -/
theorem b1_torus_knot_rows (cs : ℕ → ℕ → ℕ → ℝ)
    (cs_eq : ∀ p q k, p.Coprime q → 2 ≤ p → 2 ≤ q → k < p * q → ¬ p ∣ k → ¬ q ∣ k →
      ∃ l : ℤ, cs p q k = ((csCoeff p q k + l : ℚ) : ℝ) * Real.pi ^ 2)
    (p q : ℕ) (hpq : p.Coprime q) (hp : 2 ≤ p) (hq : 2 ≤ q)
    {r : ℕ → ℂˣ} (hr : ∀ d, (r d : ℂ) = exp (Real.pi * I / (2 * (d + 1 : ℕ))))
    {vol : ℝ} (hvol : IsLinkVolume (torusLink p q) vol) :
    (∀ n, (vol : ℂ) ∈ periodStep n) ∧
    (∀ k < p * q, ¬ p ∣ k → ¬ q ∣ k → ∀ m : ℤ,
      (∃ u ∈ periodStep 1, ∃ v ∈ periodStep 1, ((cs p q k + m * Real.pi ^ 2 : ℝ) : ℂ) = u * v) ∧
      ((cs p q k + m * Real.pi ^ 2 : ℝ) : ℂ) ∈ periodStep 2) ∧
    (∀ m : ℤ, cs p q 1 ≠ m * Real.pi ^ 2) ∧
    Filter.Tendsto (fun d : ℕ => 2 * Real.pi / (d + 1 : ℕ) *
      Real.log ‖MathlibExt.KashaevJones.colouredJones (d + 1) (r d) ⟨p - 1, QOU.Mass.QuantumSl2.Alg.torusBraid (p - 1) q⟩‖) Filter.atTop
      (nhds vol) := by
  have hv := (isLinkVolume_torusLink (p := p) (q := q) (by omega) (by omega)).1 hvol
  refine ⟨fun n => ?_, fun k hk hpk hqk m => ?_, fun m h => ?_, ?_⟩
  · rw [hv, ofReal_zero]; exact InWeight.zero n
  · obtain ⟨l, hl⟩ := cs_eq p q k hpq hp hq hk hpk hqk
    have hu := InWeight.smul (-(csCoeff p q k + l + m)) pi_I_mem_periodStep_one
    have h : ((cs p q k + m * Real.pi ^ 2 : ℝ) : ℂ) =
        (-(csCoeff p q k + l + m)) • ((Real.pi : ℂ) * I) * ((Real.pi : ℂ) * I) := by
      rw [hl, Algebra.smul_def, eq_ratCast]
      push_cast
      linear_combination ((csCoeff p q k + l + m) * (Real.pi : ℂ) ^ 2) * I_sq
    exact ⟨⟨_, hu, _, pi_I_mem_periodStep_one, h⟩, h ▸ InWeight.mul hu pi_I_mem_periodStep_one⟩
  · obtain ⟨l, hl⟩ := cs_eq p q 1 hpq hp hq (by nlinarith) (by simp; omega) (by simp; omega)
    rw [hl] at h
    have h' := mul_right_cancel₀ (pow_ne_zero 2 Real.pi_ne_zero) h
    refine csCoeff_one_ne_int hp hq (m - l) ?_
    have : csCoeff p q 1 + l = m := by exact_mod_cast h'
    push_cast
    linear_combination this
  · rw [hv]
    have hne : p ≠ q := fun h => by rw [h, Nat.coprime_self] at hpq; omega
    rcases lt_or_gt_of_ne hne with h | h
    · exact (QOU.BraidsAndKnots.torus_knot_kashaev ⟨hp, h, hpq⟩ (.inl ⟨by omega, rfl⟩) hr fun _ => rfl).2.2.2
    · exact (QOU.BraidsAndKnots.torus_knot_kashaev ⟨hq, h, hpq.symm⟩ (.inr ⟨by omega, rfl⟩) hr fun _ => rfl).2.2.2

end QOU.AppendixSurreals.B1TorusKnotRowsTheorem
