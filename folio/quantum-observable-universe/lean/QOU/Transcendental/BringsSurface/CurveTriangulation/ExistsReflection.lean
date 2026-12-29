import QOU.Transcendental.BringsSurface.CurveTriangulation.OrientEqZero

/-!
# Conjugation along a side is one permutation

Archimedean step: T3 `IsModel.exists_reflection`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **Reflection along a side.** On each side of the fundamental triangle, conjugation acts as one
permutation. -/
theorem IsModel.exists_reflection (h : IsModel E) (S : Symmetries E) [CompactSpace X] [T2Space X]
    {s : (Fin 3 → ℝ) → X} (hs : ContinuousOn s Tri)
    (hsT : ∀ t ∈ Tri, shape (E (s t)) = t ∧ 0 ≤ orient (E (s t))) (e : Fin 3) :
    ∃ σ : Perm (Fin 5), ∀ t ∈ Tri, t e = 0 → S.kappa (s t) = S.act σ (s t) := by
  have half : 2 * (1 / 2 : ℝ) = 1 := by norm_num
  have hex : ∀ t ∈ Tri, t e = 0 → ∃ g, S.kappa (s t) = S.act g (s t) := by
    intro t ht h0
    have hz : orient (E (s t)) = 0 := h.orient_eq_zero (by rw [(hsT t ht).1]; exact prod_zero h0)
    obtain ⟨g, hg⟩ := h.exists_act_eq S (x := S.kappa (s t)) (y := s t) ((S.invariant_kappa _).1)
      (by rw [(S.invariant_kappa _).2, hz, neg_zero]) hz.ge
    exact ⟨g, hg.symm⟩
  obtain ⟨σ, hσ⟩ := hex (mid (1 / 2 : ℝ) e) (mid_mem (R := ℝ) half e).1 (mid_mem (R := ℝ) half e).2.1
  haveI : PreconnectedSpace (side ℝ e) := isPreconnected_iff_preconnectedSpace.1 (convex_side e).isPreconnected
  have hsc : Continuous fun t : side ℝ e => s t := hs.comp_continuous continuous_subtype_val fun t => t.2.1
  let C : Perm (Fin 5) → Set (side ℝ e) := fun g => {t | S.kappa (s t) = S.act g (s t)}
  have hC : ∀ g, IsClosed (C g) := fun g =>
    isClosed_eq ((h.continuous_symmetries S).2.comp hsc) (((h.continuous_symmetries S).1 g).comp hsc)
  have hdis : ∀ t g k, t ∈ C g → t ∈ C k → g = k := by
    intro t g k hg hk
    have h1 : S.act (k⁻¹ * g) (s t) = s t := by
      rw [(h.act_laws S).2.1, ← (show _ = _ from hg), show S.kappa (s t) = _ from hk, (h.act_laws S).2.2.1]
    have h2 := h.free S (by rw [(hsT _ t.2.1).1]; exact side_subset e t.2) h1
    exact (inv_mul_eq_one.1 h2).symm
  have hop : IsOpen (C σ) := by
    have : (C σ)ᶜ = ⋃ g ∈ {g | g ≠ σ}, C g := by
      ext t
      simp only [mem_compl_iff, mem_iUnion, mem_setOf_eq, exists_prop]
      constructor
      · intro ht
        obtain ⟨g, hg⟩ := hex t t.2.1 t.2.2.1
        exact ⟨g, fun k => ht (k ▸ hg), hg⟩
      · rintro ⟨g, hg, hgt⟩ ht
        exact hg (hdis t g σ hgt ht)
    rw [← isClosed_compl_iff, this]
    exact (Set.toFinite _).isClosed_biUnion fun g _ => hC g
  have huniv : C σ = univ := IsClopen.eq_univ ⟨hC σ, hop⟩ ⟨⟨mid (1 / 2 : ℝ) e, mid_mem (R := ℝ) half e⟩, hσ⟩
  refine ⟨σ, fun t ht h0 => ?_⟩
  -- the closed side is the closure of the open one
  have hseg : Tendsto (fun r : ℝ => (1 - r) • t + r • mid (1 / 2 : ℝ) e) (𝓝[>] 0) (𝓝[Tri] t) :=
    tendsto_nhdsWithin_iff.2 ⟨tendsto_segment t _, by
      filter_upwards [Ioo_mem_nhdsGT (zero_lt_one (α := ℝ))] with r hr
      exact (mem_side_of ht h0 (mid_mem (R := ℝ) half e) hr.1 hr.2.le).1⟩
  have hlim := (hs t ht).tendsto.comp hseg
  have l1 := ((h.continuous_symmetries S).2.tendsto _).comp hlim
  have l2 := (((h.continuous_symmetries S).1 σ).tendsto _).comp hlim
  refine tendsto_nhds_unique (l1.congr' ?_) l2
  filter_upwards [Ioo_mem_nhdsGT (zero_lt_one (α := ℝ))] with r hr
  have : (⟨_, mem_side_of ht h0 (mid_mem (R := ℝ) half e) hr.1 hr.2.le⟩ : side ℝ e) ∈ C σ := huniv ▸ mem_univ _
  exact this

end QOU.Brings.CurveChambers
