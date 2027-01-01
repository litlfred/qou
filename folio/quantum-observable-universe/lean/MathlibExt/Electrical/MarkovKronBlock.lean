/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Electrical.MarkovKron

/-!
# The Markov trace and Kron reduction of a block

Continues `MathlibExt.Electrical.MarkovKron` from one eliminated vertex to a finite block `U`
eliminated at once (the block Schur complement `L_BB − L_BU M L_UB`, `M` an inverse of
`L_UU`). By the quotient formula (`elim_comm` for two vertices) this is the result of any
order of one-vertex eliminations, so it is the many-vertex form.

## Results

* `condExp_blockElim`: if every coupling between the block and the kept vertices lies on the
  old strands (`ι B`), the conditional expectation commutes with the block reduction exactly,
  with `E M` in place of `M`. No hypothesis on `L_UU` or `M`.
* `condExp_span_mul`: on `span {1, s}` (which is `k[s]`, since `s² = h s + 1`),
  `E (α β) = E α · E β + d f (1 + h z − z²)` for `α = c + d s`, `β = e + f s`. With
  `peeled_pivot_defect` this shows `E` is multiplicative on `k[s]` iff `1 + h z − z² = 0`
  (when some `d f` is not a zero divisor).
* `condExp_blockInverse`: if `1 + h z − z² = 0` and the block `L_UU` and its inverse `M` have
  entries in `k[s]`, then `E M` is an inverse of `E L_UU`: tracing then reducing with the
  inverse of the traced block is the same as reducing then tracing.
* `markov_defect_index`: at the Jones–Ocneanu value the defect factor is
  `1 + h z − z² = 1 − δ⁻²`, `δ = q + q⁻¹` (stated division-free).

Over a commutative ring `k`; no inverse beyond those assumed. The existence of `E` for the
Hecke tower is the hypothesis-carrying input, as in `MarkovKron`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {k A B : Type*} [CommRing k] [Ring A] [Ring B] [Algebra k A] [Algebra k B]
variable (ι : B →ₐ[k] A) (E : A →+ B)

/-- **Block reduction through the old strands.** With `L_BU a i = ι (X a i)` and
`L_UB j b = ι (Y j b)`, `E (L_ab − Σ L_ai M_ij L_jb) = E L_ab − Σ X_ai · E M_ij · Y_jb`. -/
theorem condExp_blockElim {β U : Type*} [Fintype U]
    (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y)
    (Lab : A) (LBU : β → U → A) (M : U → U → A) (LUB : U → β → A) (X : β → U → B)
    (Y : U → β → B) (a b : β) (hX : ∀ i, LBU a i = ι (X a i)) (hY : ∀ j, LUB j b = ι (Y j b)) :
    E (Lab - ∑ i, ∑ j, LBU a i * M i j * LUB j b)
      = E Lab - ∑ i, ∑ j, X a i * E (M i j) * Y j b := by
  simp only [map_sub, map_sum, hX, hY, hbim]

section Peel

variable (s : A) (h z : k) (hs : s * s = h • s + 1) (hEs : E s = z • 1)
include hs hEs

/-- **The general product rule on `span {1, s}`, with its defect.** -/
theorem condExp_span_mul (hsm : ∀ (r : k) (a : A), E (r • a) = r • E a)
    (hret : ∀ x, E (ι x) = x) (c d e f : k) :
    E ((c • (1 : A) + d • s) * (e • (1 : A) + f • s))
      = E (c • (1 : A) + d • s) * E (e • (1 : A) + f • s)
        + (d * f * (1 + h * z - z ^ 2)) • (1 : B) := by
  have hm := fun c d => (condExp_newStrand_moments s h hs ι E hsm hret z hEs c d).1
  rw [span_one_s_mul, hs, smul_add, smul_smul,
    show (c * e) • (1 : A) + (c * f + d * e) • s + ((d * f * h) • s + (d * f) • (1 : A))
      = (c * e + d * f) • (1 : A) + (c * f + d * e + d * f * h) • s by module,
    hm, hm, hm, smul_mul_smul_comm, one_mul, ← add_smul]
  congr 1
  ring

/-- **Block inverse.** If `1 + h z − z² = 0` and the block `L_UU` and its inverse `M` have
entries in `span {1, s} = k[s]` (`L_ij = a_ij + b_ij s`, `M_ij = c_ij + d_ij s`), then `E M`
inverts `E L_UU`. -/
theorem condExp_blockInverse {U : Type*} [Fintype U] [DecidableEq U]
    (hsm : ∀ (r : k) (a : A), E (r • a) = r • E a)
    (hret : ∀ x, E (ι x) = x) (hz : 1 + h * z - z ^ 2 = 0) (a b c d : U → U → k)
    (hinv : ∀ i l, ∑ j, (c i j • (1 : A) + d i j • s) * (a j l • (1 : A) + b j l • s)
      = if i = l then 1 else 0) (i l : U) :
    ∑ j, E (c i j • (1 : A) + d i j • s) * E (a j l • (1 : A) + b j l • s)
      = if i = l then 1 else 0 := by
  have hE1 : E 1 = 1 := by rw [← map_one ι, hret]
  have := congrArg E (hinv i l)
  rw [map_sum] at this
  simp only [condExp_span_mul ι E s h z hs hEs hsm hret, hz, mul_zero, zero_smul, add_zero] at this
  rw [this]
  split_ifs <;> simp [hE1]

end Peel

/-- **The defect factor is `1 − δ⁻²`.** At the Jones–Ocneanu value, with loop value
`δ = q + q⁻¹`, `δ² (1 + h z − z²) = δ² − 1`: the factor is one minus the inverse of the index
`δ²`, and it vanishes iff `δ² = 1`. -/
theorem markov_defect_index (q qi z : k) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q + qi) ^ 2 * (1 + (q - qi) * z - z ^ 2) = (q + qi) ^ 2 - 1 := by
  have h3 := markov_defect_factor q qi z hq hz
  linear_combination qi ^ 2 * h3
    - ((1 + q * qi) * ((1 + (q - qi) * z - z ^ 2) * (q ^ 2 + 1 + 1) - (q ^ 2 + 1))
      + (z + z) * (z + qi - q)) * hq

end MathlibExt.Electrical
