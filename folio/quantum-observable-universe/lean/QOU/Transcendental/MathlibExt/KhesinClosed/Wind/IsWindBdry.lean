import QOU.Transcendental.MathlibExt.KhesinClosed.Wind.InSMono

/-!
# The linking number with a loop, as an additive function of curves: `IsWind.bdry`

One step towards `exists_wind`; see `Wind.lean`.

Archimedean step: T1 IsWind.bdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- `N` is the linking number with `a`, as an additive function of the curves in `S`. -/
structure IsWind (μ : ThreeForm I M) (a : ℝ → M) (S : Set M) (N : (ℝ → M) → ℝ) : Prop where
  const : ∀ P, N (fun _ => P) = 0
  jn : ∀ e e', InS S e → InS S e' → e 1 = e' 0 → N (jn e e') = N e + N e'
  rev : ∀ e, InS S e → N (rev 1 e) = -N e
  congr : ∀ e e', InS S e → (∀ t ∈ Icc (0 : ℝ) 1, e' t = e t) → N e' = N e
  pieces : ∀ e, InS S e → ∀ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 → t K = 1 → (∀ j, t j ∈ Icc (0 : ℝ) 1) →
    (∀ j < K, t j < t (j + 1)) → N e = ∑ j ∈ Finset.range K, N (piece e (t j) (t (j + 1)))
  link : ∀ b, IsLoop I b → InS S b → ∀ n, Link μ a b n → N b = n

lemma IsWind.bdry {μ : ThreeForm I M} {a : ℝ → M} {S : Set M} {N : (ℝ → M) → ℝ}
    (h : IsWind μ a S N) {e₁ e₂ e₃ e₄ : ℝ → M} (hc : CellEnds e₁ e₂ e₃ e₄) (h₁ : InS S e₁)
    (h₂ : InS S e₂) (h₃ : InS S e₃) (h₄ : InS S e₄) :
    N (bdry e₁ e₂ e₃ e₄) = N e₁ + N e₂ - N e₃ - N e₄ := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  rw [KhesinClosed.bdry, h.jn _ _ (h₁.jn h₂ hc.h₁) (h₃.rev.jn h₄.rev j1) j2, h.jn _ _ h₁ h₂ hc.h₁,
    h.jn _ _ h₃.rev h₄.rev j1, h.rev _ h₃, h.rev _ h₄]
  ring

end MathlibExt.KhesinClosed
