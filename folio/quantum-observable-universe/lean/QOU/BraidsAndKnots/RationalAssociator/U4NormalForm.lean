import QOU.BraidsAndKnots.RationalAssociator.DrinfeldKohno
import Mathlib.Tactic

/-!
# Toward a verified normal form for `U(𝔱₄)`: the semidirect commutation rules

Bean `qou-rat8`, step 1 (Lean pentagon checker). The plan: check the pentagon of the explicit
rational associator at degree `≥ 6` by computing a normal form instead of by `simp`/`module`,
which cannot reach those degrees. The normal form is the semidirect splitting
`𝔱₄ = Free(t₁₄, t₂₄, t₃₄) ⋊ 𝔱₃` (Drinfeld; Kohno): every element of `U(𝔱₄)` is a combination of
`a_u · b_v · c^k`, where `a_u` is a word in `a₀ = t₁₄, a₁ = t₂₄, a₂ = t₃₄`, `b_v` a word in
`b₀ = t₁₃, b₁ = t₂₃`, and `c = t₁₂ + t₁₃ + t₂₃`. Moving a `b` or `c` to the right past an `a`-word
uses the derivations

* `b₀ : a₀ ↦ [a₀, a₂], a₂ ↦ [a₂, a₀], a₁ ↦ 0`,
* `b₁ : a₁ ↦ [a₁, a₂], a₂ ↦ [a₂, a₁], a₀ ↦ 0`,
* `c  : a_i ↦ [a_i, a₀ + a₁ + a₂]`.

This file proves, in any ring with a Drinfeld–Kohno family (`DK4`), that these are the
commutators (`comm_b0`, `comm_b1`, `comm_c`), and the rule for moving one generator past a
word (`mul_wordA`): `g · a_u = a_u · g + D_g(a_u)`, with `D_g` the Leibniz extension. These are
the soundness lemmas for the computable normal form used by
`computations/rational_associator/even_natural/cpp/assoc.cpp`.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.U4NF

variable {R : Type*} [Ring R]

/-- The product `a_{u₁} ⋯ a_{u_m}` of a word in letters indexed by `ι`. -/
def wordA {ι : Type*} (a : ι → R) : List ι → R
  | [] => 1
  | i :: u => a i * wordA a u

/-- The Leibniz extension of `d` (the images of the letters) to a word. -/
def derW {ι : Type*} (a d : ι → R) : List ι → R
  | [] => 0
  | i :: u => d i * wordA a u + a i * derW a d u

/-- **Moving one generator past a word.** If `g a_i − a_i g = d_i` for every letter, then
`g · a_u = a_u · g + D_g(a_u)`. -/
theorem mul_wordA {ι : Type*} (a d : ι → R) (g : R) (hd : ∀ i, g * a i - a i * g = d i)
    (u : List ι) : g * wordA a u = wordA a u * g + derW a d u := by
  induction u with
  | nil => simp [wordA, derW]
  | cons i u ih =>
    simp only [wordA, derW]
    have h1 : g * a i = a i * g + d i := by rw [← hd i]; abel
    rw [← mul_assoc, h1, add_mul, mul_assoc, ih, mul_add, mul_assoc]
    abel

section DK

variable {t12 t13 t14 t23 t24 t34 : R} (h : DK4 t12 t13 t14 t23 t24 t34)
include h

/-- The letters `a₀ = t₁₄, a₁ = t₂₄, a₂ = t₃₄`. -/
def a (_h : DK4 t12 t13 t14 t23 t24 t34) : Fin 3 → R := ![t14, t24, t34]

omit h in
private theorem comm_of {x y z : R} (hc : Commute x (y + z)) : y * x - x * y = x * z - z * x := by
  have e := hc.eq
  rw [mul_add, add_mul] at e
  rw [sub_eq_iff_eq_add, ← sub_eq_zero]
  rw [← sub_eq_zero] at e
  rw [← neg_eq_zero, ← e]; abel

/-- `b₀ = t₁₃` acts on the letters by `a₀ ↦ [a₀, a₂], a₁ ↦ 0, a₂ ↦ [a₂, a₀]`. -/
theorem comm_b0 (i : Fin 3) :
    t13 * a h i - a h i * t13 =
      ![t14 * t34 - t34 * t14, 0, t34 * t14 - t14 * t34] i := by
  fin_cases i
  · simpa [a] using comm_of h.n14_3
  · simp [a, h.f13_24.eq]
  · simpa [a] using comm_of h.n34_1

/-- `b₁ = t₂₃` acts on the letters by `a₀ ↦ 0, a₁ ↦ [a₁, a₂], a₂ ↦ [a₂, a₁]`. -/
theorem comm_b1 (i : Fin 3) :
    t23 * a h i - a h i * t23 =
      ![0, t24 * t34 - t34 * t24, t34 * t24 - t24 * t34] i := by
  fin_cases i
  · simp [a, h.f14_23.eq]
  · simpa [a] using comm_of h.n24_3
  · simpa [a] using comm_of h.n34_2

/-- `t₁₂` acts on the letters by `a₀ ↦ [a₀, a₁], a₁ ↦ [a₁, a₀], a₂ ↦ 0`. -/
theorem comm_t12 (i : Fin 3) :
    t12 * a h i - a h i * t12 =
      ![t14 * t24 - t24 * t14, t24 * t14 - t14 * t24, 0] i := by
  fin_cases i
  · simpa [a] using comm_of h.n14_2
  · simpa [a] using comm_of h.n24_1
  · simp [a, h.f12_34.eq]

/-- **`c = t₁₂ + t₁₃ + t₂₃` acts by `a_i ↦ [a_i, a₀ + a₁ + a₂]`.** -/
theorem comm_c (i : Fin 3) :
    (t12 + t13 + t23) * a h i - a h i * (t12 + t13 + t23) =
      a h i * (t14 + t24 + t34) - (t14 + t24 + t34) * a h i := by
  have e : (t12 + t13 + t23) * a h i - a h i * (t12 + t13 + t23) =
      (t12 * a h i - a h i * t12) + (t13 * a h i - a h i * t13) +
        (t23 * a h i - a h i * t23) := by noncomm_ring
  rw [e, comm_t12 h, comm_b0 h, comm_b1 h]
  fin_cases i <;> simp [a] <;> noncomm_ring

/-- **`c` is central in `𝔱₃`:** it commutes with `t₁₃` and `t₂₃`. -/
theorem c_comm_t13 : Commute (t12 + t13 + t23) t13 := by
  have := h.n13_2
  have e : t12 + t13 + t23 = t13 + (t12 + t23) := by abel
  rw [e]; exact ((Commute.refl t13).add_right this).symm

theorem c_comm_t23 : Commute (t12 + t13 + t23) t23 := by
  have := h.n23_1
  have e : t12 + t13 + t23 = t23 + (t12 + t13) := by abel
  rw [e]; exact ((Commute.refl t23).add_right this).symm

end DK

end QOU.BraidsAndKnots.RationalAssociator.U4NF
