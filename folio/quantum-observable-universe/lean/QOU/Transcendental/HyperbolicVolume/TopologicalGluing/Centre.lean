import MathlibExt.HalfSimplex
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.InteriorPoint
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileCycle
import QOU.Transcendental.MathlibExt.PuncturedShrink

/-!
# The class of a triangulated space at the centre of a tetrahedron

At the centre of the tetrahedron `i` the relative cycle of the triangulated space has the class of one simplex: the
tetrahedron `i` shrunk to half its size. The coefficients are in any commutative ring.

**Why.** The other tetrahedra do not contain the centre, and the prism between the tetrahedron and its half meets the centre
only inside.

Archimedean step: T3 tileCycle_centre
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.LabelledSubdivision MathlibExt.PuncturedChains MathlibExt.SingularAffine MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.HalfSimplex

/-- The centre of the ideal tetrahedron. -/
def centre : IdealSimplex :=
  ⟨fun _ => 1 / 4, ⟨fun _ => by norm_num, by norm_num⟩, fun _ => by norm_num⟩

/-- The tetrahedron `i` shrunk to half its size. -/
def halfTile {n : ℕ} (G : Gluing n) (i : Fin n) : (singular (GluedSimplices G)).S 3 :=
  (⟨fun t => Quot.mk _ (i, toIdeal (lin half t) (fun k => by exact_mod_cast lin_half_ne t k)), by
    refine continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk (continuous_pi fun k => ?_) _))
    have h : Continuous fun s : Δ 3 => ((s.1 k : NNReal) : ℝ) :=
      NNReal.continuous_coe.comp ((continuous_apply k).comp continuous_subtype_val)
    exact h.comp (linC half).continuous⟩ :
    C(Δ 3, GluedSimplices G))

/-- **At the centre of a tetrahedron the class is that of the tetrahedron of half size.** -/
theorem tileCycle_centre (R : Type) [CommRing R] {n : ℕ} (G : Gluing n) (i : Fin n) :
    sbd 2 (single (halfTile G i) (1 : R)) ∈
      (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))).N 2 ∧
    ∃ r₁, ∀ r ≥ r₁, ∃ b, tileCycle R G r - single (halfTile G i) 1 - sbd 3 b ∈
      (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))).N 3 := by
  have hc : ∀ k, 0 < centre.1 k := fun k => by norm_num [centre]
  -- which points of the tetrahedra go to the centre
  have hmem : ∀ (j : Fin n) (x : IdealSimplex), (j ≠ i ∨ ∃ k, x.1 k ≠ 1 / 4) →
      (Quot.mk _ (j, x) : GluedSimplices G) ∈ ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)) := by
    rintro j x h h'
    have h2 := eq_of_mk_eq (b := (i, centre)) hc h'
    rcases h with h | ⟨k, hk⟩
    · exact h (congrArg Prod.fst h2)
    · exact hk (congrFun (congrArg (fun a : Fin n × IdealSimplex => a.2.1) h2) k)
  have hval : ∀ (j : Fin n) (t : Δ 3) m, (show Δ 3 → Option (GluedSimplices G) from tile G j) t = some m →
      (j ≠ i ∨ ∃ k, (t.1 k : ℝ) ≠ 1 / 4) → m ∈ ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)) := by
    intro j t m hm h
    by_cases h1 : ∀ k, (t.1 k : ℝ) ≠ 1
    · have e : tile G j t = some (Quot.mk _ (j, toIdeal t h1)) := dif_pos h1
      rw [← Option.some_injective _ (e.symm.trans hm)]
      exact hmem j _ h
    · have e : tile G j t = none := dif_neg h1
      exact absurd (e.symm.trans hm) (by simp)
  have hbd : sbd 2 (single (halfTile G i) (1 : R)) ∈
      (onSetCpx R (inS ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))).N 2 := by
    rw [sbd_single]
    refine Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
    rintro _ ⟨t, rfl⟩
    refine hmem i _ (.inr ⟨k, ?_⟩)
    show ((lin half (lin (fv 2 k) t)).1 k : ℝ) ≠ 1 / 4
    have h0 : (lin (fv 2 k) t).1 k = 0 := by simp [lin_apply, fv, vert]
    rw [lin_half, h0]
    push_cast
    norm_num
  -- a convex combination of points with `k`-th coordinate less than `1/4`
  have hconv : ∀ (k : Fin 4) (v : Fin 4 → Δ 3), (∀ a, ((v a).1 k : ℝ) < 1 / 4) → ∀ t : Δ 3, ((lin v t).1 k : ℝ) < 1 / 4 := by
    intro k v hv t
    have h2 : ∑ a : Fin 4, (t.1 a : ℝ) = 1 := by
      have := congrArg NNReal.toReal (sum_coord t)
      rwa [NNReal.coe_sum, NNReal.coe_one] at this
    have h3 : ((lin v t).1 k : ℝ) = ∑ a : Fin 4, (t.1 a : ℝ) * ((v a).1 k : ℝ) := by
      rw [lin_apply, NNReal.coe_sum]; rfl
    rw [h3]
    exact (convex_Iio (𝕜 := ℝ) (1 / 4 : ℝ)).sum_mem (t := Finset.univ) (w := fun a : Fin 4 => (t.1 a : ℝ))
      (z := fun a => ((v a).1 k : ℝ)) (fun a _ => (t.1 a).2) h2 (fun a _ => hv a)
  refine ⟨hbd, ?_⟩
  obtain ⟨r₁, h1⟩ := drop_sS_pow_homologous R (σ := tile G i) (w := half) (f := halfTile G i)
    (A := ({Quot.mk _ (i, centre)}ᶜ : Set (GluedSimplices G)))
    (funext fun t => by
      show tile G i (lin half t) = _
      exact dif_pos (fun k => by exact_mod_cast lin_half_ne t k))
    (loc_tile (e := 1 / 2) (by norm_num) (fun j v x hx => hmem j x (.inr ⟨v, fun h => by rw [h] at hx; norm_num at hx⟩)) i)
    (fun k => {x | (x.1 k : ℝ) < 1 / 4})
    (fun k j => by
      show (((vert 3 (k.succAbove j)).1 k : NNReal) : ℝ) < 1 / 4
      simp [vert])
    (fun k x (hx : (x.1 k : ℝ) < 1 / 4) => by
      show ((lin half x).1 k : ℝ) < 1 / 4
      rw [lin_half]; push_cast; linarith)
    (fun k v hv t m hm => hval i _ m hm (.inr ⟨k, ne_of_lt (hconv k v hv t)⟩)) hbd
  refine ⟨r₁, fun r hr => ?_⟩
  obtain ⟨b, hb⟩ := h1 r hr
  refine ⟨b, ?_⟩
  have e : tileCycle R G r = ∑ j, drop 3 ((sS 3 ^ r) (single (tile G j) (1 : R))) := by
    rw [tileCycle, map_sum, map_sum]
  rw [e, ← Finset.add_sum_erase _ _ (Finset.mem_univ i), add_sub_right_comm, add_sub_right_comm]
  refine Submodule.add_mem _ hb (Submodule.sum_mem _ fun j hj => drop_mem (sS_pow_mem_Csm r (single_mem_Csm ?_)))
  exact fun t m hm => hval j t m hm (.inl (Finset.ne_of_mem_erase hj))

end QOU.HyperbolicVolume.TopologicalGluing

end
