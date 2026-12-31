import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.BoxSum
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.LoopLink
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.Telescope

/-!
# The orbit sum of unit linking numbers is a box integral plus edge terms

Take the unit orbit loops closed by paths to two fixed points. Where they are linked at all whole
times, the double sum of their linking numbers over `i < N₁`, `j < N₂` is the integral of the
orbit box `K(g_s x, g_t y)(ξ, ξ)` over `[0, N₁] × [0, N₂]` plus edge terms: kernel integrals with
a path at one end of the range (`orbitSum_split`).

Archimedean step: T1 the box integral of a linking form
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  {μ : ThreeForm I M} {ν : Measure M} {K : Kernel I M} {ξ : Field I M} {g : ℝ → M → M}

/-- **The orbit sum of unit linking numbers splits into a box integral and edge terms.** -/
theorem orbitSum_split (hK : IsLinkingForm μ ν K) (hf : IsFlow ξ g)
    (hadd : ∀ s t x, g (s + t) x = g s (g t x)) {C₁ C₂ : M → ℝ → M}
    (hl₁ : ∀ x, IsLoop I (legLoop g C₁ 1 x)) (hl₂ : ∀ x, IsLoop I (legLoop g C₂ 1 x))
    {Λ : M × M → ℝ}
    (hΛ : ∀ p, ∀ n : ℤ, Link μ (legLoop g C₁ 1 p.1) (legLoop g C₂ 1 p.2) n → Λ p = n) {x y : M}
    (hlk : ∀ i j : ℕ, ∃ n, Link μ (legLoop g C₁ 1 (g i x)) (legLoop g C₂ 1 (g j y)) n)
    (N₁ N₂ : ℕ) :
    IntegrableOn (kbox K ξ g x y) (Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ)) ∧
    ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ (g i x, g j y) =
      (∫ q in Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ), kbox K ξ g x y q) +
        ∑ i ∈ Finset.range N₁,
          (kI K (orb g 1 (g i x)) (C₂ (g N₂ y)) - kI K (orb g 1 (g i x)) (C₂ (g 0 y))) +
        ∑ j ∈ Finset.range N₂,
          (kI K (C₁ (g N₁ x)) (orb g 1 (g j y)) - kI K (C₁ (g 0 x)) (orb g 1 (g j y))) +
        (kI K (C₁ (g N₁ x)) (C₂ (g N₂ y)) - kI K (C₁ (g N₁ x)) (C₂ (g 0 y)) -
          kI K (C₁ (g 0 x)) (C₂ (g N₂ y)) + kI K (C₁ (g 0 x)) (C₂ (g 0 y))) := by
  have hs : ∀ (n : ℕ) z, g 1 (g n z) = g ((n + 1 : ℕ) : ℝ) z := fun n z => by
    rw [← hadd, Nat.cast_succ, add_comm]
  have hsq : ∀ i j : ℕ, IntegrableOn (kbox K ξ g x y) (sq ((i : ℝ), (j : ℝ))) := fun i j => by
    obtain ⟨n, hn⟩ := hlk i j
    obtain ⟨hi, -⟩ := kI_link hK (hl₁ _) (hl₂ _) hn
    have h1 := (kI_loop_left hi).1
    have h2 := (kI_loop_right h1).1
    exact (kI_orb K hf hadd x y ((i : ℝ), (j : ℝ))).1.1 h2
  have hbox := integrableOn_box N₁ N₂ fun i _ j _ => hsq i j
  refine ⟨hbox, ?_⟩
  rw [sum_telescope (fun i j => Λ (g i x, g j y))
    (fun i j => kI K (orb g 1 (g i x)) (orb g 1 (g j y)))
    (fun i j => kI K (orb g 1 (g i x)) (C₂ (g j y)))
    (fun i j => kI K (C₁ (g i x)) (orb g 1 (g j y)))
    (fun i j => kI K (C₁ (g i x)) (C₂ (g j y))) ?_ N₁ N₂, ← box_sum N₁ N₂ hbox]
  · simp only [Nat.cast_zero]
    congr 3
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      (kI_orb K hf hadd x y ((i : ℝ), (j : ℝ))).2
  · intro i j
    obtain ⟨n, hn⟩ := hlk i j
    beta_reduce
    rw [hΛ (g i x, g j y) n hn, link_legLoop hK (hl₁ _) (hl₂ _) hn, hs, hs]

end

end MathlibExt.KhesinClosed
