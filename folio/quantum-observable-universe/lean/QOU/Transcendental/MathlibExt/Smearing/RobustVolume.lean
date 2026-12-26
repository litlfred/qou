/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.Smearing.NearIdealVolume
import QOU.Transcendental.MathlibExt.Smearing.SignedVolumePerm
import QOU.Transcendental.MathlibExt.Smearing.SmearedCycle

/-!
# Robust volumes from a symmetric ideal simplex

Archimedean step: T3 Geom.robust

Let an ideal simplex of volume `V` be the limit of simplices `v`, uniformly for all vertices within any given distance
of those of `v`, and let `v` and `v ∘ σ` have congruent faces, for an odd permutation `σ` of the vertices. Then the
signed volume has robust values up to `V`: near `v` it is almost `V` and near `v ∘ σ` it is almost `-V`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle MathlibExt.Smearing

/-- **Robust volumes from a symmetric ideal simplex.** -/
theorem Geom.robust {G W Y : Type*} [Group G] [NormedAddCommGroup W]
    [NormedSpace ℝ W] [PseudoMetricSpace Y] [MulAction G Y] [MeasurableSpace Y]
    [BorelSpace Y] {n : ℕ} (g : Geom (n + 1) W Y) {ν : Measure Y} (hf : g.FinHull ν)
    {e : Fin (n + 2) → W} (he : 0 < g.ω e) {V : ℝ}
    (hV : ENNReal.ofReal V ≤ ν (g.inside e)) (hV0 : 0 < V) {σ : Equiv.Perm (Fin (n + 2))}
    (hσ : Equiv.Perm.sign σ = -1)
    (h : ∀ C, ∀ U ∈ 𝓝 e, ∃ v : Fin (n + 2) → Y,
      (∀ i : Fin (n + 2), ∃ a : G, ∀ j, a • v (i.succAbove j) = v (σ (i.succAbove j))) ∧
      ∀ w : Fin (n + 2) → Y, (∀ i, dist (w i) (v i) ≤ C) → g.L ∘ w ∈ U) :
    Robust G (g.svol ν univ) V := by
  intro C b hb
  obtain ⟨v, h1, h2⟩ := h C _ (g.eventually_le_svol hf he
    (((ENNReal.ofReal_lt_ofReal_iff hV0).2 hb).trans_le hV))
  refine ⟨v, v ∘ σ, h1, fun w hw => h2 w hw w rfl, fun w hw => ?_⟩
  have h3 := h2 (w ∘ σ.symm) (fun i => by simpa using hw (σ.symm i)) _ rfl
  have h4 := g.svol_perm (ν := ν) (σ := σ.symm) (by rw [Equiv.Perm.sign_symm, hσ]) w
  linarith

end MathlibExt.StraightDegree
