/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumTensorSquare.Coefficients
import Mathlib.Algebra.Group.Submonoid.BigOperators

/-!
# The submodules given by two ideals are stable

For ideals `I` and `J` the tables with `sym` coefficients in `I` and `alt` coefficients in `J` form
a submodule that all raising and lowering operators preserve.
-/

namespace MathlibExt.QuantumTensorSquare

variable {R : Type*} [CommRing R] {n : ℕ} {q : Rˣ} {p : R}

/-- To check stability it is enough to look at the vectors `sym` and `alt`. -/
theorem map_mem_of_part (hp : p * ((q : R) ^ 2 + 1) = 1) {I J : Ideal R}
    {X : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R)}
    (h1 : ∀ x y, x ≤ y → ∀ c ∈ I, c • X (sym q x y) ∈ piece q p I J)
    (h2 : ∀ x y, x < y → ∀ c ∈ J, c • X (alt q x y) ∈ piece q p I J) {v : Fin n → Fin n → R}
    (hv : v ∈ piece q p I J) : X v ∈ piece q p I J := by
  rw [eq_sum_part hp v, map_sum]
  refine sum_mem fun x _ => ?_
  rw [map_sum]
  refine sum_mem fun y _ => ?_
  rw [part, map_add]
  refine Submodule.add_mem _ ?_ ?_
  · split_ifs with h
    · rw [map_smul]; exact h1 x y h _ (hv.1 x y h)
    · rw [map_zero]; exact Submodule.zero_mem _
  · split_ifs with h
    · rw [map_smul]; exact h2 x y h _ (hv.2 x y h)
    · rw [map_zero]; exact Submodule.zero_mem _

theorem piece_stable (hp : p * ((q : R) ^ 2 + 1) = 1) (I J : Ideal R) :
    Stable q (piece (n := n) q p I J) := by
  intro a b h v hv
  have ab : b < a := by rw [Fin.lt_def]; omega
  have S : ∀ {x y : Fin n}, x ≤ y → ∀ {c : R}, c ∈ I → c • sym q x y ∈ piece q p I J :=
    fun h _ hc => sym_mem_piece I J h hc
  have A : ∀ {x y : Fin n}, x < y → ∀ {c : R}, c ∈ J → c • alt q x y ∈ piece q p I J :=
    fun h _ hc => alt_mem_piece I J h hc
  have Z : ∀ c : R, c • (0 : Fin n → Fin n → R) ∈ piece q p I J := fun c => by
    rw [smul_zero]; exact Submodule.zero_mem _
  refine ⟨map_mem_of_part hp ?_ ?_ hv, map_mem_of_part hp ?_ ?_ hv⟩
  · intro x y hxy c hc
    by_cases hx : x = b
    · subst hx
      rcases hxy.lt_or_eq with l | rfl
      · by_cases hy : y = a
        · subst hy; rw [raise_sym_pair h, smul_smul]; exact S le_rfl (I.mul_mem_right _ hc)
        · have : a < y := by
            rw [Fin.lt_def] at *; have := fun t => hy (Fin.ext t); omega
          rw [raise_sym_left h this]; exact S this.le hc
      · rw [raise_sym_diag h, smul_smul]; exact S ab.le (I.mul_mem_right _ hc)
    · by_cases hy : y = b
      · subst hy
        have l := lt_of_le_of_ne hxy hx
        rw [raise_sym_right h l]; exact S (l.trans ab).le hc
      · have : raise q a b (sym q x y) = 0 := by
          rw [sym]; split_ifs <;> simp [raise_e, hx, hy]
        rw [this]; exact Z c
  · intro x y hxy c hc
    by_cases hx : x = b
    · subst hx
      by_cases hy : y = a
      · subst hy; rw [raise_alt_pair h]; exact Z c
      · have : a < y := by
          rw [Fin.lt_def] at *; have := fun t => hy (Fin.ext t); omega
        rw [raise_alt_left h this]; exact A this hc
    · by_cases hy : y = b
      · subst hy; rw [raise_alt_right h hxy]; exact A (hxy.trans ab) hc
      · have : raise q a b (alt q x y) = 0 := by simp [alt, raise_e, hx, hy]
        rw [this]; exact Z c
  · intro x y hxy c hc
    by_cases hy : y = a
    · subst hy
      rcases hxy.lt_or_eq with l | rfl
      · by_cases hx : x = b
        · subst hx; rw [lower_sym_pair h, smul_smul]; exact S le_rfl (I.mul_mem_right _ hc)
        · have : x < b := by
            rw [Fin.lt_def] at *; have := fun t => hx (Fin.ext t); omega
          rw [lower_sym_right h this]; exact S this.le hc
      · rw [lower_sym_diag h, smul_smul]; exact S ab.le (I.mul_mem_right _ hc)
    · by_cases hx : x = a
      · subst hx
        have l := lt_of_le_of_ne hxy (Ne.symm hy)
        rw [lower_sym_left h l]; exact S (ab.trans l).le hc
      · have : lower q a b (sym q x y) = 0 := by
          rw [sym]; split_ifs <;> simp [lower_e, hx, hy]
        rw [this]; exact Z c
  · intro x y hxy c hc
    by_cases hy : y = a
    · subst hy
      by_cases hx : x = b
      · subst hx; rw [lower_alt_pair h]; exact Z c
      · have : x < b := by
          rw [Fin.lt_def] at *; have := fun t => hx (Fin.ext t); omega
        rw [lower_alt_right h this]; exact A this hc
    · by_cases hx : x = a
      · subst hx; rw [lower_alt_left h hxy]; exact A (ab.trans hxy) hc
      · have : lower q a b (alt q x y) = 0 := by simp [alt, lower_e, hx, hy]
        rw [this]; exact Z c

end MathlibExt.QuantumTensorSquare
