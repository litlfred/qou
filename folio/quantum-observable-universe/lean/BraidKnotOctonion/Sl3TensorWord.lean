import HeckeTemperleyLieb.Sl3JimboTower
import HeckeTemperleyLieb.PermLength

/-!
# Jimbo generators along a word: support and top coefficient

Step 3a of the any-ring faithfulness proof for the `𝔰𝔩₃` tower (bean `qou-phir`, PR #14505).

Apply the Jimbo generators `g_{i₁}, g_{i₂}, …` of `Sl3JimboTower.jEnd` in turn to the basis
vector `δ b` of a colouring `b`. A permutation `u` acts on colourings on the right,
`b ↦ b ∘ u`, so that the swap `swapAt i` is `b ↦ b ∘ sᵢ` and a word `ω` moves `b` to
`b ∘ π(ω)`, with `π` the Coxeter word product.

* **`jWord_support`**: the result is supported on colourings `b ∘ u` with `ℓ(u) ≤ |ω|`.
* **`jWord_top`**: at a colouring `a` that no permutation of length below `|ω|` reaches from
  `b`, the coefficient is exactly `1` if `a = b ∘ π(ω)` and `0` otherwise.

Each generator sends `δ c` to `D·δ c + [c_i ≠ c_{i+1}]·δ(sᵢ c)`; the swap term has coefficient
`1`. So along a word the only way to reach a colouring at full distance `|ω|` is to take the swap
term at every letter, and that path contributes `1`. Nothing here needs `q` invertible, a field,
or the word to be reduced.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.Sl3TensorWord

open Equiv
open HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  QOU.MassTheory.BridgeASl3Tower QOU.Hecke.SymmetricCoxeter

variable {n d : ℕ}

/-- `swapAt i` is precomposition with the adjacent transposition. -/
theorem swapAt_eq_comp (i : Fin n) (c : ColorConfig n d) :
    swapAt i c = c ∘ (Equiv.swap i.castSucc i.succ) := by
  funext m
  rw [swapAt_apply']
  simp only [Function.comp_apply, Equiv.swap_apply_def]
  split_ifs <;> simp_all

/-- Moving a colouring by `u * sᵢ` is moving it by `u` and then swapping at `i`. -/
theorem comp_mul_swap (c : ColorConfig n d) (u : Perm (Fin (n + 1))) (i : Fin n) :
    c ∘ ⇑(u * Equiv.swap i.castSucc i.succ) = swapAt i (c ∘ ⇑u) := by
  rw [swapAt_eq_comp]
  rfl

/-- The length of `u * sᵢ` is at most one more than that of `u`. -/
theorem length_mul_swap_le (u : Perm (Fin (n + 1))) (i : Fin n) :
    (permCoxeterSystem n).length (u * Equiv.swap i.castSucc i.succ)
      ≤ (permCoxeterSystem n).length u + 1 := by
  have h := (permCoxeterSystem n).length_mul_le u ((permCoxeterSystem n).simple i)
  rw [(permCoxeterSystem n).length_simple, QOU.Hecke.Inversions.permCox_simple] at h
  exact h

theorem length_le_add_of_mul_swap (u : Perm (Fin (n + 1))) (i : Fin n) :
    (permCoxeterSystem n).length u
      ≤ (permCoxeterSystem n).length (u * Equiv.swap i.castSucc i.succ) + 1 := by
  have h := length_mul_swap_le (u * Equiv.swap i.castSucc i.succ) i
  rwa [mul_assoc, Equiv.swap_mul_self, mul_one] at h

theorem wordProd_concat (ω : List (Fin n)) (i : Fin n) :
    (permCoxeterSystem n).wordProd (ω ++ [i])
      = (permCoxeterSystem n).wordProd ω * Equiv.swap i.castSucc i.succ := by
  rw [(permCoxeterSystem n).wordProd_append, (permCoxeterSystem n).wordProd_singleton,
    QOU.Hecke.Inversions.permCox_simple]
  rfl

variable (R : Type*) [CommRing R] (q qi : R)

/-- The Jimbo generators applied along a word, first letter first. -/
def jWord (ω : List (Fin n)) (f : V R n d) : V R n d :=
  ω.foldl (fun g i => jEnd R q qi d i g) f

@[simp] theorem jWord_nil (f : V R n d) : jWord R q qi [] f = f := rfl

theorem jWord_concat (ω : List (Fin n)) (i : Fin n) (f : V R n d) :
    jWord R q qi (ω ++ [i]) f = jEnd R q qi d i (jWord R q qi ω f) := by
  simp [jWord, List.foldl_append]

/-- **Support along a word.** A colouring with a nonzero coefficient in `g_ω δ b` is `b ∘ u`
for a permutation `u` of length at most `|ω|`. -/
theorem jWord_support (b : ColorConfig n d) (ω : List (Fin n)) (a : ColorConfig n d)
    (h : jWord R q qi ω (δ b) a ≠ 0) :
    ∃ u : Perm (Fin (n + 1)), a = b ∘ ⇑u ∧ (permCoxeterSystem n).length u ≤ ω.length := by
  induction ω using List.reverseRecOn generalizing a with
  | nil =>
      refine ⟨1, ?_, by simp⟩
      by_contra hne
      exact h (by simp [δ, Pi.single_apply]; intro hab; exact absurd (by simpa using hab) hne)
  | append_singleton ω i ih =>
      rw [jWord_concat, jEnd_apply] at h
      by_cases h1 : jWord R q qi ω (δ b) a = 0
      · rw [h1, mul_zero, zero_add] at h
        split_ifs at h with h2
        · exact absurd rfl h
        obtain ⟨u, hu, hl⟩ := ih (swapAt i a) h
        refine ⟨u * Equiv.swap i.castSucc i.succ, ?_, ?_⟩
        · rw [comp_mul_swap, ← hu, swapAt_swapAt]
        · simp only [List.length_append, List.length_singleton]
          exact (length_mul_swap_le u i).trans (by omega)
      · obtain ⟨u, hu, hl⟩ := ih a h1
        exact ⟨u, hu, by simp only [List.length_append, List.length_singleton]; omega⟩

/-- **Top coefficient along a word.** If no permutation of length below `|ω|` moves `b` to `a`,
the coefficient of `δ a` in `g_ω δ b` is `1` when `a = b ∘ π(ω)` and `0` otherwise. -/
theorem jWord_top (b : ColorConfig n d) (ω : List (Fin n)) (a : ColorConfig n d)
    (hmin : ∀ u : Perm (Fin (n + 1)), a = b ∘ ⇑u → ω.length ≤ (permCoxeterSystem n).length u) :
    jWord R q qi ω (δ b) a =
      if a = b ∘ ⇑((permCoxeterSystem n).wordProd ω) then 1 else 0 := by
  induction ω using List.reverseRecOn generalizing a with
  | nil => simp [δ, Pi.single_apply]
  | append_singleton ω i ih =>
      have hlen : (ω ++ [i]).length = ω.length + 1 := by simp
      rw [hlen] at hmin
      rw [jWord_concat, jEnd_apply, wordProd_concat, comp_mul_swap]
      -- the diagonal term vanishes: `a` is out of reach in `|ω|` steps
      have h0 : jWord R q qi ω (δ b) a = 0 := by
        by_contra h0
        obtain ⟨u, hu, hl⟩ := jWord_support R q qi b ω a h0
        have := hmin u hu
        omega
      rw [h0, mul_zero, zero_add]
      have hmin' : ∀ u : Perm (Fin (n + 1)), swapAt i a = b ∘ ⇑u →
          ω.length ≤ (permCoxeterSystem n).length u := by
        intro u hu
        have h2 := hmin (u * Equiv.swap i.castSucc i.succ)
          (by rw [comp_mul_swap, ← hu, swapAt_swapAt])
        have h3 := length_mul_swap_le u i
        omega
      have hiff : a = swapAt i (b ∘ ⇑((permCoxeterSystem n).wordProd ω)) ↔
          swapAt i a = b ∘ ⇑((permCoxeterSystem n).wordProd ω) := by
        constructor
        · intro h; rw [h, swapAt_swapAt]
        · intro h; rw [← h, swapAt_swapAt]
      split_ifs with h2 h3 h3
      · -- equal colours at `i`: `a` would be reachable in `|ω|` steps
        exfalso
        have hs : swapAt i a = a := by
          rw [swapAt_eq_update, ← h2, Function.update_eq_self, h2, Function.update_eq_self]
        have h4 := hmin _ (hs.symm.trans (hiff.1 h3))
        have h5 := (permCoxeterSystem n).length_wordProd_le ω
        omega
      · rfl
      · rw [ih (swapAt i a) hmin', if_pos (hiff.1 h3)]
      · rw [ih (swapAt i a) hmin', if_neg (fun h => h3 (hiff.2 h))]

end QOU.BraidKnot.Sl3TensorWord
