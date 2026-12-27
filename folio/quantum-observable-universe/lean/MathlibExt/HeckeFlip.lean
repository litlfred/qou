import MathlibExt.FlipCommutator
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# The R-matrix flip at two tensor positions

Over a commutative ring `R` with a unit `q`, `h = q - q⁻¹`, the matrix `g i j` on `(R²)^{⊗ι}` acts
at tensor positions `i ≠ j` as the R-matrix `Ř`: by `q` on `xx` and `yy`, and by `[[0, 1], [1, h]]`
on `{xy, yx}`. It satisfies `g² = 1 + h g`, commutes with the diagonal weight `K`, and at
`q = 1` it is the flip `P i j`.
-/

set_option autoImplicit false

namespace MathlibExt.FlipCommutator

open Matrix

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R]

/-- The diagonal part of `Ř` at positions `i, j`: `q` on equal letters, `h` on `(1, 0)`, `0` on
`(0, 1)`. -/
def dR (q h : R) (i j : ι) (s : S ι) : R :=
  if s i = s j then q else if s i = 1 then h else 0

/-- `g i j = P' + D`: the flip on words with different letters at `i, j`, plus the diagonal. -/
def g (q h : R) (i j : ι) : Matrix (S ι) (S ι) R := fun s t =>
  (if s i ≠ s j ∧ s = swapAt i j t then 1 else 0) + (if s = t then dR q h i j s else 0)

omit [Fintype ι] in
theorem swapAt_apply_left (i j : ι) (s : S ι) : swapAt i j s i = s j := by
  simp [swapAt]

omit [Fintype ι] in
theorem swapAt_apply_right (i j : ι) (s : S ι) : swapAt i j s j = s i := by
  simp [swapAt]

omit [Fintype ι] in
theorem swapAt_ne_self {i j : ι} {s : S ι} (h : s i ≠ s j) : swapAt i j s ≠ s := by
  intro e; apply h; rw [← swapAt_apply_left i j s, e]


/-- Row action of `g`: `(g * M) s t = dR s * M s t + [s i ≠ s j] M (swapAt s) t`. -/
theorem g_mul_apply (q h : R) (i j : ι) (M : Matrix (S ι) (S ι) R) (s t : S ι) :
    (g q h i j * M) s t =
      dR q h i j s * M s t + (if s i ≠ s j then M (swapAt i j s) t else 0) := by
  have hs : ∀ r, s = swapAt i j r ↔ r = swapAt i j s := fun r =>
    ⟨fun e => by rw [e, swapAt_swapAt], fun e => by rw [e, swapAt_swapAt]⟩
  simp only [mul_apply, g, add_mul, Finset.sum_add_distrib, ite_mul, one_mul, zero_mul]
  rw [add_comm]
  congr 1
  · simp
  · by_cases hst : s i ≠ s j
    · simp [hst, hs]
    · simp [hst]

/-- The Hecke relation `g² = 1 + h g`, from `q² = 1 + h q`. -/
theorem g_sq (q h : R) (hq : q * q = 1 + h * q) (i j : ι) :
    g q h i j * g q h i j = 1 + h • g q h i j := by
  ext s t
  rw [g_mul_apply]
  have l := swapAt_apply_left i j s
  have r := swapAt_apply_right i j s
  have hs : s = swapAt i j t ↔ swapAt i j s = t :=
    ⟨fun e => by rw [e, swapAt_swapAt], fun e => by rw [← e, swapAt_swapAt]⟩
  by_cases e : s i = s j
  · simp only [e, ne_eq, not_true_eq_false, if_false, add_zero, g, dR, if_true, and_false,
      zero_add, add_apply, one_apply, smul_apply, smul_eq_mul]
    by_cases hst : s = t
    · simp [hst, hq]
    · simp [hst]
  · have e' : swapAt i j s i ≠ swapAt i j s j := by rw [l, r]; exact fun x => e x.symm
    have hne : swapAt i j s ≠ s := swapAt_ne_self e
    simp only [g, dR, e, ne_eq, not_false_eq_true, true_and, if_false, e', add_apply,
      one_apply, smul_apply, smul_eq_mul, l, r]
    by_cases hst : s = t
    · subst hst
      have : ¬ (s = swapAt i j s) := fun x => hne x.symm
      simp only [this, if_false, if_true, hne, swapAt_swapAt]
      rcases Fin.exists_fin_two.mp ⟨s i, rfl⟩ with h0 | h1 <;>
      rcases Fin.exists_fin_two.mp ⟨s j, rfl⟩ with k0 | k1 <;> (simp_all; try ring)
    · by_cases hst' : swapAt i j s = t
      · subst hst'
        clear hs
        simp only [hst, if_false, swapAt_swapAt, if_true, hne]
        rcases Fin.exists_fin_two.mp ⟨s i, rfl⟩ with h0 | h1 <;>
        rcases Fin.exists_fin_two.mp ⟨s j, rfl⟩ with k0 | k1 <;> (simp_all; try ring)
      · have : ¬ s = swapAt i j t := fun x => hst' (hs.mp x)
        have inj : swapAt i j s ≠ swapAt i j t := fun x => hst (by
          simpa [swapAt_swapAt] using congrArg (swapAt i j) x)
        simp [hst, hst', this, inj]

end MathlibExt.FlipCommutator
