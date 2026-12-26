-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorMoveWord

set_option autoImplicit false

/-!
# Renaming the strands of a sector

Renaming the strands of a sector by a permutation `τ` renames its swaps and keeps their letters:
the rank of a strand is a number of strands, and the sign is a determinant of differences. So the
word of a sector does not depend on the names of its strands (`word_rl`).

## What is a DEFINITION here

* `Sec.rl τ A` — the half-plane `A` with strand `q` renamed `τ⁻¹ q`; `Sec.rp τ` — a renamed pair.

## What is a THEOREM here

* `Sec.ltr_rl`, `Sec.IsEv.rl`, `Sec.Gen.rl`, `Sec.word_rl` — renaming keeps letters, the sorted
  swaps, general position and the word.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Set Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ} {A B : Fin (m + 1) → 𝕜 × 𝕜}

/-- A half-plane with renamed strands. -/
def rl (τ : Equiv.Perm (Fin (m + 1))) (A : Fin (m + 1) → 𝕜 × 𝕜) : Fin (m + 1) → 𝕜 × 𝕜 :=
  fun q => A (τ q)

/-- A renamed pair. -/
def rp (τ : Equiv.Perm (Fin (m + 1))) (x : Pr m) : Pr m := (τ x.1, τ x.2)

variable (τ : Equiv.Perm (Fin (m + 1)))

lemma rl_symm (B : Fin (m + 1) → 𝕜 × 𝕜) : rl τ.symm (rl τ B) = B := by
  funext q; simp [rl]

lemma rp_rp_symm (x : Pr m) : rp τ (rp τ.symm x) = x := by simp [rp]

lemma rp_symm_rp (x : Pr m) : rp τ.symm (rp τ x) = x := by simp [rp]

lemma rk_rl (t : 𝕜) (q : Fin (m + 1)) : rk (rl τ A) (rl τ B) t q = rk A B t (τ q) := by
  unfold rk
  rw [← Finset.card_map τ.toEmbedding]
  congr 1
  ext r
  simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
    Equiv.coe_toEmbedding]
  constructor
  · rintro ⟨a, ha, rfl⟩; exact ha
  · intro h; exact ⟨τ.symm r, by simpa [pt, rl] using h, by simp⟩

lemma ltr_rl (x : Pr m) : ltr (rl τ A) (rl τ B) x = ltr A B (rp τ x) := by
  unfold ltr
  simp only [rk_rl]
  rfl

lemma IsEv.rl {l : List (Pr m)} (h : IsEv A B l) :
    IsEv (rl τ A) (rl τ B) (l.map (rp τ.symm)) := by
  refine ⟨?_, fun x => ?_⟩
  · rw [List.pairwise_map]
    refine h.1.imp fun {a b} hab => ?_
    change mt A B (rp τ (rp τ.symm a)) < mt A B (rp τ (rp τ.symm b))
    rw [rp_rp_symm, rp_rp_symm]; exact hab
  · rw [List.mem_map]
    constructor
    · rintro ⟨y, hy, rfl⟩
      change SW A B (rp τ (rp τ.symm y))
      rw [rp_rp_symm]; exact (h.2 y).1 hy
    · intro hx
      exact ⟨rp τ x, (h.2 _).2 hx, rp_symm_rp τ x⟩

lemma word_rl (l : List (Pr m)) :
    (l.map (rp τ.symm)).filterMap (ltr (rl τ A) (rl τ B)) = l.filterMap (ltr A B) := by
  rw [List.filterMap_map]
  refine List.filterMap_congr fun x _ => ?_
  simp only [Function.comp, ltr_rl, rp_rp_symm]

lemma Gen.rl (h : Gen A B) : Gen (rl τ A) (rl τ B) where
  startA p q hpq := h.startA _ _ (τ.injective.ne hpq)
  startB p q hpq := h.startB _ _ (τ.injective.ne hpq)
  height p q hpq := h.height _ _ (τ.injective.ne hpq)
  pairs x y h1 h2 h3 h4 := h.pairs (rp τ x) (rp τ y) (τ.injective.ne h1) (τ.injective.ne h2)
    (τ.injective.ne h3) (τ.injective.ne h4)

end Sec

end QOU.MathlibExt.PL
