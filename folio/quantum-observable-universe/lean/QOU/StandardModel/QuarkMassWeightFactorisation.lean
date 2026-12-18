import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic
import QOU.StandardModel.QuarkWordMassDeterminant

/-!
# The word × weight factorisation of a quark mass, from the weight line as a slot factor

**Tier: standard.** Bean `qou-3aii` (strong CP, `θ̄ = θ + arg det M`). The sign
result `det M_u · det M_d ≥ 0` (`QuarkWordMassDeterminant.lean`) assumes that a
quark mass is a word part times a weight part. This file derives that product
form from one structural reading, and shows that the sign conclusion then needs
no duality `w₊ w₋ = 1`.

## The reading

The dictionary reads the `T₃` weight through a **line** (`K = q^{2T₃}`, "the
`K = q` line"). Take that literally as the strand-slot reading of the colour
thread: a flavour-resolved quark strand is `V ⊠ L_x`, a tensor product of the
word strand `V` and an invertible weight line `L_x`, `x = T₃`. A braid then acts
by the Kronecker product `ρ_V(β) ⊗ ρ_L(β)`, and on a line every crossing acts by
a scalar `b_x^{±1}`.

## What is proved

* `kron_word_eq` (mixed product): on a word, `∏ (Aᵢ ⊗ cᵢ) = (∏ Aᵢ) ⊗ (∏ cᵢ)`.
* `trace_word_line`: `tr((∏ Aᵢ) ⊗ c) = c · tr(∏ Aᵢ)` for a `1 × 1` factor `c`.
  So the mass is (word trace) × (line scalar): **the product form is a theorem**
  under the slot reading.
* `line_scalar_even`: the self-braiding of a line is a function of the
  quadratic form, `b_x = g(x · x)`, so `b_{−x} = b_x`.
* `weight_product_square`: with weight parts `w_± = s · d_±` (line scalar `s`,
  the same for both signs, times the line's quantum dimension `d_±`) and
  `d₊ d₋ = 1`, `w₊ w₋ = s²`.
* `det_product_nonneg_of_slot`: hence `det M_u · det M_d ≥ 0` over an ordered
  ring, and `> 0` when nonzero: `arg det M = 0` and, with the framing result of
  `ColourSingletFramingPhase.lean`, `θ̄ = 0`.

## What stays assumed

The slot reading itself: that `T₃` is carried by a tensor-factor line rather than
by a weight *state* of `V` (a state label is not a tensor factor, and then the
trace need not factorise). This is a modelling choice about the dictionary, not
an axiom change; it matches the colour thread's slot model. The corpus definitions
(`def:quark`, `def:labelled-mass-trace`) give the other reading, a weight state of `V`;
on that reading the sign fails at `q = 2` (`QuarkWeightStateReading.lean`). The word parts
`m k` (that is, `μ_u`, `μ_d`) stay open inputs; nothing is fitted.

## Literature

Mixed-product property of the Kronecker product (Horn–Johnson, *Topics in
Matrix Analysis*, §4.2); invertible objects and quadratic forms in braided
categories (Joyal–Street, *Braided tensor categories*, 1993; EGNO §8.4).
-/

namespace QOU.StandardModel.QuarkMassWeightFactorisation

open Matrix QOU.StandardModel.QuarkWords
open scoped Kronecker

variable {R : Type*} [CommRing R] {m : Type*} [Fintype m] [DecidableEq m]

/-- **Mixed product on a word.** A braid word acting on `V ⊠ L` is the Kronecker
    product of its action on `V` and its scalar action on the line. -/
theorem kron_word_eq (w : List (Matrix m m R × R)) :
    (w.map fun p => p.1 ⊗ₖ (p.2 • (1 : Matrix (Fin 1) (Fin 1) R))).prod =
      (w.map Prod.fst).prod ⊗ₖ ((w.map Prod.snd).prod • (1 : Matrix (Fin 1) (Fin 1) R)) := by
  induction w with
  | nil => simp
  | cons p w ih =>
    simp only [List.map_cons, List.prod_cons, ih, ← mul_kronecker_mul]
    congr 1
    rw [smul_mul_smul_comm, mul_one]

omit [DecidableEq m] in
/-- **Trace with a line factor.** -/
theorem trace_word_line (A : Matrix m m R) (c : R) :
    (A ⊗ₖ (c • (1 : Matrix (Fin 1) (Fin 1) R))).trace = c * A.trace := by
  rw [trace_kronecker]; simp [Matrix.trace, mul_comm]

/-- **Mass = word part × weight part** on the slot reading. -/
theorem mass_factorises (w : List (Matrix m m R × R)) :
    ((w.map fun p => p.1 ⊗ₖ (p.2 • (1 : Matrix (Fin 1) (Fin 1) R))).prod).trace =
      (w.map Prod.snd).prod * ((w.map Prod.fst).prod).trace := by
  rw [kron_word_eq, trace_word_line]

/-- A line's self-braiding depends on its charge through the quadratic form, so it
    is even under `x ↦ −x`. -/
theorem line_scalar_even (g : R → R) (x : R) : g ((-x) * (-x)) = g (x * x) := by
  rw [neg_mul_neg]

/-- With a common line scalar `s` and dual quantum dimensions, the two weight
    parts multiply to a square. -/
theorem weight_product_square (s dp dm : R) (hd : dp * dm = 1) :
    (s * dp) * (s * dm) = s ^ 2 := by
  linear_combination s ^ 2 * hd

section Ordered
variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {n : ℕ}

/-- **`arg det M = 0` on the slot reading.** -/
theorem det_product_nonneg_of_slot (mm : Fin n → S) (s dp dm : S) (hd : dp * dm = 1) :
    0 ≤ (massUp mm (s * dp)).det * (massDown mm (s * dm)).det :=
  det_product_nonneg mm _ _ (by rw [weight_product_square s dp dm hd]; exact sq_nonneg s)

theorem det_product_pos_of_slot (mm : Fin n → S) (s dp dm : S) (hd : dp * dm = 1)
    (hne : (massUp mm (s * dp)).det * (massDown mm (s * dm)).det ≠ 0) :
    0 < (massUp mm (s * dp)).det * (massDown mm (s * dm)).det :=
  lt_of_le_of_ne (det_product_nonneg_of_slot mm s dp dm hd) (Ne.symm hne)

end Ordered

end QOU.StandardModel.QuarkMassWeightFactorisation
