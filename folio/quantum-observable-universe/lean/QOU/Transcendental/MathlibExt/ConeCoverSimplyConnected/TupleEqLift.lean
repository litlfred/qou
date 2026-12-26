import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.EdgeClassLiftNull

/-!
# ConeCoverSimplyConnected: `tuple_eq_lift`

* `tuple_eq_lift`

Archimedean step: T3 `tuple_eq_lift`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

theorem tuple_eq_lift {d e : P} {x : A} (hx : a x = e * d⁻¹) :
    tuple π ![d, e] = (nerveCover.lift a h).app _ ((copies.incl (π d) _).app _
      (nerveMk (op ⦋1⦌) (fun i j _ => ![1, x] j * (![1, x] i)⁻¹) (fun i => mul_inv_cancel _)
        (fun i j l _ _ => by group) : (nerve (SingleObj A)) _⦋1⦌)) := by
  have hπ : π e = π d := by
    have := h x
    rwa [hx, map_mul, map_inv, mul_inv_eq_one] at this
  refine Subtype.ext (Prod.ext (nerve_ext fun i j hij => ?_) (funext fun i => ?_))
  · change ![d, e] j * (![d, e] i)⁻¹ = a (![1, x] j * (![1, x] i)⁻¹)
    fin_cases i <;> fin_cases j
    · simp
    · simp [hx]
    · exact absurd hij (by decide)
    · simp
  · change π (![d, e] i) = π d
    fin_cases i
    · rfl
    · exact hπ

end TopCat.coneCover
