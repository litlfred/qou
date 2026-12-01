/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.HasseDeriv
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Division-Free Hasse–Schmidt Derivations & `q`-Divided-Power Universal `R`-Matrix

Constructs over **any commutative ring `[CommRing R]`** (**zero `sorry`**, **zero custom axioms**,
**zero `[Field]`**, **zero `Real.*`**, **zero `QOU.*` upward imports** per `BP008`, valid in
arbitrary characteristic including $\operatorname{char} R = p > 0$ and at roots of unity):

1. **Section 1 — Hasse–Schmidt Derivations $D = (D^{(n)})_{n \ge 0}$ & Power-Series Exponential:**
   - Defines `HasseSchmidtDerivation R A` over any `[CommRing R] [Ring A] [Algebra R A]` as a
     family $D^{(n)} : A \to_R A$ with $D^{(0)} = \mathrm{id}$ and the denominator-free generalized
     Leibniz rule $D^{(n)}(ab) = \sum_{i + j = n} D^{(i)}(a)\,D^{(j)}(b)$.
   - Proves `map_one_of_pos` ($D^{(n)}(1) = 0$ for $n > 0$ in **every** characteristic including
     $\operatorname{char} 2$, without dividing by $2$) and `map_algebraMap_of_pos`.
   - Defines `IsIterative` ($D^{(i)} \circ D^{(j)} = \binom{i + j}{i} D^{(i + j)}$, the divided-power
     replacement for $(D^i / i!)(D^j / j!) = \binom{i+j}{i} D^{i+j}/(i+j)!$ valid in $\operatorname{char} p > 0$).
   - Proves the **"operator = divided-power exponential of tangent vector"** equivalence
     `hasseSchmidtEquivPowerSeriesHom` for commutative `R`-algebras `[CommRing A] [Algebra R A]`:
     Hasse–Schmidt derivations $D$ correspond bijectively to `R`-algebra homomorphisms
     $\varphi : A \to_{\mathrm{Alg}[R]} A[\![t]\!]$ with $\mathrm{constantCoeff} \circ \varphi = \mathrm{id}$,
     extracting the tangent `Derivation R A A` as $\mathrm{coeff}_1 \circ \varphi = D^{(1)}$.
   - Instantiates the canonical iterative polynomial Hasse–Schmidt derivation `polyTaylorHS R` on
     `Polynomial R`, proving `polyTaylorHS_isIterative`, `polyTaylorHS_X_pow`, and the characteristic-$p$
     separation `polyTaylorHS_char_p_separation`: when $(p : R) = 0$ ($p > 0$),
     $D^{(p)}(X^p) = 1$ whereas $(\frac{d}{dX})^p(X^p) = 0$.

2. **Section 2 — `q`-Divided Powers, Braided `q`-Exponential / Weyl Shift, & Spin-$1/2$ Universal `R`-Matrix:**
   - Defines polynomial `q`-integers `qInt`, `q`-factorials `qFact`, and `q`-binomial coefficients
     `qBinom` over `[CommRing R]`, proving the denominator-free identity
     `qBinom_mul_qFact_mul_qFact` ($\begin{bmatrix} n \\ k \end{bmatrix}_q [k]_q!\,[n-k]_q! = [n]_q!$).
   - Formalizes `QDividedPowerFamily R A q` ($X^{(i)} X^{(j)} = \begin{bmatrix} i + j \\ i \end{bmatrix}_q X^{(i + j)}$),
     proves $(X^{(1)})^n = [n]_q!\,X^{(n)}$, Potter's non-commutative `q`-binomial theorem
     `q_binomial_braided_pow` for $y x = q\, x y$, the denominator-free `q`-exponential Cauchy law
     `q_divided_power_braided_binomial` ($(X^{(1)} + Y^{(1)})^n = [n]_q! \sum_{k=0}^n X^{(k)} Y^{(n-k)}$),
     and the non-commutative Weyl `q`-Pochhammer conjugation & cyclic period-closure identities
     (`qPochhammerRing_shift_factor`, `weyl_conj_qPochhammerRing`, `weyl_comm_qPochhammerRing_of_periodic`).
   - Constructs the explicit $4 \times 4$ spin-$1/2$ ($V_1 \otimes V_1$) Kirillov–Reshetikhin /
     Drinfeld–Jimbo universal `R`-matrix `spinHalfRMatrix (u : Rˣ)` over **any** `[CommRing R]`
     (with $q = u^2$ clearing $q^{1/2}$ from $q^{H \otimes H / 2} = \mathrm{diag}(u, u^{-1}, u^{-1}, u)$
     and truncating $\exp_q((q - q^{-1}) E \otimes F)$ via `spinHalfEFDividedPower`), proving:
     * exact two-sided inverse `spinHalfRMatrix u⁻¹` (`spinHalfRMatrix_mul_inv`, `isUnit_spinHalfRMatrix`),
     * **quantum Yang–Baxter equation** `R₁₂ * R₁₃ * R₂₃ = R₂₃ * R₁₃ * R₁₂` (`spinHalfRMatrix_yang_baxter`),
     * braided eigenvalue quadratic $(\check{R} - u)(\check{R} + u^{-3}) = 0$ (`braidR_quadratic`),
       rescaled Hecke quadratic $(T - q)(T + q^{-1}) = 0$ (`heckeT_quadratic`), and braid group
       relation $\check{R}_{12} \check{R}_{23} \check{R}_{12} = \check{R}_{23} \check{R}_{12} \check{R}_{23}$
       (`braidR_braid_relation`).

-- Ref: [kassel1995] Kassel, Quantum Groups, GTM 155, Springer (1995), Ch. VII
-- Ref: [lusztig1993] Lusztig, Introduction to Quantum Groups, Birkhäuser (1993), Ch. 1 & Ch. 4
-- Ref: [kirillov-reshetikhin1989] Kirillov & Reshetikhin, Representations of the algebra U_q(sl(2)), q-orthogonal polynomials and invariants of links (1989)
-- Ref: [faddeev_kashaev1994] Faddeev & Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994) 427-434
-- Ref: [drinfeld1985] Drinfeld, Hopf algebras and the quantum Yang–Baxter equation, Sov. Math. Dokl. 32 (1985) 254-258
-- Ref: [jimbo1986] Jimbo, A q-difference analogue of U(g) and the Yang–Baxter equation, Lett. Math. Phys. 11 (1986) 247-252
-/

set_option autoImplicit false

namespace MathlibExt
namespace HasseSchmidtAndQDividedPowerRMatrix

open scoped BigOperators

/-! ## Section 1: Hasse–Schmidt Derivations & Power-Series Exponential Correspondence -/

/-- **Hasse–Schmidt Derivation** $D = (D^{(n)})_{n \ge 0}$ on a (possibly non-commutative)
`R`-algebra `A` over an arbitrary `[CommRing R]`: a sequence of `R`-linear maps with
$D^{(0)} = \mathrm{id}_A$ and generalized Leibniz rule
$D^{(n)}(a b) = \sum_{i + j = n} D^{(i)}(a)\,D^{(j)}(b)$ (**zero $1/n!$ denominators**). -/
@[ext]
structure HasseSchmidtDerivation (R A : Type*) [CommRing R] [Ring A] [Algebra R A] where
  /-- Degree-`n` divided-power differential operator $D^{(n)} : A \to_R A$. -/
  toFun : ℕ → (A →ₗ[R] A)
  /-- Zeroth operator is the identity: $D^{(0)} = \mathrm{id}_A$. -/
  map_zero_deg' : toFun 0 = LinearMap.id
  /-- Generalized Leibniz rule: $D^{(n)}(a b) = \sum_{(i, j) \in \mathrm{antidiag}(n)} D^{(i)}(a)\,D^{(j)}(b)$. -/
  leibniz' : ∀ (n : ℕ) (a b : A),
    toFun n (a * b) = ∑ ij ∈ Finset.antidiagonal n, toFun ij.1 a * toFun ij.2 b

namespace HasseSchmidtDerivation

section GeneralRing

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Zeroth linear map of a Hasse–Schmidt derivation is `LinearMap.id`. -/
@[simp]
theorem toFun_zero (D : HasseSchmidtDerivation R A) : D.toFun 0 = LinearMap.id :=
  D.map_zero_deg'

/-- Pointwise evaluation of $D^{(0)}$ is the identity on `A`. -/
@[simp]
theorem apply_zero (D : HasseSchmidtDerivation R A) (a : A) : D.toFun 0 a = a := by
  simp [D.map_zero_deg']

/-- Generalized Leibniz expansion of $D^{(n)}(a * b)$ over `Finset.antidiagonal n`. -/
theorem apply_mul (D : HasseSchmidtDerivation R A) (n : ℕ) (a b : A) :
    D.toFun n (a * b) = ∑ ij ∈ Finset.antidiagonal n, D.toFun ij.1 a * D.toFun ij.2 b :=
  D.leibniz' n a b

/-- **Constants vanish in positive degree (`char`-free):** $D^{(n)}(1) = 0$ for every $n > 0$
over **any** `[Ring A]` (including $\operatorname{char} A = 2$, proved by strong induction without
dividing by $2$). -/
theorem map_one_of_pos (D : HasseSchmidtDerivation R A) {n : ℕ} (hn : 0 < n) :
    D.toFun n 1 = 0 := by
  induction n using Nat.strong_induction_on with
  | h k ih =>
    have hk_ne : ((0, k) : ℕ × ℕ) ≠ (k, 0) := by
      intro heq
      exact Nat.ne_of_gt hn (Prod.mk.inj heq).1.symm
    let s : Finset (ℕ × ℕ) := {(0, k), (k, 0)}
    have hs : s ⊆ Finset.antidiagonal k := by
      intro p hp
      simp only [s, Finset.mem_insert, Finset.mem_singleton] at hp
      rcases hp with rfl | rfl <;> simp
    have hmul := D.apply_mul k 1 1
    rw [mul_one, ← Finset.sum_sdiff hs] at hmul
    have hmid :
        ∑ ij ∈ Finset.antidiagonal k \ s, D.toFun ij.1 1 * D.toFun ij.2 1 = 0 := by
      refine Finset.sum_eq_zero fun ij hij => ?_
      rcases ij with ⟨i, j⟩
      simp only [s, Finset.mem_sdiff, Finset.mem_antidiagonal, Finset.mem_insert,
        Finset.mem_singleton, Prod.mk.injEq, not_or, not_and] at hij
      have hi_pos : 0 < i := by omega
      have hi_lt : i < k := by omega
      rw [ih i hi_lt hi_pos, zero_mul]
    have hbdry :
        ∑ ij ∈ s, D.toFun ij.1 1 * D.toFun ij.2 1 = D.toFun k 1 + D.toFun k 1 := by
      dsimp only [s]
      rw [Finset.sum_pair hk_ne, D.apply_zero 1, one_mul, mul_one]
    rw [hmid, zero_add, hbdry] at hmul
    have hzero : 0 + D.toFun k 1 = D.toFun k 1 + D.toFun k 1 := by
      simpa only [zero_add] using hmul
    exact (add_right_cancel hzero).symm

/-- `R`-scalars vanish under $D^{(n)}$ for all $n > 0$: $D^{(n)}(\mathrm{algebraMap}(r)) = 0$. -/
@[simp]
theorem map_algebraMap_of_pos (D : HasseSchmidtDerivation R A) {n : ℕ} (hn : 0 < n) (r : R) :
    D.toFun n (algebraMap R A r) = 0 := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, D.map_one_of_pos hn, smul_zero]

/-- Degree-`1` component satisfies the classical non-commutative Leibniz rule
$D^{(1)}(a b) = a\,D^{(1)}(b) + D^{(1)}(a)\,b$. -/
theorem apply_one_deg (D : HasseSchmidtDerivation R A) (a b : A) :
    D.toFun 1 (a * b) = a * D.toFun 1 b + D.toFun 1 a * b := by
  have hanti : Finset.antidiagonal 1 = ({(0, 1), (1, 0)} : Finset (ℕ × ℕ)) := by
    ext ⟨i, j⟩
    simp only [Finset.mem_antidiagonal, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]
    omega
  rw [D.apply_mul 1 a b, hanti, Finset.sum_pair (by decide : ((0, 1) : ℕ × ℕ) ≠ (1, 0)),
    D.apply_zero, D.apply_zero]

/-- **Iterativity (`IsIterative`)** of a Hasse–Schmidt derivation:
$D^{(i)}(D^{(j)}(a)) = \binom{i + j}{i}\,D^{(i + j)}(a)$, the denominator-free divided-power
composition law replacing $\frac{D^i}{i!} \circ \frac{D^j}{j!} = \binom{i+j}{i} \frac{D^{i+j}}{(i+j)!}$
in arbitrary characteristic. -/
def IsIterative (D : HasseSchmidtDerivation R A) : Prop :=
  ∀ (i j : ℕ) (a : A), D.toFun i (D.toFun j a) = (Nat.choose (i + j) i) • D.toFun (i + j) a

/-- Linear-map composition form of `IsIterative`:
$D^{(i)} \circ_R D^{(j)} = \binom{i + j}{i}\,D^{(i + j)}$. -/
theorem comp_eq_of_isIterative {D : HasseSchmidtDerivation R A} (hD : D.IsIterative) (i j : ℕ) :
    D.toFun i ∘ₗ D.toFun j = (Nat.choose (i + j) i) • D.toFun (i + j) := by
  ext a
  exact hD i j a

end GeneralRing

section CommAlgebra

variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]

/-- First-order tangent component $D^{(1)}$ packaged as a genuine Mathlib `Derivation R A A`. -/
def firstOrderDerivation (D : HasseSchmidtDerivation R A) : Derivation R A A :=
  Derivation.mk' (D.toFun 1) fun a b => by
    rw [D.apply_one_deg a b, smul_eq_mul, smul_eq_mul, mul_comm b (D.toFun 1 a)]

/-- Evaluation of `firstOrderDerivation` agrees with $D^{(1)}$. -/
@[simp]
theorem firstOrderDerivation_apply (D : HasseSchmidtDerivation R A) (a : A) :
    D.firstOrderDerivation a = D.toFun 1 a := rfl

/-- **Divided-power exponential homomorphism (`toPowerSeriesHom`):** every Hasse–Schmidt
derivation $D$ on a commutative `R`-algebra `A` assembles into an `R`-algebra homomorphism
$a \mapsto \sum_{n \ge 0} D^{(n)}(a)\,t^n \in A[\![t]\!]$. -/
def toPowerSeriesHom (D : HasseSchmidtDerivation R A) : A →ₐ[R] PowerSeries A where
  toFun a := PowerSeries.mk fun n => D.toFun n a
  map_one' := PowerSeries.ext fun n => by
    rw [PowerSeries.coeff_mk, PowerSeries.coeff_one]
    split_ifs with hn
    · subst hn; exact D.apply_zero 1
    · exact D.map_one_of_pos (Nat.pos_of_ne_zero hn)
  map_mul' a b := PowerSeries.ext fun n => by
    simp only [PowerSeries.coeff_mk, PowerSeries.coeff_mul, D.apply_mul]
  map_zero' := PowerSeries.ext fun n => by
    simp only [PowerSeries.coeff_mk, map_zero]
  map_add' a b := PowerSeries.ext fun n => by
    simp only [PowerSeries.coeff_mk, map_add]
  commutes' r := PowerSeries.ext fun n => by
    rw [PowerSeries.coeff_mk, PowerSeries.algebraMap_apply, PowerSeries.coeff_C]
    split_ifs with hn
    · subst hn; exact D.apply_zero (algebraMap R A r)
    · exact D.map_algebraMap_of_pos (Nat.pos_of_ne_zero hn) r

/-- Degree-`n` coefficient of `D.toPowerSeriesHom a` is $D^{(n)}(a)$. -/
@[simp]
theorem coeff_toPowerSeriesHom (D : HasseSchmidtDerivation R A) (n : ℕ) (a : A) :
    PowerSeries.coeff n (D.toPowerSeriesHom a) = D.toFun n a := by
  simp [toPowerSeriesHom]

/-- Constant term of `D.toPowerSeriesHom` is the identity $\mathrm{constantCoeff}(\varphi_D(a)) = a$. -/
@[simp]
theorem constantCoeff_toPowerSeriesHom (D : HasseSchmidtDerivation R A) (a : A) :
    PowerSeries.constantCoeff (D.toPowerSeriesHom a) = a := by
  simp [toPowerSeriesHom]

/-- Linear tangent coefficient of `D.toPowerSeriesHom` recovers `D.firstOrderDerivation`. -/
theorem coeff_one_toPowerSeriesHom_eq_derivation (D : HasseSchmidtDerivation R A) (a : A) :
    PowerSeries.coeff 1 (D.toPowerSeriesHom a) = D.firstOrderDerivation a := by
  simp [toPowerSeriesHom, firstOrderDerivation]

/-- Inverse construction: any `R`-algebra homomorphism $\varphi : A \to_{\mathrm{Alg}[R]} A[\![t]\!]$
lifting $\mathrm{id}_A$ modulo $(t)$ defines a `HasseSchmidtDerivation R A` via
$D^{(n)}(a) = [t^n]\,\varphi(a)$. -/
noncomputable def ofPowerSeriesHom (φ : A →ₐ[R] PowerSeries A)
    (h0 : ∀ a, PowerSeries.constantCoeff (φ a) = a) : HasseSchmidtDerivation R A where
  toFun n :=
    { toFun := fun a => PowerSeries.coeff n (φ a)
      map_add' := fun a b => by rw [map_add, map_add]
      map_smul' := fun r a => by
        simp only [RingHom.id_apply]
        rw [Algebra.smul_def, map_mul, φ.commutes r, PowerSeries.algebraMap_apply,
          PowerSeries.coeff_C_mul, ← Algebra.smul_def] }
  map_zero_deg' := by
    ext a
    simpa [LinearMap.id_apply] using h0 a
  leibniz' n a b := by
    simp only [LinearMap.coe_mk, AddHom.coe_mk, map_mul, PowerSeries.coeff_mul]

/-- **Exact Hasse–Schmidt $\leftrightarrow$ Power-Series Homomorphism Correspondence:**
bijection between Hasse–Schmidt derivations $D = (D^{(n)})_{n \ge 0}$ on `A` and augmentation-preserving
`R`-algebra homomorphisms $A \to_{\mathrm{Alg}[R]} A[\![t]\!]$. -/
noncomputable def hasseSchmidtEquivPowerSeriesHom :
    HasseSchmidtDerivation R A ≃
      {φ : A →ₐ[R] PowerSeries A // ∀ a, PowerSeries.constantCoeff (φ a) = a} where
  toFun D := ⟨D.toPowerSeriesHom, D.constantCoeff_toPowerSeriesHom⟩
  invFun φ := ofPowerSeriesHom φ.1 φ.2
  left_inv D := by
    ext n a
    simp [ofPowerSeriesHom, toPowerSeriesHom]
  right_inv φ := by
    ext a : 2
    apply PowerSeries.ext
    intro n
    simp [ofPowerSeriesHom, toPowerSeriesHom]

end CommAlgebra

end HasseSchmidtDerivation

/-! ### Canonical Iterative Polynomial Hasse–Schmidt Derivation & Characteristic-`p` Separation -/

/-- Canonical Taylor / Hasse–Schmidt derivation on `Polynomial R` over any `[CommRing R]`,
acting on monomials by $D^{(n)}(X^m) = \binom{m}{n} X^{m - n}$. -/
noncomputable def polyTaylorHS (R : Type*) [CommRing R] : HasseSchmidtDerivation R (Polynomial R) where
  toFun := Polynomial.hasseDeriv
  map_zero_deg' := Polynomial.hasseDeriv_zero
  leibniz' := Polynomial.hasseDeriv_mul

/-- `polyTaylorHS R` is iterative ($D^{(i)} \circ D^{(j)} = \binom{i+j}{i} D^{(i+j)}$) over
**every** `[CommRing R]`, including rings of prime characteristic $p > 0$. -/
theorem polyTaylorHS_isIterative (R : Type*) [CommRing R] :
    (polyTaylorHS R).IsIterative := by
  intro i j f
  have h := LinearMap.congr_fun (Polynomial.hasseDeriv_comp (R := R) i j) f
  simpa [polyTaylorHS] using h

/-- Explicit action of `polyTaylorHS R` on powers $X^m$:
$D^{(n)}(X^m) = \binom{m}{n} \cdot X^{m - n}$ in `Polynomial R`. -/
theorem polyTaylorHS_X_pow (R : Type*) [CommRing R] (n m : ℕ) :
    (polyTaylorHS R).toFun n (Polynomial.X ^ m) =
      (Nat.choose m n : R) • Polynomial.X ^ (m - n) := by
  change Polynomial.hasseDeriv n (Polynomial.X ^ m) = _
  rw [← Polynomial.monomial_one_right_eq_X_pow, Polynomial.hasseDeriv_monomial, mul_one,
    ← Polynomial.C_mul_X_pow_eq_monomial, Algebra.smul_def]
  rfl

private theorem iterate_derivative_zero {R : Type*} [CommRing R] (k : ℕ) :
    (Polynomial.derivative^[k]) (0 : Polynomial R) = 0 := by
  induction k with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih, map_zero]

/-- **Characteristic-`p` separation (`D^{(p)}(X^p) = 1` vs `(d/dX)^p(X^p) = 0`):**
whenever $p > 0$ satisfies $(p : R) = 0$ in `[CommRing R]`, the Hasse–Schmidt operator extracts
the leading coefficient $D^{(p)}(X^p) = 1$, whereas both the first derivative and the $p$-fold
iterated ordinary derivative $(\frac{d}{dX})^p(X^p)$ vanish identically. -/
theorem polyTaylorHS_char_p_separation {R : Type*} [CommRing R] {p : ℕ}
    (hp : 0 < p) (hp0 : (p : R) = 0) :
    (polyTaylorHS R).toFun p (Polynomial.X ^ p) = 1 ∧
      Polynomial.derivative (Polynomial.X ^ p : Polynomial R) = 0 ∧
      (Polynomial.derivative^[p]) (Polynomial.X ^ p : Polynomial R) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [polyTaylorHS_X_pow, Nat.choose_self, Nat.sub_self, pow_zero, Nat.cast_one, one_smul]
  · rw [Polynomial.derivative_X_pow, hp0, map_zero, zero_mul]
  · cases p with
    | zero => omega
    | succ k =>
      have hderiv : Polynomial.derivative (Polynomial.X ^ (k + 1) : Polynomial R) = 0 := by
        rw [Polynomial.derivative_X_pow, hp0, map_zero, zero_mul]
      rw [Function.iterate_succ_apply, hderiv, iterate_derivative_zero]

/-- Over any nontrivial ring `[CommRing R] [Nontrivial R]` with $(p : R) = 0$ ($p > 0$),
$D^{(p)}(X^p) \ne (\frac{d}{dX})^p(X^p)$. -/
theorem polyTaylorHS_ne_iterated_derivative_of_char_p {R : Type*} [CommRing R] [Nontrivial R]
    {p : ℕ} (hp : 0 < p) (hp0 : (p : R) = 0) :
    (polyTaylorHS R).toFun p (Polynomial.X ^ p) ≠
      (Polynomial.derivative^[p]) (Polynomial.X ^ p : Polynomial R) := by
  obtain ⟨hhs, _, hit⟩ := polyTaylorHS_char_p_separation hp hp0
  rw [hhs, hit]
  exact one_ne_zero

/-! ## Section 2: `q`-Divided Powers, Braided `q`-Exponential / Weyl Shift, & Spin-$1/2$ `R`-Matrix -/

section QDividedPowers

variable {R : Type*} [CommRing R]

/-- Polynomial `q`-integer $[n]_q = \sum_{i = 0}^{n - 1} q^i \in R$ (zero `(q - 1)` division!). -/
def qInt (q : R) (n : ℕ) : R :=
  ∑ i ∈ Finset.range n, q ^ i

/-- Polynomial `q`-factorial $[n]_q! = \prod_{j = 0}^{n - 1} [j + 1]_q \in R$. -/
def qFact (q : R) (n : ℕ) : R :=
  ∏ j ∈ Finset.range n, qInt q (j + 1)

/-- Polynomial Gaussian `q`-binomial coefficient $\begin{bmatrix} n \\ k \end{bmatrix}_q \in R$,
defined by the denominator-free `q`-Pascal recurrence
$\begin{bmatrix} n + 1 \\ k + 1 \end{bmatrix}_q = \begin{bmatrix} n \\ k \end{bmatrix}_q + q^{k + 1} \begin{bmatrix} n \\ k + 1 \end{bmatrix}_q$. -/
def qBinom (q : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => qBinom q n k + q ^ (k + 1) * qBinom q n (k + 1)

/-- Boundary value $\begin{bmatrix} n \\ 0 \end{bmatrix}_q = 1$. -/
@[simp]
theorem qBinom_zero_right (q : R) (n : ℕ) : qBinom q n 0 = 1 := by
  cases n <;> rfl

/-- Vanishing $\begin{bmatrix} n \\ k \end{bmatrix}_q = 0$ for $n < k$. -/
theorem qBinom_of_lt (q : R) {n k : ℕ} (h : n < k) : qBinom q n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ m => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ m =>
      simp only [qBinom, ih (by omega : n < m), ih (by omega : n < m + 1), mul_zero, add_zero]

/-- Top boundary value $\begin{bmatrix} n \\ n \end{bmatrix}_q = 1$. -/
@[simp]
theorem qBinom_self (q : R) (n : ℕ) : qBinom q n n = 1 := by
  induction n with
  | zero => rfl
  | succ m ih =>
    simp only [qBinom, ih, qBinom_of_lt q (Nat.lt_succ_self m), mul_zero, add_zero]

/-- Step recurrence $[n + 1]_q = [n]_q + q^n$ for polynomial `q`-integers. -/
@[simp]
theorem qInt_succ (q : R) (n : ℕ) : qInt q (n + 1) = qInt q n + q ^ n :=
  Finset.sum_range_succ _ _

private theorem qInt_succ_left (q : R) (n : ℕ) : qInt q (n + 1) = 1 + q * qInt q n := by
  rw [qInt, Finset.sum_range_succ' (fun i => q ^ i), pow_zero, qInt, Finset.mul_sum, add_comm]
  congr 1
  refine Finset.sum_congr rfl fun k _ => by ring

/-- Step recurrence $[n + 1]_q! = [n]_q! \cdot [n + 1]_q$ for polynomial `q`-factorials. -/
@[simp]
theorem qFact_succ (q : R) (n : ℕ) : qFact q (n + 1) = qFact q n * qInt q (n + 1) :=
  Finset.prod_range_succ _ _

/-- Degree-`1` `q`-binomial equals `[n]_q`: $\begin{bmatrix} n \\ 1 \end{bmatrix}_q = \mathrm{qInt}\;q\;n$. -/
theorem qBinom_one_right (q : R) (n : ℕ) : qBinom q n 1 = qInt q n := by
  induction n with
  | zero => simp [qBinom, qInt]
  | succ m ih =>
    rw [qBinom, qBinom_zero_right, ih, pow_one, qInt_succ_left]

/-- Sub-diagonal `q`-binomial identity $\begin{bmatrix} n + 1 \\ n \end{bmatrix}_q = [n + 1]_q$. -/
theorem qBinom_succ_self (q : R) (n : ℕ) : qBinom q (n + 1) n = qInt q (n + 1) := by
  induction n with
  | zero => simp [qBinom, qInt]
  | succ m ih =>
    rw [qBinom, ih, qBinom_self, mul_one, ← qInt_succ]

/-- Classical limit $q = 1$: $\begin{bmatrix} n \\ k \end{bmatrix}_1 = \binom{n}{k}$ in `R`. -/
theorem qBinom_at_one (n k : ℕ) : qBinom (1 : R) n k = (Nat.choose n k : R) := by
  induction n generalizing k with
  | zero =>
    cases k <;> simp [qBinom]
  | succ m ih =>
    cases k with
    | zero => simp [qBinom]
    | succ j =>
      simp only [qBinom, one_pow, one_mul, ih, Nat.choose_succ_succ, Nat.cast_add]

/-- Addition law for polynomial `q`-integers: $[a + b]_q = [a]_q + q^a\,[b]_q$. -/
theorem qInt_add (q : R) (a b : ℕ) : qInt q (a + b) = qInt q a + q ^ a * qInt q b := by
  induction b with
  | zero => simp [qInt]
  | succ m ih =>
    rw [Nat.add_succ, qInt_succ, ih, qInt_succ, pow_add]
    ring

/-- **Denominator-free `q`-factorial clearing identity:** for all $k \le n$ in any `[CommRing R]`,
$\begin{bmatrix} n \\ k \end{bmatrix}_q [k]_q!\,[n - k]_q! = [n]_q!$ (holding unconditionally even
when $[j]_q = 0$ at roots of unity or in positive characteristic). -/
theorem qBinom_mul_qFact_mul_qFact (q : R) {n k : ℕ} (hk : k ≤ n) :
    qBinom q n k * qFact q k * qFact q (n - k) = qFact q n := by
  induction n generalizing k with
  | zero =>
    have hk0 : k = 0 := Nat.eq_zero_of_le_zero hk
    subst hk0
    simp [qBinom, qFact]
  | succ m ih =>
    cases k with
    | zero =>
      simp [qBinom, qFact]
    | succ j =>
      rcases eq_or_lt_of_le hk with htop | hlt
      · injection htop with hjm
        subst hjm
        simp [qFact]
      · have hjm : j ≤ m := by omega
        have hj1m : j + 1 ≤ m := by omega
        have hsub : m + 1 - (j + 1) = m - j := by omega
        have hsub_succ : m - j = (m - (j + 1)) + 1 := by omega
        rw [qBinom, hsub, add_mul, add_mul]
        have term1 :
            qBinom q m j * qFact q (j + 1) * qFact q (m - j) =
              qFact q m * qInt q (j + 1) := by
          rw [qFact_succ q j]
          calc qBinom q m j * (qFact q j * qInt q (j + 1)) * qFact q (m - j)
              = (qBinom q m j * qFact q j * qFact q (m - j)) * qInt q (j + 1) := by ring
            _ = qFact q m * qInt q (j + 1) := by rw [ih hjm]
        have term2 :
            q ^ (j + 1) * qBinom q m (j + 1) * qFact q (j + 1) * qFact q (m - j) =
              qFact q m * (q ^ (j + 1) * qInt q (m - j)) := by
          conv_lhs => rw [hsub_succ, qFact_succ q (m - (j + 1)), ← hsub_succ]
          calc q ^ (j + 1) * qBinom q m (j + 1) * qFact q (j + 1) *
                  (qFact q (m - (j + 1)) * qInt q (m - j))
              = (qBinom q m (j + 1) * qFact q (j + 1) * qFact q (m - (j + 1))) *
                  (q ^ (j + 1) * qInt q (m - j)) := by ring
            _ = qFact q m * (q ^ (j + 1) * qInt q (m - j)) := by rw [ih hj1m]
        rw [term1, term2, ← mul_add, ← qInt_add, show j + 1 + (m - j) = m + 1 by omega,
          ← qFact_succ]

/-- **Lusztig / Kirillov–Reshetikhin `q`-Divided Power Family** $(X^{(n)})_{n \ge 0}$ in an
`R`-algebra `A` at parameter `q : R`, replacing $X^n / [n]_q!$ by the denominator-free law
$X^{(0)} = 1$ and $X^{(i)} X^{(j)} = \begin{bmatrix} i + j \\ i \end{bmatrix}_q X^{(i + j)}$. -/
structure QDividedPowerFamily (R A : Type*) [CommRing R] [Ring A] [Algebra R A] (q : R) where
  /-- Degree-`n` `q`-divided power $X^{(n)} \in A$. -/
  dp : ℕ → A
  /-- Zeroth `q`-divided power is $1$. -/
  dp_zero : dp 0 = 1
  /-- `q`-divided-power product law $X^{(i)} X^{(j)} = \begin{bmatrix} i + j \\ i \end{bmatrix}_q X^{(i + j)}$. -/
  dp_mul : ∀ (i j : ℕ), dp i * dp j = qBinom q (i + j) i • dp (i + j)

/-- In **every** `QDividedPowerFamily`, the ordinary $n$-th power of the degree-$1$ generator
satisfies $(X^{(1)})^n = [n]_q!\,X^{(n)}$ without assuming invertibility of $[n]_q!$. -/
theorem dp_one_pow_eq_qFact_smul {A : Type*} [Ring A] [Algebra R A] {q : R}
    (X : QDividedPowerFamily R A q) (n : ℕ) :
    X.dp 1 ^ n = qFact q n • X.dp n := by
  induction n with
  | zero =>
    simp [qFact, X.dp_zero]
  | succ m ih =>
    rw [pow_succ, ih, smul_mul_assoc, X.dp_mul m 1, smul_smul, qBinom_succ_self, ← qFact_succ]

private theorem mul_pow_q_comm {A : Type*} [Ring A] [Algebra R A] {q : R} {x y : A}
    (hyx : y * x = q • (x * y)) (k : ℕ) :
    y * x ^ k = (q ^ k) • (x ^ k * y) := by
  induction k with
  | zero => simp
  | succ m ih =>
    calc y * x ^ (m + 1)
        = (y * x ^ m) * x := by rw [pow_succ, mul_assoc]
      _ = (q ^ m) • (x ^ m * (y * x)) := by rw [ih, smul_mul_assoc, mul_assoc]
      _ = (q ^ m) • (x ^ m * (q • (x * y))) := by rw [hyx]
      _ = (q ^ (m + 1)) • (x ^ (m + 1) * y) := by
          rw [mul_smul_comm, smul_smul, ← pow_succ, ← mul_assoc, ← pow_succ]

/-- **Potter's Non-Commutative `q`-Binomial Theorem (`[CommRing R]`, `[Ring A]`):**
if $y x = q \cdot x y$ in `A`, then
$(x + y)^n = \sum_{k = 0}^n \begin{bmatrix} n \\ k \end{bmatrix}_q x^k y^{n - k}$. -/
theorem q_binomial_braided_pow {A : Type*} [Ring A] [Algebra R A] {q : R} {x y : A}
    (hyx : y * x = q • (x * y)) (n : ℕ) :
    (x + y) ^ n = ∑ k ∈ Finset.range (n + 1), qBinom q n k • (x ^ k * y ^ (n - k)) := by
  induction n with
  | zero => simp [qBinom]
  | succ m ih =>
    rw [pow_succ', ih, add_mul, Finset.mul_sum, Finset.mul_sum]
    have hx_sum :
        (∑ k ∈ Finset.range (m + 1), x * (qBinom q m k • (x ^ k * y ^ (m - k)))) =
          ∑ k ∈ Finset.range (m + 1), qBinom q m k • (x ^ (k + 1) * y ^ (m - k)) := by
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [mul_smul_comm, ← mul_assoc, ← pow_succ']
    have hy_sum :
        (∑ k ∈ Finset.range (m + 1), y * (qBinom q m k • (x ^ k * y ^ (m - k)))) =
          ∑ k ∈ Finset.range (m + 1),
            (q ^ k * qBinom q m k) • (x ^ k * y ^ (m + 1 - k)) := by
      refine Finset.sum_congr rfl fun k hk => ?_
      have hkm : k ≤ m := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
      have hsub : m + 1 - k = m - k + 1 := by omega
      rw [mul_smul_comm, ← mul_assoc, mul_pow_q_comm hyx k, smul_mul_assoc, mul_assoc,
        ← pow_succ', hsub, smul_smul, mul_comm (qBinom q m k) (q ^ k)]
    rw [hx_sum, hy_sum]
    rw [Finset.sum_range_succ (fun k => qBinom q m k • (x ^ (k + 1) * y ^ (m - k))),
      Finset.sum_range_succ' (fun k => (q ^ k * qBinom q m k) • (x ^ k * y ^ (m + 1 - k)))]
    simp only [Nat.sub_self, pow_zero, mul_one, one_mul, qBinom_self, qBinom_zero_right, one_smul]
    symm
    rw [Finset.sum_range_succ (fun k => qBinom q (m + 1) k • (x ^ k * y ^ (m + 1 - k))),
      Finset.sum_range_succ' (fun k => qBinom q (m + 1) k • (x ^ k * y ^ (m + 1 - k)))]
    simp only [Nat.sub_self, pow_zero, mul_one, one_mul, qBinom_self, qBinom_zero_right, one_smul]
    have hmid :
        (∑ k ∈ Finset.range m, qBinom q (m + 1) (k + 1) • (x ^ (k + 1) * y ^ (m + 1 - (k + 1)))) =
          (∑ k ∈ Finset.range m, qBinom q m k • (x ^ (k + 1) * y ^ (m - k))) +
            ∑ k ∈ Finset.range m,
              (q ^ (k + 1) * qBinom q m (k + 1)) • (x ^ (k + 1) * y ^ (m + 1 - (k + 1))) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Nat.succ_sub_succ_eq_sub, qBinom, add_smul]
    rw [hmid]
    abel

/-- **Denominator-Free Braided `q`-Exponential Cauchy Law (`q_divided_power_braided_binomial`):**
for any two `q`-divided-power families `X, Y` in `A` whose degree-$1$ generators satisfy
$Y^{(1)} X^{(1)} = q \cdot X^{(1)} Y^{(1)}$,
$$(X^{(1)} + Y^{(1)})^n = [n]_q! \cdot \sum_{k = 0}^n X^{(k)}\,Y^{(n - k)}$$
holds unconditionally over **every** `[CommRing R]` (recovering $\exp_q(X + Y) = \exp_q(X)\exp_q(Y)$
without dividing by $[n]_q!$). -/
theorem q_divided_power_braided_binomial {A : Type*} [Ring A] [Algebra R A] {q : R}
    (X Y : QDividedPowerFamily R A q) (hyx : Y.dp 1 * X.dp 1 = q • (X.dp 1 * Y.dp 1)) (n : ℕ) :
    (X.dp 1 + Y.dp 1) ^ n =
      qFact q n • ∑ k ∈ Finset.range (n + 1), X.dp k * Y.dp (n - k) := by
  rw [q_binomial_braided_pow hyx n, Finset.smul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [dp_one_pow_eq_qFact_smul X k, dp_one_pow_eq_qFact_smul Y (n - k),
    smul_mul_assoc, mul_smul_comm, smul_smul, smul_smul, qBinom_mul_qFact_mul_qFact q hkn]

/-! ### Non-Commutative Weyl `q`-Pochhammer Shift & Cyclic Period Closure (`↔ CyclicDilogPentagon`) -/

/-- Ordered finite `q`-Pochhammer product $(x; q)_m = \prod_{k = 0}^{m - 1} (1 - q^k x)$ in any
(possibly non-commutative) `R`-algebra `A`, giving the division-free `[CommRing R]` operator core
of the finite quantum dilogarithm. -/
def qPochhammerRing {A : Type*} [Ring A] [Algebra R A] (q : R) (x : A) : ℕ → A
  | 0 => 1
  | m + 1 => qPochhammerRing q x m * (1 - (q ^ m) • x)

/-- **Non-commutative `q`-Pochhammer telescoping shift law** (lifting `cyclicDenom_shift_factor`
from `[Field K]` to any `[CommRing R]` and non-commutative `[Ring A] [Algebra R A]`):
$(1 - x)\,(q x; q)_m = (x; q)_m\,(1 - q^m x)$. -/
theorem qPochhammerRing_shift_factor {A : Type*} [Ring A] [Algebra R A]
    (q : R) (x : A) (m : ℕ) :
    (1 - x) * qPochhammerRing q (q • x) m = qPochhammerRing q x m * (1 - (q ^ m) • x) := by
  induction m with
  | zero => simp [qPochhammerRing]
  | succ k ih =>
    calc (1 - x) * qPochhammerRing q (q • x) (k + 1)
        = ((1 - x) * qPochhammerRing q (q • x) k) * (1 - (q ^ k) • (q • x)) := by
            simp only [qPochhammerRing, mul_assoc]
      _ = (qPochhammerRing q x k * (1 - (q ^ k) • x)) * (1 - (q ^ (k + 1)) • x) := by
            rw [ih, smul_smul, ← pow_succ]
      _ = qPochhammerRing q x (k + 1) * (1 - (q ^ (k + 1)) • x) := rfl

/-- **Finite Weyl-algebra conjugation shift:** if $u \in A^\times$ and $v \in A$ satisfy the
`q`-Weyl relation $u v = q \cdot v u$ (the non-commutative Weyl pair of Faddeev–Kashaev's
pentagon), then conjugating $(v; q)_m$ by $u$ shifts the argument to $(q v; q)_m$:
$u\,(v; q)_m\,u^{-1} = (q v; q)_m$. -/
theorem weyl_conj_qPochhammerRing {A : Type*} [Ring A] [Algebra R A] {q : R}
    (u : Aˣ) (v : A) (huv : (u : A) * v = q • (v * (u : A))) (m : ℕ) :
    (u : A) * qPochhammerRing q v m * (↑u⁻¹ : A) = qPochhammerRing q (q • v) m := by
  have hv : (u : A) * v * (↑u⁻¹ : A) = q • v := by
    rw [huv, smul_mul_assoc, mul_assoc, Units.mul_inv, mul_one]
  induction m with
  | zero =>
    simp [qPochhammerRing]
  | succ k ih =>
    have hfactor :
        (u : A) * (1 - (q ^ k) • v) * (↑u⁻¹ : A) = 1 - (q ^ k) • (q • v) := by
      rw [mul_sub, sub_mul, mul_one, Units.mul_inv, mul_smul_comm, smul_mul_assoc, hv]
    calc (u : A) * (qPochhammerRing q v k * (1 - (q ^ k) • v)) * (↑u⁻¹ : A)
        = ((u : A) * qPochhammerRing q v k * (↑u⁻¹ : A)) *
            ((u : A) * (1 - (q ^ k) • v) * (↑u⁻¹ : A)) := by
            simp only [mul_assoc, Units.inv_mul_cancel_left]
      _ = qPochhammerRing q (q • v) k * (1 - (q ^ k) • (q • v)) := by
            rw [ih, hfactor]

/-- **Cyclic Weyl centralizer at root-of-unity pentagon closure:** whenever $(q v; q)_N = (v; q)_N$
(the $N$-periodic cyclic quantum dilogarithm closure at $q^N = 1$), $u$ commutes with $(v; q)_N$:
$u\,(v; q)_N = (v; q)_N\,u$. -/
theorem weyl_comm_qPochhammerRing_of_periodic {A : Type*} [Ring A] [Algebra R A] {q : R}
    (u : Aˣ) (v : A) (huv : (u : A) * v = q • (v * (u : A))) {N : ℕ}
    (hper : qPochhammerRing q (q • v) N = qPochhammerRing q v N) :
    (u : A) * qPochhammerRing q v N = qPochhammerRing q v N * (u : A) := by
  have hconj := weyl_conj_qPochhammerRing u v huv N
  rw [hper] at hconj
  calc (u : A) * qPochhammerRing q v N
      = ((u : A) * qPochhammerRing q v N * (↑u⁻¹ : A)) * (u : A) := by
          simp [mul_assoc]
    _ = qPochhammerRing q v N * (u : A) := by rw [hconj]

/-! ### Balanced Chebyshev `λ`-Integers & `QDividedPowerFamily` Bridge (`qou-dk7p`) -/

/-- Balanced Chebyshev / quantum-integer sequence $[n]_t^{\mathrm{bal}}$ in `[CommRing R]`
generated by $t = \lambda + \lambda^{-1}$:
$B_0(t) = 0$, $B_1(t) = 1$, $B_{n+2}(t) = t\,B_{n+1}(t) - B_n(t)$. -/
def qIntBal (t : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => t * qIntBal t (n + 1) - qIntBal t n

/-- Balanced factorial $[n]_t^{\mathrm{bal}}! = \prod_{k = 1}^n B_k(t)$ in `[CommRing R]`. -/
def qFactBal (t : R) : ℕ → R
  | 0 => 1
  | n + 1 => qFactBal t n * qIntBal t (n + 1)

/-- Triangular shift exponent $\binom{n}{2} = 0 + 1 + \dots + (n - 1)$. -/
def triShift : ℕ → ℕ
  | 0 => 0
  | n + 1 => triShift n + n

/-- **Square-root-free & division-free Chebyshev-to-`qInt` identity (`lam_pow_mul_qIntBal_eq_qInt`):**
For any $\lambda, \lambda^{-1} \in R$ with $\lambda \cdot \lambda^{-1} = 1$ and $t = \lambda + \lambda^{-1}$,
$$\lambda^n\,[n + 1]_\lambda^{\mathrm{bal}} = \mathrm{qInt}\,(\lambda^2)\,(n + 1)$$
holds unconditionally in `[CommRing R]` for all $n \in \mathbb{N}$. -/
theorem lam_pow_mul_qIntBal_eq_qInt {lam lami : R} (hli : lam * lami = 1) :
    ∀ n : ℕ, lam ^ n * qIntBal (lam + lami) (n + 1) = qInt (lam ^ 2) (n + 1)
  | 0 => by simp [qIntBal, qInt]
  | 1 => by
    rw [qInt_succ, qInt_succ]
    simp only [qIntBal, qInt, Finset.sum_range_zero, pow_zero, pow_one]
    linear_combination hli
  | m + 2 => by
    have ih1 := lam_pow_mul_qIntBal_eq_qInt hli (m + 1)
    have ih0 := lam_pow_mul_qIntBal_eq_qInt hli m
    have hstep : qInt (lam ^ 2) (m + 2) = qInt (lam ^ 2) (m + 1) + (lam ^ 2) ^ (m + 1) :=
      qInt_succ (lam ^ 2) (m + 1)
    have hstep2 : qInt (lam ^ 2) (m + 3) = qInt (lam ^ 2) (m + 2) + (lam ^ 2) ^ (m + 2) :=
      qInt_succ (lam ^ 2) (m + 2)
    change lam ^ (m + 2) * ((lam + lami) * qIntBal (lam + lami) (m + 2) -
      qIntBal (lam + lami) (m + 1)) = qInt (lam ^ 2) (m + 3)
    calc lam ^ (m + 2) * ((lam + lami) * qIntBal (lam + lami) (m + 2) -
            qIntBal (lam + lami) (m + 1))
        = (lam ^ 2 + lam * lami) * (lam ^ (m + 1) * qIntBal (lam + lami) (m + 2)) -
            lam ^ 2 * (lam ^ m * qIntBal (lam + lami) (m + 1)) := by ring
      _ = (lam ^ 2 + 1) * qInt (lam ^ 2) (m + 2) - lam ^ 2 * qInt (lam ^ 2) (m + 1) := by
            rw [hli, ih1, ih0]
      _ = qInt (lam ^ 2) (m + 3) := by
            rw [hstep2, hstep]; ring

/-- **Factorial bridge $\lambda^{\binom{n}{2}} [n]_\lambda^{\mathrm{bal}}! = [n]_{\lambda^2}!$:** -/
theorem lam_triShift_mul_qFactBal_eq_qFact {lam lami : R} (hli : lam * lami = 1) (n : ℕ) :
    lam ^ triShift n * qFactBal (lam + lami) n = qFact (lam ^ 2) n := by
  induction n with
  | zero => simp [triShift, qFactBal, qFact]
  | succ m ih =>
    rw [triShift, pow_add, qFactBal, qFact_succ]
    calc (lam ^ triShift m * lam ^ m) * (qFactBal (lam + lami) m * qIntBal (lam + lami) (m + 1))
        = (lam ^ triShift m * qFactBal (lam + lami) m) *
            (lam ^ m * qIntBal (lam + lami) (m + 1)) := by ring
      _ = qFact (lam ^ 2) m * qInt (lam ^ 2) (m + 1) := by
            rw [ih, lam_pow_mul_qIntBal_eq_qInt hli m]

/-- **Balanced `λ`-divided powers are natively `QDividedPowerFamily` at `q = λ²`:**
In any `QDividedPowerFamily R A (lam ^ 2)`, the $n$-th power of the degree-$1$ generator satisfies
$(X^{(1)})^n = (\lambda^{\binom{n}{2}}\,[n]_\lambda^{\mathrm{bal}}!) \cdot X^{(n)}$ with zero
division by $[n]_\lambda^{\mathrm{bal}}!$ and zero square roots; at the classical fibre $\lambda = 1$
($t = 2$), $[n]_2^{\mathrm{bal}} = n$ recovers `HurwitzSeries R`. -/
theorem dp_one_pow_eq_qFactBal_smul {A : Type*} [Ring A] [Algebra R A] {lam lami : R}
    (hli : lam * lami = 1) (X : QDividedPowerFamily R A (lam ^ 2)) (n : ℕ) :
    X.dp 1 ^ n = (lam ^ triShift n * qFactBal (lam + lami) n) • X.dp n := by
  rw [lam_triShift_mul_qFactBal_eq_qFact hli n]
  exact dp_one_pow_eq_qFact_smul X n

end QDividedPowers

/-! ### Spin-$1/2$ ($V_1 \otimes V_1$) Kirillov–Reshetikhin / Drinfeld–Jimbo Universal `R`-Matrix -/

section SpinHalfUniversalRMatrix

variable {R : Type*} [CommRing R]

/-- Nilpotent $E \otimes F$ generator on $V_1 \otimes V_1 \cong R^{\mathrm{Fin}\,2 \times \mathrm{Fin}\,2}$,
mapping $(1, 0) \mapsto (0, 1)$ (i.e. $v_- \otimes v_+ \mapsto v_+ \otimes v_-$). -/
def spinHalfEF : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  Matrix.of fun a b => if a = (0, 1) ∧ b = (1, 0) then 1 else 0

/-- Square-zero nilpotence $(E \otimes F)^2 = 0$ on $V_1 \otimes V_1$. -/
theorem spinHalfEF_mul_self :
    (spinHalfEF : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) * spinHalfEF = 0 := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [spinHalfEF, Matrix.mul_apply]

/-- Explicit `QDividedPowerFamily` instance for $(E \otimes F)^{(n)}$ on $V_1 \otimes V_1$ over
**any** `[CommRing R]`: $(E \otimes F)^{(0)} = I$, $(E \otimes F)^{(1)} = E \otimes F$, and
$(E \otimes F)^{(n)} = 0$ for $n \ge 2$ (requiring zero $1/[n]_q!$ division). -/
def spinHalfEFDividedPower (q : R) :
    QDividedPowerFamily R (Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) q where
  dp
    | 0 => 1
    | 1 => spinHalfEF
    | _ + 2 => 0
  dp_zero := rfl
  dp_mul i j := by
    match i, j with
    | 0, j => simp [qBinom_zero_right]
    | 1, 0 => simp [qBinom_self]
    | 1, 1 => simp [spinHalfEF_mul_self]
    | 1, k + 2 =>
      rw [show 1 + (k + 2) = (k + 1) + 2 by omega]
      simp
    | k + 2, j =>
      rw [show k + 2 + j = (k + j) + 2 by omega]
      simp

/-- Square-root-free Cartan factor $\Theta(u) = u^{H \otimes H} = \mathrm{diag}(u, u^{-1}, u^{-1}, u)$
for $u \in R^\times$ (with $q = u^2$, so $q^{H \otimes H / 2} = u^{H \otimes H}$ needs **zero**
square roots or denominators). -/
def spinHalfCartan (u : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  Matrix.of fun a b =>
    if a = b then (if a.1 = a.2 then (u : R) else (↑u⁻¹ : R)) else 0

/-- Auxiliary polynomial presentation of the $4 \times 4$ spin-$1/2$ universal $R$-matrix in
variables $(u, u^{-1}) \in R \times R$. -/
def spinHalfRMatrixAux (u ui : R) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  Matrix.of fun a b =>
    if a = b then (if a.1 = a.2 then u else ui)
    else if a = (0, 1) ∧ b = (1, 0) then u - ui ^ 3
    else 0

/-- **Spin-$1/2$ Kirillov–Reshetikhin / Drinfeld–Jimbo Universal `R`-Matrix** over `[CommRing R]`
($u \in R^\times$, $q = u^2$):
$$R(u) = u^{H \otimes H}\,\bigl(1 + (u^2 - u^{-2})\,E \otimes F\bigr).$$ -/
def spinHalfRMatrix (u : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  spinHalfCartan u * (1 + ((u : R) ^ 2 - (↑u⁻¹ : R) ^ 2) • spinHalfEF)

/-- `spinHalfRMatrix u` coincides with its `q`-divided-power exponential truncation
$u^{H \otimes H} \sum_{n < 2} (q - q^{-1})^n (E \otimes F)^{(n)}$ for $q = u^2$. -/
theorem spinHalfRMatrix_eq_cartan_mul_qExp (u : Rˣ) :
    spinHalfRMatrix u =
      spinHalfCartan u *
        ∑ n ∈ Finset.range 2,
          ((u : R) ^ 2 - (↑u⁻¹ : R) ^ 2) ^ n •
            (spinHalfEFDividedPower ((u : R) ^ 2)).dp n := by
  rw [Finset.sum_range_succ, Finset.sum_range_one]
  simp [spinHalfRMatrix, spinHalfEFDividedPower]

/-- Entrywise identification: `spinHalfRMatrix u = spinHalfRMatrixAux u u⁻¹` with diagonal
$(u, u^{-1}, u^{-1}, u)$ and upper-triangular off-diagonal entry $u^{-1}(u^2 - u^{-2}) = u - u^{-3}$. -/
theorem spinHalfRMatrix_eq_aux (u : Rˣ) :
    spinHalfRMatrix u = spinHalfRMatrixAux (u : R) (↑u⁻¹ : R) := by
  have hu : (u : R) * (↑u⁻¹ : R) = 1 := u.mul_inv
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [spinHalfRMatrix, spinHalfCartan, spinHalfEF, spinHalfRMatrixAux, Matrix.mul_apply,
      Fintype.sum_prod_type, Fin.sum_univ_two, Prod.ext_iff]
  all_goals first | ring1 | linear_combination (u : R) * hu

/-- Explicit right-inverse law: $R(u)\,R(u^{-1}) = I_4$ over **every** `[CommRing R]`. -/
theorem spinHalfRMatrix_mul_inv (u : Rˣ) :
    spinHalfRMatrix u * spinHalfRMatrix u⁻¹ = 1 := by
  have hu : (u : R) * (↑u⁻¹ : R) = 1 := u.mul_inv
  rw [spinHalfRMatrix_eq_aux u, spinHalfRMatrix_eq_aux u⁻¹, inv_inv]
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [spinHalfRMatrixAux, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Prod.ext_iff]
  all_goals
    first
    | ring1
    | linear_combination hu
    | linear_combination -((u : R) ^ 2 + (↑u⁻¹ : R) ^ 2) * hu

/-- Explicit left-inverse law: $R(u^{-1})\,R(u) = I_4$ over **every** `[CommRing R]`. -/
theorem spinHalfRMatrix_inv_mul (u : Rˣ) :
    spinHalfRMatrix u⁻¹ * spinHalfRMatrix u = 1 := by
  simpa only [inv_inv] using spinHalfRMatrix_mul_inv u⁻¹

/-- `spinHalfRMatrix u` packaged as a two-sided unit in `(Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R)ˣ`. -/
def spinHalfRMatrixUnit (u : Rˣ) : (Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R)ˣ where
  val := spinHalfRMatrix u
  inv := spinHalfRMatrix u⁻¹
  val_inv := spinHalfRMatrix_mul_inv u
  inv_val := spinHalfRMatrix_inv_mul u

/-- `spinHalfRMatrix u` is a unit over **every** `[CommRing R]`. -/
theorem isUnit_spinHalfRMatrix (u : Rˣ) : IsUnit (spinHalfRMatrix u) :=
  (spinHalfRMatrixUnit u).isUnit

/-- Three-fold tensor embedding $M_{12} = M \otimes \mathrm{id}$ on $V_1^{\otimes 3}$. -/
def r12 (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) R :=
  Matrix.of fun a b => M (a.1, a.2.1) (b.1, b.2.1) * if a.2.2 = b.2.2 then 1 else 0

/-- Three-fold tensor embedding $M_{13}$ acting on factors $1$ and $3$ of $V_1^{\otimes 3}$. -/
def r13 (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) R :=
  Matrix.of fun a b => M (a.1, a.2.2) (b.1, b.2.2) * if a.2.1 = b.2.1 then 1 else 0

/-- Three-fold tensor embedding $M_{23} = \mathrm{id} \otimes M$ on $V_1^{\otimes 3}$. -/
def r23 (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) R :=
  Matrix.of fun a b => (if a.1 = b.1 then 1 else 0) * M (a.2.1, a.2.2) (b.2.1, b.2.2)

set_option maxHeartbeats 2000000 in
/-- **Quantum Yang–Baxter Equation (`QYBE`) over arbitrary `[CommRing R]`:**
$$R_{12}(u)\,R_{13}(u)\,R_{23}(u) = R_{23}(u)\,R_{13}(u)\,R_{12}(u)$$
in `Matrix (Fin 2 × Fin 2 × Fin 2) (Fin 2 × Fin 2 × Fin 2) R` (zero denominators, valid in
every characteristic and at roots of unity). -/
theorem spinHalfRMatrix_yang_baxter (u : Rˣ) :
    r12 (spinHalfRMatrix u) * r13 (spinHalfRMatrix u) * r23 (spinHalfRMatrix u) =
      r23 (spinHalfRMatrix u) * r13 (spinHalfRMatrix u) * r12 (spinHalfRMatrix u) := by
  have hu : (u : R) * (↑u⁻¹ : R) = 1 := u.mul_inv
  rw [spinHalfRMatrix_eq_aux u]
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [r12, r13, r23, spinHalfRMatrixAux, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Prod.ext_iff]
  all_goals
    first
    | ring1
    | linear_combination ((u : R) * (↑u⁻¹ : R) ^ 2 - (↑u⁻¹ : R) ^ 5) * hu
    | linear_combination ((↑u⁻¹ : R) ^ 5 - (u : R) * (↑u⁻¹ : R) ^ 2) * hu

/-- Tensor flip $P(e_i \otimes e_j) = e_j \otimes e_i$ on $V_1 \otimes V_1$. -/
def tensorSwap : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  Matrix.of fun a b => if a = (b.2, b.1) then 1 else 0

/-- Braided $R$-matrix $\check{R}(u) = P \cdot R(u)$ on $V_1 \otimes V_1$. -/
def braidR (u : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  tensorSwap * spinHalfRMatrix u

/-- Rescaled Hecke generator $T(u) = u \cdot \check{R}(u)$ (with $q = u^2$, $q^{-1} = u^{-2}$). -/
def heckeT (u : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  (u : R) • braidR u

/-- **Braided quadratic eigenvalue relation:**
$(\check{R}(u) - u \cdot I_4)(\check{R}(u) + u^{-3} \cdot I_4) = 0$ over **any** `[CommRing R]`. -/
theorem braidR_quadratic (u : Rˣ) :
    (braidR u - (u : R) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R)) *
      (braidR u + ((↑u⁻¹ : R) ^ 3) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R)) = 0 := by
  have hu : (u : R) * (↑u⁻¹ : R) = 1 := u.mul_inv
  unfold braidR
  rw [spinHalfRMatrix_eq_aux u]
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [tensorSwap, spinHalfRMatrixAux, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Prod.ext_iff]
  all_goals
    first
    | ring1
    | linear_combination -((↑u⁻¹ : R) ^ 2) * hu

/-- **Rescaled Iwahori–Hecke quadratic relation ($q = u^2$, $q^{-1} = u^{-2}$):**
$(T(u) - q \cdot I_4)(T(u) + q^{-1} \cdot I_4) = 0$ over **any** `[CommRing R]`. -/
theorem heckeT_quadratic (u : Rˣ) :
    (heckeT u - ((u : R) ^ 2) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R)) *
      (heckeT u + ((↑u⁻¹ : R) ^ 2) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R)) = 0 := by
  have h1 :
      heckeT u - ((u : R) ^ 2) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) =
        (u : R) • (braidR u - (u : R) • 1) := by
    rw [heckeT, smul_sub, smul_smul, sq]
  have h2 :
      heckeT u + ((↑u⁻¹ : R) ^ 2) • (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) =
        (u : R) • (braidR u + ((↑u⁻¹ : R) ^ 3) • 1) := by
    have hu3 : (u : R) * (↑u⁻¹ : R) ^ 3 = (↑u⁻¹ : R) ^ 2 := by
      linear_combination (↑u⁻¹ : R) ^ 2 * u.mul_inv
    rw [heckeT, smul_add, smul_smul, hu3]
  rw [h1, h2, smul_mul_assoc, mul_smul_comm, braidR_quadratic u, smul_zero, smul_zero]

set_option maxHeartbeats 2000000 in
/-- **Artin Braid Relation (`B₃`) for `braidR u` over arbitrary `[CommRing R]`:**
$$\check{R}_{12}(u)\,\check{R}_{23}(u)\,\check{R}_{12}(u) =
  \check{R}_{23}(u)\,\check{R}_{12}(u)\,\check{R}_{23}(u).$$ -/
theorem braidR_braid_relation (u : Rˣ) :
    r12 (braidR u) * r23 (braidR u) * r12 (braidR u) =
      r23 (braidR u) * r12 (braidR u) * r23 (braidR u) := by
  have hu : (u : R) * (↑u⁻¹ : R) = 1 := u.mul_inv
  unfold braidR
  rw [spinHalfRMatrix_eq_aux u]
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [r12, r23, tensorSwap, spinHalfRMatrixAux, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Prod.ext_iff]
  all_goals
    first
    | ring1
    | linear_combination ((u : R) * (↑u⁻¹ : R) ^ 2 - (↑u⁻¹ : R) ^ 5) * hu
    | linear_combination ((↑u⁻¹ : R) ^ 5 - (u : R) * (↑u⁻¹ : R) ^ 2) * hu

end SpinHalfUniversalRMatrix

end HasseSchmidtAndQDividedPowerRMatrix
end MathlibExt
