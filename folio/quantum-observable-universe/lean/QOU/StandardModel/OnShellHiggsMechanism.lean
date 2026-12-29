import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# On-shell Higgs mechanism and Higgs-coupling unitarity relations (`T2OnShellHiggsMechanism`)

Ring-first formalisation of the algebraic assertions of

* B. Bachu, *Spontaneous Symmetry Breaking from an On-Shell Perspective*,
  arXiv:2305.02502 (§§3–5, App. B), and
* F. Abu-Ajamieh, S. Chang, M. Chen, M. A. Luty, *Higgs coupling measurements and the
  scale of new physics*, JHEP 07 (2021) 056 (the polynomial part: field expansions,
  SMEFT coefficient predictions, energy-growth cancellation conditions).

Numerical unitarity bounds and measured values are physics/empirical and are not
formalised. One printed identity is false as stated: Bachu eq. (3.13) (Jacobi with a
sign typo), see `bachu_3_13_as_printed_false`; the corrected form is
`adjoint_closure_iff_jacobi`.
-/

namespace QOU.StandardModel.OnShellHiggsMechanism

open Finset BigOperators

/-! ## §1 Three-particle little-group exponents (Bachu (3.3)–(3.6)) -/

/-- With `nᵢ = 2hᵢ`, the little-group weights of `⟨12⟩ᵃ⟨23⟩ᵇ⟨31⟩ᶜ` are
`(a+c, a+b, b+c)`; matching `(n₁,n₂,n₃)` has the unique solution
`a = h₁+h₂-h₃, b = h₂+h₃-h₁, c = h₃+h₁-h₂` (eq. (3.4)), and the total degree
(mass dimension) is `a+b+c = h₁+h₂+h₃`. -/
theorem three_point_exponents (n1 n2 n3 a b c : ℤ) :
    (a + c = n1 ∧ a + b = n2 ∧ b + c = n3) ↔
      (2 * a = n1 + n2 - n3 ∧ 2 * b = n2 + n3 - n1 ∧ 2 * c = n3 + n1 - n2) := by
  omega

theorem three_point_degree (n1 n2 n3 a b c : ℤ) (h : a + c = n1 ∧ a + b = n2 ∧ b + c = n3) :
    2 * (a + b + c) = n1 + n2 + n3 := by omega

/-! ## §2 Consistent factorisation: residue matching (Bachu (3.8)–(3.12), (3.14)–(3.18)) -/

/-- Gauge channel (3.11): the ansatz `A/su + B/ut + C/ts` reproduces residues
`X, Y, Z` iff `X - Y + Z = 0`. -/
theorem residue_matching_gauge {M : Type*} [AddCommGroup M] (X Y Z : M) :
    (∃ A B C : M, A - C = X ∧ A - B = Y ∧ C - B = Z) ↔ X - Y + Z = 0 := by
  constructor
  · rintro ⟨A, B, C, h1, h2, h3⟩; rw [← h1, ← h2, ← h3]; abel
  · intro h; refine ⟨X, X - Y, 0, by abel, by abel, ?_⟩
    have : Z = Y - X := by rw [← sub_eq_zero]; rw [← h]; abel
    rw [this]; abel

/-- Yukawa channel (3.17): same consistency condition. -/
theorem residue_matching_yukawa {M : Type*} [AddCommGroup M] (X Y Z : M) :
    (∃ A B C : M, -A + C = X ∧ -A + B = Y ∧ B - C = Z) ↔ X - Y + Z = 0 := by
  constructor
  · rintro ⟨A, B, C, h1, h2, h3⟩; rw [← h1, ← h2, ← h3]; abel
  · intro h; refine ⟨0, Y, X, by abel, by abel, ?_⟩
    have : Z = Y - X := by rw [← sub_eq_zero]; rw [← h]; abel
    rw [this]

/-- (3.12): with `(T^{ad}_c)_{ab} = -f_{abc}`, the gauge consistency condition
`TₐT_b - T_bTₐ + ∑_c (T^{ad}_c)_{ab} T_c = 0` is the Lie algebra relation. -/
theorem gauge_condition_is_lie_bracket {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A]
    [Fintype ι] (T : ι → A) (f : ι → ι → ι → R) (a b : ι) :
    T a * T b - T b * T a + ∑ c, (-f a b c) • T c = 0 ↔
      T a * T b - T b * T a = ∑ c, f a b c • T c := by
  simp only [neg_smul, Finset.sum_neg_distrib]
  constructor <;> intro h
  · rw [← sub_eq_zero, sub_eq_add_neg]; exact h
  · rw [h, ← sub_eq_add_neg, sub_self]

/-! ### Jacobi from adjoint closure (Bachu (3.13)) -/

/-- Adjoint generators `(T^{ad}_c)_{ab} = -f_{cab}`. -/
def Tad {R ι : Type*} [CommRing R] (f : ι → ι → ι → R) (c a b : ι) : R := - f c a b

/-- Closure of the adjoint generators under the bracket is equivalent (for totally
antisymmetric `f`) to the Jacobi identity in the form
`f_{ade} f_{ebc} - f_{bde} f_{eac} + f_{abe} f_{ecd} = 0`. -/
theorem adjoint_closure_iff_jacobi {R ι : Type*} [CommRing R] [Fintype ι]
    (f : ι → ι → ι → R) (hf1 : ∀ a b c, f b a c = - f a b c)
    (hf2 : ∀ a b c, f a c b = - f a b c) :
    (∀ a b d c, ∑ e, (Tad f a d e * Tad f b e c - Tad f b d e * Tad f a e c)
        = ∑ e, f a b e * Tad f e d c) ↔
      ∀ a b c d, ∑ e, (f a d e * f e b c - f b d e * f e a c + f a b e * f e c d) = 0 := by
  have key : ∀ a b c d, (∑ e, (Tad f a d e * Tad f b e c - Tad f b d e * Tad f a e c))
      - ∑ e, f a b e * Tad f e d c
      = - ∑ e, (f a d e * f e b c - f b d e * f e a c + f a b e * f e c d) := by
    intro a b c d
    rw [← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl (fun e _ => ?_)
    simp only [Tad]
    rw [hf1 e b c, hf1 e a c, hf2 e c d]
    ring
  constructor
  · intro h a b c d
    have := key a b c d
    rw [h a b d c, sub_self] at this
    exact neg_eq_zero.mp this.symm
  · intro h a b d c
    have := key a b c d
    rw [h a b c d, neg_zero] at this
    exact sub_eq_zero.mp this

/-- Levi-Civita symbol on `Fin 3` (structure constants of `su(2)` up to scale). -/
def eps (a b c : Fin 3) : ℤ :=
  if (a, b, c) = (0, 1, 2) ∨ (a, b, c) = (1, 2, 0) ∨ (a, b, c) = (2, 0, 1) then 1
  else if (a, b, c) = (0, 2, 1) ∨ (a, b, c) = (2, 1, 0) ∨ (a, b, c) = (1, 0, 2) then -1 else 0

/-- **Bachu (3.13) as printed is false**: for `su(2)` (`f = ε`) the printed sum
`f_{ade} f_{ebc} + f_{bde} f_{eac} + f_{abe} f_{ecd}` equals `2` at `(a,b,c,d) = (0,0,1,1)`. -/
theorem bachu_3_13_as_printed_false :
    ∑ e : Fin 3, (eps 0 1 e * eps e 0 1 + eps 0 1 e * eps e 0 1 + eps 0 0 e * eps e 1 1) = 2 := by
  decide

/-- …whereas the corrected form holds for `su(2)` at every index. -/
theorem su2_jacobi_corrected (a b c d : Fin 3) :
    ∑ e, (eps a d e * eps e b c - eps b d e * eps e a c + eps a b e * eps e c d) = 0 := by
  revert a b c d; decide

/-! ## §3 Bose/Fermi symmetry of three-point couplings (Bachu (4.6)–(4.9)) -/

/-- Angle bracket `⟨λ μ⟩ = λ₀μ₁ - λ₁μ₀`. -/
def ang {R : Type*} [CommRing R] (l m : Fin 2 → R) : R := l 0 * m 1 - l 1 * m 0

theorem ang_antisymm {R : Type*} [CommRing R] (l m : Fin 2 → R) : ang m l = - ang l m := by
  simp only [ang]; ring

/-- Schouten identity (used in App. C). -/
theorem schouten {R : Type*} [CommRing R] (i j k l : Fin 2 → R) :
    ang i j * ang k l + ang i k * ang l j + ang i l * ang j k = 0 := by
  simp only [ang]; ring

/-- (4.9): Fermi antisymmetry of `A(1_i^{+1/2}, 2_j^{+1/2}, 3^0) = Y_{ij}⟨12⟩` forces
`Y_{ij} = Y_{ji}` when `⟨12⟩` is a non-zero-divisor. -/
theorem yukawa_symmetric {R : Type*} [CommRing R] (Yij Yji : R) (l1 l2 : Fin 2 → R)
    (hreg : ∀ x : R, x * ang l1 l2 = 0 → x = 0)
    (hFermi : Yji * ang l2 l1 = - (Yij * ang l1 l2)) : Yij = Yji := by
  rw [ang_antisymm] at hFermi
  exact (sub_eq_zero.mp (hreg _ (by linear_combination hFermi)))

/-- (4.6): the all-plus/minus gluon kinematic factor `⟨12⟩³` is odd and `⟨23⟩⟨31⟩`
even under `1 ↔ 2`, so Bose symmetry forces `f_{bac} = -f_{abc}`. -/
theorem three_vector_kinematics_odd {R : Type*} [CommRing R] (l1 l2 l3 : Fin 2 → R) :
    ang l2 l1 ^ 3 = - ang l1 l2 ^ 3 ∧ ang l1 l3 * ang l3 l2 = ang l2 l3 * ang l3 l1 := by
  simp only [ang]; constructor <;> ring

/-! ## §4 Spinor kinematics (Bachu App. B) -/

/-- (B.3): `det p_{αα̇} = p²` with `p_{αα̇} = [[p₀+p₃, p₁-ip₂],[p₁+ip₂, p₀-p₃]]`. -/
theorem det_bispinor {R : Type*} [CommRing R] (I p0 p1 p2 p3 : R) (hI : I * I = -1) :
    (p0 + p3) * (p0 - p3) - (p1 - I * p2) * (p1 + I * p2) = p0^2 - p1^2 - p2^2 - p3^2 := by
  linear_combination p2 ^ 2 * hI

/-- (B.4): a massless (rank-one) bispinor `λλ̃` has zero determinant. -/
theorem det_rank_one {R : Type*} [CommRing R] (l lt : Fin 2 → R) :
    (l 0 * lt 0) * (l 1 * lt 1) - (l 0 * lt 1) * (l 1 * lt 0) = 0 := by ring

/-- (B.21)–(B.23): `det(λλ̃ + ηη̃) = ⟨λη⟩[λ̃η̃]` (sign of the second term is a bracket
convention). -/
theorem det_rank_two {R : Type*} [CommRing R] (l lt e et : Fin 2 → R) :
    (l 0 * lt 0 + e 0 * et 0) * (l 1 * lt 1 + e 1 * et 1)
      - (l 0 * lt 1 + e 0 * et 1) * (l 1 * lt 0 + e 1 * et 0) = ang l e * ang lt et := by
  simp only [ang]; ring

/-- Minkowski form. -/
def mink {R : Type*} [CommRing R] (p q : Fin 4 → R) : R :=
  p 0 * q 0 - p 1 * q 1 - p 2 * q 2 - p 3 * q 3

/-- `s + t + u = ∑ mᵢ²` for four-particle kinematics (all outgoing). Used by
Abu-Ajamieh et al. (§3.1): `ZZ → ZZ` does not grow since `s+t+u = 4m_Z²`. -/
theorem mandelstam_sum {R : Type*} [CommRing R] (p1 p2 p3 p4 : Fin 4 → R)
    (h : ∀ μ, p1 μ + p2 μ + p3 μ + p4 μ = 0) :
    mink (p1 + p2) (p1 + p2) + mink (p1 + p3) (p1 + p3) + mink (p1 + p4) (p1 + p4)
      = mink p1 p1 + mink p2 p2 + mink p3 p3 + mink p4 p4 := by
  have h4 : p4 = fun μ => -(p1 μ + p2 μ + p3 μ) := by
    funext μ; linear_combination h μ
  subst h4
  simp only [mink, Pi.add_apply]; ring

/-! ## §5 UV–IR matching: masses and couplings (Bachu (4.27)–(4.56)) -/

section Matching

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- **(4.37)–(4.44), ring-first.** `A` is the (noncommutative) algebra of operators on
the scalar space, `φ(x) = vᵀ x v` the vacuum expectation (additive and `R`-homogeneous), `σ` the transpose
(an anti-automorphism with `φ ∘ σ = φ`), `Xₐ` antisymmetric (`σ Xₐ = -Xₐ`)
IR generators closing with totally antisymmetric `h`, and the IR masses defined by
`φ(Xₐ X_b) = -mₐ² δₐ_b` (i.e. `(Xₐv)·(X_bv) = mₐ² δₐ_b`, eq. (4.35)). Then
`(Xₐv)ᵀ X_c (X_b v) = ½ h_{abc}(m_c² - mₐ² - m_b²)`, stated without the `½`. -/
theorem mass_coupling_relation (X : ι → A) (h : ι → ι → ι → R) (φ : A →+ R) (σ : A → A)
    (m2 : ι → R) (hφsmul : ∀ (r : R) (x : A), φ (r • x) = r * φ x)
    (hσmul : ∀ x y, σ (x * y) = σ y * σ x) (hσX : ∀ a, σ (X a) = - X a)
    (hφσ : ∀ x, φ (σ x) = φ x)
    (hcomm : ∀ a b, X a * X b - X b * X a = ∑ d, h a b d • X d)
    (hh1 : ∀ a b c, h b a c = - h a b c) (hh2 : ∀ a b c, h a c b = - h a b c)
    (hgram : ∀ a b, φ (X a * X b) = - (if a = b then m2 a else 0)) (a b c : ι) :
    2 * (- φ (X a * X c * X b)) = h a b c * (m2 c - m2 a - m2 b) := by
  -- transpose symmetry: φ(XₐX_cX_b) = -φ(X_bX_cXₐ)
  have htr : φ (X a * X c * X b) = - φ (X b * X c * X a) := by
    have := hφσ (X a * X c * X b)
    rw [hσmul, hσmul, hσX, hσX, hσX] at this
    rw [← this]; simp [mul_assoc]
  have hid : X b * X c * X a - X a * X c * X b
      = (X b * X c - X c * X b) * X a + X c * (X b * X a - X a * X b)
        + (X c * X a - X a * X c) * X b := by noncomm_ring
  have hsplit : φ (X b * X c * X a) - φ (X a * X c * X b)
      = - h b c a * m2 a - h b a c * m2 c - h c a b * m2 b := by
    rw [← map_sub, hid, hcomm, hcomm, hcomm, map_add, map_add,
      Finset.sum_mul, Finset.mul_sum, Finset.sum_mul, map_sum, map_sum, map_sum]
    simp only [smul_mul_assoc, mul_smul_comm, hφsmul, hgram]
    simp [mul_ite, Finset.sum_ite_eq', Finset.sum_ite_eq]
    ring
  have e1 : h b c a = h a b c := by rw [hh2 b a c, hh1 a b c, neg_neg]
  have e2 : h b a c = - h a b c := hh1 a b c
  have e3 : h c a b = h a b c := by rw [hh1 a c b, hh2 a b c, neg_neg]
  rw [e1, e2, e3] at hsplit
  linear_combination (-1 : R) * htr + hsplit

/-- **(4.53)–(4.54).** If `a, b` are unbroken (`Xₐv = X_bv = 0`, encoded as
`φ(Xₐ y) = φ(X_b y) = 0` for all `y`) then `h_{abc} m_c² = 0` for every `c`:
massless generators close on a subalgebra, and a massive vector does not couple to
two massless ones. -/
theorem unbroken_subalgebra (X : ι → A) (h : ι → ι → ι → R) (φ : A →+ R) (m2 : ι → R)
    (hφsmul : ∀ (r : R) (x : A), φ (r • x) = r * φ x)
    (hcomm : ∀ a b, X a * X b - X b * X a = ∑ d, h a b d • X d)
    (hgram : ∀ a b, φ (X a * X b) = - (if a = b then m2 a else 0))
    (a b : ι) (ha : ∀ y, φ (X a * y) = 0) (hb : ∀ y, φ (X b * y) = 0) (c : ι) :
    h a b c * m2 c = 0 := by
  have := congrArg (fun x => φ (x * X c)) (hcomm a b)
  simp only [sub_mul, map_sub, mul_assoc, ha, hb, sub_zero, Finset.sum_mul, map_sum,
    smul_mul_assoc, hφsmul, hgram] at this
  simp [mul_ite, Finset.sum_ite_eq'] at this
  exact this

/-- **(4.55)–(4.56).** For an unbroken `a`, `h_{abc}(m_c² - m_b²) = 0`: states connected
by an unbroken generator are degenerate (`m_{W⁺} = m_{W⁻}`). -/
theorem unbroken_degenerate (X : ι → A) (h : ι → ι → ι → R) (φ : A →+ R) (σ : A → A)
    (m2 : ι → R) (hφsmul : ∀ (r : R) (x : A), φ (r • x) = r * φ x)
    (hσmul : ∀ x y, σ (x * y) = σ y * σ x) (hσX : ∀ a, σ (X a) = - X a)
    (hφσ : ∀ x, φ (σ x) = φ x)
    (hcomm : ∀ a b, X a * X b - X b * X a = ∑ d, h a b d • X d)
    (hh1 : ∀ a b c, h b a c = - h a b c) (hh2 : ∀ a b c, h a c b = - h a b c)
    (hgram : ∀ a b, φ (X a * X b) = - (if a = b then m2 a else 0))
    (a b c : ι) (ha : ∀ y, φ (X a * y) = 0) :
    h a b c * (m2 c - m2 b) = 0 := by
  have hrel := mass_coupling_relation X h φ σ m2 hφsmul hσmul hσX hφσ hcomm hh1 hh2 hgram a b c
  have hm : m2 a = 0 := by
    have := hgram a a; rw [ha, if_pos rfl] at this; linear_combination this
  have h0 : φ (X a * X c * X b) = 0 := by rw [mul_assoc]; exact ha _
  rw [h0, hm] at hrel
  linear_combination -hrel

end Matching

/-- (4.34)–(4.35): if `mₐ U_{Ia} = (Xₐ v)_I` with `U` orthogonal then
`(Xₐv)·(X_bv) = mₐ m_b δₐ_b`. -/
theorem gram_from_orthogonal {R ι : Type*} [CommRing R] [DecidableEq ι] {κ : Type*} [Fintype κ] (U : κ → ι → R) (m : ι → R)
    (w : ι → κ → R) (hU : ∀ a b, ∑ I, U I a * U I b = if a = b then 1 else 0)
    (hw : ∀ I a, w a I = m a * U I a) (a b : ι) :
    ∑ I, w a I * w b I = m a * m b * (if a = b then 1 else 0) := by
  simp_rw [hw]
  rw [← hU a b, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun I _ => by ring)

/-- (4.47)–(4.51): contracting the Yukawa consistency condition (3.18) with `v^I` and
adding the background-mass condition (3.20) gives the fermion-mass condition for
`M = v·Y + m̃` (eq. (4.36), (4.49)). -/
theorem fermion_mass_condition {R : Type*} [CommRing R] {κ ι' : Type*} [Fintype κ] [Fintype ι']
    (Y : κ → ι' → ι' → R) (T : ι' → ι' → R) (S : κ → κ → R) (mt : ι' → ι' → R) (v : κ → R)
    (hY : ∀ I j k, ∑ l, Y I j l * T l k + ∑ l, Y I l k * T l j + ∑ L, Y L j k * S L I = 0)
    (hm : ∀ j k, ∑ l, mt j l * T l k + ∑ l, mt l k * T l j = 0) (j k : ι') :
    ∑ l, (∑ I, v I * Y I j l + mt j l) * T l k + ∑ l, (∑ I, v I * Y I l k + mt l k) * T l j
      + ∑ I, v I * ∑ L, Y L j k * S L I = 0 := by
  have hsum : ∑ I, v I * (∑ l, Y I j l * T l k + ∑ l, Y I l k * T l j
      + ∑ L, Y L j k * S L I) = 0 := by simp [hY]
  have e1 : ∑ l, (∑ I, v I * Y I j l + mt j l) * T l k
      = ∑ I, v I * ∑ l, Y I j l * T l k + ∑ l, mt j l * T l k := by
    simp only [add_mul, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]; simp only [mul_assoc]
  have e2 : ∑ l, (∑ I, v I * Y I l k + mt l k) * T l j
      = ∑ I, v I * ∑ l, Y I l k * T l j + ∑ l, mt l k * T l j := by
    simp only [add_mul, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]; simp only [mul_assoc]
  rw [e1, e2]
  simp only [mul_add, Finset.sum_add_distrib] at hsum
  linear_combination hsum + hm j k



/-! ## §6 Standard Model breaking pattern (Bachu §5, App. D), real basis -/

section StandardModel

variable {R : Type*} [CommRing R]

/-- Real form of `i g₁ τ₁/2` on `(Re φ⁺, Im φ⁺, Re φ⁰, Im φ⁰)`, with `a = g₁/2`. -/
def K1 (a : R) (x : Fin 4 → R) : Fin 4 → R := ![-(a * x 3), a * x 2, -(a * x 1), a * x 0]
/-- Real form of `i g₁ τ₂/2`. -/
def K2 (a : R) (x : Fin 4 → R) : Fin 4 → R := ![a * x 2, a * x 3, -(a * x 0), -(a * x 1)]
/-- Real form of `i g₁ τ₃/2`. -/
def K3 (a : R) (x : Fin 4 → R) : Fin 4 → R := ![-(a * x 1), a * x 0, a * x 3, -(a * x 2)]
/-- Real form of `i g₂ y_φ/2` (hypercharge), with `b = g₂ y_φ/2`. -/
def K4 (b : R) (x : Fin 4 → R) : Fin 4 → R := ![-(b * x 1), b * x 0, -(b * x 3), b * x 2]

/-- Euclidean dot product on `R⁴`. -/
def dot4 (x y : Fin 4 → R) : R := x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3

/-- (5.6): `su(2) ⊕ u(1)` relations `[K₁,K₂] = -2a K₃` (cyclic) and `K₄` central;
all four are antisymmetric for `dot4`. -/
theorem sm_generators_algebra (a b : R) (x y : Fin 4 → R) :
    (K1 a (K2 a x) - K2 a (K1 a x) = -(2 * a) • K3 a x) ∧
    (K2 a (K3 a x) - K3 a (K2 a x) = -(2 * a) • K1 a x) ∧
    (K3 a (K1 a x) - K1 a (K3 a x) = -(2 * a) • K2 a x) ∧
    (K4 b (K1 a x) = K1 a (K4 b x)) ∧ (K4 b (K2 a x) = K2 a (K4 b x)) ∧
    (K4 b (K3 a x) = K3 a (K4 b x)) ∧
    dot4 (K1 a x) y = - dot4 x (K1 a y) ∧ dot4 (K2 a x) y = - dot4 x (K2 a y) ∧
    dot4 (K3 a x) y = - dot4 x (K3 a y) ∧ dot4 (K4 b x) y = - dot4 x (K4 b y) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    first
    | (funext i; fin_cases i <;> simp [K1, K2, K3, K4] <;> ring)
    | (simp [dot4, K1, K2, K3, K4]; ring)

/-- The vacuum `v = ν e_{Re φ⁰}` (eq. (5.16), real basis). -/
def vac (ν : R) : Fin 4 → R := ![0, 0, ν, 0]

/-- (5.9)–(5.13): the rotated generator `X_A = s K₃ + c K₄` annihilates the vacuum
iff `s a = c b`, i.e. `tan θ_W = g₂y_φ/g₁` (for `ν` a non-zero-divisor). -/
theorem photon_condition (a b c s ν : R) (hν : ∀ x : R, x * ν = 0 → x = 0) :
    (s • K3 a (vac ν) + c • K4 b (vac ν) = 0) ↔ s * a = c * b := by
  constructor
  · intro h
    have h3 := congrFun h 3
    simp [K3, K4, vac] at h3
    exact (sub_eq_zero.mp (hν _ (by linear_combination -h3)))
  · intro h; funext i; fin_cases i <;> simp [K3, K4, vac]; linear_combination (-ν) * h

/-- (5.17): vector-boson Gram matrix at the vacuum. `W₁, W₂, W₃` are degenerate
(custodial), `W₃–B` mixing is `-abν²`. -/
theorem sm_gram (a b ν : R) :
    dot4 (K1 a (vac ν)) (K1 a (vac ν)) = a^2 * ν^2 ∧
    dot4 (K2 a (vac ν)) (K2 a (vac ν)) = a^2 * ν^2 ∧
    dot4 (K3 a (vac ν)) (K3 a (vac ν)) = a^2 * ν^2 ∧
    dot4 (K4 b (vac ν)) (K4 b (vac ν)) = b^2 * ν^2 ∧
    dot4 (K3 a (vac ν)) (K4 b (vac ν)) = - (a * b * ν^2) ∧
    dot4 (K1 a (vac ν)) (K2 a (vac ν)) = 0 ∧ dot4 (K1 a (vac ν)) (K3 a (vac ν)) = 0 ∧
    dot4 (K2 a (vac ν)) (K3 a (vac ν)) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [dot4, K1, K2, K3, K4, vac] <;> ring

/-- (5.10), (5.17): with `c² + s² = 1`, `cN = a`, `sN = b` (`N² = a² + b²`), the `Z`
direction `c K₃ - s K₄` has `m_Z² = N² ν²`, so `m_W² = c² m_Z²` (`ρ = 1`), and the
`Z–A` entry vanishes. -/
theorem sm_z_mass (a b c s N ν : R) (hcs : c^2 + s^2 = 1) (hc : c * N = a) (hs : s * N = b) :
    let Z := c • K3 a (vac ν) - s • K4 b (vac ν)
    let A := s • K3 a (vac ν) + c • K4 b (vac ν)
    dot4 Z Z = N^2 * ν^2 ∧ dot4 Z A = 0 ∧ dot4 A A = 0 ∧
    a^2 * ν^2 = c^2 * (N^2 * ν^2) := by
  intro Z A
  have hz : dot4 Z Z = (c * a + s * b)^2 * ν^2 := by
    simp [Z, dot4, K3, K4, vac]; ring
  have hN : c * a + s * b = N := by
    rw [← hc, ← hs]; linear_combination N * hcs
  have hA : s * a = c * b := by rw [← hc, ← hs]; ring
  have hA0 : A = 0 := by
    funext i; fin_cases i <;> simp [A, K3, K4, vac]; linear_combination (-ν) * hA
  refine ⟨by rw [hz, hN], ?_, ?_, ?_⟩
  · rw [hA0]; simp [dot4]
  · rw [hA0]; simp [dot4]
  · rw [← hc]; ring

/-- (5.12), (5.15): `e = g₁ s_W` with `s_W N = g₂ y_φ`, `c_W N = g₁` gives
`e N = g₁ g₂ y_φ`; the rotated structure constants are `h_{12Z} = g₁c_W`,
`h_{12A} = g₁s_W = e` (here without the common factor `i`). -/
theorem sm_charge (g1 g2y c s N : R) (hc : c * N = g1) (hs : s * N = g2y) :
    (g1 * s) * N = g1 * g2y ∧ g1 * c * N = g1 * g1 := by
  constructor
  · rw [mul_assoc, hs]
  · rw [mul_assoc, hc]

/-- (5.16): the unbroken charge `Q = diag(e, 0, -e, 0)` on `(φ⁺, φ⁰, φ⁻, φ⁰*)`
annihilates `v` iff `v` has no charged components (for `e` a non-zero-divisor). -/
theorem vacuum_neutral (e v1 v2 v3 v4 : R) (he : ∀ x : R, e * x = 0 → x = 0) :
    (e * v1 = 0 ∧ 0 * v2 = 0 ∧ -e * v3 = 0 ∧ 0 * v4 = 0) ↔ (v1 = 0 ∧ v3 = 0) := by
  constructor
  · rintro ⟨h1, -, h3, -⟩
    exact ⟨he _ h1, he _ (by linear_combination -h3)⟩
  · rintro ⟨rfl, rfl⟩; simp

end StandardModel

/-! ## §7 Hints (not claims of either paper): couplings ∝ mass from homogeneity -/

/-- If masses come from a quadratic form in the vacuum (eq. (4.35)) and the boson is
the radial fluctuation `v ↦ (1 + h/v) v`, the `h V V` vertex is the linear term:
`(1+t)² m² = m² + t (2m²) + t² m²`, so `g_{hVV} = 2 m_V²/v` and `g_{hhVV} = m_V²/v²`. -/
theorem radial_quadratic {R : Type*} [CommRing R] (m2 t : R) :
    (1 + t)^2 * m2 = m2 + t * (2 * m2) + t^2 * m2 := by ring

/-- With `m_W = g v/2`: `2 m_W² = (g m_W) v`, i.e. `g_{hWW} = 2m_W²/v = g m_W`. -/
theorem hWW_eq_g_mW {R : Type*} [CommRing R] (g v mW : R) (h : 2 * mW = g * v) :
    2 * mW^2 = (g * mW) * v := by linear_combination mW * h

/-- Fermions: `M(v) = v Y + m̃` (eq. (4.36)); the radial coupling is `v·∂_v M = M - m̃`,
so `g_{hff} = m_f/v` iff the background/gauge-invariant mass `m̃` vanishes. -/
theorem radial_yukawa {R : Type*} [CommRing R] (v Y mt : R) : v * Y = (v * Y + mt) - mt := by ring

/-! ## §8 Abu-Ajamieh–Chang–Chen–Luty: polynomial content -/

/-- (2.3): `X = √(2H†H) - v = h + G²/(2u) - G⁴/(8u³) + O(G⁶)` with `u = v + h`.
Cleared form: `Y = 8u⁴ + 4u²G² - G⁴ = 8u³(u + X)` satisfies
`Y² = 64u⁶(u² + G²) - 8u² G⁶ + G⁸`. -/
theorem goldstone_radial_expansion {R : Type*} [CommRing R] (u G2 : R) :
    (8 * u^4 + 4 * u^2 * G2 - G2^2)^2 = 64 * u^6 * (u^2 + G2) - 8 * u^2 * G2^3 + G2^4 := by ring

/-- (2.14)–(2.15): `δL = κ (vh + h²/2)³` (unitary gauge, `H†H - v²/2 = vh + h²/2`) has no
`h`, `h²` terms (mass and vev unchanged) and reproduces
`δ₃ = -2κv⁴/m_h², δ₄ = 6δ₃, c₅ = c₆ = 45δ₃` in the normalisation of (1.1). The printed
`δ₃ = 2v⁴/(M²m_h²)` corresponds to `κ = -1/M²`.

Ring-first: `δ₃` is given by `δ₃ m_h² = -2κv⁴`, and the coefficients
`c₃ = -δ₃m_h²/(2v)`, `c₄ = -6δ₃m_h²/(8v²)`, `c₅ = -45δ₃m_h²/(120v³)`, `c₆ = -45δ₃m_h²/(720v⁴)`
of `h³,…,h⁶` by their cleared defining equations; with `v` and `720` units,
`8κ(vh + h²/2)³ = κ(2vh + h²)³ = 8(c₃h³ + c₄h⁴ + c₅h⁵ + c₆h⁶)`. -/
theorem smeft_dim6_potential {K : Type*} [CommRing K] (κ v mh h d3 c3 c4 c5 c6 : K)
    (hv : IsUnit v) (h720 : IsUnit (720 : K)) (hd3 : d3 * mh^2 = -2 * κ * v^4)
    (h3 : 2 * v * c3 = -(d3 * mh^2)) (h4 : 8 * v^2 * c4 = -((6 * d3) * mh^2))
    (h5 : 120 * v^3 * c5 = -((45 * d3) * mh^2)) (h6 : 720 * v^4 * c6 = -((45 * d3) * mh^2)) :
    κ * (2 * v * h + h^2)^3 = 8 * (c3 * h^3 + c4 * h^4 + c5 * h^5 + c6 * h^6) := by
  refine (h720.mul (hv.pow 4)).mul_left_cancel ?_
  linear_combination (-2880 * v^3 * h^3) * h3 + (-720 * v^2 * h^4) * h4 + (-48 * v * h^5) * h5
    + (-8 * h^6) * h6
    + (8 * (360 * v^3 * h^3 + 540 * v^2 * h^4 + 270 * v * h^5 + 45 * h^6)) * hd3

/-- (2.17): series of `X` at `h = 0` in `y = G²`: `X = a₁y + a₂y² + a₃y³ + …` with
`a₁ = 1/(2v), a₂ = -1/(8v³), a₃ = 1/(16v⁵)` (`(v + X)² = v² + y + O(y⁴)`); the `G⁸`
coefficient of `-κ₃X³ - κ₄X⁴` (`κ₃ = δ₃m_h²/(2v)`, `κ₄ = δ₄m_h²/(8v²)`) is
`c₈ = m_h²(6δ₃ - δ₄)/(128v⁶)`: it vanishes iff `δ₄ = 6δ₃`. The `G⁶` coefficient of `X³` is
`a₁³ = 1/(8v³) ≠ 0`, so `δ₃ ≠ 0` alone already gives a six-Goldstone contact term (2.5).

Ring-first: every quotient is given by its cleared defining equation (`2va₁ = 1` already
makes `v` and `2` units). -/
theorem goldstone_octic_coefficient {K : Type*} [CommRing K] (v mh d3 d4 y a1 a2 a3 k3 k4 c8 : K)
    (h1 : 2 * v * a1 = 1) (h2 : 8 * v^3 * a2 = -1) (h3 : 16 * v^5 * a3 = 1)
    (hk3 : 2 * v * k3 = d3 * mh^2) (hk4 : 8 * v^2 * k4 = d4 * mh^2)
    (hc8 : 128 * v^6 * c8 = mh^2 * (6 * d3 - d4)) :
    (∃ r : K, (v + a1 * y + a2 * y^2 + a3 * y^3)^2 = v^2 + y + y^4 * r) ∧
    -k3 * (3 * a1^2 * a2) - k4 * a1^4 = c8 ∧ 8 * v^3 * a1^3 = 1 := by
  have f2 : a1^2 + 2 * v * a2 = 0 := by
    linear_combination (-a1^2 - 2 * v * a2 * (4 * v^2 * a1^2 + 2 * v * a1 + 1)) * h1
      + (2 * v * a1^3) * h2
  have f3 : 2 * v * a3 + 2 * a1 * a2 = 0 := by
    linear_combination (2 * v * (-a3 * (1 + 2 * v * a1 + (2 * v * a1)^2 + (2 * v * a1)^3
        + (2 * v * a1)^4)) + 2 * a1 * (-a2 * (4 * v^2 * a1^2 + 2 * v * a1 + 1)) + 2 * a1^4) * h1
      + (2 * a1^4) * h2 + (4 * v * a1^5) * h3
  have h7 : 128 * v^6 * (v * a1^7) = 1 := by
    linear_combination (1 + 2 * v * a1 + (2 * v * a1)^2 + (2 * v * a1)^3 + (2 * v * a1)^4
      + (2 * v * a1)^5 + (2 * v * a1)^6) * h1
  have hu : IsUnit (128 * v^6) := IsUnit.of_mul_eq_one (a := _) _ h7
  refine ⟨⟨(2 * a1 * a3 + a2^2) + (2 * a2 * a3) * y + a3^2 * y^2, ?_⟩, ?_, ?_⟩
  · linear_combination y * h1 + y^2 * f2 + y^3 * f3
  · refine hu.mul_left_cancel ?_
    have e1 : 128 * v^6 * (k3 * (3 * a1^2 * a2))
        = 6 * (2 * v * k3) * (2 * v * a1)^2 * (8 * v^3 * a2) := by ring
    have e2 : 128 * v^6 * (k4 * a1^4) = (8 * v^2 * k4) * (2 * v * a1)^4 := by ring
    rw [hk3, h1, h2] at e1
    rw [hk4, h1] at e2
    linear_combination -e1 - e2 - hc8
  · linear_combination (4 * v^2 * a1^2 + 2 * v * a1 + 1) * h1

/-- (3.10)–(3.11), first order in `ε = v²/M²`, jet form. Unitary gauge:
`(1/2)(∂h)²(1 + ε k(u))` and `m_V² V² ((1+u)² + ε F₁(u))` with `u = h/v`,
`k(u) = u + u²/2`, `F₁ = (1+u)²k`. The redefinition `u = w + ε f(w)`,
`f = -(w²/4 + w³/12)`, `f' = g = -(w/2 + w²/4)`, makes the kinetic term canonical
(`2g + k = 0`) and turns the `V²` coefficient into `(1+w)² + ε(w + 2w² + 4w³/3 + w⁴/3)`:
`δ_{V1} = ε/2, δ_{V2} = 4δ_{V1}, c_{V3} = c_{V4} = 8δ_{V1}, c_{Vn≥5} = 0`.

Ring-first, denominators cleared: `F = 12f`, `G = 4g`, `Kk = 2k`, `2δ_{V1} = ε`, and the
`V²` identity `ε((1+w)²k + 2(1+w)f) = 2δ_{V1}w + 4δ_{V1}w² + 2(8δ_{V1})w³/6 + 2(8δ_{V1})w⁴/24`
multiplied by `12`. -/
theorem smeft_dim6_hVV {K : Type*} [CommRing K] (w d ε d1 : K) (hd1 : 2 * d1 = ε) :
    let F := fun x : K => -(3 * x^2 + x^3)
    let G := fun x : K => -(2 * x + x^2)
    let Kk := fun x : K => 2 * x + x^2
    (F (w + d) = F w + 3 * d * G w + d^2 * (-3 - 3 * w - d)) ∧
    G w + Kk w = 0 ∧
    ε * (6 * (1 + w)^2 * Kk w + 2 * (1 + w) * F w)
      = 24 * d1 * w + 12 * (4 * d1) * w^2 + 4 * (8 * d1) * w^3 + (8 * d1) * w^4 := by
  intro F G Kk
  refine ⟨by simp only [F, G]; ring, by simp only [G, Kk]; ring, ?_⟩
  simp only [F, Kk]
  linear_combination (-(12 * w + 24 * w^2 + 16 * w^3 + 4 * w^4)) * hd1

/-- (3.14)–(3.15), dimension 8, `η = v⁴/M⁴`, jet form. `|H†DH|²` in unitary gauge is
`(1+u)²(∂h)²v²/4 + m_Z²(1+u)⁴Z²v²/4`, so the operator adds `ε k(u)` to the kinetic factor with
`k = (u + u²/2)(1+u)²/2` and `(η/2)(u + u²/2)(1+u)⁴` to the `Z²` factor only. The
canonical redefinition `f' = g = -k/2` gives the `Z` and `W` first-order polynomials;
in the normalisation of (1.1): `δ_{Z1} = η/4, δ_{W1} = 0, δ_{Z2} = 8δ_{Z1}, δ_{W2} = -δ_{Z1},
c_{Z3,4,5,6} = (40,136,288,288)δ_{Z1}, c_{W3,4,5,6} = (-8,-32,-72,-72)δ_{Z1}`.

Ring-first, denominators cleared: `Kk = 4k`, `G = 8g`, `F = 120f`
(`f = -(x⁵/40 + x⁴/8 + 5x³/24 + x²/8)`), `4δ_{Z1} = η`; the `Z` and `W` identities are
multiplied by `360` (the `wⁿ` coefficient `2c_n/n!` becomes `720c_n/n!`). -/
theorem smeft_dim8_hZZ {K : Type*} [CommRing K] (w d η dZ : K) (hdZ : 4 * dZ = η) :
    let Kk := fun x : K => (2 * x + x^2) * (1 + x)^2
    let G := fun x : K => -(x^4 + 4 * x^3 + 5 * x^2 + 2 * x)
    let F := fun x : K => -(3 * x^5 + 15 * x^4 + 25 * x^3 + 15 * x^2)
    (F (w + d) = F w + 15 * d * G w + d^2 * (-3*d^3 - 15*d^2*w - 15*d^2 - 30*d*w^2 - 60*d*w
        - 25*d - 30*w^3 - 90*w^2 - 75*w - 15)) ∧
    G w + Kk w = 0 ∧
    η * (90 * (2 * w + w^2) * (1 + w)^4 + 6 * (1 + w) * F w)
      = 720 * dZ * w + 360 * (8 * dZ) * w^2 + 120 * (40 * dZ) * w^3 + 30 * (136 * dZ) * w^4
        + 6 * (288 * dZ) * w^5 + (288 * dZ) * w^6 ∧
    η * (6 * (1 + w) * F w)
      = 720 * 0 * w + 360 * (-dZ) * w^2 + 120 * (-8 * dZ) * w^3 + 30 * (-32 * dZ) * w^4
        + 6 * (-72 * dZ) * w^5 + (-72 * dZ) * w^6 := by
  intro Kk G F
  refine ⟨by simp only [F, G]; ring, by simp only [G, Kk]; ring, ?_, ?_⟩
  · simp only [F]
    linear_combination (-(180 * w + 720 * w^2 + 1200 * w^3 + 1020 * w^4 + 432 * w^5 + 72 * w^6)) * hdZ
  · simp only [F]
    linear_combination (-(-90 * w^2 - 240 * w^3 - 240 * w^4 - 108 * w^5 - 18 * w^6)) * hdZ

/-- (4.7)–(4.8): `δL = (y_t/M²)(vh + h²/2)(Q̄H̃t_R + h.c.)` is, in unitary gauge,
`ε m_t (1+u)(u + u²/2) t̄t` (`m_t = y_t v/√2`, `ε = v²/M²`). Against
`-m_t(δ_{t1} u + c_{t2}u²/2 + c_{t3}u³/6) t̄t` this is `δ_{t1} = -ε, c_{t2} = c_{t3} = 3δ_{t1}`,
`c_{tn≥4} = 0`. Ring-first: the identity multiplied by `6`. -/
theorem smeft_dim6_top {K : Type*} [CommRing K] (ε u : K) :
    let dt1 := -ε
    3 * ε * ((1 + u) * (2 * u + u^2)) = -(6 * dt1 * u + 3 * (3 * dt1) * u^2 + (3 * dt1) * u^3) := by
  intro dt1; simp only [dt1]; ring


/-- (5.3)–(5.4): `(1/M⁴)(H†H - v²/2)² |DH|²`, `η = v⁴/M⁴`: kinetic factor `1 + η k`,
`k = (u + u²/2)²`, `V²` factor `(1+u)²(1 + η k)`. Redefinition `f' = -k/2` gives
`δ_{V1} = 0, δ_{V2} = η, c_{V3,4,5,6} = (8, 32, 72, 72)δ_{V2}`, `c_{Vn≥7} = 0`.
Ring-first, denominators cleared: `Kk = 4k`, `G = 8g`, `F = 120f`
(`f = -(x⁵/40 + x⁴/8 + x³/6)`); the `V²` identity is multiplied by `360`. -/
theorem smeft_dim8_hhVV {K : Type*} [CommRing K] (w d η : K) :
    let Kk := fun x : K => (2 * x + x^2)^2
    let G := fun x : K => -(x^4 + 4 * x^3 + 4 * x^2)
    let F := fun x : K => -(3 * x^5 + 15 * x^4 + 20 * x^3)
    let dV2 := η
    (F (w + d) = F w + 15 * d * G w + d^2 * (-3*d^3 - 15*d^2*w - 15*d^2 - 30*d*w^2 - 60*d*w
        - 20*d - 30*w^3 - 90*w^2 - 60*w)) ∧
    G w + Kk w = 0 ∧
    η * (90 * (1 + w)^2 * Kk w + 6 * (1 + w) * F w)
      = 720 * 0 * w + 360 * dV2 * w^2 + 120 * (8 * dV2) * w^3 + 30 * (32 * dV2) * w^4
        + 6 * (72 * dV2) * w^5 + (72 * dV2) * w^6 := by
  intro Kk G F dV2
  refine ⟨by simp only [F, G]; ring, by simp only [G, Kk]; ring, by simp only [F, Kk, dV2]; ring⟩

/-- (5.8)–(5.9): `(y_t/M⁴)(H†H - v²/2)²(Q̄H̃t_R + h.c.)` gives `η m_t(1+u)(u + u²/2)² t̄t`:
`δ_{t1} = 0, c_{t2} = -2η, c_{t3} = 6c_{t2}, c_{t4} = c_{t5} = 15c_{t2}`, `c_{tn≥6} = 0`.
Ring-first: the identity multiplied by `8`. -/
theorem smeft_dim8_top {K : Type*} [CommRing K] (η u : K) :
    let ct2 := -2 * η
    2 * η * ((1 + u) * (2 * u + u^2)^2)
      = -(8 * 0 * u + 4 * ct2 * u^2 + 8 * ct2 * u^3 + 5 * ct2 * u^4 + ct2 * u^5) := by
  intro ct2; simp only [ct2]; ring

/-! ### Energy growth and its cancellation (equivalence-theorem σ-model; textbook input,
not derived in the paper, which quotes the scalings (3.8), (4.5), (5.1)) -/

/-- `W_L W_L → Z_L Z_L` (`π⁺π⁻ → π⁰π⁰`) at tree level in the chiral Lagrangian with
`(v²/4)Tr|∂U|²(1 + 2a h/v + …)`: contact `s/v²` plus Higgs exchange `-a²s²/(v²(s - m_h²))`
equals `(1 - a²)s/v² - a²m_h²/v² - a²m_h⁴/(v²(s - m_h²))`. The `E²`-growing part is
`(1 - a²)s/v²`; it cancels iff `a² = 1`, i.e. `g_{hWW}² = (g m_W)²`.

Ring-first: with `D = 1/(v²(s - m_h²))` (so `1/v² = (s - m_h²)D`) the identity holds for
every `D` in any commutative ring. -/
theorem wlwl_growth {K : Type*} [CommRing K] (s m a D : K) :
    s * ((s - m^2) * D) - a^2 * s^2 * D
      = (1 - a^2) * s * ((s - m^2) * D) - a^2 * m^2 * ((s - m^2) * D) - a^2 * m^4 * D := by
  ring

/-- Linearisations matching the paper's quoted combinations, with
`a = 1 + δ_{V1}`, `b = 1 + δ_{V2}`, `c = 1 + δ_{t1}`:
`W_LW_L → W_LW_L`: `1 - a² = -(2δ_{V1} + δ_{V1}²)` (3.8);
`W_LW_L → hh`: `b - a² = δ_{V2} - 2δ_{V1} - δ_{V1}²` (5.2, first line);
`t t̄ → W_LW_L`: `1 - ac = -(δ_{t1} + δ_{V1} + δ_{t1}δ_{V1})` (4.5)–(4.6). -/
theorem growth_coefficients {R : Type*} [CommRing R] (dV1 dV2 dt1 : R) :
    1 - (1 + dV1)^2 = -(2 * dV1 + dV1^2) ∧
    (1 + dV2) - (1 + dV1)^2 = dV2 - 2 * dV1 - dV1^2 ∧
    1 - (1 + dV1) * (1 + dt1) = -(dt1 + dV1 + dt1 * dV1) := by
  refine ⟨by ring, by ring, by ring⟩

/-- `ZZ → ZZ`: crossing-symmetric sum of the growing parts
`(1 - a²)(s + t + u)/v²` is constant `(1 - a²)·4m_Z²/v²` (with `mandelstam_sum`). -/
theorem zz_no_growth {R : Type*} [CommRing R] (a s t u mZ2 : R) (h : s + t + u = 4 * mZ2) :
    (1 - a^2) * s + (1 - a^2) * t + (1 - a^2) * u = (1 - a^2) * (4 * mZ2) := by
  rw [← h]; ring

end QOU.StandardModel.OnShellHiggsMechanism

#print axioms QOU.StandardModel.OnShellHiggsMechanism.three_point_exponents
#print axioms QOU.StandardModel.OnShellHiggsMechanism.three_point_degree
#print axioms QOU.StandardModel.OnShellHiggsMechanism.residue_matching_gauge
#print axioms QOU.StandardModel.OnShellHiggsMechanism.residue_matching_yukawa
#print axioms QOU.StandardModel.OnShellHiggsMechanism.gauge_condition_is_lie_bracket
#print axioms QOU.StandardModel.OnShellHiggsMechanism.adjoint_closure_iff_jacobi
#print axioms QOU.StandardModel.OnShellHiggsMechanism.bachu_3_13_as_printed_false
#print axioms QOU.StandardModel.OnShellHiggsMechanism.su2_jacobi_corrected
#print axioms QOU.StandardModel.OnShellHiggsMechanism.ang_antisymm
#print axioms QOU.StandardModel.OnShellHiggsMechanism.schouten
#print axioms QOU.StandardModel.OnShellHiggsMechanism.yukawa_symmetric
#print axioms QOU.StandardModel.OnShellHiggsMechanism.three_vector_kinematics_odd
#print axioms QOU.StandardModel.OnShellHiggsMechanism.det_bispinor
#print axioms QOU.StandardModel.OnShellHiggsMechanism.det_rank_one
#print axioms QOU.StandardModel.OnShellHiggsMechanism.det_rank_two
#print axioms QOU.StandardModel.OnShellHiggsMechanism.mandelstam_sum
#print axioms QOU.StandardModel.OnShellHiggsMechanism.mass_coupling_relation
#print axioms QOU.StandardModel.OnShellHiggsMechanism.unbroken_subalgebra
#print axioms QOU.StandardModel.OnShellHiggsMechanism.unbroken_degenerate
#print axioms QOU.StandardModel.OnShellHiggsMechanism.gram_from_orthogonal
#print axioms QOU.StandardModel.OnShellHiggsMechanism.fermion_mass_condition
#print axioms QOU.StandardModel.OnShellHiggsMechanism.sm_generators_algebra
#print axioms QOU.StandardModel.OnShellHiggsMechanism.photon_condition
#print axioms QOU.StandardModel.OnShellHiggsMechanism.sm_gram
#print axioms QOU.StandardModel.OnShellHiggsMechanism.sm_z_mass
#print axioms QOU.StandardModel.OnShellHiggsMechanism.sm_charge
#print axioms QOU.StandardModel.OnShellHiggsMechanism.vacuum_neutral
#print axioms QOU.StandardModel.OnShellHiggsMechanism.radial_quadratic
#print axioms QOU.StandardModel.OnShellHiggsMechanism.hWW_eq_g_mW
#print axioms QOU.StandardModel.OnShellHiggsMechanism.radial_yukawa
#print axioms QOU.StandardModel.OnShellHiggsMechanism.goldstone_radial_expansion
#print axioms QOU.StandardModel.OnShellHiggsMechanism.smeft_dim6_potential
#print axioms QOU.StandardModel.OnShellHiggsMechanism.goldstone_octic_coefficient
#print axioms QOU.StandardModel.OnShellHiggsMechanism.smeft_dim6_hVV
#print axioms QOU.StandardModel.OnShellHiggsMechanism.smeft_dim8_hZZ
#print axioms QOU.StandardModel.OnShellHiggsMechanism.smeft_dim6_top
#print axioms QOU.StandardModel.OnShellHiggsMechanism.smeft_dim8_hhVV
#print axioms QOU.StandardModel.OnShellHiggsMechanism.smeft_dim8_top
#print axioms QOU.StandardModel.OnShellHiggsMechanism.wlwl_growth
#print axioms QOU.StandardModel.OnShellHiggsMechanism.growth_coefficients
#print axioms QOU.StandardModel.OnShellHiggsMechanism.zz_no_growth
