import MathlibExt.GroupKunneth
import MathlibExt.KanComplex.GroupExtension
import MathlibExt.RationalKGroup

/-!
# Homology of group extensions with the same quotient

`KTheory.homologyMap_bijective_of_ker`: let `π : G → Q` and `π' : G' → Q` be surjective homomorphisms and
`f : G → G'` a homomorphism over `Q`. If `f` induces isomorphisms `H_n(ker π; k) ≅ H_n(ker π'; k)` for all `n`,
it induces isomorphisms `H_n(G; k) ≅ H_n(G'; k)` for all `n`. The coefficients `k` are a commutative ring
over which chains split. No spectral sequence is used.
-/

set_option autoImplicit false

open CategoryTheory SSet ChainComplex groupHomology

namespace KTheory

universe u

variable (k : Type u) [CommRing k] {G G' Q : Type u} [Group G] [Group G'] [Group Q]

/-- The map on the homology of a group is the map on the homology of its classifying complex. -/
theorem homologyMap_bijective_iff (f : G →* G') (n : ℕ) :
    Function.Bijective (homologyMap k f n) ↔
      Function.Bijective (hm ((chains k).map (nmap f)) n) := by
  have e (G : Type u) [Group G] : IsIso (HomologicalComplex.homologyMap (groupHomology.nerveIso k G).hom n) :=
    inferInstance
  have b (G : Type u) [Group G] : Function.Bijective (hm (groupHomology.nerveIso k G).hom n) :=
    (ConcreteCategory.isIso_iff_bijective _).mp (e G)
  have c : (hm (groupHomology.nerveIso k G').hom n : _ → _) ∘ hm ((chains k).map (nmap f)) n =
      homologyMap k f n ∘ hm (groupHomology.nerveIso k G).hom n := funext fun x => by
    rw [Function.comp_apply, ← hm_comp, groupHomology.nerveIso_naturality, hm_comp]
    rfl
  exact (Function.Bijective.of_comp_iff _ (b G)).symm.trans
    ((Iff.of_eq (congrArg Function.Bijective c.symm)).trans (Function.Bijective.of_comp_iff' (b G') _))

theorem homologyMap_eq_id_iff (f : G →* G) (n : ℕ) :
    homologyMap k f n = LinearMap.id ↔ hm ((chains k).map (nmap f)) n = LinearMap.id := by
  have : IsIso (HomologicalComplex.homologyMap (groupHomology.nerveIso k G).hom n) := inferInstance
  have b : Function.Bijective (hm (groupHomology.nerveIso k G).hom n) :=
    (ConcreteCategory.isIso_iff_bijective _).mp this
  have c x : hm (groupHomology.nerveIso k G).hom n (hm ((chains k).map (nmap f)) n x) =
      homologyMap k f n (hm (groupHomology.nerveIso k G).hom n x) := by
    rw [← hm_comp, groupHomology.nerveIso_naturality, hm_comp]
    rfl
  refine ⟨fun h => LinearMap.ext fun x => b.1 ?_, fun h => LinearMap.ext fun y => ?_⟩
  · rw [c, h]
    rfl
  · obtain ⟨x, rfl⟩ := b.2 y
    rw [← c, h]
    rfl

/-- **Extensions with the same quotient, and kernels with the same homology, have the same homology.** -/
theorem homologyMap_bijective_of_ker [SSet.SplitChains k] (π : G →* Q) (hπ : Function.Surjective π)
    (π' : G' →* Q) (hπ' : Function.Surjective π') (f : G →* G') (hf : π'.comp f = π)
    (h : ∀ n, Function.Bijective (homologyMap k (kerMap π' f hf) n)) (n : ℕ) :
    Function.Bijective (homologyMap k f n) :=
  (homologyMap_bijective_iff k f n).mpr (nmap_bijective_of_ker hπ π' hπ' f hf
    (fun n => (homologyMap_bijective_iff k _ n).mp (h n)) n)

end KTheory
