import MathlibExt.TorusJones.Umbral

/-!
# The Melvin-Morton expansion for torus knots

The expansion of the coloured Jones polynomials `J_N` of `T(s,t)` at `q = e^h`, with coefficients
polynomials in `N` (`Good.spec_jonesSeries`), and its value at `N = 0` in terms of Bernoulli
polynomials (`Good.jonesSeries_zero`).
-/

set_option autoImplicit false

open Finset PowerSeries

namespace MathlibExt.TorusJones

variable {s t : ℕ}

/-- The number of the colour, as a coefficient. -/
noncomputable def colour : Polynomial (Polynomial ℚ) := Polynomial.C Polynomial.X

/-- The first exponent as a polynomial in `j`, with coefficients polynomials in `N`. -/
noncomputable def pexp₁ (s t g : Polynomial (Polynomial ℚ)) : Polynomial (Polynomial ℚ) :=
  s * t * (Polynomial.X ^ 2 - colour * Polynomial.X) + (s * t - s - t) * Polynomial.X -
    (g - 1) * colour + g

/-- The second exponent. -/
noncomputable def pexp₂ (s t g : Polynomial (Polynomial ℚ)) : Polynomial (Polynomial ℚ) :=
  s * t * (Polynomial.X ^ 2 - colour * Polynomial.X) + (s * t + s - t) * Polynomial.X -
    (g - 1 + s) * colour + g + s - 1

theorem pexp₁_eval (N j : ℕ) :
    ((pexp₁ s t (genus s t)).eval (Polynomial.C (j : ℚ))).eval (N : ℚ) = (exp₁ s t N j : ℚ) := by
  simp [pexp₁, exp₁, colour]

theorem pexp₂_eval (N j : ℕ) :
    ((pexp₂ s t (genus s t)).eval (Polynomial.C (j : ℚ))).eval (N : ℚ) = (exp₂ s t N j : ℚ) := by
  simp [pexp₂, exp₂, colour]

@[simp] theorem constantCoeff_expc (c : ℚ) : constantCoeff (expc c) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_expc, ec_zero]; simp

/-- The series `(e^{Nh} - 1)/(N h)`, with coefficients polynomials in `N`. -/
noncomputable def denSeries : PowerSeries (Polynomial ℚ) :=
  mk fun i => Polynomial.C (ec (i + 1)) * Polynomial.X ^ i

/-- The numerator of Morton's formula at `q = e^h`, divided by `N h`. -/
noncomputable def numSeries (s t : ℕ) : PowerSeries (Polynomial ℚ) := mk fun i =>
  Polynomial.C (ec (i + 1)) * sumQ (pexp₁ s t (genus s t) ^ (i + 1) - pexp₂ s t (genus s t) ^ (i +
      1))

/-- **The Melvin-Morton expansion**: the coloured Jones polynomial at `q = e^h`, with coefficients
polynomials in the colour `N`. -/
noncomputable def jonesSeries (s t : ℕ) : PowerSeries (Polynomial ℚ) :=
  numSeries s t * invOfUnit denSeries 1

theorem denSeries_mul : denSeries * jonesSeries s t = numSeries s t := by
  rw [jonesSeries, mul_left_comm, mul_invOfUnit _ _ (by
    rw [← coeff_zero_eq_constantCoeff_apply, denSeries, coeff_mk]; simp), mul_one]

/-- The specialisation of the colour. -/
noncomputable def spec (N : ℚ) : PowerSeries (Polynomial ℚ) →+* PowerSeries ℚ :=
  PowerSeries.map (Polynomial.evalRingHom N)

theorem spec_den (N : ℕ) : (N : PowerSeries ℚ) * X * spec N denSeries = expc N - 1 := by
  ext i
  rw [mul_assoc, ← map_natCast (C (R := ℚ)) N, coeff_C_mul]
  cases i with
  | zero => simp
  | succ i =>
    rw [coeff_succ_X_mul, spec, coeff_map, denSeries, coeff_mk, map_sub, coeff_expc, coeff_one,
      if_neg (Nat.succ_ne_zero i)]
    simp; ring

theorem spec_num (N : ℕ) : (N : PowerSeries ℚ) * X * spec N (numSeries s t) =
    ∑ j ∈ range N, (expc (exp₁ s t N j) - expc (exp₂ s t N j)) := by
  ext i
  rw [mul_assoc, ← map_natCast (C (R := ℚ)) N, coeff_C_mul, map_sum]
  cases i with
  | zero => simp
  | succ i =>
    rw [coeff_succ_X_mul, spec, coeff_map, numSeries, coeff_mk, Polynomial.coe_evalRingHom,
      Polynomial.eval_mul, mul_left_comm, sumQ_eval, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [map_sub, coeff_expc, coeff_expc, Polynomial.eval_sub, Polynomial.eval_sub,
      Polynomial.eval_pow, Polynomial.eval_pow, Polynomial.eval_pow, Polynomial.eval_pow,
      pexp₁_eval, pexp₂_eval, Polynomial.eval_C]
    ring

/-- The expansion gives the coloured Jones polynomial for every colour. -/
theorem Good.spec_jonesSeries (h : Good s t) {N : ℕ} (hN : 0 < N) :
    spec N (jonesSeries s t) = lev expU (torusJones s t N) := by
  have h1 := congrArg (lev expU) (h.sub_one_mul_torusJones hN)
  rw [map_mul, map_sub, map_one, map_sum, lev_T, expU_zpow] at h1
  simp only [map_sub, lev_T, expU_zpow] at h1
  have h2 := congrArg (spec N) (denSeries_mul (s := s) (t := t))
  rw [map_mul] at h2
  have hN' : (N : PowerSeries ℚ) ≠ 0 := by
    rw [← map_natCast (C (R := ℚ)) N]
    intro h0
    have := congrArg (constantCoeff (R := ℚ)) h0
    simp at this; omega
  refine mul_left_cancel₀ (mul_ne_zero (mul_ne_zero hN' X_ne_zero)
    (?_ : spec N denSeries ≠ 0)) ?_
  · intro h0
    have := congrArg (constantCoeff (R := ℚ)) h0
    rw [spec, ← coeff_zero_eq_constantCoeff_apply, coeff_map, denSeries, coeff_mk] at this
    simp at this
  · rw [mul_assoc, h2, spec_num, ← h1, spec_den]
    push_cast; ring

/-- **The expansion at `N = 0`** in terms of Bernoulli polynomials. -/
theorem Good.jonesSeries_zero (h : Good s t) (n : ℕ) :
    ((2 * n + 2) * n.factorial * (4 * s * t) ^ n : ℚ) *
      coeff n (expc ((s * t - s - t) ^ 2 / (4 * s * t) - genus s t) * spec 0 (jonesSeries s t)) =
      (2 * s * t) ^ (2 * n + 1) *
        ((Polynomial.bernoulli (2 * n + 2)).eval ((res₁ s t : ℚ) / (2 * s * t)) -
          (Polynomial.bernoulli (2 * n + 2)).eval ((res₂ s t : ℚ) / (2 * s * t))) := by
  have hs : (s : ℚ) ≠ 0 := by have := h.one_lt; exact_mod_cast (show s ≠ 0 by omega)
  have ht : (t : ℚ) ≠ 0 := by have := h.lt; exact_mod_cast (show t ≠ 0 by omega)
  have hM : (2 * s * t : ℚ) ≠ 0 := by positivity
  have hP : (4 * s * t : ℚ) ≠ 0 := by positivity
  set c : ℚ := (s * t - s - t) ^ 2 / (4 * s * t) - genus s t with hc
  have h1 : (res₁ s t : ℚ) = s * t - s - t := by exact_mod_cast h.res₁_cast
  have h2 : (res₂ s t : ℚ) = s * t + s - t := by exact_mod_cast h.res₂_cast
  -- the two quadratic polynomials
  set f₁ := (pexp₁ s t (genus s t)).map (Polynomial.evalRingHom 0) with hf₁
  set f₂ := (pexp₂ s t (genus s t)).map (Polynomial.evalRingHom 0) with hf₂
  have key : ∀ k : ℚ, (Polynomial.C (2 * s * t : ℚ) * Polynomial.X + Polynomial.C k) ^ 2 =
      Polynomial.C (4 * s * t : ℚ) * (Polynomial.C (s * t : ℚ) * Polynomial.X ^ 2 +
        Polynomial.C k * Polynomial.X + Polynomial.C (k ^ 2 / (4 * s * t))) := fun k => by
    have : Polynomial.C (4 * s * t : ℚ) * Polynomial.C (k ^ 2 / (4 * s * t)) =
        Polynomial.C k ^ 2 := by
      rw [← Polynomial.C_mul, ← Polynomial.C_pow]; congr 1
      rw [mul_div_assoc', mul_div_cancel_left₀ _ hP]
    rw [mul_add, this]; simp only [Polynomial.C_mul, map_ofNat]; ring
  have g₁ : f₁ + Polynomial.C c = Polynomial.C (s * t : ℚ) * Polynomial.X ^ 2 +
      Polynomial.C (res₁ s t : ℚ) * Polynomial.X +
        Polynomial.C ((res₁ s t : ℚ) ^ 2 / (4 * s * t)) := by
    rw [hf₁, pexp₁, hc, h1]; simp [colour]
  have g₂ : f₂ + Polynomial.C c = Polynomial.C (s * t : ℚ) * Polynomial.X ^ 2 +
      Polynomial.C (res₂ s t : ℚ) * Polynomial.X +
        Polynomial.C ((res₂ s t : ℚ) ^ 2 / (4 * s * t)) := by
    have : (s * t + s - t : ℚ) ^ 2 / (4 * s * t) = (s * t - s - t) ^ 2 / (4 * s * t) + s - 1 := by
      rw [show (s * t + s - t : ℚ) ^ 2 = (s * t - s - t) ^ 2 + (s - 1) * (4 * s * t) by ring,
        add_div, mul_div_cancel_right₀ _ hP]; ring
    rw [hf₂, pexp₂, hc, h2, this]
    generalize (s * t - s - t : ℚ) ^ 2 / (4 * s * t) = q
    simp [colour]; ring
  have h3 : spec 0 (jonesSeries s t) = spec 0 (numSeries s t) := by
    have h4 := congrArg (spec 0) (denSeries_mul (s := s) (t := t))
    have h5 : spec 0 denSeries = 1 := by
      ext i; rw [spec, coeff_map, denSeries, coeff_mk, coeff_one]
      cases i <;> simp
    rwa [map_mul, h5, one_mul] at h4
  have h6 : X * spec 0 (numSeries s t) = umbralExp f₁ - umbralExp f₂ := by
    ext i
    cases i with
    | zero => simp [umbralExp]
    | succ i =>
      rw [coeff_succ_X_mul, spec, coeff_map, numSeries, coeff_mk, Polynomial.coe_evalRingHom,
        Polynomial.eval_mul, sumQ_zero, map_sub, umbralExp, umbralExp, coeff_mk, coeff_mk,
        Polynomial.map_sub, Polynomial.map_pow, Polynomial.map_pow, Polynomial.eval_C, map_sub]
      ring
  have h7 : ∀ k : ℚ, ∀ m : ℕ, umbral ((Polynomial.C (s * t : ℚ) * Polynomial.X ^ 2 +
      Polynomial.C k * Polynomial.X + Polynomial.C (k ^ 2 / (4 * s * t))) ^ m) =
        (2 * s * t) ^ (2 * m) / (4 * s * t) ^ m *
          (Polynomial.bernoulli (2 * m)).eval (k / (2 * s * t)) := fun k m => by
    have e1 := umbral_linear hM k (2 * m)
    rw [pow_mul, key, mul_pow, ← Polynomial.C_pow, ← Polynomial.smul_eq_C_mul, map_smul,
      smul_eq_mul] at e1
    have : (4 * s * t : ℚ) ^ m ≠ 0 := by positivity
    rw [div_mul_eq_mul_div, eq_div_iff this]
    linear_combination e1
  rw [h3, ← coeff_succ_X_mul, mul_left_comm, h6, mul_sub, ← umbralExp_add_C, ← umbralExp_add_C, g₁,
    g₂, map_sub, umbralExp, umbralExp, coeff_mk, coeff_mk, h7, h7,
    show 2 * (n + 1) = 2 * n + 2 by ring]
  have h8 := factorial_mul_ec (n + 1)
  rw [Nat.factorial_succ] at h8
  push_cast at h8
  generalize (Polynomial.bernoulli (2 * n + 2)).eval ((res₁ s t : ℚ) / (2 * s * t)) = a
  generalize (Polynomial.bernoulli (2 * n + 2)).eval ((res₂ s t : ℚ) / (2 * s * t)) = b
  rw [show 2 * n + 2 = 2 * n + 1 + 1 by ring, pow_succ _ (2 * n + 1), pow_succ (4 * s * t : ℚ) n]
  have h9 : (4 * s * t : ℚ) ^ n * (4 * s * t) * ((4 * s * t : ℚ) ^ n * (4 * s * t))⁻¹ = 1 :=
    mul_inv_cancel₀ (mul_ne_zero (pow_ne_zero _ hP) hP)
  rw [div_eq_mul_inv]
  generalize ((4 * s * t : ℚ) ^ n * (4 * s * t))⁻¹ = u at h9 ⊢
  linear_combination ((2 * s * t : ℚ) ^ (2 * n + 1) * (a - b) *
    ((4 * s * t : ℚ) ^ n * (4 * s * t) * u)) * h8 + ((2 * s * t : ℚ) ^ (2 * n + 1) * (a - b)) * h9

end MathlibExt.TorusJones
