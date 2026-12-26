import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.SgSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriEqZero
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.ValEqSg

/-!
# Goursat's argument for additive functions of paths: `eq_zero_of_local`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `eq_zero_of_local`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

/-- **A function that vanishes on small loops vanishes on all loops.** -/
theorem eq_zero_of_local [CompleteSpace V] (hU : IsOpen U) (gen : Generic U) (loc : LocallyZero F) (v : U) (γ : Path v v) : F.val γ = 0 := by
  have see : ∀ s : Set V, s.Finite → s ⊆ U → ∃ m : U, ∀ x ∈ s, segment ℝ x (m : V) ⊆ U := fun s fs hs => by
    obtain ⟨m, hm, -⟩ := (gen (insert (v : V) s) (fs.insert _) (by
      intro x hx
      simp only [mem_insert_iff] at hx
      rcases hx with rfl | hx
      exacts [v.2, hs hx])).exists_dist_lt (v : V) one_pos
    exact ⟨⟨m, hm v (by simp) (right_mem_segment ℝ _ _)⟩, fun x hx => hm x (by simp [hx])⟩
  have sy : ∀ {x y : V}, segment ℝ x y ⊆ U → segment ℝ y x ⊆ U := fun h => by rwa [segment_symm]
  have T := fun {a b c : U} (h : SidesIn a b c) => tri_eq_zero hU gen loc h
  have ex : ∀ x : U, ∃ m : U, segment ℝ (v : V) m ⊆ U ∧ segment ℝ (x : V) m ⊆ U := fun x => by
    obtain ⟨m, hm⟩ := see {(v : V), (x : V)} (toFinite _) (by simp [insert_subset_iff])
    exact ⟨m, hm _ (by simp), hm _ (by simp)⟩
  choose μ μ1 μ2 using ex
  let f : U → A := fun x => F.sg v (μ x) + F.sg (μ x) x
  have fi : ∀ {x m : U}, segment ℝ (v : V) m ⊆ U → segment ℝ (x : V) m ⊆ U → f x = F.sg v m + F.sg m x := fun {x m} h1 h2 => by
    obtain ⟨k, hk⟩ := see {(v : V), (x : V), (m : V), (μ x : V)} (toFinite _) (by simp [insert_subset_iff])
    have kv := hk v (by simp)
    have kx := hk x (by simp)
    have km := hk m (by simp)
    have kμ := hk (μ x) (by simp)
    have a1 := T ⟨μ1 x, kμ, sy kv⟩
    have a2 := T ⟨sy (μ2 x), kx, sy kμ⟩
    have a3 := T ⟨h1, km, sy kv⟩
    have a4 := T ⟨sy h2, kx, sy km⟩
    simp only [tri] at a1 a2 a3 a4
    rw [sg_symm k (μ x)] at a1
    rw [sg_symm k m] at a3
    show F.sg v (μ x) + F.sg (μ x) x = _
    linear_combination (norm := module) a1 + a2 - a3 - a4
  have fl : ∀ {x y : U}, segment ℝ (x : V) y ⊆ U → F.sg x y = f y - f x := fun {x y} h => by
    obtain ⟨m, hm⟩ := see {(v : V), (x : V), (y : V)} (toFinite _) (by simp [insert_subset_iff])
    have mv := hm v (by simp)
    have mx := hm x (by simp)
    have my := hm y (by simp)
    have a := T ⟨h, my, sy mx⟩
    rw [fi mv mx, fi mv my]
    simp only [tri] at a
    rw [sg_symm m y] at a
    linear_combination (norm := module) a
  obtain ⟨g, hg⟩ := (F.pullHom γ.continuous_extend).exists_potential
  let l : ∀ s t : ℝ, Path s t := fun s t => ⟨⟨fun u => AffineMap.lineMap s t (u : ℝ), AffineMap.lineMap_continuous.comp continuous_subtype_val⟩, by simp, by simp⟩
  have lm : ∀ s t (u : unitInterval), l s t u ∈ segment ℝ s t := fun s t u => by rw [segment_eq_image_lineMap]; exact ⟨u, u.2, rfl⟩
  have lc : IsLocallyConstant fun t => f (γ.extend t) - g t := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun t => ?_
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hU _ (γ.extend t).2
    have c : Continuous fun t => (γ.extend t : V) := continuous_subtype_val.comp γ.continuous_extend
    obtain ⟨δ, hδ, hd⟩ := Metric.continuous_iff.1 c t ε hε
    filter_upwards [Metric.ball_mem_nhds t hδ] with s hs
    have e1 := hg (l t s)
    rw [pullHom_val, val_eq_sg (C := Metric.ball (γ.extend t : V) ε) (convex_ball _ ε) hb ((l t s).map γ.continuous_extend) fun u => hd _ ((convex_ball t δ).segment_subset (Metric.mem_ball_self hδ) hs (lm t s u)),
      fl (((convex_ball _ ε).segment_subset (Metric.mem_ball_self hε) (hd s hs)).trans hb)] at e1
    linear_combination (norm := module) e1
  have e0 := lc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ 0) (mem_univ 1)
  have e1 := hg (l 0 1)
  have e2 : (F.pullHom γ.continuous_extend).val (l 0 1) = F.val γ := F.congr fun u => by
    show γ.extend (AffineMap.lineMap (0 : ℝ) 1 (u : ℝ)) = γ u
    rw [AffineMap.lineMap_apply]; simp
  rw [e2] at e1
  simp only [Path.extend_zero, Path.extend_one] at e0
  linear_combination (norm := module) e1 + e0

end PathHom

end QOU.TripleLinking
