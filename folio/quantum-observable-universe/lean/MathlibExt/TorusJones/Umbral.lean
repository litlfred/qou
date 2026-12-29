import MathlibExt.TorusJones.Morton
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.NumberTheory.BernoulliPolynomials

/-!
# The substitution `q = e^h` and the Bernoulli umbra

`toExp` is the substitution `X ↦ e^h - 1` from `ℤ⟦X⟧` to `ℚ⟦h⟧`. It is triangular with units on the
diagonal. `umbral` is the functional `y^i ↦ B_i`; it is the value at `N = 0` of the average over
`j < N` (`sumQ_eval`, `sumQ_zero`), and `umbral_linear` gives its values on powers of linear
polynomials as values of Bernoulli polynomials. The coefficient `ec i` of the exponential series is
used only through `i ! * ec i = 1`.
-/

set_option autoImplicit false

open Finset PowerSeries

namespace MathlibExt.TorusJones

/-- The solution of a triangular system with units on the diagonal. -/
noncomputable def triSolve {A : Type*} [CommRing A] (a : ℕ → ℕ → A) (d : ℕ → A) : ℕ → A
  | i => d i - ∑ k : Fin i, a i k * triSolve a d k

theorem triSolve_spec {A : Type*} [CommRing A] {a : ℕ → ℕ → A} (h1 : ∀ i, a i i = 1) (d : ℕ → A)
    (i : ℕ) : d i = ∑ k ∈ range (i + 1), a i k * triSolve a d k := by
  rw [sum_range_succ, h1, one_mul, triSolve, sum_range]; ring

theorem tri_unique {A : Type*} [CommRing A] {a : ℕ → ℕ → A} (h1 : ∀ i, a i i = 1) {x y : ℕ → A}
    (h : ∀ i, ∑ k ∈ range (i + 1), a i k * x k = ∑ k ∈ range (i + 1), a i k * y k) (i : ℕ) :
    x i = y i := by
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    have := h i
    rw [sum_range_succ, sum_range_succ, h1, one_mul, one_mul,
      sum_congr rfl fun k hk => by rw [ih k (mem_range.1 hk)]] at this
    exact add_left_cancel this

theorem hasSubst_exp : HasSubst (exp ℚ - 1 : PowerSeries ℚ) :=
  HasSubst.of_constantCoeff_zero' (by simp)

/-- The substitution `q = e^h` in a Taylor series in `q - 1`. -/
noncomputable def toExp : PowerSeries ℤ →+* PowerSeries ℚ :=
  (substAlgHom hasSubst_exp : PowerSeries ℚ →ₐ[ℚ] PowerSeries ℚ).toRingHom.comp
    (PowerSeries.map (Int.castRingHom ℚ))

/-- The coefficient of `h ^ i` in `(e^h - 1) ^ k`. -/
noncomputable def expCoeff (i k : ℕ) : ℚ := coeff i ((exp ℚ - 1) ^ k)

theorem X_dvd_exp : (X : PowerSeries ℚ) ∣ exp ℚ - 1 := by rw [X_dvd_iff]; simp

theorem expCoeff_of_lt {i k : ℕ} (h : i < k) : expCoeff i k = 0 :=
  X_pow_dvd_iff.1 (pow_dvd_pow_of_dvd X_dvd_exp k) i h

theorem expCoeff_self (i : ℕ) : expCoeff i i = 1 := by
  obtain ⟨u, hu⟩ := X_dvd_exp
  have h1 : constantCoeff u = 1 := by
    have := congrArg (coeff 1) hu
    rw [coeff_succ_X_mul] at this
    simpa [coeff_exp, coeff_one] using this.symm
  rw [expCoeff, hu, mul_pow, coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self]
  simp [h1]

theorem coeff_toExp (f : PowerSeries ℤ) (i : ℕ) :
    coeff i (toExp f) = ∑ k ∈ range (i + 1), expCoeff i k * ((coeff k f : ℤ) : ℚ) := by
  have : toExp f = subst (exp ℚ - 1) (PowerSeries.map (Int.castRingHom ℚ) f) := by
    rw [← coe_substAlgHom hasSubst_exp]; rfl
  rw [this, coeff_subst' hasSubst_exp, finsum_eq_sum_of_support_subset (s := range (i + 1))]
  · refine sum_congr rfl fun k _ => ?_
    rw [coeff_map, smul_eq_mul, mul_comm]; rfl
  · intro k hk
    rw [Function.mem_support] at hk
    by_contra hk'
    refine hk ?_
    rw [show coeff i ((exp ℚ - 1) ^ k) = 0 from
      expCoeff_of_lt (by simpa [Nat.lt_succ_iff] using hk'), smul_zero]

/-- The series `e^{ch}`. -/
noncomputable def expc (c : ℚ) : PowerSeries ℚ := rescale c (exp ℚ)

/-- The coefficient of `h ^ i` in `e^h`. -/
noncomputable def ec (i : ℕ) : ℚ := coeff i (exp ℚ)

theorem factorial_mul_ec (i : ℕ) : (i.factorial : ℚ) * ec i = 1 := by
  have : (i.factorial : ℚ) ≠ 0 := by exact_mod_cast i.factorial_ne_zero
  rw [ec, coeff_exp]; simpa using mul_inv_cancel₀ this

@[simp] theorem ec_zero : ec 0 = 1 := by simpa using factorial_mul_ec 0

@[simp] theorem ec_one : ec 1 = 1 := by simpa using factorial_mul_ec 1

theorem coeff_expc (c : ℚ) (i : ℕ) : coeff i (expc c) = c ^ i * ec i := coeff_rescale _ _ _

theorem expc_add (a b : ℚ) : expc (a + b) = expc a * expc b := (exp_mul_exp_eq_exp_add a b).symm

theorem expc_zero : expc 0 = 1 := by simp [expc]

/-- The unit `e^h`. -/
noncomputable def expU : (PowerSeries ℚ)ˣ where
  val := expc 1
  inv := expc (-1)
  val_inv := by rw [← expc_add, add_neg_cancel, expc_zero]
  inv_val := by rw [← expc_add, neg_add_cancel, expc_zero]

theorem expU_zpow (n : ℤ) : ((expU ^ n : (PowerSeries ℚ)ˣ) : PowerSeries ℚ) = expc n := by
  induction n using Int.induction_on with
  | zero => simp [expc_zero]
  | succ n ih => rw [zpow_add_one, Units.val_mul, ih, Int.cast_add, Int.cast_one, expc_add]; rfl
  | pred n ih => rw [zpow_sub_one, Units.val_mul, ih, Int.cast_sub, Int.cast_one, sub_eq_add_neg,
      expc_add]; rfl

theorem toExp_one_add : toExp (1 + X) = expc 1 := by
  rw [toExp]
  simp only [RingHom.comp_apply, map_add, map_one, map_X]
  have : (substAlgHom hasSubst_exp : PowerSeries ℚ →ₐ[ℚ] PowerSeries ℚ).toRingHom X = exp ℚ - 1 :=
    substAlgHom_X hasSubst_exp
  rw [this, expc]; simp

/-! ### Sums of powers as polynomials in the number of terms -/

/-- The polynomial `Q` with `Σ_{j<N} j^i = N Q(N)`. -/
noncomputable def powQ (i : ℕ) : Polynomial ℚ :=
  Polynomial.C (1 / (i + 1 : ℚ)) * (Polynomial.bernoulli (i + 1)).divX

theorem powQ_sum (N i : ℕ) : N * (powQ i).eval (N : ℚ) = ∑ j ∈ range N, (j : ℚ) ^ i := by
  have h1 := Polynomial.sum_range_pow_eq_bernoulli_sub N i
  have h2 := congrArg (Polynomial.eval (N : ℚ)) (Polynomial.divX_mul_X_add (Polynomial.bernoulli (i
      + 1)))
  rw [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C] at h2
  have h3 : (Polynomial.bernoulli (i + 1)).coeff 0 = bernoulli (i + 1) := by
    rw [← Polynomial.bernoulli_eval_zero, Polynomial.coeff_zero_eq_eval_zero]
  rw [h3] at h2
  have h4 : (i + 1 : ℚ) ≠ 0 := by positivity
  rw [powQ, Polynomial.eval_mul, Polynomial.eval_C]
  rw [Nat.succ_eq_add_one] at h1
  have h5 := div_mul_cancel₀ (1 : ℚ) h4
  linear_combination (1 / (i + 1 : ℚ)) * h2 - (1 / (i + 1 : ℚ)) * h1 +
    (∑ j ∈ range N, (j : ℚ) ^ i) * h5

theorem powQ_zero (i : ℕ) : (powQ i).eval 0 = bernoulli i := by
  have h1 : (Polynomial.bernoulli (i + 1)).coeff 1 = bernoulli i * (i + 1) := by
    rw [Polynomial.bernoulli_def, Polynomial.finset_sum_coeff,
      sum_eq_single_of_mem 1 (mem_range.2 (by omega)) fun j _ hj => Polynomial.coeff_monomial_of_ne
          _ hj.symm,
      Polynomial.coeff_monomial_same]
    simp
  rw [powQ, Polynomial.eval_mul, Polynomial.eval_C, ← Polynomial.coeff_zero_eq_eval_zero,
    Polynomial.coeff_divX, zero_add, h1]
  have h4 : (i + 1 : ℚ) ≠ 0 := by positivity
  rw [mul_comm, mul_assoc, mul_one_div_cancel h4, mul_one]

/-- The umbral functional `y^i ↦ B_i`. -/
noncomputable def umbral : Polynomial ℚ →ₗ[ℚ] ℚ := Polynomial.lsum fun i =>
  LinearMap.mulRight ℚ (bernoulli i)

theorem umbral_monomial (i : ℕ) (c : ℚ) : umbral (Polynomial.monomial i c) = c * bernoulli i := by
  simp [umbral, Polynomial.lsum_apply]

/-- The sum over `j < N`, divided by `N`, of a polynomial in `j` with coefficients which are
polynomials in `N`. -/
noncomputable def sumQ : Polynomial (Polynomial ℚ) →ₗ[Polynomial ℚ] Polynomial ℚ :=
  Polynomial.lsum fun i => LinearMap.mulRight (Polynomial ℚ) (powQ i)

theorem sumQ_monomial (i : ℕ) (c : Polynomial ℚ) :
    sumQ (Polynomial.monomial i c) = c * powQ i := by
  simp [sumQ, Polynomial.lsum_apply]

theorem sumQ_eval (N : ℕ) (f : Polynomial (Polynomial ℚ)) :
    N * (sumQ f).eval (N : ℚ) = ∑ j ∈ range N, (f.eval (Polynomial.C (j : ℚ))).eval (N : ℚ) := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp only [map_add, Polynomial.eval_add, mul_add, hf, hg, sum_add_distrib]
  | monomial i c =>
    rw [sumQ_monomial, Polynomial.eval_mul, mul_left_comm, powQ_sum, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [Polynomial.eval_monomial, Polynomial.eval_mul, ← Polynomial.C_pow, Polynomial.eval_C]

theorem sumQ_zero (f : Polynomial (Polynomial ℚ)) :
    (sumQ f).eval 0 = umbral (f.map (Polynomial.evalRingHom 0)) := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp only [map_add, Polynomial.eval_add, hf, hg, Polynomial.map_add]
  | monomial i c =>
    rw [sumQ_monomial, Polynomial.eval_mul, powQ_zero, Polynomial.map_monomial, umbral_monomial];
        rfl

/-- `B(M y + k)^n = M^n B_n(k/M)`. -/
theorem umbral_linear {M : ℚ} (hM : M ≠ 0) (k : ℚ) (n : ℕ) :
    umbral ((Polynomial.C M * Polynomial.X + Polynomial.C k) ^ n) =
      M ^ n * (Polynomial.bernoulli n).eval (k / M) := by
  rw [add_pow, map_sum, Polynomial.bernoulli, Polynomial.eval_finset_sum, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := Nat.lt_succ_iff.1 (mem_range.1 hi)
  rw [show (Polynomial.C M * Polynomial.X) ^ i * Polynomial.C k ^ (n - i) *
    ((n.choose i : ℕ) : Polynomial ℚ) = Polynomial.monomial i (M ^ i * k ^ (n - i) * n.choose i) by
      rw [← Polynomial.C_mul_X_pow_eq_monomial, mul_pow]
      simp only [map_mul, map_pow, map_natCast]; ring,
    umbral_monomial, Polynomial.eval_monomial, div_pow]
  have : M ^ n = M ^ i * M ^ (n - i) := by rw [← pow_add]; congr 1; omega
  rw [this]
  have h1 := mul_inv_cancel₀ (pow_ne_zero (n - i) hM)
  rw [div_eq_mul_inv]
  linear_combination (-(M ^ i * k ^ (n - i) * n.choose i * bernoulli i)) * h1

/-- The exponential generating function of `B(f^i)`. -/
noncomputable def umbralExp (f : Polynomial ℚ) : PowerSeries ℚ :=
  PowerSeries.mk fun i => umbral (f ^ i) * ec i

theorem umbralExp_add_C (f : Polynomial ℚ) (c : ℚ) :
    umbralExp (f + Polynomial.C c) = expc c * umbralExp f := by
  ext n
  rw [mul_comm, coeff_mul, umbralExp, coeff_mk, (Commute.all _ _).add_pow', map_sum, sum_mul]
  refine sum_congr rfl fun p hp => ?_
  obtain ⟨i, j⟩ := p
  have hij : i + j = n := mem_antidiagonal.1 hp
  subst hij
  rw [coeff_expc, umbralExp, coeff_mk, map_nsmul, nsmul_eq_mul, ← Polynomial.C_pow, mul_comm (f ^
      i),
    ← Polynomial.smul_eq_C_mul, map_smul, smul_eq_mul]
  have h1 := factorial_mul_ec (i + j)
  have h2 := factorial_mul_ec i
  have h3 := factorial_mul_ec j
  have h4 : ((i + j).choose i : ℚ) * i.factorial * j.factorial = (i + j).factorial := by
    rw [Nat.choose_symm_add]; exact_mod_cast Nat.add_choose_mul_factorial_mul_factorial i j
  have h5 : ((i + j).choose i : ℚ) * ec (i + j) = ec i * ec j := by
    linear_combination (-((i + j).choose i : ℚ) * ec (i + j)) * h2 -
      ((i + j).choose i * ec (i + j) * i.factorial * ec i) * h3 + (ec (i + j) * ec i * ec j) * h4 +
        (ec i * ec j) * h1
  linear_combination (c ^ j * umbral (f ^ i)) * h5

end MathlibExt.TorusJones
