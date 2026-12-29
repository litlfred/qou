import HeckeTemperleyLieb.RTL.JimboTL

/-!
# A vector the cups kill is determined by its values on sorted colourings

Fix a set `S` of generators (for blocks: the generators inside a block). A colouring `c` of the
`n + 1` sites by `Fin 2` has a *descent* at `k ∈ S` if `c_k = 1` and `c_{k+1} = 0`; it is *sorted*
if it has none. If `cup k f = 0` then `f` at a colouring with a descent at `k` is `qi` times `f` at
the colouring with the two sites swapped (`cup_eq_zero_apply`). Swapping a descent moves a `1` one
site to the right, so the sum of the positions of the `1`s grows by one (`posSum_swapAt`) and is
bounded: by induction a vector that every cup in `S` kills and that vanishes on the sorted
colourings is zero (**`eq_zero_of_cup_of_sorted`**). So the joint kernel of the cups in `S` has
dimension at most the number of sorted colourings.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.Sl3JimboTower

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ}

/-- A colouring with no descent `1, 0` at the generators in `S`. -/
def Sorted (S : Finset (Fin n)) (c : ColorConfig n 2) : Prop :=
  ∀ k ∈ S, ¬(c k.castSucc = 1 ∧ c k.succ = 0)

instance (S : Finset (Fin n)) : DecidablePred (Sorted S) := fun _ => by
  unfold Sorted; infer_instance

/-- The sum of the positions of the `1`s. -/
def posSum (c : ColorConfig n 2) : ℕ := ∑ x, if c x = 1 then (x : ℕ) else 0

theorem posSum_le (c : ColorConfig n 2) : posSum c ≤ (n + 1) * (n + 1) := by
  unfold posSum
  calc (∑ x : Fin (n + 1), if c x = 1 then (x : ℕ) else 0) ≤ ∑ _x : Fin (n + 1), (n + 1) :=
        Finset.sum_le_sum fun x _ => by split_ifs <;> omega
    _ = (n + 1) * (n + 1) := by simp

/-- Swapping a descent moves a `1` one site to the right. -/
theorem posSum_swapAt {k : Fin n} {c : ColorConfig n 2} (h1 : c k.castSucc = 1)
    (h0 : c k.succ = 0) : posSum (swapAt k c) = posSum c + 1 := by
  have hne : k.castSucc ≠ k.succ := (Fin.castSucc_lt_succ (i := k)).ne
  have h01 : (0 : Fin 2) ≠ 1 := by decide
  unfold posSum
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ k.castSucc),
    ← Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hne.symm, Finset.mem_univ k.succ⟩),
    ← Finset.add_sum_erase _ _ (Finset.mem_univ k.castSucc),
    ← Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hne.symm, Finset.mem_univ k.succ⟩)]
  have hrest : ∀ x ∈ ((Finset.univ.erase k.castSucc).erase k.succ),
      (if swapAt k c x = 1 then (x : ℕ) else 0) = if c x = 1 then (x : ℕ) else 0 := by
    intro x hx
    obtain ⟨hx1, hx2⟩ : x ≠ k.succ ∧ x ≠ k.castSucc := by
      simp only [Finset.mem_erase] at hx; exact ⟨hx.1, hx.2.1⟩
    rw [swapAt_apply_of_ne k c x hx2 hx1]
  rw [Finset.sum_congr rfl hrest, swapAt_apply_castSucc, swapAt_apply_succ, h1, h0]
  simp only [if_neg h01, if_true, Fin.val_succ, Fin.coe_castSucc]
  omega

/-- If `cup k f = 0`, `f` at a descent is `qi` times `f` at the swapped colouring. -/
theorem cup_eq_zero_apply {k : Fin n} {f : V R n 2} (hf : cup q qi k f = 0)
    {c : ColorConfig n 2} (h1 : c k.castSucc = 1) (h0 : c k.succ = 0) :
    f c = qi * f (swapAt k c) := by
  have h := congrFun hf (swapAt k c)
  rw [cup_apply, swapAt_apply_castSucc, swapAt_apply_succ, h1, h0] at h
  have h01 : (0 : Fin 2) ≠ 1 := by decide
  have hss : swapAt k (swapAt k c) = c := by
    funext m; simp only [swapAt_apply']; split_ifs <;> simp_all
  simp only [jimboDiag, if_neg h01, show (0 : Fin 2) < 1 by decide, if_true, hss,
    Pi.zero_apply] at h
  linear_combination -h

/-- **A vector the cups in `S` kill and that vanishes on the sorted colourings is zero.** -/
theorem eq_zero_of_cup_of_sorted {S : Finset (Fin n)} {f : V R n 2}
    (hf : ∀ k ∈ S, cup q qi k f = 0) (hs : ∀ c, Sorted S c → f c = 0) : f = 0 := by
  suffices key : ∀ N c, (n + 1) * (n + 1) - posSum c ≤ N → f c = 0 from
    funext fun c => key _ c le_rfl
  intro N
  induction N with
  | zero =>
    intro c hc
    by_cases hS : Sorted S c
    · exact hs c hS
    · exfalso
      simp only [Sorted, not_forall, not_not] at hS
      obtain ⟨k, -, h1, h0⟩ := hS
      have := posSum_swapAt h1 h0
      have := posSum_le (swapAt k c)
      omega
  | succ N ih =>
    intro c hc
    by_cases hS : Sorted S c
    · exact hs c hS
    · simp only [Sorted, not_forall, not_not] at hS
      obtain ⟨k, hk, h1, h0⟩ := hS
      rw [cup_eq_zero_apply (hf k hk) h1 h0, ih (swapAt k c) (by
        have := posSum_swapAt h1 h0; omega), mul_zero]

/-- The coordinates of a vector of `range P` at the sorted colourings. -/
def resSorted {S : Finset (Fin n)} (P : Module.End R (V R n 2)) :
    LinearMap.range P →ₗ[R] ({c : ColorConfig n 2 // Sorted S c} → R) where
  toFun v c := (v : V R n 2) c.1
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- If every cup in `S` kills `P` on the left, a vector of `range P` is determined by its
coordinates at the sorted colourings. -/
theorem resSorted_injective {S : Finset (Fin n)} (P : Module.End R (V R n 2))
    (hP : ∀ k ∈ S, cup q qi k * P = 0) : Function.Injective (resSorted (S := S) P) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  rintro ⟨v, w, rfl⟩ hv
  have : P w = 0 := eq_zero_of_cup_of_sorted (S := S)
    (fun k hk => by rw [← Module.End.mul_apply, hP k hk, LinearMap.zero_apply])
    (fun c hc => congrFun hv ⟨c, hc⟩)
  exact Subtype.ext this

/-- **The rank bound.** An endomorphism that every cup in `S` kills on the left has range of
dimension at most the number of sorted colourings. Over any nontrivial commutative ring; the zero
ring is left out because `Module.finrank` there follows Mathlib's cardinal convention rather than
counting independent vectors. -/
theorem finrank_range_le_card_sorted [Nontrivial R] {S : Finset (Fin n)} (P : Module.End R (V R n 2))
    (hP : ∀ k ∈ S, cup q qi k * P = 0) :
    Module.finrank R (LinearMap.range P) ≤ Fintype.card {c : ColorConfig n 2 // Sorted S c} := by
  have hinj := resSorted_injective P hP
  calc Module.finrank R (LinearMap.range P)
      ≤ Module.finrank R ({c : ColorConfig n 2 // Sorted S c} → R) :=
        LinearMap.finrank_le_finrank_of_injective hinj
    _ = _ := Module.finrank_fintype_fun_eq_card R

end HeckeTemperleyLieb.Sl3JimboTower
