import QOU.BringsSurface.BringSystoleTorusSkein
import MathlibExt.QuantumTorusChebyshev
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# The quantum torus of an ideally triangulated one-holed torus

`Weyl h A` is a family of Weyl monomials `e m`, `m ∈ ℤ³`, in a `K`-algebra `A`, with `e m · e n = h^ω(m,n) e (m + n)` for a unit
`h` of a commutative ring `K`. The three quantum traces are `X = T_ab`, `Y = T_bc`, `Z = T_ca`.

* `relations`, `casimir_eq`: the cyclic relations and the central element, for every unit `h`.
* `model`, `model_independent`: a Weyl family whose monomials are linearly independent, over every commutative ring.
* `aw_relations`, `aw_casimir`: `h Y` and `X` satisfy the relations of Zhedanov's algebra `AW(3)` with no linear and no constant
  term, and its Casimir element is a multiple of the central element.
* `spherical_iff`: in the family of Askey–Wilson parameters of the spherical functions these terms vanish only at `s² = t² = 1`.
* `chebyshev`: at a primitive `2N`-th root of unity, `N` odd, the Chebyshev polynomial `C_N` of a trace is the sum of the `N`-th
  powers of its three monomials.
-/

set_option autoImplicit false

namespace QOU.SystoleTorus

open QOU.BringSystoleSkein MathlibExt.QuantumTorusChebyshev

variable {K : Type*} [CommRing K]

/-- The exponent lattice. -/
abbrev Lat := ℤ × ℤ × ℤ

/-- Weyl monomials with parameter `h`. -/
structure Weyl (h : Kˣ) (A : Type*) [Ring A] [Algebra K A] where
  /-- the monomials -/
  e : Lat → A
  e_zero : e 0 = 1
  e_mul : ∀ m n, e m * e n = ((h ^ ω m n : Kˣ) : K) • e (m + n)

section General

variable {h : Kˣ} {A : Type*} [Ring A] [Algebra K A] (W : Weyl h A)

/-- `T_ab`. -/
def X : A := W.e (1, 1, 0) + W.e (-1, -1, 0) + W.e (-1, 1, 0)
/-- `T_bc`. -/
def Y : A := W.e (0, 1, 1) + W.e (0, -1, -1) + W.e (0, -1, 1)
/-- `T_ca`. -/
def Z : A := W.e (1, 0, 1) + W.e (-1, 0, -1) + W.e (1, 0, -1)

/-- The scalars `ℤ[h^{±1}]` act through `K`. -/
noncomputable def lau (h : Kˣ) (A : Type*) [Ring A] [Algebra K A] : LaurentPolynomial ℤ →+* A :=
  (algebraMap K A).comp (LaurentPolynomial.eval₂ (Int.castRingHom K) h)

theorem lau_T (n : ℤ) : lau h A (LaurentPolynomial.T n) = algebraMap K A ((h ^ n : Kˣ) : K) := by
  rw [lau, RingHom.comp_apply, LaurentPolynomial.eval₂_T]

/-- The cyclic relations and the central element. -/
theorem relations :
    (((h ^ (-1 : ℤ) : Kˣ) : K) • (X W * Y W) - (h : K) • (Y W * X W) = (((h ^ (-2 : ℤ) : Kˣ) : K) - (h : K) ^ 2) • Z W ∧
      ((h ^ (-1 : ℤ) : Kˣ) : K) • (Y W * Z W) - (h : K) • (Z W * Y W) = (((h ^ (-2 : ℤ) : Kˣ) : K) - (h : K) ^ 2) • X W ∧
      ((h ^ (-1 : ℤ) : Kˣ) : K) • (Z W * X W) - (h : K) • (X W * Z W) = (((h ^ (-2 : ℤ) : Kˣ) : K) - (h : K) ^ 2) • Y W) ∧
    -(((h ^ (-1 : ℤ) : Kˣ) : K) • (X W * Y W * Z W)) + ((h ^ (-2 : ℤ) : Kˣ) : K) • (X W * X W) + (h : K) ^ 2 • (Y W * Y W) +
      ((h ^ (-2 : ℤ) : Kˣ) : K) • (Z W * Z W) =
      ((h : K) ^ 2 + ((h ^ (-2 : ℤ) : Kˣ) : K)) • (1 : A) - W.e (2, 2, 2) - W.e (-2, -2, -2) := by
  letI : Algebra (LaurentPolynomial ℤ) A := (lau h A).toAlgebra' fun c x => Algebra.commutes _ x
  have sm : ∀ (n : ℤ) (x : A), (LaurentPolynomial.T n : LaurentPolynomial ℤ) • x = ((h ^ n : Kˣ) : K) • x := fun n x => by
    rw [Algebra.smul_def, Algebra.smul_def]; exact congrArg (· * x) (lau_T n)
  let V : WeylSystem ℤ A := ⟨W.e, fun m n => by rw [sm]; exact W.e_mul m n⟩
  have r1 := rel_ab_bc V
  have r2 := rel_bc_ca V
  have r3 := rel_ca_ab V
  have r4 := casimir V
  have h1 : ((h ^ (1 : ℤ) : Kˣ) : K) = h := by simp
  have h2 : ((h ^ (2 : ℤ) : Kˣ) : K) = (h : K) ^ 2 := by
    rw [show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, zpow_natCast, Units.val_pow_eq_pow_val]
  have e0 : V.e (0, 0, 0) = 1 := W.e_zero
  simp only [sub_smul, add_smul, sm, h1, h2, e0] at r1 r2 r3 r4
  simp only [sub_smul, add_smul]
  exact ⟨⟨r1, r2, r3⟩, r4⟩

theorem omega_self (m : Lat) : ω m m = 0 := by simp only [ω]; ring
theorem omega_add_left (m n k : Lat) : ω (m + n) k = ω m k + ω n k := by simp only [ω, Prod.fst_add, Prod.snd_add]; ring
theorem omega_add_right (m n k : Lat) : ω m (n + k) = ω m n + ω m k := by simp only [ω, Prod.fst_add, Prod.snd_add]; ring
theorem omega_smul_left (c : ℕ) (m k : Lat) : ω (c • m) k = c * ω m k := by
  obtain ⟨a, b, d⟩ := m; obtain ⟨x, y, z⟩ := k
  simp only [ω, Prod.smul_mk, nsmul_eq_mul]; ring

theorem e_pow (m : Lat) (n : ℕ) : W.e m ^ n = W.e (n • m) := by
  induction n with
  | zero => rw [pow_zero, zero_smul, W.e_zero]
  | succ n hn => rw [pow_succ, hn, W.e_mul, omega_smul_left, omega_self, mul_zero, zpow_zero, Units.val_one, one_smul, succ_nsmul]

/-- The boundary monomials are central. -/
theorem boundary_central (m : Lat) (c : ℤ) : W.e (c, c, c) * W.e m = W.e m * W.e (c, c, c) := by
  rw [W.e_mul, W.e_mul, add_comm]
  congr 3
  simp only [ω]; ring

/-- A monomial is a unit. -/
def eU (m : Lat) : Aˣ where
  val := W.e m
  inv := W.e (-m)
  val_inv := by rw [W.e_mul, add_neg_cancel, W.e_zero, show ω m (-m) = 0 by simp only [ω, Prod.fst_neg, Prod.snd_neg]; ring]; simp
  inv_val := by rw [W.e_mul, neg_add_cancel, W.e_zero, show ω (-m) m = 0 by simp only [ω, Prod.fst_neg, Prod.snd_neg]; ring]; simp

/-- **Bonahon–Wong for one trace.** Two monomials with `ω m n = 2`, at a unit `h` with `Φ_N(h⁴) = 0`. -/
theorem chebyshev_pair {N : ℕ} (hN : 0 < N) (hc : (Polynomial.cyclotomic N K).IsRoot ((h : K) ^ 4)) (m n : Lat) (hw : ω m n = 2) :
    Polynomial.aeval (W.e m + W.e (-m) + W.e n) (Polynomial.Chebyshev.C K N) =
      W.e (N • m) + W.e (N • -m) + W.e (N • n) := by
  have := chebyshev_three_terms (A := A) hN (Q := (h : K) ^ 4) (Q' := ((h⁻¹ : Kˣ) : K) ^ 4)
    (by rw [← mul_pow, Units.mul_inv, one_pow]) hc (eU W m) (W.e n) (by
      change W.e m * W.e n = _ • (W.e n * W.e m)
      rw [W.e_mul, W.e_mul, smul_smul, add_comm n m, hw, show ω n m = -2 by simp only [ω] at hw ⊢; linarith]
      congr 1
      rw [← Units.val_pow_eq_pow_val, ← Units.val_mul]
      congr 1
      rw [← zpow_natCast, ← zpow_add]; rfl)
  rw [← e_pow, ← e_pow, ← e_pow]
  exact this

/-- The three traces. -/
theorem chebyshev {N : ℕ} (hN : 0 < N) (hc : (Polynomial.cyclotomic N K).IsRoot ((h : K) ^ 4)) :
    Polynomial.aeval (X W) (Polynomial.Chebyshev.C K N) = W.e (N, N, 0) + W.e (-N, -N, 0) + W.e (-N, N, 0) ∧
    Polynomial.aeval (Y W) (Polynomial.Chebyshev.C K N) = W.e (0, N, N) + W.e (0, -N, -N) + W.e (0, -N, N) ∧
    Polynomial.aeval (Z W) (Polynomial.Chebyshev.C K N) = W.e (N, 0, N) + W.e (-N, 0, -N) + W.e (N, 0, -N) := by
  have a := chebyshev_pair W hN hc (1, 1, 0) (-1, 1, 0) (by decide)
  have b := chebyshev_pair W hN hc (0, 1, 1) (0, -1, 1) (by decide)
  have c := chebyshev_pair W hN hc (1, 0, 1) (1, 0, -1) (by decide)
  simp only [Prod.neg_mk, Prod.smul_mk, nsmul_eq_mul, mul_one, mul_zero, mul_neg, neg_zero] at a b c
  exact ⟨a, b, c⟩

/-- In terms of the values of the `N`-th powers of the three edge monomials, when `h^N = -1`. -/
theorem corner {N : ℕ} (ho : Odd N) (hh : (h : K) ^ N = -1) :
    (W.e (N, N, 0) = -(W.e (N, 0, 0) * W.e (0, N, 0)) ∧ W.e (-N, -N, 0) = -(W.e (-N, 0, 0) * W.e (0, -N, 0)) ∧
      W.e (-N, N, 0) = -(W.e (-N, 0, 0) * W.e (0, N, 0))) ∧
    (W.e (0, N, N) = -(W.e (0, N, 0) * W.e (0, 0, N)) ∧ W.e (0, -N, -N) = -(W.e (0, -N, 0) * W.e (0, 0, -N)) ∧
      W.e (0, -N, N) = -(W.e (0, -N, 0) * W.e (0, 0, N))) ∧
    (W.e (N, 0, N) = -(W.e (0, 0, N) * W.e (N, 0, 0)) ∧ W.e (-N, 0, -N) = -(W.e (0, 0, -N) * W.e (-N, 0, 0)) ∧
      W.e (N, 0, -N) = -(W.e (0, 0, -N) * W.e (N, 0, 0))) := by
  have hu : h ^ N = -1 := Units.ext (by simpa using hh)
  have p : h ^ ((N : ℤ) * N) = -1 := by rw [zpow_mul, zpow_natCast, zpow_natCast, hu, ho.neg_one_pow]
  have q : h ^ (-((N : ℤ) * N)) = -1 := by rw [zpow_neg, p]; simp
  have key : ∀ m n k : Lat, m + n = k → (ω m n = (N : ℤ) * N ∨ ω m n = -((N : ℤ) * N)) → W.e k = -(W.e m * W.e n) := by
    rintro m n k rfl (hw | hw) <;> rw [W.e_mul, hw] <;> [rw [p]; rw [q]] <;> simp
  refine ⟨⟨key _ _ _ ?_ ?_, key _ _ _ ?_ ?_, key _ _ _ ?_ ?_⟩, ⟨key _ _ _ ?_ ?_, key _ _ _ ?_ ?_, key _ _ _ ?_ ?_⟩,
    ⟨key _ _ _ ?_ ?_, key _ _ _ ?_ ?_, key _ _ _ ?_ ?_⟩⟩ <;> simp [ω]

end General

section Model

/-- The regular model: `e m` sends the basis vector `n` to `h^ω(m,n)` times the basis vector `m + n`. -/
noncomputable def model (h : Kˣ) : Weyl h (Module.End K (Lat →₀ K)) where
  e m := Finsupp.lsum K fun n => ((h ^ ω m n : Kˣ) : K) • Finsupp.lsingle (m + n)
  e_zero := by
    refine Finsupp.lhom_ext fun n c => ?_
    simp [ω]
  e_mul m n := by
    refine Finsupp.lhom_ext fun k c => ?_
    simp only [Module.End.mul_apply, Finsupp.lsum_single, LinearMap.smul_apply, Finsupp.lsingle_apply, map_smul, smul_smul]
    rw [add_assoc, ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add, omega_add_right, omega_add_left]
    congr 3; ring

theorem model_independent (h : Kˣ) : LinearIndependent K (model h).e := by
  let f : Module.End K (Lat →₀ K) →ₗ[K] (Lat →₀ K) := LinearMap.applyₗ (Finsupp.single 0 1)
  refine LinearIndependent.of_comp f ?_
  have : f ∘ (model h).e = fun m => Finsupp.single m 1 := by
    funext m
    simp [f, model, ω]
  rw [this]
  exact Finsupp.linearIndependent_single_one K Lat

end Model

section AskeyWilson

variable {A : Type*} [Ring A] [Algebra K A]

/-- The relations of Zhedanov's algebra `AW(3)` with base `Q`, in the two generators `k0, k1` (Koornwinder, (2.1) and (2.2)). -/
def IsAW3 (Q Q' B C0 C1 D0 D1 : K) (k0 k1 : A) : Prop :=
  (Q + Q') • (k1 * k0 * k1) - k1 * k1 * k0 - k0 * k1 * k1 = B • k1 + C0 • k0 + D0 • 1 ∧
    (Q + Q') • (k0 * k1 * k0) - k0 * k0 * k1 - k1 * k0 * k0 = B • k0 + C1 • k1 + D1 • 1

/-- The structure constants of the Askey–Wilson parameters `a, b, c, d` (Koornwinder, (2.4)): `B, C₀, C₁, D₀, D₁`. -/
def awConst (Q Q' a b c d : K) : K × K × K × K × K :=
  let e1 := a + b + c + d
  let e2 := a * b + a * c + b * c + a * d + b * d + c * d
  let e3 := a * b * c + a * b * d + a * c * d + b * c * d
  let e4 := a * b * c * d
  ((1 - Q') ^ 2 * (e3 + Q * e1), (Q - Q') ^ 2, Q' * (Q - Q') ^ 2 * e4,
    -Q' ^ 3 * (1 - Q) ^ 2 * (1 + Q) * (e4 + Q * e2 + Q ^ 2), -Q' ^ 3 * (1 - Q) ^ 2 * (1 + Q) * (e1 * e4 + Q * e3))

/-- The value of the Casimir element on the Askey–Wilson polynomials (Koornwinder, (2.8)). -/
def awCasimirValue (Q Q' a b c d : K) : K :=
  let e1 := a + b + c + d
  let e2 := a * b + a * c + b * c + a * d + b * d + c * d
  let e3 := a * b * c + a * b * d + a * c * d + b * c * d
  let e4 := a * b * c * d
  Q' ^ 4 * (1 - Q) ^ 2 * (Q ^ 4 * (e4 - e2) + Q ^ 3 * (e1 ^ 2 - e1 * e3 - 2 * e2) - Q ^ 2 * (e2 * e4 + 2 * e4 + e2) +
    Q * (e3 ^ 2 - 2 * e2 * e4 - e1 * e3) + e4 * (1 - e2))

/-- From the cyclic relations: `(h² + h⁻²) y x y - y² x - x y² = (h⁻² - h²)² x`. -/
theorem cubic {h i : K} (hi : i * h = 1) {x y z : A} (r1 : i • (x * y) - h • (y * x) = (i ^ 2 - h ^ 2) • z)
    (r2 : i • (y * z) - h • (z * y) = (i ^ 2 - h ^ 2) • x) :
    (h ^ 2 + i ^ 2) • (y * x * y) - y * y * x - x * y * y = (i ^ 2 - h ^ 2) ^ 2 • x := by
  have t := congrArg (fun t => i • (y * t) - h • (t * y)) r1
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, ← mul_assoc] at t
  have u := congrArg (fun t => (i ^ 2 - h ^ 2) • t) r2
  linear_combination (norm := skip) t + u
  match_scalars <;> first | ring1 | linear_combination hi | linear_combination -hi

/-- The other cubic relation: `(h² + h⁻²) x y x - x² y - y x² = (h⁻² - h²)² y`. -/
theorem cubic' {h i : K} (hi : i * h = 1) {x y z : A} (r1 : i • (x * y) - h • (y * x) = (i ^ 2 - h ^ 2) • z)
    (r3 : i • (z * x) - h • (x * z) = (i ^ 2 - h ^ 2) • y) :
    (h ^ 2 + i ^ 2) • (x * y * x) - x * x * y - y * x * x = (i ^ 2 - h ^ 2) ^ 2 • y := by
  have t := congrArg (fun t => i • (t * x) - h • (x * t)) r1
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, ← mul_assoc] at t
  have u := congrArg (fun t => (i ^ 2 - h ^ 2) • t) r3
  linear_combination (norm := skip) t + u
  match_scalars <;> first | ring1 | linear_combination hi | linear_combination -hi

/-- `h T_bc` and `T_ab` generate an image of `AW(3)` in base `Q = h²` with `B = D₀ = D₁ = 0`. -/
theorem aw_relations {h : Kˣ} (W : Weyl h A) :
    IsAW3 ((h : K) ^ 2) (((h⁻¹ : Kˣ) : K) ^ 2) 0 (((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2)
      ((h : K) ^ 2 * ((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2) 0 0 ((h : K) • Y W) (X W) := by
  obtain ⟨⟨r1, r2, r3⟩, -⟩ := relations W
  have e1 : ((h ^ (-1 : ℤ) : Kˣ) : K) = ((h⁻¹ : Kˣ) : K) := by simp
  have e2 : ((h ^ (-2 : ℤ) : Kˣ) : K) = ((h⁻¹ : Kˣ) : K) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; congr 1
  rw [e1, e2] at r1 r2 r3
  have hi : ((h⁻¹ : Kˣ) : K) * h = 1 := Units.inv_mul h
  have c1 := cubic hi r1 r2
  have c2 := cubic' hi r1 r3
  constructor
  · have t := congrArg (fun t => (h : K) • t) c2
    simp only [smul_sub, mul_smul_comm, smul_mul_assoc] at t ⊢
    linear_combination (norm := module) t
  · have t := congrArg (fun t => (h : K) ^ 2 • t) c1
    simp only [smul_sub, mul_smul_comm, smul_mul_assoc] at t ⊢
    linear_combination (norm := module) t

/-- Zhedanov's Casimir element for `B = D₀ = D₁ = 0`, with `k2 = [k0, k1]_Q` and `Q = h²`. -/
def awCasimir (h i C0 C1 : K) (k0 k1 : A) : A :=
  let k2 := h • (k0 * k1) - i • (k1 * k0)
  (i - h ^ 3) • (k0 * k1 * k2) + h ^ 2 • (k2 * k2) + (h ^ 2 * C0) • (k0 * k0) + (i ^ 2 * C1) • (k1 * k1)

/-- It is `h² (h² - h⁻²)²` times the central element of the quantum torus. -/
theorem aw_casimir {h : Kˣ} (W : Weyl h A) :
    awCasimir (h : K) ((h⁻¹ : Kˣ) : K) (((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2)
      ((h : K) ^ 2 * ((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2) ((h : K) • Y W) (X W) =
      ((h : K) ^ 2 * ((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2) •
        (((h : K) ^ 2 + ((h⁻¹ : Kˣ) : K) ^ 2) • (1 : A) - W.e (2, 2, 2) - W.e (-2, -2, -2)) := by
  obtain ⟨⟨r1, r2, r3⟩, r4⟩ := relations W
  have e1 : ((h ^ (-1 : ℤ) : Kˣ) : K) = ((h⁻¹ : Kˣ) : K) := by simp
  have e2 : ((h ^ (-2 : ℤ) : Kˣ) : K) = ((h⁻¹ : Kˣ) : K) ^ 2 := by
    rw [← Units.val_pow_eq_pow_val]; congr 1
  rw [e1, e2] at r1 r4
  rw [← r4]
  have hi : ((h⁻¹ : Kˣ) : K) * h = 1 := Units.inv_mul h
  generalize ((h⁻¹ : Kˣ) : K) = i at *
  generalize (h : K) = q at *
  generalize X W = x at *
  generalize Y W = y at *
  generalize Z W = z at *
  have k2 : q • (q • y * x) - i • (x * q • y) = (-(q * (i ^ 2 - q ^ 2))) • z := by
    simp only [mul_smul_comm, smul_mul_assoc]
    linear_combination (norm := module) (-q) • r1
  have s := congrArg (fun t => t * z) r1
  simp only [sub_mul, smul_mul_assoc] at s
  simp only [awCasimir, k2]
  simp only [mul_smul_comm, smul_mul_assoc]
  linear_combination (norm := skip) (q ^ 2 * (q ^ 2 - i ^ 2) ^ 2) • s
  match_scalars <;> grind

variable [IsDomain K]

/-- **The spherical family.** For the parameters `(-h s t, -h s⁻¹ t⁻¹, h s t⁻¹, h s⁻¹ t)` in base `Q = h²` the linear and constant
structure constants vanish exactly when `s = s⁻¹` and `t = t⁻¹`. -/
theorem spherical_iff {h i s s' t t' : K} (hi : i * h = 1) (hs : s * s' = 1) (ht : t * t' = 1) (h1 : h ^ 2 ≠ 1) (h2 : h ^ 2 ≠ -1)
    (two : (2 : K) ≠ 0) :
    ((awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).1 = 0 ∧
      (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).2.2.2.1 = 0 ∧
      (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).2.2.2.2 = 0) ↔
    s - s' = 0 ∧ t - t' = 0 := by
  have hh : h ≠ 0 := right_ne_zero_of_mul_eq_one hi
  have hi0 : i ≠ 0 := left_ne_zero_of_mul_eq_one hi
  have n1 : 1 - h ^ 2 ≠ 0 := fun e => h1 (sub_eq_zero.1 e).symm
  have n2 : 1 + h ^ 2 ≠ 0 := fun e => h2 (by linear_combination e)
  have n3 : 1 - i ^ 2 ≠ 0 := fun e => n1 (by linear_combination -h ^ 2 * e - (i * h + 1) * hi)
  have hp : (s * t) * (s' * t') = 1 := by linear_combination t * t' * hs + ht
  have hr : (s * t') * (s' * t) = 1 := by linear_combination t * t' * hs + ht
  have b : (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).1 =
      -(2 * (1 - i ^ 2) ^ 2 * h ^ 3 * ((s - s') * (t - t'))) := by
    simp only [awConst]; linear_combination (1 - i ^ 2) ^ 2 * h ^ 3 * ((s * t' + s' * t) * hp - (s * t + s' * t') * hr)
  have d0 : (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).2.2.2.1 =
      i ^ 6 * (1 - h ^ 2) ^ 2 * (1 + h ^ 2) * h ^ 4 * ((s - s') ^ 2 + (t - t') ^ 2) := by
    simp only [awConst]; linear_combination -i ^ 6 * (1 - h ^ 2) ^ 2 * (1 + h ^ 2) * h ^ 4 * ((s * t' * (s' * t) + 1) * hp + 2 * hr -
      (s ^ 2 + s' ^ 2) * ht - (t ^ 2 + t' ^ 2) * hs - 2 * hs - 2 * ht)
  have d1 : (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).2.2.2.2 =
      2 * i ^ 6 * (1 - h ^ 2) ^ 2 * (1 + h ^ 2) * h ^ 5 * ((s - s') * (t - t')) := by
    simp only [awConst]; linear_combination -i ^ 6 * (1 - h ^ 2) ^ 2 * (1 + h ^ 2) * h ^ 5 * ((-(s * t) - s' * t' + s * t' + s' * t) *
      (s * t' * (s' * t) * hp + hr) + (s * t' + s' * t) * hp - (s * t + s' * t') * hr)
  rw [b, d0, d1]
  constructor
  · rintro ⟨x, y, -⟩
    have x' : (s - s') * (t - t') = 0 :=
      (mul_eq_zero.1 (neg_eq_zero.1 x)).resolve_left (mul_ne_zero (mul_ne_zero two (pow_ne_zero _ n3)) (pow_ne_zero _ hh))
    have y' : (s - s') ^ 2 + (t - t') ^ 2 = 0 := (mul_eq_zero.1 y).resolve_left
      (mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero _ hi0) (pow_ne_zero _ n1)) n2) (pow_ne_zero _ hh))
    rcases mul_eq_zero.1 x' with z | z <;> rw [z] at y'
    · exact ⟨z, by simpa using y'⟩
    · exact ⟨by simpa using y', z⟩
  · rintro ⟨x, y⟩
    simp [x, y]

omit [IsDomain K] in
/-- At `s = t = 1` the Casimir value is the value of `h² (h² - h⁻²)² (h² + h⁻² - m - m⁻¹)` at `m = -1`. -/
theorem spherical_casimir {h i : K} (hi : i * h = 1) :
    awCasimirValue (h ^ 2) (i ^ 2) (-h) (-h) h h = (h ^ 2 * (h ^ 2 - i ^ 2) ^ 2) * (h ^ 2 + i ^ 2 - (-1) - (-1)) := by
  simp only [awCasimirValue]
  linear_combination
    (h^15*i^7 + h^14*i^6 + 2*h^13*i^7 + h^13*i^5 + 2*h^12*i^6 + h^12*i^4 - h^11*i^7 + 2*h^11*i^5 + h^11*i^3 - h^10*i^6 + 2*h^10*i^4 +
    h^10*i^2 - 4*h^9*i^7 - h^9*i^5 + 2*h^9*i^3 + h^9*i - 4*h^8*i^6 - h^8*i^4 + 2*h^8*i^2 + h^8 - h^7*i^7 - 4*h^7*i^5 - h^7*i^3 +
    2*h^7*i - h^6*i^6 - 4*h^6*i^4 - h^6*i^2 + 2*h^6 + 2*h^5*i^7 - h^5*i^5 - 4*h^5*i^3 + 2*h^4*i^6 - h^4*i^4 - 4*h^4*i^2 + h^3*i^7 +
    2*h^3*i^5 + h^2*i^6 + 2*h^2*i^4) * hi

end AskeyWilson

end QOU.SystoleTorus
