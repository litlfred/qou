/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.CuspMap
import QOU.Transcendental.MathlibExt.CuspSmearing.ThickCocompact
import QOU.Transcendental.MathlibExt.CuspSmearing.Compare
import QOU.Transcendental.MathlibExt.Smearing.MeasureMean
import MathlibExt.CuspChains.Smear

/-!
# Roundings to cusps exist

Let `G` be a group of isometries of `Y` with a bi-invariant measure, and `Γ` a group acting freely
through `G` with finite covolume, with a system of disjoint horoballs that is cocompact outside them.
Then the equivariant map `κ` from points to cusps of `Horo.exists_cuspMap` is a rounding in the sense of
`MathlibExt.CuspChains.Rounding`.

**Why.** If the points `g v i` do not all round to the same cusp, they are not deep in a horoball, so
an element of `Γ` moves them into a fixed compact set, on which `κ` takes finitely many values. The set
of `g` that round `v` to a tuple `s` that is not constant has disjoint translates under `Γ`, so its
measure is at most the covolume.

Archimedean step: T3 Horo.exists_rounding
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Metric Set MeasureTheory MathlibExt.Smearing

/-- **Roundings to cusps exist.** -/
theorem Horo.exists_rounding {G Γ S Y M : Type} [Group G] [MeasurableSpace G] [MeasurableMul G]
    (μ : Measure G) [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [Group Γ] [Countable Γ]
    [MulAction Γ S] [Countable S] [Nonempty S] [MetricSpace Y] [ProperSpace Y] [Nonempty Y]
    [MulAction G Y] [IsIsometricSMul G Y] [MulAction Γ Y] [IsIsometricSMul Γ Y]
    [MeasurableSpace Y] [BorelSpace Y] {β : S → Y → ℝ} (H : Horo Γ β) (hf : Free2 Γ S) {p : Y → M}
    (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r)) (hp : ∀ (h : Γ) y, p (h • y) = p y)
    (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1) (hβ : ∀ c, Measurable (β c))
    (hmeas : ∀ y : Y, Measurable fun g : G => g • y) (φ : Γ → G)
    (hφ : ∀ γ (y : Y), φ γ • y = γ • y) {D : Set G} (hD : MeasurableSet D) (hDf : μ D ≠ ⊤)
    (hDc : ∀ g, ∃ γ, φ γ * g ∈ D) :
    ∃ K : Rounding Γ S Y (measureMean μ), (∀ c y, β c y < 0 → K.κ y = c) ∧
      ∃ C, ∀ y, β (K.κ y) y ≤ C := by
  obtain ⟨κ, h1, h2, h3, h4, h5⟩ := H.exists_cuspMap hinj hp hfree hβ
  refine ⟨{ κ := κ, equi := h1, free := hf, lift := fun γ => ⟨φ γ, hφ γ⟩, cell := ?_, fin := ?_ },
    h2, h4⟩
  · intro n v s hs
    have hm : MeasurableSet {g : G | ∀ i, κ (g • v i) = s i} := by
      rw [setOf_forall]
      exact MeasurableSet.iInter fun i => hmeas (v i) (h3 (s i))
    refine ⟨hm, ne_top_of_le_ne_top hDf (measure_le_of_translates μ φ hm hD (fun g _ => hDc g)
      fun γ γ' g hg g' hg' he => ?_)⟩
    have key : ∀ γ g, (∀ i, κ (g • v i) = s i) → (fun i => κ ((φ γ * g) • v i)) = γ • s :=
      fun γ g hg => funext fun i => by rw [mul_smul, hφ, h1, hg]; rfl
    have e : γ • s = γ' • s := by rw [← key γ g hg, ← key γ' g' hg', he]
    exact (inv_mul_eq_one.1 (hf.eq_one hs (g := γ'⁻¹ * γ) (by
      rw [mul_smul, e, inv_smul_smul]))).symm
  · intro n v
    let L : ℝ := ∑ i, ∑ j, dist (v i) (v j)
    have hL : ∀ i j, dist (v i) (v j) ≤ L := fun i j =>
      (Finset.single_le_sum (f := fun j => dist (v i) (v j)) (fun _ _ => dist_nonneg)
        (Finset.mem_univ j)).trans (Finset.single_le_sum (f := fun i => ∑ j, dist (v i) (v j))
          (fun _ _ => Finset.sum_nonneg fun _ _ => dist_nonneg) (Finset.mem_univ i))
    obtain ⟨A, hA, hAc⟩ := H.exists_isCompact L
    refine ((Set.Finite.pi' fun _ : Fin n => h5 _ (hA.cthickening (r := L))).image (otup Γ)).subset ?_
    rintro _ ⟨g, ⟨i, j, hij⟩, rfl⟩
    obtain ⟨γ, hγ⟩ := hAc (g • v i) fun c => by
      by_contra hn
      have h6 : ∀ l, κ (g • v l) = c := fun l => h2 c _ (by
        have := H.lip c (g • v l) (g • v i)
        rw [dist_smul] at this
        linarith [not_le.1 hn, hL l i])
      exact hij ((h6 i).trans (h6 j).symm)
    refine ⟨γ • fun l => κ (g • v l), fun l => ⟨γ • g • v l, ?_, h1 _ _⟩, otup_smul _ _⟩
    exact mem_cthickening_of_dist_le _ _ _ _ hγ (by rw [dist_smul, dist_smul]; exact hL l i)

end MathlibExt.CuspChains
