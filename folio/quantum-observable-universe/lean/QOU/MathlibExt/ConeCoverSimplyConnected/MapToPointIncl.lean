import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.ExistsIncl

/-!
# ConeCoverSimplyConnected: `map_toPoint_incl`

* `map_toPoint_incl`: points of one copy have the same image in the copies of the point.
* `tuple`: the simplex of the covering with given elements of `P` on its vertices.
* `vertex_ext`
* `exists_tuple`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

namespace copies

variable {Q : Type u} {K L : SSet.{u}}

/-- Points of one copy have the same image in the copies of the point. -/
theorem map_toPoint_incl (q : Q) (y y' : toTop.obj K) :
    toTop.map (copies.map Q (toPoint K)) (toTop.map (incl q K) y) =
      toTop.map (copies.map Q (toPoint K)) (toTop.map (incl q K) y') := by
  have e (y) : toTop.map (copies.map Q (toPoint K)) (toTop.map (incl q K) y) =
      toTop.map (incl q Δ[0]) (toTop.map (toPoint K) y) :=
    ConcreteCategory.congr_hom ((toTop.map_comp (incl q K) (copies.map Q (toPoint K))).symm.trans
      (toTop.map_comp (toPoint K) (incl q Δ[0]))) y
  rw [e, e, subsingleton_toTop_point.elim (toTop.map (toPoint K) y)]

end copies

namespace nerveCover

variable {P Q A : Type u} [Group P] [Group Q] [Group A] (π : P →* Q)

/-- The simplex of the covering with given elements of `P` on its vertices. -/
def tuple {n : ℕ} (c : Fin (n + 1) → P) : (nerveCover π) _⦋n⦌ :=
  ⟨⟨nerveMk (op ⦋n⦌) (fun i j _ => c j * (c i)⁻¹) (fun i => mul_inv_cancel _)
    (fun i j l _ _ => by group), fun i => π (c i)⟩, fun i j h => by
      change π (c j) = π (c j * (c i)⁻¹) * π (c i)
      rw [← map_mul]; group⟩

variable {π}

theorem vertex_ext {v v' : (nerveCover π) _⦋0⦌} (h : v.1.2 0 = v'.1.2 0) : v = v' :=
  Subtype.ext (Prod.ext ((classifyingSpace.subsingleton_vertex P).elim _ _)
    (funext fun i => by rw [Fin.subsingleton_one.elim i 0]; exact h))

theorem exists_tuple {n : ℕ} (x : (nerveCover π) _⦋n⦌) (d : P) (h : π d = x.1.2 0) :
    ∃ c, c 0 = d ∧ tuple π c = x := by
  refine ⟨fun i => nerveArrow x.1.1 (Fin.zero_le i) * d, ?_, Subtype.ext (Prod.ext
    (nerve_ext fun i j hij => ?_) (funext fun i => ?_))⟩
  · dsimp only; rw [nerveArrow_self, one_mul]
  · change nerveArrow x.1.1 (Fin.zero_le j) * d * (nerveArrow x.1.1 (Fin.zero_le i) * d)⁻¹ = _
    rw [nerveArrow_trans x.1.1 (Fin.zero_le i) hij]; group
  · change π (nerveArrow x.1.1 (Fin.zero_le i) * d) = _
    rw [map_mul, h, x.2 0 i (Fin.zero_le i)]

end nerveCover

end SSet
