import Mathlib.Algebra.Order.ToIntervalMod
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Data.Set.Card

/-!
# The points of a period may be counted from any starting point

Let `P` be a property of the elements of an archimedean ordered abelian group that does not change
when `p > 0` is added. Reduction modulo `p` into `[b, b + p)` sends the points of `[a, a + p)` with
the property to those of `[b, b + p)`. Reduction into `[a, a + p)` undoes it, so the two sets have
equally many points. No order-completeness is used: the statement holds over `ℤ` and `ℚ` as over `ℝ`.
-/

set_option autoImplicit false

open Set

namespace Function.Periodic

variable {α : Type*} [AddCommGroup α] [LinearOrder α] [IsOrderedAddMonoid α] [Archimedean α]
  {p : α} {P : α → Prop}

/-- Reduction modulo `p` is a bijection between the points of two periods. -/
theorem bijOn_toIcoMod (hP : Function.Periodic P p) (hp : 0 < p) (a b : α) :
    BijOn (toIcoMod hp b) {t | t ∈ Ico a (a + p) ∧ P t} {t | t ∈ Ico b (b + p) ∧ P t} := by
  have hm : ∀ a b, MapsTo (toIcoMod hp b)
      {t | t ∈ Ico a (a + p) ∧ P t} {t | t ∈ Ico b (b + p) ∧ P t} := fun a b t ht =>
    ⟨toIcoMod_mem_Ico hp b t, by rw [toIcoMod, hP.sub_zsmul_eq]; exact ht.2⟩
  have hi : ∀ a b, LeftInvOn (toIcoMod hp a) (toIcoMod hp b) {t | t ∈ Ico a (a + p) ∧ P t} :=
    fun a b t ht => by rw [toIcoMod_toIcoMod, (toIcoMod_eq_self hp).2 ht.1]
  exact InvOn.bijOn ⟨hi a b, hi b a⟩ (hm a b) (hm b a)

/-- **Two periods hold equally many points** with a periodic property. -/
theorem ncard_Ico (hP : Function.Periodic P p) (hp : 0 < p) (a b : α) :
    {t | t ∈ Ico a (a + p) ∧ P t}.ncard = {t | t ∈ Ico b (b + p) ∧ P t}.ncard :=
  have h := hP.bijOn_toIcoMod hp a b
  h.image_eq ▸ (Set.InjOn.ncard_image h.injOn).symm

end Function.Periodic
