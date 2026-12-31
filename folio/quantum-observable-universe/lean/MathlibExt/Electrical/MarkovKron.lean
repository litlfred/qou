/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Electrical.NonabelianKron

/-!
# The Markov trace and non-abelian Kron reduction

Conductances take values in an algebra `A` with a subalgebra `ι : B → A` (for a Hecke tower,
`B = H_n`, `A = H_{n+1}`, and `s = σ_n` is the generator on the new strand). The Markov trace is
read through a **conditional expectation** `E : A →+ B`: an additive retraction of `ι`
(`E (ι x) = x`) that is a `B`-bimodule map (`E (ι x · a · ι y) = x · E a · y`, hence automatically
`k`-homogeneous by `condExp_smul_of_bimod`), with the
Markov property `E s = z · 1` and the trace `tr_A = tr_B ∘ E`. One-vertex elimination is
`MathlibExt.Electrical.elim` (block Schur complement).

## Results

* `condExp_elim`: if the eliminated vertex `u` couples to `a` and `b` only through the old
  strands (`L a u`, `L u b` in `ι B`), then `E` commutes with elimination **exactly**, with
  pivot inverse `E p`:
  `E (elim L u p a b) = elim (E ∘ L) u (E p) a b`. No hypothesis on the pivot.
* `trace_elim`: the same for the traces, `tr_A (elim L u p a b) = tr_B (elim (E ∘ L) u (E p) a b)`.
* `condExp_elim_newStrand`: couplings that use the new strand,
  `L a u = ι x₀ + ι x₁ · s`, `L u b = ι y₀ + s · ι y₁`. The conditional expectation of the
  eliminated term is a quadratic form in the four **peeled moments**
  `E p`, `E (p s)`, `E (s p)`, `E (s p s)` of the pivot inverse.
* `newStrand_pivot_mul_inv`: a pivot on the new strand, `α = a · 1 + b · s` with
  `s² = h s + 1`, has the two-sided inverse `p = Δ⁻¹ ((a + b h) · 1 − b · s)`,
  `Δ = a (a + b h) − b²`.
* `condExp_newStrand_moments`: the peeled moments of any `p = c · 1 + d · s` are scalars:
  `E p = c + d z`, `E (p s) = E (s p) = c z + d (h z + 1)`,
  `E (s p s) = c (h z + 1) + d (h (h z + 1) + z)`.
* `condExp_elim_newStrand_pivot`: **the unit on a new strand.** Pivot `a · 1 + b · s`, couplings
  `ι x`, `ι y`: `E (elim L u p c d) = E (L c d) − Δ⁻¹ (a + b h − b z) · x y`. The Markov peel of
  the inverse pivot is the scalar `Δ⁻¹ (a + b h − b z)`.
* `peeled_pivot_defect`: the **defect**. `E α · E p = 1 + Δ⁻¹ b² (1 + h z − z²)`, so
  `E p` inverts the peeled pivot `E α = a + b z` iff `b² (1 + h z − z²) = 0`
  (`peeled_pivot_inv_iff`): the naive commutation "trace, then reduce with the inverse of the
  traced pivot" holds iff the pivot has no new-strand part or `z` is a root of the Hecke
  quadratic `X² − h X − 1` (an eigenvalue of `s`, so the trace restricted to `⟨s⟩` is a
  character).
* `markov_defect_factor`: at the Jones–Ocneanu value, `z (q² + 1) = q³`, `h = q − q⁻¹`,
  `(q² + 1)² (1 + h z − z²) = q⁴ + q² + 1`; the defect vanishes iff `q⁴ + q² + 1 = 0`.

Everything is over a commutative ring `k`; the only inverses are the ones assumed (`Δ`, `q`,
`q² + 1`). No value of `q`, `z`, `h` or any conductance is fixed here.

## What is NOT claimed

* The existence of `E` for the Hecke tower at general rank is not proved here: it is the
  hypothesis-carrying input (compare the open class `HeckeConditionalExpectation`).
* Several eliminated vertices: the statements are for one elimination; iterating them needs the
  intermediate couplings to stay in `ι B`, which the first elimination does not guarantee when
  a coupling uses the new strand.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

variable {V : Type*} [DecidableEq V]
variable {k A B : Type*} [CommRing k] [Ring A] [Ring B] [Algebra k A] [Algebra k B]

section CondExp

variable (ι : B →ₐ[k] A) (E : A →+ B)

/-- **Automatic `k`-homogeneity from `B`-bimodularity.** Every additive `B`-bimodule map
`E : A →+ B` along a `k`-algebra map `ι : B →ₐ[k] A` satisfies `E (r • a) = r • E a`, because
`r • a = ι (algebraMap k B r) * a * ι 1`. -/
theorem condExp_smul_of_bimod (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y)
    (r : k) (a : A) : E (r • a) = r • E a := by
  have hr : r • a = ι (algebraMap k B r) * a * ι 1 := by
    rw [Algebra.smul_def, ← ι.commutes r, map_one, mul_one]
  rw [hr, hbim, mul_one, ← Algebra.smul_def]

/-- **The conditional expectation commutes with elimination of a vertex that couples through
the old strands.** The reduced pivot inverse is the conditional expectation of the inverse. -/
theorem condExp_elim (hret : ∀ x, E (ι x) = x)
    (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y)
    (L : V → V → A) (u : V) (p : A) (a b : V) (x y : B) (hx : L a u = ι x) (hy : L u b = ι y) :
    E (elim L u p a b) = elim (fun c d => E (L c d)) u (E p) a b := by
  simp only [elim, map_sub, hx, hy, hbim, hret]

/-- **Trace form.** If `tr_A = tr_B ∘ E`, the trace of the reduced network on the larger algebra
is the trace of the network reduced in `B` with pivot inverse `E p`. -/
theorem trace_elim (hret : ∀ x, E (ι x) = x)
    (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y)
    (trA : A → k) (trB : B → k) (htr : ∀ a, trA a = trB (E a))
    (L : V → V → A) (u : V) (p : A) (a b : V) (x y : B) (hx : L a u = ι x) (hy : L u b = ι y) :
    trA (elim L u p a b) = trB (elim (fun c d => E (L c d)) u (E p) a b) := by
  rw [htr, condExp_elim ι E hret hbim L u p a b x y hx hy]

/-- **Couplings on the new strand.** With `L a u = ι x₀ + ι x₁ · s` and `L u b = ι y₀ + s · ι y₁`,
the conditional expectation of the eliminated entry is a quadratic form in the four peeled
moments of `p`. -/
theorem condExp_elim_newStrand
    (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y)
    (L : V → V → A) (u : V) (p s : A) (a b : V) (x₀ x₁ y₀ y₁ : B)
    (hx : L a u = ι x₀ + ι x₁ * s) (hy : L u b = ι y₀ + s * ι y₁) :
    E (elim L u p a b) = E (L a b) - (x₀ * E p * y₀ + x₀ * E (p * s) * y₁
      + x₁ * E (s * p) * y₀ + x₁ * E (s * p * s) * y₁) := by
  have hexp : (ι x₀ + ι x₁ * s) * p * (ι y₀ + s * ι y₁)
      = ι x₀ * p * ι y₀ + ι x₀ * (p * s) * ι y₁ + ι x₁ * (s * p) * ι y₀
        + ι x₁ * (s * p * s) * ι y₁ := by noncomm_ring
  simp only [elim, map_sub, hx, hy, hexp, map_add, hbim]

end CondExp

/-! ## A pivot on the new strand -/

section NewStrand

variable (s : A) (h : k) (hs : s * s = h • s + 1)
include hs

omit hs in
/-- Product of two elements of `span {1, s}`. -/
theorem span_one_s_mul (a b c d : k) :
    (a • (1 : A) + b • s) * (c • (1 : A) + d • s)
      = (a * c) • (1 : A) + (a * d + b * c) • s + (b * d) • (s * s) := by
  simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, add_smul]
  abel

/-- The pivot `a · 1 + b · s` has the two-sided inverse `c · 1 + d · s`,
`c = Δ⁻¹ (a + b h)`, `d = −Δ⁻¹ b`, `Δ = a (a + b h) − b²`. -/
theorem newStrand_pivot_mul_inv (a b Δi : k) (hΔ : (a * (a + b * h) - b ^ 2) * Δi = 1) :
    (a • (1 : A) + b • s) * ((Δi * (a + b * h)) • (1 : A) + (-(Δi * b)) • s) = 1
    ∧ ((Δi * (a + b * h)) • (1 : A) + (-(Δi * b)) • s) * (a • (1 : A) + b • s) = 1 := by
  constructor
  · rw [span_one_s_mul, hs, smul_add, smul_smul]
    calc (a * (Δi * (a + b * h))) • (1 : A) + (a * -(Δi * b) + b * (Δi * (a + b * h))) • s
          + ((b * -(Δi * b) * h) • s + (b * -(Δi * b)) • (1 : A))
        = (a * (Δi * (a + b * h)) + b * -(Δi * b)) • (1 : A)
          + (a * -(Δi * b) + b * (Δi * (a + b * h)) + b * -(Δi * b) * h) • s := by module
      _ = 1 := by
        rw [show a * (Δi * (a + b * h)) + b * -(Δi * b) = 1 by linear_combination hΔ,
          show a * -(Δi * b) + b * (Δi * (a + b * h)) + b * -(Δi * b) * h = 0 by ring,
          one_smul, zero_smul, add_zero]
  · rw [span_one_s_mul, hs, smul_add, smul_smul]
    calc ((Δi * (a + b * h)) * a) • (1 : A) + (Δi * (a + b * h) * b + -(Δi * b) * a) • s
          + ((-(Δi * b) * b * h) • s + (-(Δi * b) * b) • (1 : A))
        = ((Δi * (a + b * h)) * a + -(Δi * b) * b) • (1 : A)
          + (Δi * (a + b * h) * b + -(Δi * b) * a + -(Δi * b) * b * h) • s := by module
      _ = 1 := by
        rw [show (Δi * (a + b * h)) * a + -(Δi * b) * b = 1 by linear_combination hΔ,
          show Δi * (a + b * h) * b + -(Δi * b) * a + -(Δi * b) * b * h = 0 by ring,
          one_smul, zero_smul, add_zero]

/-- **The peeled moments of the new-strand inverse** `p = c · 1 + d · s` are scalars:
`E p = c + d z`, `E (p s) = E (s p) = c z + d (h z + 1)`,
`E (s p s) = c (h z + 1) + d (h (h z + 1) + z)`. -/
theorem condExp_newStrand_moments (ι : B →ₐ[k] A) (E : A →+ B)
    (hsm : ∀ (r : k) (a : A), E (r • a) = r • E a) (hret : ∀ x, E (ι x) = x)
    (z : k) (hEs : E s = z • 1) (c d : k) :
    E (c • (1 : A) + d • s) = (c + d * z) • (1 : B)
    ∧ E ((c • (1 : A) + d • s) * s) = (c * z + d * (h * z + 1)) • (1 : B)
    ∧ E (s * (c • (1 : A) + d • s)) = (c * z + d * (h * z + 1)) • (1 : B)
    ∧ E (s * (c • (1 : A) + d • s) * s)
        = (c * (h * z + 1) + d * (h * (h * z + 1) + z)) • (1 : B) := by
  have hE1 : E 1 = 1 := by rw [← map_one ι, hret]
  have hE2 : E (s * s) = (h * z + 1) • (1 : B) := by
    rw [hs, map_add, hsm, hEs, hE1, smul_smul]; module
  have hE3 : E (s * s * s) = (h * (h * z + 1) + z) • (1 : B) := by
    rw [hs, add_mul, smul_mul_assoc, one_mul, map_add, hsm, hE2, hEs, smul_smul]; module
  have e1 : (c • (1 : A) + d • s) * s = c • s + d • (s * s) := by
    simp only [add_mul, smul_mul_assoc, one_mul]
  have e2 : s * (c • (1 : A) + d • s) = c • s + d • (s * s) := by
    simp only [mul_add, mul_smul_comm, mul_one]
  have e3 : s * (c • (1 : A) + d • s) * s = c • (s * s) + d • (s * s * s) := by
    rw [e2, add_mul, smul_mul_assoc, smul_mul_assoc]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [map_add, hsm, hsm, hE1, hEs, smul_smul]; module
  · rw [e1, map_add, hsm, hsm, hEs, hE2, smul_smul, smul_smul]; module
  · rw [e2, map_add, hsm, hsm, hEs, hE2, smul_smul, smul_smul]; module
  · rw [e3, map_add, hsm, hsm, hE2, hE3, smul_smul, smul_smul]; module

/-- **A unit on a new strand, coupled through the old strands.** Pivot `a · 1 + b · s` with its
inverse `p` from `newStrand_pivot_mul_inv`, couplings `ι x`, `ι y`: the conditional expectation
of the reduced entry is the old entry minus the scalar `Δ⁻¹ (a + b h − b z)` times `x y`. -/
theorem condExp_elim_newStrand_pivot (ι : B →ₐ[k] A) (E : A →+ B) (hret : ∀ x, E (ι x) = x)
    (hbim : ∀ (x y : B) (a : A), E (ι x * a * ι y) = x * E a * y) (z : k) (hEs : E s = z • 1)
    (L : V → V → A) (u : V) (a b Δi : k) (c d : V) (x y : B) (hx : L c u = ι x)
    (hy : L u d = ι y) :
    E (elim L u ((Δi * (a + b * h)) • (1 : A) + (-(Δi * b)) • s) c d)
      = E (L c d) - (Δi * (a + b * h - b * z)) • (x * y) := by
  have hsm := condExp_smul_of_bimod ι E hbim
  rw [condExp_elim ι E hret hbim L u _ c d x y hx hy, elim, hx, hy, hret, hret,
    (condExp_newStrand_moments s h hs ι E hsm hret z hEs _ _).1, mul_smul_comm, mul_one,
    smul_mul_assoc]
  congr 2
  ring

end NewStrand

/-! ## The defect -/

/-- **The defect of the naive commutation.** The peeled pivot is `a + b z`, the peeled inverse
is `Δ⁻¹ (a + b h − b z)`, and their product is `1 + Δ⁻¹ b² (1 + h z − z²)`. -/
theorem peeled_pivot_defect (a b h z Δi : k) (hΔ : (a * (a + b * h) - b ^ 2) * Δi = 1) :
    (a + b * z) * (Δi * (a + b * h - b * z)) = 1 + Δi * b ^ 2 * (1 + h * z - z ^ 2) := by
  linear_combination hΔ

/-- **When the naive commutation holds.** The traced inverse inverts the traced pivot iff
`b² (1 + h z − z²) = 0`. -/
theorem peeled_pivot_inv_iff (a b h z Δi : k) (hΔ : (a * (a + b * h) - b ^ 2) * Δi = 1) :
    (a + b * z) * (Δi * (a + b * h - b * z)) = 1 ↔ b ^ 2 * (1 + h * z - z ^ 2) = 0 := by
  rw [peeled_pivot_defect a b h z Δi hΔ]
  constructor
  · intro H
    have H' : Δi * (b ^ 2 * (1 + h * z - z ^ 2)) = 0 := by linear_combination H
    have := congrArg (fun t => (a * (a + b * h) - b ^ 2) * t) H'
    simp only [mul_zero] at this
    linear_combination this - (b ^ 2 * (1 + h * z - z ^ 2)) * hΔ
  · intro H
    linear_combination Δi * H

/-- **The defect at the Jones–Ocneanu value.** If `z (q² + 1) = q³` and `h = q − q⁻¹`, then
`(q² + 1)² (1 + h z − z²) = q⁴ + q² + 1`. -/
theorem markov_defect_factor (q qi z : k) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * (1 + (q - qi) * z - z ^ 2) = q ^ 4 + q ^ 2 + 1 := by
  linear_combination ((q - qi) * (q ^ 2 + 1) - (z * (q ^ 2 + 1) + q ^ 3)) * hz
    - q ^ 2 * (q ^ 2 + 1) * hq

end MathlibExt.Electrical
