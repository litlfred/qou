import QOU.Core.CutAtlas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.RingTheory.Ideal.Span
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Core.QDifferenceHypertranscendence — Algebraic $q$-Difference Rational & Differential-Telescoping Obstructions

Purely algebraic formalization (`0 sorry`, `0` custom axioms, `0 ℝ`, zero `ACFA` model theory)
of the Hendriks–Singer rational-solution obstructions and the Hardouin–Singer parameterized
differential-Galois telescoping obstructions for first-order homogeneous and inhomogeneous
$q$-difference equations over commutative domains, together with their `AdelicStep`
cut-transcendence consequences for Euler's $q$-exponential $E_q(w)$, Jackson's $q$-Gamma factor
$G_q(a)$, the quantum logarithm $L_{1,q}(w)$, and the quantum dilogarithm $\mathrm{Li}_{2,q}(w)$.

## Main results

1. **Polynomial $q$-shift and Euler derivation (`polyQShift`, `thetaDeriv`):**
   Over any `[CommRing R]`, the dilation `polyQShift q P = P(q X)` is a ring endomorphism of
   `R[X]` that commutes identically with the logarithmic Euler derivation
   `thetaDeriv P = X · P'` (`thetaDeriv_polyQShift`), and over `[CommRing R] [IsDomain R]` with
   `q ≠ 0` preserves `natDegree` while scaling `leadingCoeff` by `q ^ P.natDegree`.
2. **Hendriks–Singer homogeneous degree-valuation and cyclic-Galois obstructions:**
   For any cleared homogeneous equation `A(X) P(q X) Q(X) = B(X) P(X) Q(q X)` with non-zero
   `A, B, P, Q ∈ R[X]` and `q ≠ 0`, `A.natDegree = B.natDegree` (`qdiff_homog_natDegree_eq`) and
   `A.leadingCoeff * q ^ P.natDegree = B.leadingCoeff * q ^ Q.natDegree`
   (`qdiff_homog_leadingCoeff_balance`). Consequently, for every exponent `m ≥ 1`, neither the
   $m$-th power of Euler's $q$-exponential equation `P(X) Q(q X) = (1 - X)^m P(q X) Q(X)` nor
   the $m$-th power of Jackson's $q$-Gamma equation `P(q X) Q(X) = (1 - X)^m P(X) Q(q X)` admits
   a non-zero rational solution (`no_radical_rational_qExpEuler`, `no_radical_rational_qGamma`),
   excluding both rational solutions (`m = 1`) and every finite cyclic subgroup `μ_m ⊂ 𝔾_m`.
3. **Hendriks–Singer pole-orbit dispersion and Hardouin–Singer differential telescoping:**
   Over any `[CommRing R] [IsDomain R]` with a non-torsion unit `u : Rˣ`
   (`∀ n ≥ 1, (u : R)^n ≠ 1`), the integer orbit `k : ℤ ↦ u^k` is injective
   (`unit_zpow_injective_of_nonTorsion`). By finite pole-orbit dispersion (`k_max = 0` vs
   `k_min = 1`), for every pole order `d ≥ 1` and every numerator `C_num ∈ R[X]` with
   `C_num(1) ≠ 0`, no pair `(P, Q) ∈ R[X]²` with `Q ≠ 0` solves
   `(1 - X)^d (P(X) Q(u X) - P(u X) Q(X)) = C_num(X) Q(X) Q(u X)`
   (`no_rational_qDiff_pole_at_one`). Specializing to `d = 1`, `C_num = X` rules out rational
   solutions to the quantum-logarithm equation `L_{1,q}(X) - L_{1,q}(u X) = X / (1 - X)`
   (`no_rational_qLog_inhomog`) and, via `thetaDeriv`, to the quantum dilogarithm
   (`no_rational_qDilog_via_theta`). More generally, over `[CharZero R]`, applying any non-zero
   linear differential operator `L(θ) = ∑_{j≤r} c_j θ^j` (`c_r ≠ 0`) to `X / (1 - X)` yields
   `(telescopedEulerianNum c r) / (1 - X)^{r+1}` with value `c_r · r! ≠ 0` at `X = 1`, so no
   rational `g = P / Q` solves the Hardouin–Singer telescoped equation
   `g(X) - g(u X) = L(θ)(X / (1 - X))` (`no_rational_telescoped_theta_qDiff`).
4. **Located `AdelicStep` cuts and cut-transcendence over `ℚ` (`0 ℝ`):**
   Constructs located cuts `eulerPatchStep`, `qLogStep`, and `qDilogStep` over `ℚ[X]`, proves
   their exact stage and `Agree` $q$-difference laws, and proves cut-transcendence over `ℚ(w)`
   for Euler's $q$-exponential (`eulerPatchStep_not_rational_on_cuts`,
   `no_rational_agree_of_euler_fe`), Jackson's $q$-Gamma (`no_rational_agree_of_qGamma_fe`), and
   the quantum logarithm (`qLogStep_not_rational_on_cuts`).

-- Ref: [hendriks-singer1999] Hendriks & Singer, J. Symbolic Comput. 27 (1999) 239-259
-- Ref: [hardouin-singer2008] Hardouin & Singer, Math. Ann. 342 (2008) 333-377
-/

set_option autoImplicit false

namespace QOU.Core.QDifferenceHypertranscendence

open Polynomial Finset
open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.Atlas

/-! ## Tier 1 — Polynomial $q$-dilation and the logarithmic Euler derivation -/

section PolyQShift

variable {R : Type*} [CommRing R]

/-- The polynomial $q$-shift `(polyQShift q P)(X) = P(q X)`. -/
noncomputable def polyQShift (q : R) (P : R[X]) : R[X] :=
  P.comp (C q * X)

/-- The logarithmic Euler derivation `θ(P)(X) = X · P'(X)`. -/
noncomputable def thetaDeriv (P : R[X]) : R[X] :=
  X * P.derivative

/-- `polyQShift` fixes `0`. -/
@[simp]
theorem polyQShift_zero (q : R) : polyQShift q (0 : R[X]) = 0 := by
  simp [polyQShift]

/-- `polyQShift` fixes `1`. -/
@[simp]
theorem polyQShift_one (q : R) : polyQShift q (1 : R[X]) = 1 := by
  simp [polyQShift]

/-- `polyQShift` fixes constants `C a`. -/
@[simp]
theorem polyQShift_C (q a : R) : polyQShift q (C a) = C a := by
  simp [polyQShift]

/-- `polyQShift` scales `X` to `C q * X`. -/
@[simp]
theorem polyQShift_X (q : R) : polyQShift q (X : R[X]) = C q * X := by
  simp [polyQShift]

/-- `polyQShift` is additive. -/
theorem polyQShift_add (q : R) (P Q : R[X]) :
    polyQShift q (P + Q) = polyQShift q P + polyQShift q Q := by
  simp [polyQShift, add_comp]

/-- `polyQShift` preserves subtraction. -/
theorem polyQShift_sub (q : R) (P Q : R[X]) :
    polyQShift q (P - Q) = polyQShift q P - polyQShift q Q := by
  simp [polyQShift, sub_comp]

/-- `polyQShift` is multiplicative. -/
theorem polyQShift_mul (q : R) (P Q : R[X]) :
    polyQShift q (P * Q) = polyQShift q P * polyQShift q Q := by
  simp [polyQShift, mul_comp]

/-- Evaluating `polyQShift q P` at `x` evaluates `P` at `q * x`. -/
@[simp]
theorem eval_polyQShift (q : R) (P : R[X]) (x : R) :
    (polyQShift q P).eval x = P.eval (q * x) := by
  simp [polyQShift, eval_comp]

/-- Action of `polyQShift q` on a linear factor `X - C r`. -/
theorem polyQShift_X_sub_C (q r : R) :
    polyQShift q (X - C r) = C q * X - C r := by
  rw [polyQShift_sub, polyQShift_X, polyQShift_C]

/-- The Euler operator `θ = X ∂_X` commutes identically with the $q$-shift `polyQShift q`. -/
theorem thetaDeriv_polyQShift (q : R) (P : R[X]) :
    thetaDeriv (polyQShift q P) = polyQShift q (thetaDeriv P) := by
  unfold thetaDeriv polyQShift
  rw [derivative_comp, derivative_mul, derivative_C, zero_mul, zero_add,
    Polynomial.derivative_X, mul_one, mul_comp, X_comp]
  ring

/-- Coefficient-wise action of `polyQShift q`. -/
theorem coeff_polyQShift (q : R) (P : R[X]) (k : ℕ) :
    (polyQShift q P).coeff k = q ^ k * P.coeff k := by
  induction P using Polynomial.induction_on' with
  | add p₁ p₂ ih₁ ih₂ =>
    rw [polyQShift_add, coeff_add, coeff_add, ih₁, ih₂, mul_add]
  | monomial n a =>
    unfold polyQShift
    rw [monomial_comp, mul_pow, ← C_pow, ← mul_assoc, ← C_mul]
    rw [coeff_C_mul, coeff_X_pow, coeff_monomial]
    by_cases h : n = k
    · subst h; simp [mul_comm]
    · have h' : ¬(k = n) := fun hkn => h hkn.symm
      simp [h, h']

/-- The `k`-th coefficient of `P(q X) - P(X)` is `(q^k - 1) · coeff P k`. -/
theorem coeff_polyQShift_sub (q : R) (P : R[X]) (k : ℕ) :
    (polyQShift q P - P).coeff k = (q ^ k - 1) * P.coeff k := by
  rw [coeff_sub, coeff_polyQShift]
  ring

/-- Every polynomial $q$-difference `P(q X) - P(X)` has zero constant term. -/
@[simp]
theorem coeff_zero_polyQShift_sub (q : R) (P : R[X]) :
    (polyQShift q P - P).coeff 0 = 0 := by
  rw [coeff_polyQShift_sub, pow_zero, sub_self, zero_mul]

end PolyQShift

/-! ## Tier 2 — Hendriks–Singer homogeneous degree-valuation & cyclic-Galois obstructions -/

section HomogeneousObstruction

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Over an integral domain, `polyQShift q` (`q ≠ 0`) preserves `natDegree`. -/
@[simp]
theorem natDegree_polyQShift {q : R} (hq : q ≠ 0) (P : R[X]) :
    (polyQShift q P).natDegree = P.natDegree := by
  rw [polyQShift, natDegree_comp, natDegree_C_mul_X q hq, mul_one]

/-- Over an integral domain, `polyQShift q` (`q ≠ 0`) scales `leadingCoeff` by `q ^ P.natDegree`. -/
theorem leadingCoeff_polyQShift {q : R} (hq : q ≠ 0) (P : R[X]) :
    (polyQShift q P).leadingCoeff = q ^ P.natDegree * P.leadingCoeff := by
  rw [leadingCoeff, natDegree_polyQShift hq, coeff_polyQShift, leadingCoeff]

/-- Over an integral domain, `polyQShift q P ≠ 0` whenever `q ≠ 0` and `P ≠ 0`. -/
theorem polyQShift_ne_zero {q : R} (hq : q ≠ 0) {P : R[X]} (hP : P ≠ 0) :
    polyQShift q P ≠ 0 := by
  refine leadingCoeff_ne_zero.mp ?_
  rw [leadingCoeff_polyQShift hq]
  exact mul_ne_zero (pow_ne_zero _ hq) (leadingCoeff_ne_zero.mpr hP)

/-- **Hendriks–Singer homogeneous degree balance:** in any cleared first-order homogeneous
$q$-difference equation `A(X) P(q X) Q(X) = B(X) P(X) Q(q X)` over `[CommRing R] [IsDomain R]`
with `q ≠ 0` and `A, B, P, Q ≠ 0`, the multiplier polynomials must have equal degree
`A.natDegree = B.natDegree`. -/
theorem qdiff_homog_natDegree_eq {q : R} (hq : q ≠ 0)
    {A B P Q : R[X]} (hA : A ≠ 0) (hB : B ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : A * polyQShift q P * Q = B * P * polyQShift q Q) :
    A.natDegree = B.natDegree := by
  have hsP := polyQShift_ne_zero hq hP
  have hsQ := polyQShift_ne_zero hq hQ
  have hdeg := congr_arg Polynomial.natDegree heq
  rw [natDegree_mul (mul_ne_zero hA hsP) hQ, natDegree_mul hA hsP,
    natDegree_mul (mul_ne_zero hB hP) hsQ, natDegree_mul hB hP,
    natDegree_polyQShift hq P, natDegree_polyQShift hq Q] at hdeg
  omega

/-- **Hendriks–Singer homogeneous leading-coefficient valuation balance:** in
`A(X) P(q X) Q(X) = B(X) P(X) Q(q X)` with `q ≠ 0` and `A, B, P, Q ≠ 0`,
`A.leadingCoeff * q ^ P.natDegree = B.leadingCoeff * q ^ Q.natDegree`. -/
theorem qdiff_homog_leadingCoeff_balance {q : R} (hq : q ≠ 0)
    {A B P Q : R[X]} (_hA : A ≠ 0) (_hB : B ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : A * polyQShift q P * Q = B * P * polyQShift q Q) :
    A.leadingCoeff * q ^ P.natDegree = B.leadingCoeff * q ^ Q.natDegree := by
  have hlc := congr_arg Polynomial.leadingCoeff heq
  rw [leadingCoeff_mul, leadingCoeff_mul, leadingCoeff_mul, leadingCoeff_mul,
    leadingCoeff_polyQShift hq P, leadingCoeff_polyQShift hq Q] at hlc
  have hPQ : P.leadingCoeff * Q.leadingCoeff ≠ 0 :=
    mul_ne_zero (leadingCoeff_ne_zero.mpr hP) (leadingCoeff_ne_zero.mpr hQ)
  apply mul_right_cancel₀ hPQ
  linear_combination hlc

/-- Helper: `(1 - X : R[X])` has `natDegree = 1` over any nontrivial ring. -/
theorem natDegree_one_sub_X : (1 - X : R[X]).natDegree = 1 := by
  have hlt : (1 : R[X]).natDegree < (X : R[X]).natDegree := by simp
  rw [sub_eq_add_neg, add_comm, natDegree_add_eq_left_of_natDegree_lt]
  · simp
  · simpa using hlt

/-- Helper: `(1 - X : R[X]) ^ m` is non-zero and has `natDegree = m` over an integral domain. -/
theorem one_sub_X_pow_ne_zero_and_natDegree (m : ℕ) :
    (1 - X : R[X]) ^ m ≠ 0 ∧ ((1 - X : R[X]) ^ m).natDegree = m := by
  have h1 : (1 - X : R[X]) ≠ 0 := by
    intro h0
    have hd := natDegree_one_sub_X (R := R)
    rw [h0, natDegree_zero] at hd
    exact Nat.zero_ne_one hd
  refine ⟨pow_ne_zero m h1, ?_⟩
  rw [natDegree_pow, natDegree_one_sub_X, mul_one]

/-- **All-radical cyclic-Galois obstruction for Euler's $q$-exponential (`m ≥ 1`):**
For every `m ≥ 1` and `q ≠ 0`, no non-zero pair `(P, Q) ∈ R[X]²` satisfies
`P(X) Q(q X) = (1 - X)^m P(q X) Q(X)`. In difference Galois terms, the rank-1 equation
`E(w) = (1 - w) E(q w)` admits neither a rational solution (`m = 1`) nor an `m`-th root of a
rational function (`Gal_σ = 𝔾_m`, never `μ_m`). -/
theorem no_radical_rational_qExpEuler {q : R} (hq : q ≠ 0) {m : ℕ} (hm : 1 ≤ m)
    {P Q : R[X]} (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : P * polyQShift q Q = (1 - X) ^ m * polyQShift q P * Q) : False := by
  obtain ⟨hAm0, hAm_deg⟩ := one_sub_X_pow_ne_zero_and_natDegree (R := R) m
  have heq' : (1 - X) ^ m * polyQShift q P * Q = (1 : R[X]) * P * polyQShift q Q := by
    rw [one_mul, heq]
  have hdeg := qdiff_homog_natDegree_eq hq hAm0 one_ne_zero hP hQ heq'
  rw [hAm_deg, natDegree_one] at hdeg
  omega

/-- **No non-zero rational solution to Euler's $q$-exponential equation**
`E(w) = (1 - w) E(q w)`. -/
theorem no_rational_qExpEuler {q : R} (hq : q ≠ 0)
    {P Q : R[X]} (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : P * polyQShift q Q = (1 - X) * polyQShift q P * Q) : False := by
  apply no_radical_rational_qExpEuler hq le_rfl hP hQ
  simpa using heq

/-- **No non-zero rational solution to the companion $q$-exponential equation**
`e_q(q w) = (1 - w) e_q(w)`. -/
theorem no_rational_qExpSmall {q : R} (hq : q ≠ 0)
    {P Q : R[X]} (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : polyQShift q P * Q = (1 - X) * P * polyQShift q Q) : False := by
  obtain ⟨hA0, hA_deg⟩ := one_sub_X_pow_ne_zero_and_natDegree (R := R) 1
  have heq' : (1 : R[X]) * polyQShift q P * Q = ((1 - X) ^ 1) * P * polyQShift q Q := by
    simpa using heq
  have hdeg := qdiff_homog_natDegree_eq hq one_ne_zero hA0 hP hQ heq'
  rw [natDegree_one, hA_deg] at hdeg
  omega

/-- **All-radical cyclic-Galois obstruction for Jackson's $q$-Gamma equation (`m ≥ 1`):**
For every `m ≥ 1` and `q ≠ 0`, no non-zero pair `(P, Q) ∈ R[X]²` satisfies
`P(q X) Q(X) = (1 - X)^m P(X) Q(q X)`. -/
theorem no_radical_rational_qGamma {q : R} (hq : q ≠ 0) {m : ℕ} (hm : 1 ≤ m)
    {P Q : R[X]} (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : polyQShift q P * Q = (1 - X) ^ m * P * polyQShift q Q) : False := by
  obtain ⟨hBm0, hBm_deg⟩ := one_sub_X_pow_ne_zero_and_natDegree (R := R) m
  have heq' : (1 : R[X]) * polyQShift q P * Q = (1 - X) ^ m * P * polyQShift q Q := by
    rw [one_mul, heq]
  have hdeg := qdiff_homog_natDegree_eq hq one_ne_zero hBm0 hP hQ heq'
  rw [natDegree_one, hBm_deg] at hdeg
  omega

/-- **No non-zero rational solution to Jackson's $q$-Gamma equation**
`G_q(q a) = (1 - a) G_q(a)`. -/
theorem no_rational_qGamma {q : R} (hq : q ≠ 0)
    {P Q : R[X]} (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : polyQShift q P * Q = (1 - X) * P * polyQShift q Q) : False :=
  no_rational_qExpSmall hq hP hQ heq

end HomogeneousObstruction

/-! ## Tier 3 — Hendriks–Singer pole-orbit dispersion & Hardouin–Singer differential telescoping -/

section InhomogeneousAndHypertranscendence

/-- For a non-torsion unit `u : Rˣ` (`∀ n ≥ 1, (u : R)^n ≠ 1`), the integer power orbit
`k : ℤ ↦ ((u ^ k : Rˣ) : R)` is strictly injective. -/
theorem unit_zpow_injective_of_nonTorsion {R : Type*} [CommRing R] (u : Rˣ)
    (hnt : ∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1) :
    Function.Injective (fun k : ℤ => ((u ^ k : Rˣ) : R)) := by
  intro a b hab
  have hu : u ^ a = u ^ b := Units.ext hab
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨d, hd1, hd⟩ : ∃ d : ℕ, 1 ≤ d ∧ b = a + (d : ℤ) :=
      ⟨(b - a).toNat, by omega, by omega⟩
    have hmul : u ^ a * 1 = u ^ a * u ^ d :=
      calc u ^ a * 1 = u ^ b := by rw [mul_one, hu]
        _ = u ^ (a + (d : ℤ)) := by rw [hd]
        _ = u ^ a * u ^ d := by rw [zpow_add, zpow_natCast]
    have hun : (1 : Rˣ) = u ^ d := mul_left_cancel hmul
    have hval : (u : R) ^ d = 1 := by
      rw [← Units.val_pow_eq_pow_val, ← hun, Units.val_one]
    exact hnt d hd1 hval
  · obtain ⟨d, hd1, hd⟩ : ∃ d : ℕ, 1 ≤ d ∧ a = b + (d : ℤ) :=
      ⟨(a - b).toNat, by omega, by omega⟩
    have hmul : u ^ b * u ^ d = u ^ b * 1 :=
      calc u ^ b * u ^ d = u ^ (b + (d : ℤ)) := by rw [← zpow_natCast, ← zpow_add]
        _ = u ^ a := by rw [← hd]
        _ = u ^ b * 1 := by rw [hu, mul_one]
    have hun : u ^ d = (1 : Rˣ) := mul_left_cancel hmul
    have hval : (u : R) ^ d = 1 := by
      rw [← Units.val_pow_eq_pow_val, hun, Units.val_one]
    exact hnt d hd1 hval

/-- Equal-degree constant-multiplier rational obstruction: if `c : R` (`c ≠ 0`) does not lie in
the cyclic subgroup `{ u^k | k : ℤ }`, no non-zero rational pair `(P, Q)` solves
`P(u X) Q(X) = c · P(X) Q(u X)`. -/
theorem no_rational_qShift_nonPower_const {R : Type*} [CommRing R] [IsDomain R]
    (u : Rˣ) {c : R} (hc0 : c ≠ 0) (hc_not_pow : ∀ k : ℤ, c ≠ ((u ^ k : Rˣ) : R))
    {P Q : R[X]} (hP : P ≠ 0) (hQ : Q ≠ 0)
    (heq : polyQShift (u : R) P * Q = C c * P * polyQShift (u : R) Q) : False := by
  have hu0 : (u : R) ≠ 0 := Units.ne_zero u
  have hCc : (C c : R[X]) ≠ 0 := C_ne_zero.mpr hc0
  have heq' : (1 : R[X]) * polyQShift (u : R) P * Q = C c * P * polyQShift (u : R) Q := by
    rw [one_mul, heq]
  have hlc := qdiff_homog_leadingCoeff_balance hu0 one_ne_zero hCc hP hQ heq'
  rw [leadingCoeff_one, one_mul, leadingCoeff_C] at hlc
  have hunit : (u ^ (P.natDegree : ℤ) * (u ^ (Q.natDegree : ℤ))⁻¹ : Rˣ).val = c := by
    rw [Units.val_mul, zpow_natCast, zpow_natCast, Units.val_pow_eq_pow_val, hlc]
    calc c * (u : R) ^ Q.natDegree * ↑((u ^ Q.natDegree)⁻¹)
        = c * ((u ^ Q.natDegree : Rˣ).val * ↑((u ^ Q.natDegree)⁻¹)) := by
            rw [Units.val_pow_eq_pow_val]; ring
      _ = c * ((u ^ Q.natDegree * (u ^ Q.natDegree)⁻¹ : Rˣ).val) := by rw [Units.val_mul]
      _ = c := by simp
  rw [← zpow_neg, ← zpow_add] at hunit
  exact hc_not_pow ((P.natDegree : ℤ) + -(Q.natDegree : ℤ)) hunit.symm

/-- Elements of a list form a finite set (no `DecidableEq` required). -/
private theorem list_mem_finite {α : Type*} :
    ∀ (l : List α), ({x : α | x ∈ l} : Set α).Finite
  | [] => by simp
  | a :: tl => by
    have hsub : ({x : α | x ∈ a :: tl} : Set α) ⊆ {a} ∪ {x : α | x ∈ tl} := by
      intro x hx
      simp only [Set.mem_setOf_eq, List.mem_cons] at hx
      rcases hx with rfl | htl
      · exact Or.inl (Set.mem_singleton x)
      · exact Or.inr htl
    exact ((Set.finite_singleton a).union (list_mem_finite tl)).subset hsub

/-- Elements of a multiset form a finite set (no `DecidableEq` or `classical` tactic required). -/
private theorem multiset_mem_finite {α : Type*} (s : Multiset α) :
    ({x : α | x ∈ s} : Set α).Finite :=
  Quot.inductionOn s fun l => list_mem_finite l

/-- Linear factor `(C q * X - C r)` is non-zero whenever `q ≠ 0`. -/
private theorem c_mul_X_sub_C_ne_zero {R : Type*} [CommRing R] {q : R} (hq : q ≠ 0) (r : R) :
    (C q * X - C r : R[X]) ≠ 0 := by
  intro h0
  have hc1 := congr_arg (fun p : R[X] => p.coeff 1) h0
  simp only [coeff_sub, coeff_C_mul, coeff_X_one, mul_one, coeff_C_ne_zero (Nat.one_ne_zero),
    sub_zero, coeff_zero] at hc1
  exact hq hc1

/-- **Hendriks–Singer pole-orbit dispersion collapse at `X = 1` (arbitrary pole order `d ≥ 1`):**
Over any `[CommRing R] [IsDomain R]` with non-torsion unit `u : Rˣ`
(`∀ n ≥ 1, (u : R)^n ≠ 1`), for every pole order `d ≥ 1` and every numerator `C_num ∈ R[X]`
with `C_num(1) ≠ 0`, NO polynomial pair `(P, Q) ∈ R[X]²` with `Q ≠ 0` satisfies
`(1 - X)^d (P(X) Q(u X) - P(u X) Q(X)) = C_num(X) Q(X) Q(u X)`. -/
theorem no_rational_qDiff_pole_at_one {R : Type*} [CommRing R] [IsDomain R]
    (u : Rˣ) (hnt : ∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1)
    {d : ℕ} (hd : 1 ≤ d) {C_num : R[X]} (hC1 : C_num.eval 1 ≠ 0) :
    ∀ P Q : R[X], Q ≠ 0 →
      (1 - X) ^ d * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) ≠
        C_num * Q * polyQShift (u : R) Q := by
  suffices ∀ (n : ℕ) (P Q : R[X]), Q.natDegree = n → Q ≠ 0 →
      (1 - X) ^ d * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) =
        C_num * Q * polyQShift (u : R) Q → False by
    intro P Q hQ heq
    exact this Q.natDegree P Q rfl hQ heq
  have hu0 : (u : R) ≠ 0 := Units.ne_zero u
  have hf_inj := unit_zpow_injective_of_nonTorsion u hnt
  let f : ℤ → R := fun k => ((u ^ k : Rˣ) : R)
  have hf_zero : f 0 = 1 := by simp [f]
  have hf_one : f 1 = (u : R) := by simp [f]
  have hf_step : ∀ k : ℤ, (u : R) * f k = f (k + 1) := by
    intro k
    change (u : R) * ((u ^ k : Rˣ) : R) = ((u ^ (k + 1) : Rˣ) : R)
    rw [zpow_add_one, Units.val_mul, mul_comm]
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro P Q hdeg hQ heq
    by_cases hcommon : ∃ r : R, P.eval r = 0 ∧ Q.eval r = 0
    · obtain ⟨r, hPr, hQr⟩ := hcommon
      obtain ⟨P₁, hP₁⟩ := Polynomial.dvd_iff_isRoot.mpr hPr
      obtain ⟨Q₁, hQ₁⟩ := Polynomial.dvd_iff_isRoot.mpr hQr
      have hXr0 : (X - C r : R[X]) ≠ 0 := Polynomial.X_sub_C_ne_zero r
      have huXr0 : (C (u : R) * X - C r : R[X]) ≠ 0 := c_mul_X_sub_C_ne_zero hu0 r
      have hfac0 : (X - C r) * (C (u : R) * X - C r) ≠ 0 := mul_ne_zero hXr0 huXr0
      have hQ₁0 : Q₁ ≠ 0 := fun h0 => hQ (by simp [hQ₁, h0])
      have hdeg_lt : Q₁.natDegree < n := by
        rw [← hdeg, hQ₁, Polynomial.natDegree_mul hXr0 hQ₁0, Polynomial.natDegree_X_sub_C]
        omega
      have hsP : polyQShift (u : R) P = (C (u : R) * X - C r) * polyQShift (u : R) P₁ := by
        rw [hP₁, polyQShift_mul, polyQShift_X_sub_C]
      have hsQ : polyQShift (u : R) Q = (C (u : R) * X - C r) * polyQShift (u : R) Q₁ := by
        rw [hQ₁, polyQShift_mul, polyQShift_X_sub_C]
      have hcancel :
          ((X - C r) * (C (u : R) * X - C r)) *
            ((1 - X) ^ d * (P₁ * polyQShift (u : R) Q₁ - polyQShift (u : R) P₁ * Q₁)) =
          ((X - C r) * (C (u : R) * X - C r)) *
            (C_num * Q₁ * polyQShift (u : R) Q₁) := by
        calc ((X - C r) * (C (u : R) * X - C r)) *
              ((1 - X) ^ d * (P₁ * polyQShift (u : R) Q₁ - polyQShift (u : R) P₁ * Q₁))
            = (1 - X) ^ d * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) := by
                rw [hsP, hsQ, hP₁, hQ₁]; ring
          _ = C_num * Q * polyQShift (u : R) Q := heq
          _ = ((X - C r) * (C (u : R) * X - C r)) *
                (C_num * Q₁ * polyQShift (u : R) Q₁) := by
                rw [hsQ, hQ₁]; ring
      exact ih Q₁.natDegree hdeg_lt P₁ Q₁ rfl hQ₁0 (mul_left_cancel₀ hfac0 hcancel)
    · push_neg at hcommon
      have hd0 : d ≠ 0 := by omega
      have h01 : Q.eval (f 0) = 0 ∨ Q.eval (f 1) = 0 := by
        have hev1 := congr_arg (Polynomial.eval 1) heq
        simp only [eval_mul, eval_pow, eval_sub, eval_one, eval_X, eval_polyQShift,
          sub_self, zero_pow hd0, zero_mul, mul_one] at hev1
        have hprod : Q.eval 1 * Q.eval (u : R) = 0 :=
          (mul_eq_zero.mp (by linear_combination -hev1)).resolve_left hC1
        rw [hf_zero, hf_one]
        exact mul_eq_zero.mp hprod
      let T : Set ℤ := { k : ℤ | Q.eval (f k) = 0 }
      have hT_sub : T ⊆ f ⁻¹' ({r : R | r ∈ Q.roots} : Set R) := by
        intro k hk
        show f k ∈ Q.roots
        rw [Polynomial.mem_roots hQ]
        exact hk
      have hT_fin : T.Finite :=
        ((multiset_mem_finite Q.roots).preimage hf_inj.injOn).subset hT_sub
      let S : Finset ℤ := hT_fin.toFinset
      have hmemS : ∀ k : ℤ, k ∈ S ↔ Q.eval (f k) = 0 := fun k => hT_fin.mem_toFinset
      have hS_ne : S.Nonempty := by
        rcases h01 with h0 | h1
        · exact ⟨0, (hmemS 0).mpr h0⟩
        · exact ⟨1, (hmemS 1).mpr h1⟩
      let kmax : ℤ := S.max' hS_ne
      have hkmax_mem : kmax ∈ S := Finset.max'_mem S hS_ne
      have hQ_kmax : Q.eval (f kmax) = 0 := (hmemS kmax).mp hkmax_mem
      have hP_kmax : P.eval (f kmax) ≠ 0 := fun hP0 => hcommon (f kmax) hP0 hQ_kmax
      have hQ_kmax_succ : Q.eval (f (kmax + 1)) ≠ 0 := by
        intro h0
        have hle := Finset.le_max' S (kmax + 1) ((hmemS (kmax + 1)).mpr h0)
        omega
      have hkmax_eq_zero : kmax = 0 := by
        have hev := congr_arg (Polynomial.eval (f kmax)) heq
        simp only [eval_mul, eval_pow, eval_sub, eval_one, eval_X, eval_polyQShift,
          hf_step kmax, hQ_kmax, mul_zero, sub_zero, zero_mul] at hev
        have h1f : (1 - f kmax) ^ d = 0 :=
          (mul_eq_zero.mp hev).resolve_right (mul_ne_zero hP_kmax hQ_kmax_succ)
        have hf_eq : f kmax = f 0 := by
          rw [hf_zero]
          linear_combination -(eq_zero_of_pow_eq_zero h1f)
        exact hf_inj hf_eq
      let kmin : ℤ := S.min' hS_ne
      have hkmin_mem : kmin ∈ S := Finset.min'_mem S hS_ne
      have hQ_kmin : Q.eval (f kmin) = 0 := (hmemS kmin).mp hkmin_mem
      have hP_kmin : P.eval (f kmin) ≠ 0 := fun hP0 => hcommon (f kmin) hP0 hQ_kmin
      have hQ_kmin_pred : Q.eval (f (kmin - 1)) ≠ 0 := by
        intro h0
        have hle := Finset.min'_le S (kmin - 1) ((hmemS (kmin - 1)).mpr h0)
        omega
      have hf_pred_step : (u : R) * f (kmin - 1) = f kmin := by
        simpa [sub_add_cancel] using hf_step (kmin - 1)
      have hkmin_eq_one : kmin = 1 := by
        have hev := congr_arg (Polynomial.eval (f (kmin - 1))) heq
        simp only [eval_mul, eval_pow, eval_sub, eval_one, eval_X, eval_polyQShift,
          hf_pred_step, hQ_kmin, mul_zero, zero_sub, mul_neg] at hev
        have h1f : (1 - f (kmin - 1)) ^ d = 0 :=
          (mul_eq_zero.mp (neg_eq_zero.mp hev)).resolve_right (mul_ne_zero hP_kmin hQ_kmin_pred)
        have hf_eq : f (kmin - 1) = f 0 := by
          rw [hf_zero]
          linear_combination -(eq_zero_of_pow_eq_zero h1f)
        have hpred0 : kmin - 1 = 0 := hf_inj hf_eq
        omega
      have hle : kmin ≤ kmax := Finset.min'_le S kmax hkmax_mem
      omega

/-- **Quantum-logarithm rational obstruction:** for any non-torsion unit `u : Rˣ` in an
integral domain `R`, NO polynomial pair `(P, Q) ∈ R[X]²` with `Q ≠ 0` solves the cleared
inhomogeneous $q$-difference equation
`(1 - X) (P(X) Q(u X) - P(u X) Q(X)) = X Q(X) Q(u X)`
of `L_{1,q}(w) - L_{1,q}(q w) = w / (1 - w)`. -/
theorem no_rational_qLog_inhomog {R : Type*} [CommRing R] [IsDomain R]
    (u : Rˣ) (hnt : ∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1)
    {P Q : R[X]} (hQ : Q ≠ 0)
    (heq : (1 - X) * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) =
      X * Q * polyQShift (u : R) Q) : False := by
  have hX1 : (X : R[X]).eval 1 ≠ 0 := by simp
  refine no_rational_qDiff_pole_at_one u hnt (d := 1) le_rfl hX1 P Q hQ ?_
  simpa using heq

/-- Cleared numerator of the logarithmic derivative `θ(P / Q) = (thetaRatNum P Q) / Q²`. -/
noncomputable def thetaRatNum {R : Type*} [CommRing R] (P Q : R[X]) : R[X] :=
  X * (P.derivative * Q - P * Q.derivative)

/-- **Quantum-dilogarithm rational obstruction via `θ = X ∂_X`:** since
`θ(Li_{2,q})(w) = L_{1,q}(w)` satisfies `L_{1,q}(w) - L_{1,q}(q w) = w / (1 - w)` and `θ`
preserves rational functions `(P, Q) ↦ (thetaRatNum P Q, Q²)`, no rational pair `(P, Q)`
(`Q ≠ 0`) can have `θ(P / Q)` satisfy the cleared quantum-dilogarithm logarithmic-derivative
$q$-difference equation over any `[CommRing R] [IsDomain R]` with non-torsion unit `u : Rˣ`. -/
theorem no_rational_qDilog_via_theta {R : Type*} [CommRing R] [IsDomain R]
    (u : Rˣ) (hnt : ∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1)
    {P Q : R[X]} (hQ : Q ≠ 0)
    (heq : (1 - X) *
        (thetaRatNum P Q * polyQShift (u : R) (Q ^ 2) -
          polyQShift (u : R) (thetaRatNum P Q) * (Q ^ 2)) =
      X * (Q ^ 2) * polyQShift (u : R) (Q ^ 2)) : False :=
  no_rational_qLog_inhomog u hnt (pow_ne_zero 2 hQ) heq

/-- Eulerian numerator polynomial `eulerianNum r ∈ R[X]` such that
`θ^r (X / (1 - X)) = eulerianNum r / (1 - X)^{r+1}`. -/
noncomputable def eulerianNum {R : Type*} [CommRing R] : ℕ → R[X]
  | 0 => X
  | r + 1 =>
    X * (1 - X) * (eulerianNum r).derivative + C ((r + 1 : ℕ) : R) * X * eulerianNum r

/-- Exact cleared quotient-rule step for `θ = X ∂_X` acting on `eulerianNum r / (1 - X)^{r+1}`. -/
theorem theta_quo_eulerianNum {R : Type*} [CommRing R] (r : ℕ) :
    thetaRatNum (eulerianNum (R := R) r) ((1 - X) ^ (r + 1)) =
      (1 - X) ^ r * eulerianNum (r + 1) := by
  unfold thetaRatNum
  conv_rhs => rw [eulerianNum]
  rw [derivative_pow, Nat.add_sub_cancel, derivative_sub, derivative_one,
    Polynomial.derivative_X, zero_sub, pow_succ (1 - X) r]
  simp only [C_eq_natCast]
  ring

/-- Evaluating `eulerianNum r` at `X = 1` gives `(r! : R)`. -/
@[simp]
theorem eval_one_eulerianNum {R : Type*} [CommRing R] (r : ℕ) :
    (eulerianNum (R := R) r).eval 1 = (r.factorial : R) := by
  induction r with
  | zero => simp [eulerianNum]
  | succ r ih =>
    simp only [eulerianNum, eval_add, eval_mul, eval_sub, eval_one, eval_X, eval_C,
      sub_self, mul_zero, zero_mul, zero_add, mul_one, ih, Nat.factorial_succ]
    push_cast
    ring

/-- Cleared numerator over `(1 - X)^{r+1}` of `L(θ)(X / (1 - X))` for a linear differential
operator `L(θ) = ∑_{j=0}^r c_j θ^j`. -/
noncomputable def telescopedEulerianNum {R : Type*} [CommRing R] (c : ℕ → R) (r : ℕ) : R[X] :=
  ∑ j ∈ range (r + 1), C (c j) * (1 - X) ^ (r - j) * eulerianNum j

/-- At `X = 1`, `telescopedEulerianNum c r` evaluates to `c_r · r!`. -/
@[simp]
theorem eval_one_telescopedEulerianNum {R : Type*} [CommRing R] (c : ℕ → R) (r : ℕ) :
    (telescopedEulerianNum c r).eval 1 = c r * (r.factorial : R) := by
  unfold telescopedEulerianNum
  rw [Finset.sum_range_succ, eval_add, eval_finset_sum]
  have hlow : ∑ j ∈ range r, (C (c j) * (1 - X) ^ (r - j) * eulerianNum j).eval 1 = 0 := by
    refine Finset.sum_eq_zero fun j hj => ?_
    have hjlt : j < r := Finset.mem_range.mp hj
    have hpos : r - j ≠ 0 := by omega
    simp [eval_mul, eval_pow, zero_pow hpos]
  rw [hlow, zero_add, Nat.sub_self, pow_zero, mul_one, eval_mul, eval_C, eval_one_eulerianNum]

/-- **Hardouin–Singer all-order differential-telescoping obstruction:**
Over any `[CommRing R] [IsDomain R] [CharZero R]` with non-torsion unit `u : Rˣ`, for EVERY
order `r : ℕ` and EVERY linear differential operator `L(θ) = ∑_{j=0}^r c_j θ^j` with `c r ≠ 0`,
NO rational pair `(P, Q) ∈ R[X]²` (`Q ≠ 0`) solves
`(1 - X)^{r+1} (P(X) Q(u X) - P(u X) Q(X)) = (telescopedEulerianNum c r)(X) Q(X) Q(u X)`. -/
theorem no_rational_telescoped_theta_qDiff {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    (u : Rˣ) (hnt : ∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1)
    (c : ℕ → R) (r : ℕ) (hcr : c r ≠ 0)
    {P Q : R[X]} (hQ : Q ≠ 0)
    (heq : (1 - X) ^ (r + 1) * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) =
      telescopedEulerianNum c r * Q * polyQShift (u : R) Q) : False := by
  have hfac : (r.factorial : R) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero r)
  have hC1 : (telescopedEulerianNum c r).eval 1 ≠ 0 := by
    rw [eval_one_telescopedEulerianNum]
    exact mul_ne_zero hcr hfac
  exact no_rational_qDiff_pole_at_one u hnt (Nat.succ_le_succ (Nat.zero_le r)) hC1 P Q hQ heq

end InhomogeneousAndHypertranscendence

/-! ## Tier 4 — Located `AdelicStep` cuts and cut-transcendence over `ℚ` (`0 ℝ`) -/

section AdelicCutTranscendence

/-- The `X`-adic ideals `(Xⁿ)` in `ℚ[X]`. -/
noncomputable def xPolyIdeal (n : ℕ) : Ideal ℚ[X] :=
  Ideal.span {X ^ n}

/-- The `X`-adic ideals `(Xⁿ)` form an antitone filtration. -/
theorem xPolyIdeal_antitone : Antitone xPolyIdeal := by
  intro _ _ hnm
  exact Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow X hnm)

/-- Ratio-test tail bound over `ℚ`: if `a ≥ 0` and `a_{k+1} ≤ ρ a_k` for `k ≥ n` with `ρ < 1`,
then `∑_{n≤k<m} a_k ≤ a_n / (1 - ρ)`. -/
theorem sum_Ico_le_of_ratio_rat {a : ℕ → ℚ} {ρ : ℚ} (hρ : ρ < 1) (ha : ∀ k, 0 ≤ a k) {n : ℕ}
    (h : ∀ k, n ≤ k → a (k + 1) ≤ ρ * a k) {m : ℕ} (hm : n ≤ m) :
    ∑ k ∈ Ico n m, a k ≤ a n / (1 - ρ) := by
  have hd : 0 < 1 - ρ := by linarith
  have hadd : ∀ m', n ≤ m' → (∑ k ∈ Ico n m', a k) + a m' / (1 - ρ) ≤ a n / (1 - ρ) := by
    intro m' hm'
    induction m', hm' using Nat.le_induction with
    | base => simp
    | succ k hnk ih =>
      rw [Finset.sum_Ico_succ_top hnk]
      have h1 := h k hnk
      have ht : a k = a k / (1 - ρ) * (1 - ρ) := (div_mul_cancel₀ _ hd.ne').symm
      have hb : a (k + 1) / (1 - ρ) ≤ ρ * (a k / (1 - ρ)) := by
        rw [← mul_div_assoc]
        exact div_le_div_of_nonneg_right h1 hd.le
      linarith
  have := hadd m hm
  have : 0 ≤ a m / (1 - ρ) := div_nonneg (ha m) hd.le
  linarith

/-- Scaling both sides of an `Agree` relation by a rational constant `c`. -/
theorem agree_const_mul_rat (c : ℚ) {s t : ℕ → ℚ} (h : Agree s t) :
    Agree (fun n => c * s n) (fun n => c * t n) := by
  intro ε hε
  obtain ⟨N, hN⟩ := h (ε / (|c| + 1)) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  rw [← mul_sub, abs_mul]
  have hstep := hN n hn
  have hc := abs_nonneg c
  calc |c| * |s n - t n| ≤ (|c| + 1) * (ε / (|c| + 1)) := by
        apply mul_le_mul (by linarith) hstep (abs_nonneg _) (by linarith)
    _ = ε := by rw [mul_comm]; exact div_mul_cancel₀ ε (by positivity)

/-- For `0 < q < 1`, the finite $q$-Pochhammer symbol `qPoch q k = ∏_{j<k} (1 - q^{j+1})` is positive. -/
theorem qPoch_pos_rat {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) : 0 < qPoch q k := by
  unfold qPoch
  refine Finset.prod_pos fun j _ => ?_
  have : q ^ (j + 1) < 1 := pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero j)
  linarith

/-- Step rule `qPoch q (k + 1) = qPoch q k * (1 - q^{k+1})`. -/
theorem qPoch_succ_rat (q : ℚ) (k : ℕ) :
    qPoch q (k + 1) = qPoch q k * (1 - q ^ (k + 1)) := by
  unfold qPoch
  rw [Finset.prod_range_succ]

/-- Coefficient `1 / (1 - q^{k+1})` of `w^{k+1}` in the quantum logarithm `L_{1,q}(w)`. -/
def qLogCoeff (q : ℚ) (k : ℕ) : ℚ := 1 / (1 - q ^ (k + 1))

/-- Coefficient `1 / ((k + 1)(1 - q^{k+1}))` of `w^{k+1}` in the quantum dilogarithm `Li_{2,q}(w)`. -/
def qDilogCoeff (q : ℚ) (k : ℕ) : ℚ := 1 / (((k : ℚ) + 1) * (1 - q ^ (k + 1)))

/-- Stage `n` polynomial of the quantum logarithm `L_{1,q}^{(n)}(X) = ∑_{k<n} X^{k+1} / (1 - q^{k+1})`. -/
noncomputable def qLogPoly (q : ℚ) (n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C (qLogCoeff q k) * X ^ (k + 1)

/-- Stage `n` polynomial of the quantum dilogarithm
`Li_{2,q}^{(n)}(X) = ∑_{k<n} X^{k+1} / ((k+1)(1 - q^{k+1}))`. -/
noncomputable def qDilogPoly (q : ℚ) (n : ℕ) : ℚ[X] :=
  ∑ k ∈ range n, C (qDilogCoeff q k) * X ^ (k + 1)

/-- The `X`-adic tower of the quantum logarithm `L_{1,q}`. -/
noncomputable def qLogTower (q : ℚ) : AdicCut ℚ[X] where
  ideal n := xPolyIdeal (n + 1)
  ideal_anti := fun _ _ h => xPolyIdeal_antitone (by omega)
  stage := qLogPoly q
  compat n := by
    rw [qLogPoly, qLogPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

/-- The `X`-adic tower of the quantum dilogarithm `Li_{2,q}`. -/
noncomputable def qDilogTower (q : ℚ) : AdicCut ℚ[X] where
  ideal n := xPolyIdeal (n + 1)
  ideal_anti := fun _ _ h => xPolyIdeal_antitone (by omega)
  stage := qDilogPoly q
  compat n := by
    rw [qDilogPoly, qDilogPoly, Finset.sum_range_succ, add_sub_cancel_left]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)

/-- Exact stage identity `θ(Li_{2,q}^{(n)}) = L_{1,q}^{(n)}` in `ℚ[X]`. -/
theorem thetaDeriv_qDilogPoly (q : ℚ) (n : ℕ) :
    thetaDeriv (qDilogPoly q n) = qLogPoly q n := by
  unfold thetaDeriv qDilogPoly qLogPoly
  rw [map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hk1 : ((k : ℚ) + 1) ≠ 0 := by positivity
  rw [derivative_C_mul_X_pow, Nat.add_sub_cancel]
  have hc : qDilogCoeff q k * ((k + 1 : ℕ) : ℚ) = qLogCoeff q k := by
    unfold qDilogCoeff qLogCoeff
    push_cast
    rw [one_div, mul_inv_rev, mul_assoc, inv_mul_cancel₀ hk1, mul_one, ← one_div]
  rw [hc, ← mul_assoc, mul_comm X (C _), mul_assoc, ← pow_succ']

/-- Realised stage sequence `L_{1,q}^{(n)}(w)` of the quantum logarithm. -/
def qLogStage (q w : ℚ) (n : ℕ) : ℚ :=
  ∑ k ∈ range n, qLogCoeff q k * w ^ (k + 1)

/-- Realised stage sequence `Li_{2,q}^{(n)}(w)` of the quantum dilogarithm. -/
def qDilogStage (q w : ℚ) (n : ℕ) : ℚ :=
  ∑ k ∈ range n, qDilogCoeff q k * w ^ (k + 1)

/-- Polynomial evaluation matches `qLogStage`. -/
theorem eval_qLogPoly (q w : ℚ) (n : ℕ) :
    (qLogPoly q n).eval w = qLogStage q w n := by
  rw [qLogPoly, eval_finset_sum, qLogStage]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-- Polynomial evaluation matches `qDilogStage`. -/
theorem eval_qDilogPoly (q w : ℚ) (n : ℕ) :
    (qDilogPoly q n).eval w = qDilogStage q w n := by
  rw [qDilogPoly, eval_finset_sum, qDilogStage]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_mul, eval_C, eval_pow, eval_X]

/-- **Exact finite-stage $q$-difference identity for `L_{1,q}`:**
`(1 - w) (L_{1,q}^{(n)}(w) - L_{1,q}^{(n)}(q w)) = w - w^{n+1}`. -/
theorem qLogStage_fe {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (n : ℕ) :
    (1 - w) * (qLogStage q w n - qLogStage q (q * w) n) = w - w ^ (n + 1) := by
  have hdiff : qLogStage q w n - qLogStage q (q * w) n = ∑ k ∈ range n, w ^ (k + 1) := by
    unfold qLogStage
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    have hqk : 1 - q ^ (k + 1) ≠ 0 := by
      have : q ^ (k + 1) < 1 := pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero k)
      linarith
    unfold qLogCoeff
    rw [mul_pow, ← mul_sub]
    calc 1 / (1 - q ^ (k + 1)) * (w ^ (k + 1) - q ^ (k + 1) * w ^ (k + 1))
        = (1 / (1 - q ^ (k + 1)) * (1 - q ^ (k + 1))) * w ^ (k + 1) := by ring
      _ = w ^ (k + 1) := by rw [one_div_mul_cancel hqk, one_mul]
  rw [hdiff]
  clear hdiff
  induction n with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    have hp : w ^ (m + 1 + 1) = w ^ (m + 1) * w := pow_succ w (m + 1)
    rw [hp]
    ring

/-- **Exact finite-stage $q$-difference identity for `Li_{2,q}`:**
`Li_{2,q}^{(n)}(w) - Li_{2,q}^{(n)}(q w) = ∑_{k<n} w^{k+1} / (k + 1)`, the exact stage `n`
of `-log(1 - w)`. -/
theorem qDilogStage_fe {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (n : ℕ) :
    qDilogStage q w n - qDilogStage q (q * w) n =
      ∑ k ∈ range n, w ^ (k + 1) / ((k : ℚ) + 1) := by
  unfold qDilogStage
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hqk : 1 - q ^ (k + 1) ≠ 0 := by
    have : q ^ (k + 1) < 1 := pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero k)
    linarith
  have hk1 : ((k : ℚ) + 1) ≠ 0 := by positivity
  unfold qDilogCoeff
  rw [mul_pow, ← mul_sub, eq_div_iff hk1]
  calc 1 / (((k : ℚ) + 1) * (1 - q ^ (k + 1))) * (w ^ (k + 1) - q ^ (k + 1) * w ^ (k + 1)) *
          ((k : ℚ) + 1)
      = (1 / (((k : ℚ) + 1) * (1 - q ^ (k + 1))) * (((k : ℚ) + 1) * (1 - q ^ (k + 1)))) *
          w ^ (k + 1) := by ring
    _ = w ^ (k + 1) := by rw [one_div_mul_cancel (mul_ne_zero hk1 hqk), one_mul]

/-- Explicit geometric tail rate `|w|^{n+1} / ((1 - q)(1 - |w|))` on `|w| < 1`. -/
def qPolylogRate (q w : ℚ) (n : ℕ) : ℚ :=
  (|w| ^ (n + 1) / (1 - |w|)) / (1 - q)

/-- Geometric tail bound `∑_{n≤k<m} |w|^{k+1} ≤ |w|^{n+1} / (1 - |w|)` on `|w| < 1`. -/
private theorem geom_abs_pow_Ico_le {w : ℚ} (hw : |w| < 1) {n m : ℕ} (hnm : n ≤ m) :
    ∑ k ∈ Ico n m, |w| ^ (k + 1) ≤ |w| ^ (n + 1) / (1 - |w|) := by
  refine sum_Ico_le_of_ratio_rat (a := fun k => |w| ^ (k + 1)) hw
    (fun k => pow_nonneg (abs_nonneg w) (k + 1)) (fun k _ => ?_) hnm
  exact (pow_succ' |w| (k + 1)).le

/-- Termwise bound `|qLogCoeff q k * w^{k+1}| ≤ |w|^{k+1} / (1 - q)`. -/
private theorem abs_qLogTerm_le {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (k : ℕ) :
    |qLogCoeff q k * w ^ (k + 1)| ≤ |w| ^ (k + 1) / (1 - q) := by
  have hq : 0 < 1 - q := by linarith
  have hqk : 1 - q ≤ 1 - q ^ (k + 1) := by
    have : q ^ (k + 1) ≤ q := pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero k)
    linarith
  have hqk_pos : 0 < 1 - q ^ (k + 1) := by linarith
  unfold qLogCoeff
  rw [abs_mul, abs_div, abs_one, abs_of_pos hqk_pos, abs_pow, one_div_mul_eq_div]
  exact div_le_div_of_nonneg_left (pow_nonneg (abs_nonneg w) _) hq hqk

/-- Termwise bound `|qDilogCoeff q k * w^{k+1}| ≤ |w|^{k+1} / (1 - q)`. -/
private theorem abs_qDilogTerm_le {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (k : ℕ) :
    |qDilogCoeff q k * w ^ (k + 1)| ≤ |w| ^ (k + 1) / (1 - q) := by
  have hq : 0 < 1 - q := by linarith
  have hqk : 1 - q ≤ 1 - q ^ (k + 1) := by
    have : q ^ (k + 1) ≤ q := pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero k)
    linarith
  have hqk_pos : 0 < 1 - q ^ (k + 1) := by linarith
  have hk1 : (1 : ℚ) ≤ (k : ℚ) + 1 := by
    have : (0 : ℚ) ≤ k := Nat.cast_nonneg k
    linarith
  have hden : 1 - q ≤ ((k : ℚ) + 1) * (1 - q ^ (k + 1)) := by
    calc 1 - q = 1 * (1 - q) := (one_mul _).symm
      _ ≤ ((k : ℚ) + 1) * (1 - q ^ (k + 1)) := mul_le_mul hk1 hqk hq.le (by positivity)
  have hden_pos : 0 < ((k : ℚ) + 1) * (1 - q ^ (k + 1)) := by positivity
  unfold qDilogCoeff
  rw [abs_mul, abs_div, abs_one, abs_of_pos hden_pos, abs_pow, one_div_mul_eq_div]
  exact div_le_div_of_nonneg_left (pow_nonneg (abs_nonneg w) _) hq hden

/-- The geometric rate `qPolylogRate q w n` tends to `0` on `|w| < 1`. -/
theorem qPolylogRate_small {q : ℚ} (h1 : q < 1) {w : ℚ} (hw : |w| < 1)
    (ε : ℚ) (hε : 0 < ε) : ∃ n, qPolylogRate q w n < ε := by
  have hq : 0 < 1 - q := by linarith
  have hw1 : 0 < 1 - |w| := by linarith
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (mul_pos (mul_pos hε hq) hw1) hw
  refine ⟨n, ?_⟩
  unfold qPolylogRate
  rw [div_lt_iff₀ hq, div_lt_iff₀ hw1]
  have hpow : |w| ^ (n + 1) ≤ |w| ^ n :=
    pow_le_pow_of_le_one (abs_nonneg w) hw.le (Nat.le_succ n)
  exact lt_of_le_of_lt hpow hn

/-- **The quantum logarithm `L_{1,q}(w)` on `|w| < 1` as a located `AdelicStep ℚ[X] ℚ` cut.** -/
noncomputable def qLogStep {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (hw : |w| < 1) :
    AdelicStep ℚ[X] ℚ where
  tower := qLogTower q
  real := evalRingHom w
  rate := qPolylogRate q w
  tail n m hnm := by
    have hq : 0 < 1 - q := by linarith
    show |(qLogPoly q m).eval w - (qLogPoly q n).eval w| ≤ qPolylogRate q w n
    rw [eval_qLogPoly, eval_qLogPoly, qLogStage, qLogStage,
      ← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    calc |∑ k ∈ Ico n m, qLogCoeff q k * w ^ (k + 1)|
        ≤ ∑ k ∈ Ico n m, |qLogCoeff q k * w ^ (k + 1)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ k ∈ Ico n m, |w| ^ (k + 1) / (1 - q) :=
          Finset.sum_le_sum fun k _ => abs_qLogTerm_le h0 h1 w k
      _ = (∑ k ∈ Ico n m, |w| ^ (k + 1)) / (1 - q) := by
          simp only [div_eq_mul_inv, Finset.sum_mul]
      _ ≤ qPolylogRate q w n :=
          div_le_div_of_nonneg_right (geom_abs_pow_Ico_le hw hnm) hq.le
  rate_small := qPolylogRate_small h1 hw

/-- **The quantum dilogarithm `Li_{2,q}(w)` on `|w| < 1` as a located `AdelicStep ℚ[X] ℚ` cut.** -/
noncomputable def qDilogStep {q : ℚ} (h0 : 0 < q) (h1 : q < 1) (w : ℚ) (hw : |w| < 1) :
    AdelicStep ℚ[X] ℚ where
  tower := qDilogTower q
  real := evalRingHom w
  rate := qPolylogRate q w
  tail n m hnm := by
    have hq : 0 < 1 - q := by linarith
    show |(qDilogPoly q m).eval w - (qDilogPoly q n).eval w| ≤ qPolylogRate q w n
    rw [eval_qDilogPoly, eval_qDilogPoly, qDilogStage, qDilogStage,
      ← Finset.sum_range_add_sum_Ico _ hnm, add_sub_cancel_left]
    calc |∑ k ∈ Ico n m, qDilogCoeff q k * w ^ (k + 1)|
        ≤ ∑ k ∈ Ico n m, |qDilogCoeff q k * w ^ (k + 1)| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ k ∈ Ico n m, |w| ^ (k + 1) / (1 - q) :=
          Finset.sum_le_sum fun k _ => abs_qDilogTerm_le h0 h1 w k
      _ = (∑ k ∈ Ico n m, |w| ^ (k + 1)) / (1 - q) := by
          simp only [div_eq_mul_inv, Finset.sum_mul]
      _ ≤ qPolylogRate q w n :=
          div_le_div_of_nonneg_right (geom_abs_pow_Ico_le hw hnm) hq.le
  rate_small := qPolylogRate_small h1 hw

/-- **`L_{1,q}` $q$-difference equation on cuts (`|w| < 1`):**
`Agree (qLogStage q w) (fun n => qLogStage q (q * w) n + w / (1 - w))`. -/
theorem qLog_fe_agree {q : ℚ} (h0 : 0 < q) (h1 : q < 1) {w : ℚ} (hw : |w| < 1) :
    Agree (qLogStage q w) (fun n => qLogStage q (q * w) n + w / (1 - w)) := by
  have hw1 : 0 < 1 - w := by
    have := (abs_lt.mp hw).2
    linarith
  intro ε hε
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (mul_pos hε hw1) hw
  refine ⟨N, fun n hn => ?_⟩
  have hfe := qLogStage_fe h0 h1 w n
  have hsub : qLogStage q w n - (qLogStage q (q * w) n + w / (1 - w)) =
      -(w ^ (n + 1) / (1 - w)) := by
    apply mul_left_cancel₀ hw1.ne'
    calc (1 - w) * (qLogStage q w n - (qLogStage q (q * w) n + w / (1 - w)))
        = (1 - w) * (qLogStage q w n - qLogStage q (q * w) n) - (1 - w) * (w / (1 - w)) := by ring
      _ = (w - w ^ (n + 1)) - w := by rw [hfe, mul_div_cancel₀ _ hw1.ne']
      _ = (1 - w) * -(w ^ (n + 1) / (1 - w)) := by
          rw [mul_neg, mul_div_cancel₀ _ hw1.ne']; ring
  rw [hsub, abs_neg, abs_div, abs_of_pos hw1, abs_pow, div_le_iff₀ hw1]
  have hpow : |w| ^ (n + 1) ≤ |w| ^ N :=
    pow_le_pow_of_le_one (abs_nonneg w) hw.le (by omega)
  exact hpow.trans hN.le

/-- Constant sequences agree if and only if their values are equal. -/
theorem eq_of_agree_const {a b : ℚ} (h : Agree (fun _ => a) (fun _ => b)) : a = b := by
  by_contra hne
  have hpos : 0 < |a - b| / 2 := half_pos (abs_pos.mpr (sub_ne_zero.mpr hne))
  obtain ⟨N, hN⟩ := h (|a - b| / 2) hpos
  have := hN N le_rfl
  linarith

/-- If a polynomial `M ∈ ℚ[X]` vanishes on all geometric points `c · q^{m+2}` (`c ≠ 0`,
`0 < q < 1`), then `M = 0`. -/
theorem eq_zero_of_eval_scaled_pow_eq_zero {q c : ℚ} (h0 : 0 < q) (h1 : q < 1) (hc : c ≠ 0)
    {M : ℚ[X]} (hM_ev : ∀ m : ℕ, M.eval (c * q ^ (m + 2)) = 0) : M = 0 := by
  by_contra hM0
  have hinj : Function.Injective (fun m : ℕ => c * q ^ (m + 2)) := by
    intro m₁ m₂ heq
    have hpow : q ^ (m₁ + 2) = q ^ (m₂ + 2) := mul_left_cancel₀ hc heq
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (pow_lt_pow_right_of_lt_one₀ h0 h1 (Nat.add_lt_add_right hlt 2)).ne hpow.symm
    · exact (pow_lt_pow_right_of_lt_one₀ h0 h1 (Nat.add_lt_add_right hgt 2)).ne hpow
  let S : Finset ℚ := (Finset.range (M.natDegree + 1)).image (fun m : ℕ => c * q ^ (m + 2))
  have hcard : S.card = M.natDegree + 1 := by
    rw [Finset.card_image_of_injective _ hinj, Finset.card_range]
  have hsub : S ⊆ M.roots.toFinset := by
    intro x hx
    obtain ⟨m, -, rfl⟩ := Finset.mem_image.mp hx
    rw [Multiset.mem_toFinset, Polynomial.mem_roots hM0]
    exact hM_ev m
  have hle1 : S.card ≤ M.roots.toFinset.card := Finset.card_le_card hsub
  have hle2 : M.roots.toFinset.card ≤ M.roots.card := Multiset.toFinset_card_le M.roots
  have hle3 : M.roots.card ≤ M.natDegree := Polynomial.card_roots' M
  omega

/-- Every rational `q` with `0 < q < 1` gives a non-torsion unit `Units.mk0 q h0.ne'` in `ℚˣ`. -/
theorem rat_unit_nonTorsion {q : ℚ} (h0 : 0 < q) (h1 : q < 1) :
    ∀ n : ℕ, 1 ≤ n → ((Units.mk0 q h0.ne' : ℚˣ) : ℚ) ^ n ≠ 1 := by
  intro n hn
  simp only [Units.val_mk0]
  exact (pow_lt_one₀ h0.le h1 (by omega)).ne

/-- **Cut-transcendence of any Euler $q$-exponential cut family `E` (`0 ℝ`):**
For rational `0 < q < 1`, if `E : ℚ → ℕ → ℚ` satisfies Euler's $q$-difference cut identity
`Agree (E w) (fun n => (1 - w) * E (q * w) n)` on `|w| < 1 - q` and does not agree with `0` on
negative arguments `-(1 - q)/2 · q^{m+2}`, then NO rational function `(P, Q) ∈ ℚ[X]²` (`Q ≠ 0`)
agrees with `E` on `|w| < 1 - q`. (Applies directly to `QOU.Core.QExpEulerStep.eulerE q`.) -/
theorem no_rational_agree_of_euler_fe {q : ℚ} (h0 : 0 < q) (h1 : q < 1)
    (E : ℚ → ℕ → ℚ)
    (hfe : ∀ w : ℚ, |w| < 1 - q → Agree (E w) (fun n => (1 - w) * E (q * w) n))
    (hnz : ∀ u : ℚ, 0 < u → u < 1 - q → ¬ Agree (E (-u)) (fun _ => 0))
    (P Q : ℚ[X]) (hQ : Q ≠ 0)
    (hrat : ∀ w : ℚ, |w| < 1 - q → Q.eval w ≠ 0 → Agree (E w) (fun _ => P.eval w / Q.eval w)) :
    False := by
  let D : ℚ[X] := P * polyQShift q Q - (1 - X) * polyQShift q P * Q
  let B : ℚ[X] := Q * polyQShift q Q
  have hB0 : B ≠ 0 := mul_ne_zero hQ (polyQShift_ne_zero h0.ne' hQ)
  set c : ℚ := -((1 - q) / 2)
  have hc0 : c ≠ 0 := by
    have : 0 < 1 - q := by linarith
    simp only [c]
    linarith
  have hw_patch : ∀ m : ℕ, |c * q ^ (m + 2)| < 1 - q := by
    intro m
    have hq1 : 0 < 1 - q := by linarith
    have hpow_le : q ^ (m + 2) ≤ 1 := pow_le_one₀ h0.le h1.le
    have hpow_pos : 0 < q ^ (m + 2) := pow_pos h0 _
    rw [abs_mul, abs_neg, abs_of_pos (half_pos hq1), abs_of_pos hpow_pos]
    nlinarith
  have hBD_zero : B * D = 0 := by
    refine eq_zero_of_eval_scaled_pow_eq_zero h0 h1 hc0 fun m => ?_
    set w : ℚ := c * q ^ (m + 2)
    have hw_abs : |w| < 1 - q := hw_patch m
    have hqw_abs : |q * w| < 1 - q := by
      rw [abs_mul, abs_of_pos h0]
      nlinarith [abs_nonneg w]
    rw [eval_mul]
    by_cases hBw : B.eval w = 0
    · rw [hBw, zero_mul]
    · have hQw : Q.eval w ≠ 0 := fun h0' => hBw (by simp [B, eval_mul, h0'])
      have hQqw : Q.eval (q * w) ≠ 0 :=
        fun h0' => hBw (by simp [B, eval_mul, eval_polyQShift, h0'])
      have h1_ag := hrat w hw_abs hQw
      have h2_ag := hfe w hw_abs
      have h3_ag := agree_const_mul_rat (1 - w) (hrat (q * w) hqw_abs hQqw)
      have heq_val : P.eval w / Q.eval w = (1 - w) * (P.eval (q * w) / Q.eval (q * w)) :=
        eq_of_agree_const (h1_ag.symm.trans (h2_ag.trans h3_ag))
      have hDew : D.eval w = 0 := by
        simp only [D, eval_sub, eval_mul, eval_one, eval_X, eval_polyQShift]
        have hclr : P.eval w * Q.eval (q * w) = (1 - w) * P.eval (q * w) * Q.eval w := by
          have h1 := heq_val
          rw [mul_div_assoc', div_eq_div_iff hQw hQqw] at h1
          linear_combination h1
        linear_combination hclr
      rw [hDew, mul_zero]
  have hD0 : D = 0 := (mul_eq_zero.mp hBD_zero).resolve_left hB0
  have heq_poly : P * polyQShift q Q = (1 - X) * polyQShift q P * Q := sub_eq_zero.mp hD0
  have hP0 : P = 0 := by
    by_contra hP_ne
    exact no_rational_qExpEuler h0.ne' hP_ne hQ heq_poly
  have hex_nonpole : ∃ m : ℕ, Q.eval (c * q ^ (m + 2)) ≠ 0 := by
    by_contra hall
    push_neg at hall
    exact hQ (eq_zero_of_eval_scaled_pow_eq_zero h0 h1 hc0 hall)
  obtain ⟨m, hmQ⟩ := hex_nonpole
  set u : ℚ := ((1 - q) / 2) * q ^ (m + 2)
  have hu_pos : 0 < u := mul_pos (half_pos (by linarith)) (pow_pos h0 _)
  have hu_lt : u < 1 - q := by
    have := hw_patch m
    rw [show c * q ^ (m + 2) = -u by simp [c, u], abs_neg, abs_of_pos hu_pos] at this
    exact this
  have hQu : Q.eval (-u) ≠ 0 := by
    convert hmQ using 2
    simp [c, u]
  have hag0 : Agree (E (-u)) (fun _ => 0) := by
    have := hrat (-u) (by rwa [abs_neg, abs_of_pos hu_pos]) hQu
    simpa [hP0] using this
  exact hnz u hu_pos hu_lt hag0

/-- **Cut-transcendence of any Jackson $q$-Gamma cut family `G` on `0 ≤ a ≤ q` (`0 ℝ`):**
For rational `0 < q < 1`, if `G : ℚ → ℕ → ℚ` satisfies `Agree (G (q * a)) (fun n => (1 - a) * G a n)`
on `0 ≤ a ≤ q` and `Agree (G q) (fun _ => 1)`, then NO rational function `(P, Q) ∈ ℚ[X]²`
(`Q ≠ 0`) agrees with `G` across non-pole points of `0 ≤ a ≤ q`.
(Applies directly to `QOU.Core.QGammaStep.P q` via `qgamma_fe_agree` and `stage_at_q`.) -/
theorem no_rational_agree_of_qGamma_fe {q : ℚ} (h0 : 0 < q) (h1 : q < 1)
    (G : ℚ → ℕ → ℚ)
    (hfe : ∀ a : ℚ, 0 ≤ a → a ≤ q → Agree (G (q * a)) (fun n => (1 - a) * G a n))
    (hbase : Agree (G q) (fun _ => 1))
    (P Q : ℚ[X]) (hQ : Q ≠ 0)
    (hrat : ∀ a : ℚ, 0 ≤ a → a ≤ q → Q.eval a ≠ 0 →
      Agree (G a) (fun _ => P.eval a / Q.eval a)) :
    False := by
  have hpow_ag : ∀ m : ℕ, Agree (G (q ^ (m + 1))) (fun _ => qPoch q m) := by
    intro m
    induction m with
    | zero => simpa [qPoch] using hbase
    | succ m ih =>
      have ha0 : 0 ≤ q ^ (m + 1) := pow_nonneg h0.le _
      have haq : q ^ (m + 1) ≤ q := pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero m)
      have hstep := hfe (q ^ (m + 1)) ha0 haq
      have hmul := agree_const_mul_rat (1 - q ^ (m + 1)) ih
      have hrew : q * q ^ (m + 1) = q ^ (m + 2) := by rw [← pow_succ']
      rw [hrew] at hstep
      have hpoch : (fun _ : ℕ => (1 - q ^ (m + 1)) * qPoch q m) =
          (fun _ : ℕ => qPoch q (m + 1)) := by
        funext _
        rw [qPoch_succ_rat, mul_comm]
      rw [hpoch] at hmul
      exact hstep.trans hmul
  let D : ℚ[X] := polyQShift q P * Q - (1 - X) * P * polyQShift q Q
  let B : ℚ[X] := Q * polyQShift q Q
  have hB0 : B ≠ 0 := mul_ne_zero hQ (polyQShift_ne_zero h0.ne' hQ)
  have hBD_zero : B * D = 0 := by
    refine eq_zero_of_eval_scaled_pow_eq_zero h0 h1 (c := 1) one_ne_zero fun m => ?_
    set a : ℚ := (1 : ℚ) * q ^ (m + 2)
    have ha0 : 0 ≤ a := by simp only [a, one_mul]; exact pow_nonneg h0.le _
    have haq : a ≤ q := by
      simp only [a, one_mul]
      exact pow_le_of_le_one h0.le h1.le (by omega)
    have hqa0 : 0 ≤ q * a := mul_nonneg h0.le ha0
    have hqaq : q * a ≤ q := by
      have : q * a ≤ q * q := mul_le_mul_of_nonneg_left haq h0.le
      nlinarith
    rw [eval_mul]
    by_cases hBa : B.eval a = 0
    · rw [hBa, zero_mul]
    · have hQa : Q.eval a ≠ 0 := fun h0' => hBa (by simp [B, eval_mul, h0'])
      have hQqa : Q.eval (q * a) ≠ 0 :=
        fun h0' => hBa (by simp [B, eval_mul, eval_polyQShift, h0'])
      have h1_ag := hrat (q * a) hqa0 hqaq hQqa
      have h2_ag := hfe a ha0 haq
      have h3_ag := agree_const_mul_rat (1 - a) (hrat a ha0 haq hQa)
      have heq_val : P.eval (q * a) / Q.eval (q * a) = (1 - a) * (P.eval a / Q.eval a) :=
        eq_of_agree_const (h1_ag.symm.trans (h2_ag.trans h3_ag))
      have hDea : D.eval a = 0 := by
        simp only [D, eval_sub, eval_mul, eval_one, eval_X, eval_polyQShift]
        have hclr : P.eval (q * a) * Q.eval a = (1 - a) * P.eval a * Q.eval (q * a) := by
          have h1 := heq_val
          rw [mul_div_assoc', div_eq_div_iff hQqa hQa] at h1
          linear_combination h1
        linear_combination hclr
      rw [hDea, mul_zero]
  have hD0 : D = 0 := (mul_eq_zero.mp hBD_zero).resolve_left hB0
  have heq_poly : polyQShift q P * Q = (1 - X) * P * polyQShift q Q := sub_eq_zero.mp hD0
  have hP0 : P = 0 := by
    by_contra hP_ne
    exact no_rational_qGamma h0.ne' hP_ne hQ heq_poly
  have hex_nonpole : ∃ m : ℕ, Q.eval ((1 : ℚ) * q ^ (m + 2)) ≠ 0 := by
    by_contra hall
    push_neg at hall
    exact hQ (eq_zero_of_eval_scaled_pow_eq_zero h0 h1 one_ne_zero hall)
  obtain ⟨m, hmQ⟩ := hex_nonpole
  have ha0 : 0 ≤ q ^ (m + 2) := pow_nonneg h0.le _
  have haq : q ^ (m + 2) ≤ q := pow_le_of_le_one h0.le h1.le (by omega)
  have hQa : Q.eval (q ^ (m + 2)) ≠ 0 := by simpa using hmQ
  have hag0 : Agree (G (q ^ (m + 2))) (fun _ => 0) := by
    have := hrat (q ^ (m + 2)) ha0 haq hQa
    simpa [hP0] using this
  have hzero_eq := eq_of_agree_const (hag0.symm.trans (hpow_ag (m + 1)))
  exact (qPoch_pos_rat h0 h1 (m + 1)).ne hzero_eq

/-- **`AdelicStep` cut-transcendence of the quantum logarithm `L_{1,q}(w)` over `ℚ(w)` (`0 ℝ`):**
For rational `0 < q < 1`, NO rational function `(P, Q) ∈ ℚ[X] × ℚ[X]` (`Q ≠ 0`) agrees with
`qLogStage q w` across non-pole points of the open unit disc `|w| < 1`. -/
theorem qLogStep_not_rational_on_cuts {q : ℚ} (h0 : 0 < q) (h1 : q < 1)
    (P Q : ℚ[X]) (hQ : Q ≠ 0)
    (hrat : ∀ w : ℚ, |w| < 1 → Q.eval w ≠ 0 →
      Agree (qLogStage q w) (fun _ => P.eval w / Q.eval w)) :
    False := by
  let D : ℚ[X] := (1 - X) * (P * polyQShift q Q - polyQShift q P * Q) - X * Q * polyQShift q Q
  let B : ℚ[X] := Q * polyQShift q Q
  have hB0 : B ≠ 0 := mul_ne_zero hQ (polyQShift_ne_zero h0.ne' hQ)
  have hBD_zero : B * D = 0 := by
    refine eq_zero_of_eval_scaled_pow_eq_zero h0 h1 (c := 1) one_ne_zero fun m => ?_
    set w : ℚ := (1 : ℚ) * q ^ (m + 2)
    have hw_pos : 0 < w := by simp only [w, one_mul]; exact pow_pos h0 _
    have hw_lt1 : w < 1 := by
      simp only [w, one_mul]
      exact pow_lt_one₀ h0.le h1 (by omega)
    have hw_abs : |w| < 1 := by rw [abs_of_pos hw_pos]; exact hw_lt1
    have hqw_abs : |q * w| < 1 := by
      rw [abs_mul, abs_of_pos h0, abs_of_pos hw_pos]
      nlinarith
    rw [eval_mul]
    by_cases hBw : B.eval w = 0
    · rw [hBw, zero_mul]
    · have hQw : Q.eval w ≠ 0 := fun h0' => hBw (by simp [B, eval_mul, h0'])
      have hQqw : Q.eval (q * w) ≠ 0 :=
        fun h0' => hBw (by simp [B, eval_mul, eval_polyQShift, h0'])
      have hw1 : 1 - w ≠ 0 := by linarith
      have h1_ag := hrat w hw_abs hQw
      have h2_ag := qLog_fe_agree h0 h1 hw_abs
      have h3_ag : Agree (fun n => qLogStage q (q * w) n + w / (1 - w))
          (fun _ => P.eval (q * w) / Q.eval (q * w) + w / (1 - w)) :=
        (hrat (q * w) hqw_abs hQqw).add (Agree.refl _)
      have heq_val : P.eval w / Q.eval w =
          P.eval (q * w) / Q.eval (q * w) + w / (1 - w) :=
        eq_of_agree_const (h1_ag.symm.trans (h2_ag.trans h3_ag))
      have hDew : D.eval w = 0 := by
        simp only [D, eval_sub, eval_mul, eval_one, eval_X, eval_polyQShift]
        have hclr : (1 - w) * (P.eval w * Q.eval (q * w) - P.eval (q * w) * Q.eval w) =
            w * Q.eval w * Q.eval (q * w) := by
          have h1 := heq_val
          rw [div_add_div _ _ hQqw hw1, div_eq_div_iff hQw (mul_ne_zero hQqw hw1)] at h1
          linear_combination h1
        linear_combination hclr
      rw [hDew, mul_zero]
  have hD0 : D = 0 := (mul_eq_zero.mp hBD_zero).resolve_left hB0
  exact no_rational_qLog_inhomog (Units.mk0 q h0.ne') (rat_unit_nonTorsion h0 h1) hQ
    (sub_eq_zero.mp hD0)

end AdelicCutTranscendence

/-! ## Tier 5 — Master 1-to-1 theorem for `prop:q-difference-rational-obstruction-and-hypertranscendence` -/

/-- **Master theorem (`prop:q-difference-rational-obstruction-and-hypertranscendence`):**
1. *(Hendriks–Singer homogeneous & cyclic-Galois obstruction)* Over any `[CommRing R] [IsDomain R]`
   with `q ≠ 0` and any `m ≥ 1`, no non-zero pair `(P, Q) ∈ R[X]²` solves the `m`-th power
   Euler $q$-exponential equation `P(X) Q(q X) = (1 - X)^m P(q X) Q(X)` or Jackson $q$-Gamma
   equation `P(q X) Q(X) = (1 - X)^m P(X) Q(q X)`.
2. *(Hendriks–Singer pole-orbit dispersion & Hardouin–Singer all-order differential telescoping)*
   Over any `[CommRing R] [IsDomain R]` with non-torsion unit `u : Rˣ`
   (`∀ n ≥ 1, (u : R)^n ≠ 1`), no pair `(P, Q) ∈ R[X]²` (`Q ≠ 0`) solves the quantum-logarithm
   inhomogeneous equation `(1 - X)(P(X) Q(u X) - P(u X) Q(X)) = X Q(X) Q(u X)` or its
   `θ = X ∂_X` quantum-dilogarithm image, and over `[CharZero R]` no rational pair solves the
   telescoped differential equation `(σ_u - 1) g = L(θ)(X / (1 - X))` for any non-zero linear
   differential operator `L(θ) = ∑_{j≤r} c_j θ^j` (`c_r ≠ 0`).
3. *(`AdelicStep` cut-transcendence over `ℚ` with `0 ℝ`)* For every rational `0 < q < 1`, no
   rational function `(P, Q) ∈ ℚ[X]²` (`Q ≠ 0`) agrees on cuts with any Euler $q$-exponential
   cut family (`no_rational_agree_of_euler_fe`), any Jackson $q$-Gamma cut family
   (`no_rational_agree_of_qGamma_fe`), or the located quantum-logarithm `AdelicStep` cut
   `qLogStage q` (`qLogStep_not_rational_on_cuts`). -/
theorem q_difference_rational_obstruction_and_hypertranscendence :
    (∀ {R : Type*} [CommRing R] [IsDomain R] {q : R}, q ≠ 0 →
      ∀ {m : ℕ}, 1 ≤ m → ∀ {P Q : R[X]}, P ≠ 0 → Q ≠ 0 →
        P * polyQShift q Q ≠ (1 - X) ^ m * polyQShift q P * Q ∧
          polyQShift q P * Q ≠ (1 - X) ^ m * P * polyQShift q Q) ∧
    (∀ {R : Type*} [CommRing R] [IsDomain R] (u : Rˣ),
      (∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1) →
      ∀ (P Q : R[X]), Q ≠ 0 →
        (1 - X) * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) ≠
          X * Q * polyQShift (u : R) Q ∧
        (1 - X) * (thetaRatNum P Q * polyQShift (u : R) (Q ^ 2) -
            polyQShift (u : R) (thetaRatNum P Q) * (Q ^ 2)) ≠
          X * (Q ^ 2) * polyQShift (u : R) (Q ^ 2)) ∧
    (∀ {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (u : Rˣ),
      (∀ n : ℕ, 1 ≤ n → (u : R) ^ n ≠ 1) →
      ∀ (c : ℕ → R) (r : ℕ), c r ≠ 0 → ∀ (P Q : R[X]), Q ≠ 0 →
        (1 - X) ^ (r + 1) * (P * polyQShift (u : R) Q - polyQShift (u : R) P * Q) ≠
          telescopedEulerianNum c r * Q * polyQShift (u : R) Q) ∧
    (∀ {q : ℚ}, 0 < q → q < 1 → ∀ (P Q : ℚ[X]), Q ≠ 0 →
      (∀ (E : ℚ → ℕ → ℚ),
        (∀ w : ℚ, |w| < 1 - q → Agree (E w) (fun n => (1 - w) * E (q * w) n)) →
        (∀ u : ℚ, 0 < u → u < 1 - q → ¬ Agree (E (-u)) (fun _ => 0)) →
        ¬ ∀ w : ℚ, |w| < 1 - q → Q.eval w ≠ 0 →
          Agree (E w) (fun _ => P.eval w / Q.eval w)) ∧
      (∀ (G : ℚ → ℕ → ℚ),
        (∀ a : ℚ, 0 ≤ a → a ≤ q → Agree (G (q * a)) (fun n => (1 - a) * G a n)) →
        Agree (G q) (fun _ => 1) →
        ¬ ∀ a : ℚ, 0 ≤ a → a ≤ q → Q.eval a ≠ 0 →
          Agree (G a) (fun _ => P.eval a / Q.eval a)) ∧
      (¬ ∀ w : ℚ, |w| < 1 → Q.eval w ≠ 0 →
        Agree (qLogStage q w) (fun _ => P.eval w / Q.eval w))) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro R _ _ q hq m hm P Q hP hQ
    exact ⟨no_radical_rational_qExpEuler hq hm hP hQ,
      no_radical_rational_qGamma hq hm hP hQ⟩
  · intro R _ _ u hnt P Q hQ
    exact ⟨no_rational_qLog_inhomog u hnt hQ,
      no_rational_qDilog_via_theta u hnt hQ⟩
  · intro R _ _ _ u hnt c r hcr P Q hQ
    exact no_rational_telescoped_theta_qDiff u hnt c r hcr hQ
  · intro q h0 h1 P Q hQ
    exact ⟨fun E hfe hnz => no_rational_agree_of_euler_fe h0 h1 E hfe hnz P Q hQ,
      fun G hfe hbase => no_rational_agree_of_qGamma_fe h0 h1 G hfe hbase P Q hQ,
      qLogStep_not_rational_on_cuts h0 h1 P Q hQ⟩

end QOU.Core.QDifferenceHypertranscendence
