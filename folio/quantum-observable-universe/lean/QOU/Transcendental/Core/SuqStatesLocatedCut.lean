import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.MassTheory.MTower.SuqStatesReal
import QOU.Transcendental.MassTheory.MTower.SuqHaarReal

/-!
# `SU_q(2)` states and the Woronowicz Haar functional as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).

* **States.** `stateApply φ m = Σ φ_k m_k`. When the products are geometrically
  dominated, `|φ_k m_k| ≤ C r^k` with `0 ≤ r < 1`, the partial sums are a located cut with
  rate `C r^n/(1−r)`.
* **Haar functional.** A Woronowicz–Haar spectral functional evaluates `g` as the Jackson
  sum `Σ (1−p) p^k g(p^k)`. For `0 ≤ p < 1` and `g` bounded by `M` on the spectrum `{p^k}`,
  each term is at most `(1−p) M p^k`. So the partial Jackson sums converge to `haar g` as a
  located cut with geometric rate `p`.

Archimedean step: T2 suqStates_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.SuqStatesLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut QOU.MTower.SuqStates
  QOU.MTowerF10

/-- **States and the Haar functional are located cuts** under a geometric domination of
their terms. -/
theorem suqStates_convergesTo {φ m : ℕ → ℝ} {C r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1)
    (hφm : ∀ k, |φ k * m k| ≤ C * r ^ k)
    {p M : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) {haar : (ℝ → ℝ) → ℝ}
    (hW : IsWoronowiczHaarSpectral p haar) {g : ℝ → ℝ} (hg : ∀ k : ℕ, |g (p ^ k)| ≤ M) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, φ k * m k) (stateApply φ m) ∧
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (1 - p) * p ^ k * g (p ^ k)) (haar g) := by
  refine ⟨convergesTo_tsum_of_abs_le_geometric hr0 hr hφm, ?_⟩
  have hterm : ∀ k : ℕ, |(1 - p) * p ^ k * g (p ^ k)| ≤ ((1 - p) * M) * p ^ k := fun k => by
    have h1p : 0 ≤ 1 - p := by linarith
    rw [abs_mul, abs_mul, abs_of_nonneg h1p, abs_of_nonneg (pow_nonneg hp0 k)]
    calc (1 - p) * p ^ k * |g (p ^ k)| ≤ (1 - p) * p ^ k * M := by gcongr; exact hg k
      _ = (1 - p) * M * p ^ k := by ring
  have hs : Summable (fun k : ℕ => (1 - p) * p ^ k * g (p ^ k)) :=
    summable_of_abs_le_geometric hp0 hp1 hterm
  rw [hW g hs]
  exact convergesTo_tsum_of_abs_le_geometric hp0 hp1 hterm

end QOU.Transcendental.SuqStatesLocatedCut
