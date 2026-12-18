import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# The Markov trace at `q = 1` is the permutation character on two colours

At `q = 1` the Hecke algebra becomes the group algebra of `S_n` and the Markov weight is
`z(1) = 1/2`. This file proves, division-free, the two facts that identify the limiting trace
with the normalised permutation character of `S_n` on `(k²)^{⊗n}`.

For `w` a permutation of a finite type `α`, let `F(w)` be the number of two-colourings
`f : α → Fin 2` with `f ∘ w = f` (so `F(w) = 2^{c(w)}`, `c(w)` the number of cycles).

* `F_conj` — `F` is a class function: `F(g w g⁻¹) = F(w)`.
* `F_mul_swap` — **the Markov step**: if `w` fixes `b` and `a ≠ b`, then
  `2 · F(w · (a b)) = F(w)`. Read on `n + 1` strands with `b` the new strand, this is
  `tr(x σ_n) = ½ tr(x)` for the normalised trace `tr(w) = F(w)/2^n`: the Markov property
  with `z = 1/2`.

By Ocneanu's uniqueness of the Markov trace with a given `z`, the `q → 1` limit of the
`z = q³/(q²+1)` trace is therefore `w ↦ 2^{c(w) − n}` (item 2 of
`conj:feynman-classical-limit`); no surreal or standard-part input is used.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.ClassicalMarkovTrace

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- The two-colourings fixed by `w`. -/
def Fix (w : Equiv.Perm α) : Finset (α → Fin 2) :=
  Finset.univ.filter fun f => f ∘ w = f

/-- `F(w) = #{f : α → Fin 2 | f ∘ w = f} = 2^{c(w)}`. -/
def F (w : Equiv.Perm α) : ℕ := (Fix w).card

/-- `F` is a class function. -/
theorem F_conj (g w : Equiv.Perm α) : F (g * w * g⁻¹) = F w := by
  unfold F Fix
  refine Finset.card_bij (fun f _ => f ∘ ⇑g) ?_ ?_ ?_
  · intro f hf
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
    funext i
    have := congrFun hf (g i)
    simpa [Equiv.Perm.mul_apply] using this
  · intro f₁ _ f₂ _ h
    funext i
    simpa using congrFun h (g⁻¹ i)
  · intro f hf
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
    refine ⟨f ∘ ⇑g⁻¹, ?_, ?_⟩
    · funext i
      have := congrFun hf (g⁻¹ i)
      simpa [Equiv.Perm.mul_apply] using this
    · funext i; simp

/-- The colourings fixed by `w · (a b)` are those fixed by `w` with `f b = f a`
(when `w b = b`). -/
theorem mem_fix_mul_swap {w : Equiv.Perm α} {a b : α} (hb : w b = b) (hab : a ≠ b)
    (f : α → Fin 2) :
    f ∘ ⇑(w * Equiv.swap a b) = f ↔ f ∘ ⇑w = f ∧ f b = f a := by
  have key : ∀ i, (f ∘ ⇑(w * Equiv.swap a b)) i = f (w (Equiv.swap a b i)) := fun _ => rfl
  constructor
  · intro h
    have hA : f b = f a := by
      have := congrFun h a; rw [key, Equiv.swap_apply_left, hb] at this; exact this
    refine ⟨?_, hA⟩
    funext i
    show f (w i) = f i
    by_cases hia : i = a
    · rw [hia]
      have := congrFun h b; rw [key, Equiv.swap_apply_right] at this
      rw [this, hA]
    by_cases hib : i = b
    · rw [hib, hb]
    · have := congrFun h i; rw [key, Equiv.swap_apply_of_ne_of_ne hia hib] at this
      exact this
  · rintro ⟨h, hba⟩
    funext i
    rw [key]
    by_cases hia : i = a
    · rw [hia, Equiv.swap_apply_left, hb, hba]
    by_cases hib : i = b
    · rw [hib, Equiv.swap_apply_right, show f (w a) = f a from congrFun h a, hba]
    · rw [Equiv.swap_apply_of_ne_of_ne hia hib]; exact congrFun h i

/-- **The Markov step at `q = 1`**: `2 · F(w · (a b)) = F(w)` when `w` fixes `b ≠ a`. -/
theorem F_mul_swap {w : Equiv.Perm α} {a b : α} (hb : w b = b) (hab : a ≠ b) :
    2 * F (w * Equiv.swap a b) = F w := by
  -- `Fix w` splits by whether the colour at `b` equals the colour at `a`; flipping the colour
  -- at `b` swaps the two halves, and the half with `f b = f a` is `Fix (w · (a b))`.
  have hS : Fix (w * Equiv.swap a b) = (Fix w).filter (fun f => f b = f a) := by
    ext f
    simp only [Fix, Finset.mem_filter, Finset.mem_univ, true_and]
    exact mem_fix_mul_swap hb hab f
  have hsplit := Finset.filter_card_add_filter_neg_card_eq_card
    (s := Fix w) (fun f : α → Fin 2 => f b = f a)
  let flip : (α → Fin 2) → (α → Fin 2) := fun f => Function.update f b (1 - f b)
  have hflip_b : ∀ f, flip f b = 1 - f b := by intro f; simp [flip]
  have hflip_ne : ∀ f i, i ≠ b → flip f i = f i := by
    intro f i hi; simp [flip, Function.update_of_ne hi]
  have hflip_flip : ∀ f, flip (flip f) = f := by
    intro f; funext i
    by_cases hi : i = b
    · rw [hi, hflip_b, hflip_b]; omega
    · rw [hflip_ne _ _ hi, hflip_ne _ _ hi]
  have hflip_fix : ∀ f ∈ Fix w, flip f ∈ Fix w := by
    intro f hf
    simp only [Fix, Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
    funext i
    show flip f (w i) = flip f i
    by_cases hi : i = b
    · rw [hi, hb]
    · have hwi : w i ≠ b := by
        intro h; apply hi; rw [← hb] at h; exact w.injective h
      rw [hflip_ne _ _ hwi, hflip_ne _ _ hi]
      exact congrFun hf i
  have hST : ((Fix w).filter (fun f => f b = f a)).card =
      ((Fix w).filter (fun f => ¬ f b = f a)).card := by
    refine Finset.card_bij (fun f _ => flip f) ?_ ?_ ?_
    · intro f hf
      rw [Finset.mem_filter] at hf ⊢
      refine ⟨hflip_fix f hf.1, ?_⟩
      show ¬ flip f b = flip f a
      rw [hflip_b, hflip_ne _ _ hab, ← hf.2]; omega
    · intro f₁ _ f₂ _ h
      have := congrArg flip h
      simpa only [hflip_flip] using this
    · intro g hg
      rw [Finset.mem_filter] at hg
      refine ⟨flip g, ?_, hflip_flip g⟩
      rw [Finset.mem_filter]
      refine ⟨hflip_fix g hg.1, ?_⟩
      show flip g b = flip g a
      rw [hflip_b, hflip_ne _ _ hab]; omega
  unfold F
  rw [hS]
  omega

end QOU.MassTheory.ClassicalMarkovTrace
