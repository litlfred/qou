import MathlibExt.OneLoopTorsion.LogDeriv

/-!
# The Hessian of a Yokota-type potential, without dilogarithms

Yokota's potential of a knot diagram is a signed sum of dilogarithms of monomials,
`V = ∑_c s_c Li₂(m_c)` with `m_c = ∏_l x_l^{a_{c,l}}`. Its critical-point equations are
`exp (x_i ∂_i V) = 1`, and the Ohtsuki–Takata invariant uses the matrix
`x_i ∂_i (x_j ∂_j V)` (Garoufalidis–Yoon, arXiv 2411.03801, eq. (14) and Lemma 4.8).

Neither needs a dilogarithm. Since `x ∂_x Li₂(m) = -a log(1 - m)`, the critical-point functions
are the units `E_i = ∏_c (1 - m_c)^{-s_c a_{c,i}}`, and the second derivative matrix is
`H_{ij} = ∑_c s_c a_{c,i} a_{c,j} m_c / (1 - m_c)`. We prove `x_j ∂_j log E_i = H_{ij}`
(`logJac_critical_eq_hessian`): the logarithmic Jacobian of the critical-point system is the
Hessian. Everything is over a commutative ring, with derivations `∂_j` satisfying
`∂_j x_l = δ_{jl}` and each `1 - m_c` a unit.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

lemma logD_prod {C : Type*} (D : Derivation k A A) (s : Finset C) (u : C → Aˣ) :
    logD D (∏ c ∈ s, u c) = ∑ c ∈ s, logD D (u c) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [logD_one]
  | insert c s hc ih => rw [prod_insert hc, sum_insert hc, logD_mul, ih]

variable {ι C : Type*} [Fintype ι] [DecidableEq ι] [Fintype C]

/-- The monomial `∏_l x_l^{a_l}`. -/
def monomial (x : ι → Aˣ) (a : ι → ℤ) : Aˣ := ∏ l, x l ^ a l

lemma logD_monomial (d : ι → Derivation k A A) (x : ι → Aˣ) (a : ι → ℤ)
    (hd : ∀ j l, d j (x l) = if j = l then 1 else 0) (j : ι) :
    (x j : A) * logD (d j) (monomial x a) = a j := by
  rw [monomial, logD_prod, mul_sum]
  simp_rw [logD_zpow, logD, hd j]
  rw [sum_eq_single j]
  · rw [if_pos rfl, one_mul, mul_left_comm, Units.mul_inv, mul_one]
  · intro l _ hl; rw [if_neg (Ne.symm hl)]; ring
  · intro h; exact absurd (mem_univ j) h

/-- **The critical-point system has the Hessian as logarithmic Jacobian.** With
`m_c = ∏ x_l^{a_{c,l}}`, `1 - m_c = v_c` a unit and `E_i = ∏_c v_c^{-s_c a_{c,i}}`,
`x_j ∂_j log E_i = ∑_c s_c a_{c,i} a_{c,j} m_c (1 - m_c)⁻¹`. -/
theorem logJac_critical_eq_hessian (d : ι → Derivation k A A) (x : ι → Aˣ)
    (hd : ∀ j l, d j (x l) = if j = l then 1 else 0) (a : C → ι → ℤ) (s : C → ℤ)
    (v : C → Aˣ) (hv : ∀ c, (v c : A) = 1 - monomial x (a c)) (i j : ι) :
    (x j : A) * logD (d j) (∏ c, v c ^ (-(s c * a c i))) =
      ∑ c, (s c : A) * a c i * a c j * monomial x (a c) * ↑(v c)⁻¹ := by
  rw [logD_prod, mul_sum]
  refine sum_congr rfl fun c _ => ?_
  rw [logD_zpow]
  have hvD : (x j : A) * logD (d j) (v c) =
      -(a c j * (monomial x (a c) : A) * ↑(v c)⁻¹) := by
    have hm := logD_monomial d x (a c) hd j
    rw [logD] at hm ⊢
    rw [hv c, map_sub, Derivation.map_one_eq_zero, zero_sub]
    have hmu : (monomial x (a c) : A) * ↑(monomial x (a c))⁻¹ = 1 := Units.mul_inv _
    linear_combination (-(monomial x (a c) : A) * ↑(v c)⁻¹) * hm +
      ((x j : A) * d j (monomial x (a c)) * ↑(v c)⁻¹) * hmu
  push_cast
  linear_combination (-(s c : A) * a c i) * hvD

end OneLoopTorsion
