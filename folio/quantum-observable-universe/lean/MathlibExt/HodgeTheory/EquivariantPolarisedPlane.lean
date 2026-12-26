-- mathlib-contrib candidate
import MathlibExt.RepresentationTheory.SymFiveStandard
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# `S₅`-equivariant polarised Hodge structures on `2W`

Let `W` be the real standard representation of `S₅` and `2W = U ⊗ W` with `U = ℝ²` the
multiplicity plane. A weight-1 polarised real Hodge structure on `2W` is a complex structure `J`
(the Weil operator) and an alternating form `Q` with `Q(J·, J·) = Q` and `Q(v, Jv) > 0`. We
classify those that are compatible with the `S₅`-action (`J` commutes with it, `Q` is invariant).

## Main results

* `comm_blocks`, `inv_blocks`: by the real Schur lemma, `J = j ⊗ 1` and `Q = m ⊗ gram`.
* `equiv`: the compatible structures are in bijection with `ℝˣ × ℍ`: a polarisation scale and a
  period `τ` in the upper half plane, **three real parameters**.
* `inv_actSgn_iff`, `comm_actSgn_iff`: the same classification holds for `2(W ⊗ sgn)`.
* `real_iff`: if the Weil operator must also anticommute with a fixed equivariant involution
  `r ⊗ 1` (the shape of a real structure), `τ` is forced onto the imaginary axis and **two**
  real parameters remain.

This is the period-domain computation behind the moduli of `S₅`-equivariant weight-1 Hodge
structures of the `S₅`-module type `2W`. It says nothing about which point a given curve picks.

## References

* [C. Voisin, *Hodge Theory and Complex Algebraic Geometry I*][voisin2002] (polarised Hodge
  structures and the Hodge–Riemann relations).
-/

set_option autoImplicit false

namespace HodgeTheory.EquivariantPolarisedPlane

open Matrix UpperHalfPlane RepresentationTheory.SymFiveStandard
open scoped Kronecker

/-- Index type of `2W = W ⊕ W`: the first factor is the multiplicity plane `U = ℝ²`, the
second indexes `W` in the basis `fⱼ`. -/
abbrev V := Fin 2 × Fin 4

/-- The `S₅`-action on `2W = U ⊗ W`, namely `1 ⊗ std σ`. -/
def act (σ : Equiv.Perm (Fin 5)) : Matrix V V ℝ := (1 : Matrix (Fin 2) (Fin 2) ℝ) ⊗ₖ std σ

/-- **Equivariant endomorphisms of `2W`.** A matrix commuting with the `S₅`-action on `U ⊗ W` is
`j ⊗ 1` for a `2 × 2` matrix `j`; so `End_{S₅}(2W) = M₂(ℝ)`. -/
theorem comm_blocks {J : Matrix V V ℝ} (h : ∀ σ, J * act σ = act σ * J) :
    J = (Matrix.of fun p r => J (p, 0) (r, 0)) ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  have hb : ∀ p r, (Matrix.of fun k l => J (p, k) (r, l)) =
      (J (p, 0) (r, 0)) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    intro p r
    have := commutant (A := Matrix.of fun k l => J (p, k) (r, l)) (fun σ => by
      ext k l
      have e := congrFun (congrFun (h σ) (p, k)) (r, l)
      simpa [act, mul_apply, kronecker_apply, Fintype.sum_prod_type, one_apply] using e)
    simpa using this
  ext ⟨p, k⟩ ⟨r, l⟩
  have := congrFun (congrFun (hb p r) k) l
  simpa [kronecker_apply, one_apply] using this

/-- **Invariant bilinear forms on `2W`.** An `S₅`-invariant bilinear form on `U ⊗ W` is `m ⊗ gram`
for a `2 × 2` matrix `m`. -/
theorem inv_blocks {Q : Matrix V V ℝ} (h : ∀ σ, (act σ)ᵀ * Q * act σ = Q) :
    Q = (Matrix.of fun p r => Q (p, 0) (r, 1)) ⊗ₖ gram := by
  have hb : ∀ p r, (Matrix.of fun k l => Q (p, k) (r, l)) = (Q (p, 0) (r, 1)) • gram := by
    intro p r
    have := invariant_form (M := Matrix.of fun k l => Q (p, k) (r, l)) (fun σ => by
      ext k l
      have e := congrFun (congrFun (h σ) (p, k)) (r, l)
      simpa [act, mul_apply, kronecker_apply, Fintype.sum_prod_type, one_apply, Finset.sum_mul]
        using e)
    simpa using this
  ext ⟨p, k⟩ ⟨r, l⟩
  have := congrFun (congrFun (hb p r) k) l
  simpa [kronecker_apply, mul_comm] using this

/-- The quadratic form of `gram` is a sum of squares. -/
theorem gram_quad (w : Fin 4 → ℝ) :
    w ⬝ᵥ (gram *ᵥ w) = (w 0 ^ 2 + w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2) + (w 0 + w 1 + w 2 + w 3) ^ 2 := by
  simp [dotProduct, mulVec, gram, Fin.sum_univ_four]; ring

/-- A vanishing sum of the squares `a² + b² + c² + d² + (a+b+c+d)²` forces `a = b = c = d = 0`. -/
theorem sq4_zero {a b c d : ℝ} (h : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + (a + b + c + d) ^ 2 = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have s := sq_nonneg (a + b + c + d)
  have ha : a ^ 2 = 0 := le_antisymm (by nlinarith [sq_nonneg b, sq_nonneg c, sq_nonneg d]) (sq_nonneg a)
  have hb : b ^ 2 = 0 := le_antisymm (by nlinarith [sq_nonneg a, sq_nonneg c, sq_nonneg d]) (sq_nonneg b)
  have hc : c ^ 2 = 0 := le_antisymm (by nlinarith [sq_nonneg b, sq_nonneg a, sq_nonneg d]) (sq_nonneg c)
  have hd : d ^ 2 = 0 := le_antisymm (by nlinarith [sq_nonneg b, sq_nonneg c, sq_nonneg a]) (sq_nonneg d)
  exact ⟨pow_eq_zero_iff two_ne_zero |>.mp ha, pow_eq_zero_iff two_ne_zero |>.mp hb,
    pow_eq_zero_iff two_ne_zero |>.mp hc, pow_eq_zero_iff two_ne_zero |>.mp hd⟩

/-- The positive-definite `2 × 2` matrix `(1/y) [[1, x], [x, x² + y²]]` attached to `x + iy`. -/
noncomputable def gmat (x y : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![1 / y, x / y; x / y, (x ^ 2 + y ^ 2) / y]

/-- `gmat x y ⊗ gram` is positive definite when `y > 0`. -/
theorem pos_quad (x y : ℝ) (hy : 0 < y) (v : V → ℝ) (hv : v ≠ 0) :
    0 < v ⬝ᵥ ((gmat x y ⊗ₖ gram) *ᵥ v) := by
  have key : y * (v ⬝ᵥ ((gmat x y ⊗ₖ gram) *ᵥ v)) =
      ((v (0,0) + x * v (1,0)) ^ 2 + (v (0,1) + x * v (1,1)) ^ 2 + (v (0,2) + x * v (1,2)) ^ 2
        + (v (0,3) + x * v (1,3)) ^ 2
        + ((v (0,0) + x * v (1,0)) + (v (0,1) + x * v (1,1)) + (v (0,2) + x * v (1,2))
          + (v (0,3) + x * v (1,3))) ^ 2)
      + y ^ 2 * ((v (1,0) ^ 2 + v (1,1) ^ 2 + v (1,2) ^ 2 + v (1,3) ^ 2)
        + (v (1,0) + v (1,1) + v (1,2) + v (1,3)) ^ 2) := by
    have e := mul_inv_cancel₀ hy.ne'
    simp [dotProduct, mulVec, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.sum_univ_four,
      gmat, gram, div_eq_mul_inv]
    linear_combination (((v (0,0) + x * v (1,0)) ^ 2 + (v (0,1) + x * v (1,1)) ^ 2
        + (v (0,2) + x * v (1,2)) ^ 2 + (v (0,3) + x * v (1,3)) ^ 2
        + ((v (0,0) + x * v (1,0)) + (v (0,1) + x * v (1,1)) + (v (0,2) + x * v (1,2))
          + (v (0,3) + x * v (1,3))) ^ 2)
      + y ^ 2 * ((v (1,0) ^ 2 + v (1,1) ^ 2 + v (1,2) ^ 2 + v (1,3) ^ 2)
        + (v (1,0) + v (1,1) + v (1,2) + v (1,3)) ^ 2)) * e
  by_contra hle
  push_neg at hle
  have hS : y * (v ⬝ᵥ ((gmat x y ⊗ₖ gram) *ᵥ v)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hy.le hle
  rw [key] at hS
  have hy2 : 0 < y ^ 2 := by positivity
  set a0 := v (0,0) + x * v (1,0) with ha0
  set a1 := v (0,1) + x * v (1,1) with ha1
  set a2 := v (0,2) + x * v (1,2) with ha2
  set a3 := v (0,3) + x * v (1,3) with ha3
  set b0 := v (1,0) with hb0
  set b1 := v (1,1) with hb1
  set b2 := v (1,2) with hb2
  set b3 := v (1,3) with hb3
  have hA : 0 ≤ a0 ^ 2 + a1 ^ 2 + a2 ^ 2 + a3 ^ 2 + (a0 + a1 + a2 + a3) ^ 2 := by positivity
  have hB : 0 ≤ b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2 + (b0 + b1 + b2 + b3) ^ 2 := by positivity
  have hB0 : b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2 + (b0 + b1 + b2 + b3) ^ 2 = 0 := by
    have : y ^ 2 * (b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2 + (b0 + b1 + b2 + b3) ^ 2) ≤ 0 := by linarith
    have h2 := (mul_nonpos_iff.mp this)
    rcases h2 with ⟨h1, h2⟩ | ⟨h1, _⟩
    · linarith
    · linarith
  have hA0 : a0 ^ 2 + a1 ^ 2 + a2 ^ 2 + a3 ^ 2 + (a0 + a1 + a2 + a3) ^ 2 = 0 := by
    have : 0 ≤ y ^ 2 * (b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2 + (b0 + b1 + b2 + b3) ^ 2) := by positivity
    linarith
  clear key hS hle
  obtain ⟨zb0, zb1, zb2, zb3⟩ := sq4_zero hB0
  obtain ⟨za0, za1, za2, za3⟩ := sq4_zero hA0
  have c00 : v (0,0) = 0 := by rw [ha0, zb0] at za0; linarith
  have c01 : v (0,1) = 0 := by rw [ha1, zb1] at za1; linarith
  have c02 : v (0,2) = 0 := by rw [ha2, zb2] at za2; linarith
  have c03 : v (0,3) = 0 := by rw [ha3, zb3] at za3; linarith
  have c10 : v (1,0) = 0 := by rw [hb0] at zb0; exact zb0
  have c11 : v (1,1) = 0 := by rw [hb1] at zb1; exact zb1
  have c12 : v (1,2) = 0 := by rw [hb2] at zb2; exact zb2
  have c13 : v (1,3) = 0 := by rw [hb3] at zb3; exact zb3
  clear_value a0 a1 a2 a3 b0 b1 b2 b3
  apply hv
  funext ⟨p, k⟩
  fin_cases p <;> fin_cases k
  · exact c00
  · exact c01
  · exact c02
  · exact c03
  · exact c10
  · exact c11
  · exact c12
  · exact c13

/-- The standard area form on `U = ℝ²`. -/
def eps : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1; -1, 0]

/-- An **`S₅`-equivariant polarised real Hodge structure of weight 1** on `2W`: a complex structure
`J` (the Weil operator, `J² = -1`) commuting with `S₅`, and an `S₅`-invariant alternating form
`Q` preserved by `J` with `Q(v, Jv) > 0` for `v ≠ 0` (Hodge–Riemann). The polarisation is not
normalised, so its scale is part of the datum. The opposite sign convention `Q(Jv, v) > 0`
gives the same space, with `Q ↦ -Q`. -/
@[ext]
structure PolarisedHodgeDatum where
  /-- The Weil operator. -/
  J : Matrix V V ℝ
  /-- The polarisation, as the matrix of the bilinear form `(u, w) ↦ u ⬝ᵥ (Q *ᵥ w)`. -/
  Q : Matrix V V ℝ
  /-- `J` is a complex structure. -/
  J_sq : J * J = -1
  /-- `J` commutes with `S₅`. -/
  J_comm : ∀ σ, J * act σ = act σ * J
  /-- `Q` is `S₅`-invariant. -/
  Q_inv : ∀ σ, (act σ)ᵀ * Q * act σ = Q
  /-- `Q` is alternating. -/
  Q_alt : Qᵀ = -Q
  /-- `J` preserves `Q`. -/
  Q_J : Jᵀ * Q * J = Q
  /-- Hodge–Riemann positivity: `Q(v, Jv) > 0` for `v ≠ 0`. -/
  pos : ∀ v : V → ℝ, v ≠ 0 → 0 < v ⬝ᵥ (Q *ᵥ (J *ᵥ v))

/-- The complex structure on `U = ℝ²` with fixed point `τ`: it is `(1/y) [[-x, -(x²+y²)], [1, x]]`
for `τ = x + iy`. -/
noncomputable def jmat (τ : ℍ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-τ.re / τ.im, -(τ.re ^ 2 + τ.im ^ 2) / τ.im; 1 / τ.im, τ.re / τ.im]

/-- `jmat τ` is a complex structure. -/
theorem jmat_sq (τ : ℍ) : jmat τ * jmat τ = -1 := by
  have e : τ.im * τ.im⁻¹ = 1 := mul_inv_cancel₀ τ.im_pos.ne'
  ext i j; fin_cases i <;> fin_cases j <;> simp [jmat, mul_apply, Fin.sum_univ_two, div_eq_mul_inv]
  · linear_combination (-τ.im*τ.im⁻¹ - 1) * e
  · ring
  · ring
  · linear_combination (-τ.im*τ.im⁻¹ - 1) * e

/-- `jmat τ` preserves the area form. -/
theorem jmat_symp (τ : ℍ) : (jmat τ)ᵀ * eps * jmat τ = eps := by
  have e : τ.im * τ.im⁻¹ = 1 := mul_inv_cancel₀ τ.im_pos.ne'
  ext i j; fin_cases i <;> fin_cases j <;> simp [jmat, eps, mul_apply, Fin.sum_univ_two,
    div_eq_mul_inv]
  · ring
  · linear_combination (τ.im*τ.im⁻¹ + 1) * e
  · linear_combination (-τ.im*τ.im⁻¹ - 1) * e
  · ring

/-- `eps * jmat τ` is the positive-definite matrix `gmat`. -/
theorem eps_jmat (τ : ℍ) : eps * jmat τ = gmat τ.re τ.im := by
  have e : τ.im * τ.im⁻¹ = 1 := mul_inv_cancel₀ τ.im_pos.ne'
  ext i j; fin_cases i <;> fin_cases j <;> simp [jmat, eps, gmat, mul_apply,
    Fin.sum_univ_two, div_eq_mul_inv]
  · ring

/-- The sign of a nonzero real number. -/
noncomputable def sgn (l : ℝˣ) : ℝ := if 0 < (l : ℝ) then 1 else -1

/-- `sgn l` squares to `1`. -/
theorem sgn_sq (l : ℝˣ) : sgn l * sgn l = 1 := by unfold sgn; split_ifs <;> norm_num

/-- `l * sgn l = |l| > 0`. -/
theorem sgn_mul_pos (l : ℝˣ) : 0 < (l : ℝ) * sgn l := by
  unfold sgn; split_ifs with h
  · simpa using h
  · have : (l : ℝ) ≠ 0 := l.ne_zero
    have : (l : ℝ) < 0 := lt_of_le_of_ne (not_lt.mp h) this
    linarith

/-- Matrices `a ⊗ 1` and `1 ⊗ S` commute. -/
theorem kron_one_mul_comm (a : Matrix (Fin 2) (Fin 2) ℝ) (S : Matrix (Fin 4) (Fin 4) ℝ) :
    (a ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ)) * ((1 : Matrix (Fin 2) (Fin 2) ℝ) ⊗ₖ S) =
      ((1 : Matrix (Fin 2) (Fin 2) ℝ) ⊗ₖ S) * (a ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ)) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul]; simp

/-- Negation passes through the first Kronecker factor. -/
theorem neg_kron {A : Matrix (Fin 2) (Fin 2) ℝ} {B : Matrix (Fin 4) (Fin 4) ℝ} :
    (-A) ⊗ₖ B = -(A ⊗ₖ B) := by
  ext ⟨a, b⟩ ⟨c, d⟩; simp

/-- `(-1) ⊗ 1 = -1`. -/
theorem neg_one_kron : (-1 : Matrix (Fin 2) (Fin 2) ℝ) ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ) = -1 := by
  rw [neg_kron, one_kronecker_one]

/-- The datum attached to a polarisation scale `l ∈ ℝˣ` and a period `τ ∈ ℍ`:
`Q = l · (eps ⊗ gram)` and `J = sgn l · (jmat τ ⊗ 1)`. -/
noncomputable def param (p : ℝˣ × ℍ) : PolarisedHodgeDatum where
  J := (sgn p.1 • jmat p.2) ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ)
  Q := ((p.1 : ℝ) • eps) ⊗ₖ gram
  J_sq := by
    rw [← mul_kronecker_mul, smul_mul_smul_comm, jmat_sq, sgn_sq, one_smul, Matrix.one_mul,
      neg_one_kron]
  J_comm := fun σ => kron_one_mul_comm _ _
  Q_inv := fun σ => by
    rw [act, ← kroneckerMap_transpose, ← mul_kronecker_mul, ← mul_kronecker_mul, gram_invariant]
    simp
  Q_alt := by
    rw [← kroneckerMap_transpose]
    have h1 : ((p.1 : ℝ) • eps)ᵀ = -((p.1 : ℝ) • eps) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [eps]
    have h2 : gramᵀ = gram := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [gram]
    rw [h1, h2, neg_kron]
  Q_J := by
    rw [← kroneckerMap_transpose, ← mul_kronecker_mul, ← mul_kronecker_mul]
    simp only [transpose_smul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, transpose_one,
      Matrix.one_mul, Matrix.mul_one]
    rw [jmat_symp]
    congr 1
    rw [show sgn p.1 * ((p.1 : ℝ) * sgn p.1) = (sgn p.1 * sgn p.1) * p.1 by ring, sgn_sq, one_mul]
  pos := fun v hv => by
    rw [mulVec_mulVec, ← mul_kronecker_mul, Matrix.mul_one, smul_mul_smul_comm, eps_jmat,
      smul_kronecker, smul_mulVec, dotProduct_smul, smul_eq_mul]
    exact mul_pos (sgn_mul_pos p.1) (pos_quad _ _ p.2.im_pos v hv)


/-- `sgn l` is `1` or `-1`. -/
theorem sgn_cases (l : ℝˣ) : sgn l = 1 ∨ sgn l = -1 := by unfold sgn; split_ifs <;> simp

/-- Distinct `(l, τ)` give distinct data. -/
theorem param_injective : Function.Injective param := by
  rintro ⟨l, τ⟩ ⟨l', τ'⟩ h
  have hQ := congrArg PolarisedHodgeDatum.Q h
  have hJ := congrArg PolarisedHodgeDatum.J h
  simp only [param] at hQ hJ
  have el : (l : ℝ) = l' := by
    have := congrFun (congrFun hQ (0, 0)) (1, 0)
    simp [eps, gram] at this
    linarith
  have hl : l = l' := Units.ext el
  subst hl
  have hy := τ.im_pos.ne'
  have hy' := τ'.im_pos.ne'
  have e1 := congrFun (congrFun hJ (1, 0)) (0, 0)
  have e2 := congrFun (congrFun hJ (1, 0)) (1, 0)
  simp [jmat] at e1 e2
  rcases sgn_cases l with hs | hs <;> rw [hs] at e1 e2 <;> simp at e1 e2
  all_goals
    rw [← e1] at e2
    have hre : τ.re = τ'.re := by
      have := congrArg (· * τ.im) e2
      simp only [div_mul_cancel₀ _ hy] at this
      exact this
    exact Prod.ext rfl (UpperHalfPlane.ext (Complex.ext hre e1))


/-- Every equivariant polarised Hodge structure on `2W` is `param (l, τ)` for some `(l, τ)`. -/
theorem param_surjective : Function.Surjective param := by
  intro D
  set j : Matrix (Fin 2) (Fin 2) ℝ := Matrix.of fun p r => D.J (p, 0) (r, 0) with hjdef
  set m : Matrix (Fin 2) (Fin 2) ℝ := Matrix.of fun p r => D.Q (p, 0) (r, 1) with hmdef
  have hJ : D.J = j ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ) := comm_blocks D.J_comm
  have hQ : D.Q = m ⊗ₖ gram := inv_blocks D.Q_inv
  -- `j² = -1`
  have hsq : j * j = -1 := by
    have h := D.J_sq
    rw [hJ, ← mul_kronecker_mul, Matrix.one_mul] at h
    ext p r
    have := congrFun (congrFun h (p, 0)) (r, 0)
    simpa [kronecker_apply, one_apply] using this
  -- `m` is alternating
  have halt : ∀ p r, m r p = - m p r := by
    intro p r
    have h := D.Q_alt
    rw [hQ] at h
    have := congrFun (congrFun h (p, 0)) (r, 0)
    simp [gram] at this
    linarith
  -- positivity on the test vector `e_(0,0)`
  have hpos : 0 < m 0 1 * j 1 0 := by
    have h := D.pos (Pi.single (0, 0) 1) (by simp)
    rw [hQ, hJ] at h
    have h00 := halt 0 0
    simp [dotProduct, mulVec, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.sum_univ_four,
      gram, Pi.single_apply, one_apply] at h
    have hm0 : m 0 0 = 0 := by linarith
    rw [hm0] at h
    linarith
  have hl : m 0 1 ≠ 0 := by intro h; rw [h] at hpos; simp at hpos
  have hc : j 1 0 ≠ 0 := by intro h; rw [h] at hpos; simp at hpos
  set l : ℝˣ := Units.mk0 (m 0 1) hl with hldef
  have hlv : (l : ℝ) = m 0 1 := rfl
  have hsc : 0 < sgn l * j 1 0 := by
    have h1 := sgn_mul_pos l
    rw [hlv] at h1
    have : 0 < (m 0 1 * sgn l) * (m 0 1 * j 1 0) := mul_pos h1 hpos
    have h2 : (m 0 1 * sgn l) * (m 0 1 * j 1 0) = (m 0 1) ^ 2 * (sgn l * j 1 0) := by ring
    rw [h2] at this
    exact pos_of_mul_pos_right this (sq_nonneg _)
  have him : 0 < (⟨j 1 1 / j 1 0, 1 / (sgn l * j 1 0)⟩ : ℂ).im := by
    show 0 < 1 / (sgn l * j 1 0); positivity
  refine ⟨(l, UpperHalfPlane.mk _ him), ?_⟩
  -- entries of `j`
  have q00 := congrFun (congrFun hsq 0) 0
  have q01 := congrFun (congrFun hsq 0) 1
  have q10 := congrFun (congrFun hsq 1) 0
  have q11 := congrFun (congrFun hsq 1) 1
  simp [mul_apply, Fin.sum_univ_two] at q00 q01 q10 q11
  have htr : j 0 0 = - j 1 1 := by
    have : j 1 0 * (j 0 0 + j 1 1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hc
    · linarith
  have e := mul_inv_cancel₀ hc
  ext1
  · -- the complex structure
    simp only [param]
    rw [hJ]
    congr 1
    ext p r
    rcases sgn_cases l with hs | hs <;>
      fin_cases p <;> fin_cases r <;>
      simp [jmat, hs, UpperHalfPlane.mk_re, UpperHalfPlane.mk_im] <;>
      simp only [div_eq_mul_inv, inv_neg, inv_inv, inv_pow, mul_pow, neg_neg, one_mul] <;>
      first
        | linear_combination j 1 1 * e
        | linear_combination -j 1 1 * e - htr
        | linear_combination -((j 1 0)⁻¹ ^ 2 * j 1 0) * q11 + j 0 1 * (j 1 0 * (j 1 0)⁻¹ + 1) * e
  · -- the polarisation
    simp only [param]
    rw [hQ]
    congr 1
    ext p r
    have a00 := halt 0 0
    have a11 := halt 1 1
    have a01 := halt 0 1
    fin_cases p <;> fin_cases r <;> simp [eps, hlv] <;> linarith


/-- **Classification.** `S₅`-equivariant polarised real Hodge structures of weight 1 on `2W` are
in bijection with `ℝˣ × ℍ`: a polarisation scale (one real parameter) and a period in the
upper half plane (two real parameters), three real parameters in all. -/
noncomputable def equiv : ℝˣ × ℍ ≃ PolarisedHodgeDatum := Equiv.ofBijective param ⟨param_injective, param_surjective⟩

/-- The sign-twisted action `sign σ · (1 ⊗ std σ)` on `2(W ⊗ sgn)`. -/
def actSgn (σ : Equiv.Perm (Fin 5)) : Matrix V V ℝ := ((Equiv.Perm.sign σ : ℤ) : ℝ) • act σ

/-- The sign of a permutation squares to `1` in `ℝ`. -/
theorem sign_sq (σ : Equiv.Perm (Fin 5)) : ((Equiv.Perm.sign σ : ℤ) : ℝ) * ((Equiv.Perm.sign σ : ℤ) : ℝ) = 1 := by
  rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h <;> simp [h]

/-- Commuting with the sign-twisted action is the same as commuting with the untwisted one. -/
theorem comm_actSgn_iff (J : Matrix V V ℝ) (σ : Equiv.Perm (Fin 5)) :
    J * actSgn σ = actSgn σ * J ↔ J * act σ = act σ * J := by
  have hne : ((Equiv.Perm.sign σ : ℤ) : ℝ) ≠ 0 := by
    intro h; have := sign_sq σ; rw [h] at this; simp at this
  simp only [actSgn, Matrix.mul_smul, Matrix.smul_mul]
  exact ⟨fun h => smul_right_injective _ hne h, fun h => by rw [h]⟩

/-- Invariance under the sign-twisted action is the same as under the untwisted one; so the
classification `equiv` holds verbatim for `2(W ⊗ sgn)`. -/
theorem inv_actSgn_iff (Q : Matrix V V ℝ) (σ : Equiv.Perm (Fin 5)) :
    (actSgn σ)ᵀ * Q * actSgn σ = Q ↔ (act σ)ᵀ * Q * act σ = Q := by
  simp only [actSgn, transpose_smul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, sign_sq, one_smul]

/-- An `S₅`-equivariant involution `r ⊗ 1` of `2W`, `r = diag(1, -1)`: the shape of the action of
a real structure (an antiholomorphic involution commuting with `S₅`). -/
def conjR : Matrix V V ℝ := (!![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℝ) ⊗ₖ (1 : Matrix (Fin 4) (Fin 4) ℝ)

/-- **Fixing a real structure removes one parameter.** `param (l, τ)` is compatible with `conjR`
(the Weil operator anticommutes with it) exactly when `τ` is purely imaginary; the compatible
data are then `ℝˣ × ℝ_{>0}`, two real parameters. -/
theorem real_iff (p : ℝˣ × ℍ) : (param p).J * conjR = -(conjR * (param p).J) ↔ p.2.re = 0 := by
  have hy := p.2.im_pos.ne'
  simp only [param, conjR]
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, ← neg_kron, Matrix.mul_one]
  constructor
  · intro h
    have := congrFun (congrFun h (0, 0)) (0, 0)
    simp [jmat] at this
    have e := mul_inv_cancel₀ hy
    have h0 : p.2.re * p.2.im⁻¹ = 0 := by
      rcases sgn_cases p.1 with hs | hs <;> rw [hs] at this <;> simp only [div_eq_mul_inv] at this <;>
        linarith
    linear_combination p.2.im * h0 - p.2.re * e
  · intro h
    congr 1
    ext i k; fin_cases i <;> fin_cases k <;> simp [jmat, mul_apply, Fin.sum_univ_two, h]

/-- **Three-parameter classification, bundled** (`thm:equivariant-hodge-moduli-three-parameters`).
1. `param : ℝˣ × ℍ → PolarisedHodgeDatum` is a bijection: every `S₅`-equivariant polarised
   weight-1 Hodge datum on `2W` is `Q = l · (eps ⊗ gram)`, `J = sgn l · (jmat τ ⊗ 1)` for exactly
   one scale `l` and period `τ`.
2. For every pair `(J, Q)`, commuting with and being invariant under the sign-twisted action on
   `2(W ⊗ sgn)` are the same conditions as for `2W`; so the data on `2(W ⊗ sgn)` are literally
   the same set and the classification transfers verbatim.
3. The Weil operator of `param (l, τ)` anticommutes with `r ⊗ 1`, `r = diag(1, -1)`, exactly
   when `Re τ = 0`. -/
theorem three_parameters :
    Function.Bijective param ∧
    (∀ J Q : Matrix V V ℝ,
      ((∀ σ, J * actSgn σ = actSgn σ * J) ↔ ∀ σ, J * act σ = act σ * J) ∧
      ((∀ σ, (actSgn σ)ᵀ * Q * actSgn σ = Q) ↔ ∀ σ, (act σ)ᵀ * Q * act σ = Q)) ∧
    (∀ p : ℝˣ × ℍ, (param p).J * conjR = -(conjR * (param p).J) ↔ p.2.re = 0) :=
  ⟨⟨param_injective, param_surjective⟩,
    fun J Q => ⟨forall_congr' (comm_actSgn_iff J), forall_congr' (inv_actSgn_iff Q)⟩,
    real_iff⟩

end HodgeTheory.EquivariantPolarisedPlane
