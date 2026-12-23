import Mathlib.Algebra.Order.ToIntervalMod
import Mathlib.Algebra.Ring.Periodic

/-!
# Periodic functions on an ordered group: one period

* `Function.Periodic.ne_of_mem_Ioo`: a periodic function that is injective on one period takes different values at two
  points less than a period apart.
* `StrictMono.sub_mem_Ioo_of_map_add`: a strictly increasing function that gains `ℓ` over each period gains less than `ℓ`
  over a shorter interval.
-/

open Set

variable {G H α : Type*} [AddCommGroup G] [LinearOrder G] [AddCommGroup H] [LinearOrder H] [IsOrderedAddMonoid H]

/-- A periodic function that is injective on `[0, p)` takes different values at points less than `p` apart. -/
theorem Function.Periodic.ne_of_mem_Ioo [IsOrderedAddMonoid G] [Archimedean G] {f : G → α} {p : G} (h : Function.Periodic f p) (hp : 0 < p)
    (hinj : InjOn f (Ico 0 p)) {s t : G} (hs : s ∈ Ioo t (t + p)) : f s ≠ f t := by
  intro e
  have hs' := toIcoMod_mem_Ico hp 0 s
  have ht' := toIcoMod_mem_Ico hp 0 t
  rw [zero_add] at hs' ht'
  have h1 (x : G) : f (toIcoMod hp 0 x) = f x := h.sub_zsmul_eq _
  have h2 := hinj hs' ht' ((h1 s).trans (e.trans (h1 t).symm))
  have h3 : toIcoMod hp t s = toIcoMod hp t t := (toIcoMod_inj hp).2 ((toIcoMod_inj hp).1 h2)
  rw [toIcoMod_apply_left, (toIcoMod_eq_self hp).2 ⟨hs.1.le, hs.2⟩] at h3
  exact hs.1.ne' h3

theorem StrictMono.sub_mem_Ioo_of_map_add {S : G → H} (hS : StrictMono S) {p : G} {ℓ : H} (h : ∀ s, S (s + p) = S s + ℓ)
    {t s : G} (hs : s ∈ Ioo t (t + p)) : S s - S t ∈ Ioo 0 ℓ := by
  have h2 := hS hs.2
  rw [h] at h2
  exact ⟨sub_pos.2 (hS hs.1), sub_lt_iff_lt_add'.2 h2⟩

theorem StrictMono.pos_of_map_add [IsOrderedAddMonoid G] {S : G → H} (hS : StrictMono S) {p : G} {ℓ : H} (h : ∀ s, S (s + p) = S s + ℓ)
    (hp : 0 < p) : 0 < ℓ := by
  have h2 := hS (lt_add_of_pos_right 0 hp)
  rwa [h, lt_add_iff_pos_right] at h2
