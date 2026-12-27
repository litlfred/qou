import HeckeTemperleyLieb.BraidGroup
import Mathlib.Tactic.Group

/-!
# Maps out of the braid group by their values on the generators

Two facts about homomorphisms out of the braid group `B_n`, split out of the comparison of
Drinfeld's and Jimbo's braids (bean `qou-dkt3`): two maps whose values on the generators are
conjugate by `u` are conjugate by `u` everywhere (`braidGroup_conj`), and into a commutative group
there is one map sending every generator to `s` (`crossingPower`).
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.MathlibExt.Braid

/-- Two maps out of the braid group whose values on the generators are conjugate by `u`. -/
theorem braidGroup_conj {G : Type*} [Group G] {n : ℕ} {f g : BraidGroup n →* G} {u : G}
    (h : ∀ i, f (σ i) * u = u * g (σ i)) (x : BraidGroup n) : f x * u = u * g x := by
  have e : f = (MulAut.conj u).toMonoidHom.comp g := PresentedGroup.ext fun i => by
    change f (σ i) = u * g (σ i) * u⁻¹
    rw [← h, mul_inv_cancel_right]
  rw [e]
  change u * g x * u⁻¹ * u = _
  rw [inv_mul_cancel_right]

/-- The homomorphism of the braid group into a commutative group that sends every generator to
`s`. -/
def crossingPower {G : Type*} [CommGroup G] (s : G) (n : ℕ) : BraidGroup n →* G :=
  PresentedGroup.toGroup (f := fun _ => s) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]; group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]; group)

@[simp] theorem crossingPower_σ {G : Type*} [CommGroup G] (s : G) (n : ℕ) (i : Fin n) :
    crossingPower s n (σ i) = s := PresentedGroup.toGroup.of _

end QOU.BraidsAndKnots.HAdicDrinfeld
