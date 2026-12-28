import QOU.Transcendental.MathlibExt.Subdivision.CombVertices

/-!
# Subdivision: `comb_toTopMap`

* `comb_toTopMap`

Archimedean step: T3 `comb_toTopMap`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem comb_toTopMap (θ : ⦋l⦌ ⟶ ⦋m⦌) (t : simplex.{u} l) (v : Fin (m + 1) → simplex.{u} n) :
    comb (SimplexCategory.toTop.{u}.map θ t) v = comb t (v ∘ θ.toOrderHom) := by
  refine hom_ext_coord fun i => ?_
  rw [comb_apply, comb_apply]
  have e (j) : (SimplexCategory.toTop.{u}.map θ t).down.1 j =
      ∑ a with θ.toOrderHom a = j, t.down.1 a := by
    change (t.down.1.mapDomain _) j = _
    rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum_fintype _ _ fun _ => by simp]
    simp only [Finsupp.single_apply, Finset.sum_filter]
    rfl
  simp only [e, Finset.sum_mul]
  refine Eq.trans ?_ (Finset.sum_fiberwise (Finset.univ : Finset (Fin (l + 1)))
    (fun j => θ.toOrderHom j) _)
  refine Finset.sum_congr rfl fun j _ => ?_
  refine Finset.sum_congr (Finset.filter_congr fun a _ => Iff.rfl) fun a ha => ?_
  have : θ.toOrderHom a = j := (Finset.mem_filter.mp ha).2
  subst this
  rfl

end TopCat
