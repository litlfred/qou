import QOU.Transcendental.MathlibExt.SummatoryContinuation.ExistsFactor
import QOU.Transcendental.MathlibExt.SummatoryContinuation.IsBigOOfNeZero
import QOU.Transcendental.MathlibExt.SummatoryContinuation.MulContEq

/-!
# Littlewood's theorem for every Dirichlet character

For `r ≥ 0`, the function `L(s, χ)` has no zero with `Re s > r` if and only if
`∑_{k ≤ n} χ(k) μ(k) = O(n^σ)` for every `σ > r`. For `χ = 1` modulo `1` and `r = 1/2` this is
Littlewood's equivalence for the Riemann hypothesis; for the other characters it is the same
statement for the generalised Riemann hypothesis.

From the bound to the zeros: the summatory function continues `1/L`. From the zeros to the bound:
`1/L` grows slower than every power of `|t|` (`HalfPlaneGrowth.norm_le_and_inv_le`), and Perron's
formula of order one turns this into the bound (`PerronSum.isBigO_sum`).

Bean qou-pddf.

Archimedean step: T2 LFunction_ne_zero_iff

## References
- [littlewood1912]
- [titchmarsh1986] §14.25
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **Littlewood's theorem for every Dirichlet character.** For `r ≥ 0`, the function `L(s, χ)`
has no zero with `Re s > r` (apart from the point `s = 1`, where `L` has a pole or is nonzero)
if and only if `∑_{k ≤ n} χ(k) μ(k) = O(n^σ)` for every `σ > r`. -/
theorem LFunction_ne_zero_iff {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) {r : ℝ}
    (hr : 0 ≤ r) :
    (∀ s : ℂ, r < s.re → s ≠ 1 → χ.LFunction s ≠ 0) ↔
    ∀ σ : ℝ, r < σ → (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n,
      χ k * (ArithmeticFunction.moebius k : ℂ)) =O[atTop] fun n : ℕ => (n : ℝ) ^ σ := by
  obtain ⟨Z, P, hZ, hP, hPB, hP0, hZ0, hpoly, h1, hmu⟩ := exists_factor χ
  have hsub : {s : ℂ | r < s.re} ⊆ {s | 0 < s.re} := fun s hs => hr.trans_lt hs
  have hsum : ∀ s : ℂ, 1 < s.re →
      LSeriesSummable (fun n => χ n * (ArithmeticFunction.moebius n : ℂ)) s := fun s hs =>
    DirichletCharacter.LSeriesSummable_mul χ (ArithmeticFunction.LSeriesSummable_moebius_iff.2 hs)
  constructor
  · intro h σ hσ
    refine isBigO_of_ne_zero (c := r + 2) (σ₁ := 20) hr (by linarith)
      (hsum _ (by simp; linarith)) (hZ.mono hsub)
      (fun s hs h' => ?_) (fun a ha => ?_) h1 (hP.mono hsub) (fun s hs => hPB s (hr.trans_lt hs))
      (fun s hs => hmu s (by rw [hs]; linarith)) hσ
    · obtain ⟨a, b⟩ := (hZ0 s (hr.trans_lt hs)).1 h'
      exact h s hs a b
    · obtain ⟨C, hC⟩ := hpoly a (hr.trans_lt ha)
      exact ⟨C, 1, fun s hs => by simpa using hC s hs⟩
  · intro h s hs hne h0
    have hs0 := hr.trans_lt hs
    obtain ⟨σ, h2, h3⟩ := exists_between hs
    have hsub' : {s : ℂ | σ < s.re} ⊆ {s | 0 < s.re} := fun s hs => (hr.trans_lt h2).trans hs
    have := mul_cont_eq (hr.trans h2.le) (h σ h2) (hZ.mono hsub') (hP.mono hsub')
      (fun w hw => ⟨hsum w hw, hmu w hw⟩) h3
    rw [(hZ0 s hs0).2 ⟨hne, h0⟩, zero_mul] at this
    exact hP0 s hs0 hne this.symm

end SummatoryContinuation
