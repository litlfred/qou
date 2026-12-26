import QOU.BraidsAndKnots.FigureEightReduction

/-!
# Nguyen–Tran's symmetric operator for the figure eight knot

The operator `P = L² + L⁻² + p₁ L + p₂ L⁻¹ + p₀` of Nguyen–Tran, §2.7, satisfies `σ(P) = P` (`inv_P`),
`ε(P) = A'²` (`eps_P`) and `P J ∈ ℛ[M^{±1}]` (`act_P_jones`). For the last claim,
`a₁(t² M) a₂(t⁻² M) P = B α'` with `B = a₂(t⁻² M) L + a₁(t² M) L⁻¹ + b₀`; at `M = t^{2n}` the two factors
on the left are `±(t^{4n±2} - t^{-(4n±2)})`, which is nonzero for every `n ∈ ℤ`.

-- Ref: [nguyen-tran-2021] §2.7, §2.8
-/

open LaurentPolynomial QOU.BraidsAndKnots.NguyenTranTorus QuantumTorus SkewMonoidAlgebra

namespace QOU.BraidsAndKnots.FigureEightJones
variable {k : Type*} [CommRing k]

/-- The coefficient of `L` in Nguyen–Tran's operator `P`. -/
noncomputable def p₁ (k : Type*) [CommRing k] : Coef k :=
  -mon 10 4 + mon 6 2 + mon 6 0 - mon 6 (-4) - mon 2 4 + 2 * mon 2 0 + mon 2 (-2) + mon (-2) 2 +
    mon (-2) 0 + mon (-6) (-2) - mon (-10) (-4)
/-- The coefficient of `L⁻¹` in `P`. -/
noncomputable def p₂ (k : Type*) [CommRing k] : Coef k :=
  -mon 10 (-4) - mon 6 4 + mon 6 0 + mon 6 (-2) + mon 2 2 + 2 * mon 2 0 - mon 2 (-4) + mon (-2)
    0 + mon (-2) (-2) + mon (-6) 2 - mon (-10) 4
/-- The coefficient of `1` in `P`. -/
noncomputable def p₀ (k : Type*) [CommRing k] : Coef k :=
  -mon 8 4 + 2 * mon 8 0 - mon 8 (-4) + mon 4 8 - mon 4 6 - 2 * mon 4 4 + mon 4 2 + 2 * mon 4 0 + 2 * mon 4 0
    + mon 4 (-2) - 2 * mon 4 (-4) - mon 4 (-6) + mon 4 (-8) - mon 0 6 + mon 0 2 + 2 * mon 0 0 +
    mon 0 (-2) - mon 0 (-6) + 2 * mon (-4) 0
/-- `P J`, as an element of `ℛ[M;M⁻¹]`. -/
noncomputable def hP (k : Type*) [CommRing k] : Coef k :=
  2 * mon 8 3 + mon 8 1 - mon 8 (-1) - 2 * mon 8 (-3) - mon 4 7 - mon 4 5 + mon 4 3 + 2 * mon 4
    1 - 2 * mon 4 (-1) - mon 4 (-3) + mon 4 (-5) + mon 4 (-7) + mon 0 5 + 2 * mon 0 3 + mon 0 1
    - mon 0 (-1) - 2 * mon 0 (-3) - mon 0 (-5) + mon (-4) 1 - mon (-4) (-1) + mon (-8) 3 - mon
    (-8) (-3)
/-- The coefficient of `1` in the left factor `B` with `a₁(t² M) a₂(t⁻² M) P = B α'`. -/
noncomputable def b₀ (k : Type*) [CommRing k] : Coef k :=
  mon 8 2 - mon 8 (-2) - mon 4 6 + mon 4 2 - mon 4 (-2) + mon 4 (-6) + mon 0 4 + mon 0 2 - mon 0
    (-2) - mon 0 (-4)

/-- **Nguyen–Tran's operator** `P = L² + L⁻² + p₁ L + p₂ L⁻¹ + p₀`. -/
noncomputable def P (k : Type*) [CommRing k] : Torus k :=
  Lpow (Multiplicative.ofAdd 2) + Lpow (Multiplicative.ofAdd (-2))
    + emb (p₁ k) * Lpow (Multiplicative.ofAdd 1) + emb (p₂ k) * Lpow (Multiplicative.ofAdd (-1))
    + emb (p₀ k)

theorem invM_mon (a b : ℤ) : invM _ (mon a b : Coef k) = mon a (-b) := invM_C_mul_T _ _

theorem invM_p₁ : invM _ (p₁ k) = p₂ k := by
  simp only [p₁, p₂, map_add, map_sub, map_mul, map_neg, map_ofNat, invM_mon, neg_neg, neg_zero]
  ring

theorem invM_p₀ : invM _ (p₀ k) = p₀ k := by
  simp only [p₀, map_add, map_sub, map_mul, map_neg, map_ofNat, invM_mon, neg_neg, neg_zero]
  ring

theorem inv_emb_mul (f : Coef k) (y : Ldeg) :
    inv (emb f * Lpow y : Torus k) = emb (invM _ f) * Lpow y⁻¹ := by
  rw [← single_eq, inv_single, single_eq]

theorem inv_Lpow (y : Ldeg) : inv (Lpow y : Torus k) = Lpow y⁻¹ := by
  have := inv_emb_mul (1 : Coef k) y
  rwa [map_one, one_mul, map_one, map_one, one_mul] at this

/-- **`σ(P) = P`.** -/
theorem inv_P : inv (P k) = P k := by
  have h2 : invM _ (p₂ k) = p₁ k := by rw [← invM_p₁, invM_invM]
  have h0 : inv (emb (p₀ k) : Torus k) = emb (p₀ k) := by
    have := inv_emb_mul (p₀ k) 1
    rwa [map_one, mul_one, inv_one, map_one, mul_one, invM_p₀] at this
  rw [P, map_add, map_add, map_add, map_add, inv_Lpow, inv_Lpow, inv_emb_mul, inv_emb_mul, h0,
    invM_p₁, h2]
  simp only [← ofAdd_neg, neg_neg]
  abel

theorem epsM_p₁ : epsM (p₁ k) = -2 * cA k := by
  simp only [p₁, cA, map_add, map_sub, map_mul, map_neg, map_ofNat, epsM_mon (by decide : Even (2 : ℤ)),
    epsM_mon (by decide : Even (-2 : ℤ)), epsM_mon (by decide : Even (6 : ℤ)),
    epsM_mon (by decide : Even (-6 : ℤ)), epsM_mon (by decide : Even (10 : ℤ)),
    epsM_mon (by decide : Even (-10 : ℤ)), T_zero]
  ring

theorem epsM_p₂ : epsM (p₂ k) = -2 * cA k := by
  simp only [p₂, cA, map_add, map_sub, map_mul, map_neg, map_ofNat, epsM_mon (by decide : Even (2 : ℤ)),
    epsM_mon (by decide : Even (-2 : ℤ)), epsM_mon (by decide : Even (6 : ℤ)),
    epsM_mon (by decide : Even (-6 : ℤ)), epsM_mon (by decide : Even (10 : ℤ)),
    epsM_mon (by decide : Even (-10 : ℤ)), T_zero]
  ring

theorem epsM_p₀ : epsM (p₀ k) = cA k ^ 2 + 2 := by
  simp only [p₀, cA, map_add, map_sub, map_mul, map_neg, map_ofNat, epsM_mon (by decide : Even (8 : ℤ)),
    epsM_mon (by decide : Even (4 : ℤ)), epsM_mon (by decide : Even (0 : ℤ)),
    epsM_mon (by decide : Even (-4 : ℤ)), T_zero, sq, mul_add, add_mul, mul_sub, sub_mul, ← T_add]
  ring_nf
  simp only [T_zero]
  ring

/-- **`ε(P) = A'²`.** -/
theorem eps_P : eps (P k) = (T 1 + T (-1) - C (cA k)) ^ 2 := by
  have h1 : (T 1 * T (-1) : Tcl k) = 1 := by rw [← T_add]; simp
  have h2 : (T 2 : Tcl k) = T 1 * T 1 := by rw [← T_add]; rfl
  have h3 : (T (-2) : Tcl k) = T (-1) * T (-1) := by rw [← T_add]; rfl
  simp only [P, map_add, map_mul, eps_emb, eps_Lpow, epsM_p₁, epsM_p₂, epsM_p₀, toAdd_ofAdd, h2, h3,
    map_pow, map_neg, map_ofNat]
  linear_combination -2 * h1

theorem act_P (J : ℤ → Rt k) (n : ℤ) : act (P k) J n = J (n + 2) + J (n - 2)
    + evM n (p₁ k) * J (n + 1) + evM n (p₂ k) * J (n - 1) + evM n (p₀ k) * J n := by
  rw [P, act_add, act_add, act_add, act_add, act_emb_mul, act_emb_mul, act_emb, act_Lpow, act_Lpow,
    act_Lpow, act_Lpow]
  rfl

theorem id₁ (n : ℤ) : c₁ (n + 1) * c₂ (n - 1) * evM n (p₁ k)
    = c₂ (n - 1) * c₀ (n + 1) + evM n (b₀ k) * c₁ n := by
  simp only [c₁, c₂, c₀, p₁, b₀, map_add, map_sub, map_neg, evM_mon, two_mul,
    mul_add, add_mul, mul_sub, sub_mul, mul_neg, ← T_add]
  ring_nf

theorem id₂ (n : ℤ) : c₁ (n + 1) * c₂ (n - 1) * evM n (p₂ k)
    = c₁ (n + 1) * c₀ (n - 1) + evM n (b₀ k) * c₂ n := by
  simp only [c₁, c₂, c₀, p₂, b₀, map_add, map_sub, map_neg, evM_mon, two_mul,
    mul_add, add_mul, mul_sub, sub_mul, mul_neg, ← T_add]
  ring_nf

theorem id₀ (n : ℤ) : c₁ (n + 1) * c₂ (n - 1) * evM n (p₀ k)
    = c₂ (n - 1) * c₂ (n + 1) + c₁ (n + 1) * c₁ (n - 1) + evM n (b₀ k) * c₀ n := by
  simp only [c₁, c₂, c₀, p₀, b₀, map_add, map_sub, map_neg, evM_mon, two_mul,
    mul_add, add_mul, mul_sub, sub_mul, mul_neg, ← T_add]
  ring_nf

theorem idh (n : ℤ) : c₁ (n + 1) * c₂ (n - 1) * evM n (hP k)
    = c₂ (n - 1) * rhs (n + 1) + c₁ (n + 1) * rhs (n - 1) + evM n (b₀ k) * rhs n := by
  simp only [c₁, c₂, hP, rhs, b₀, map_add, map_sub, evM_mon, two_mul,
    mul_add, add_mul, mul_sub, sub_mul, mul_neg, ← T_add]
  ring_nf

/-- **`P J` lies in `ℛ[M;M⁻¹]`.** -/
theorem act_P_jones [IsDomain k] : act (P k) jones = fun n => evM n (hP k) := by
  funext n
  have h1 : (c₁ (n + 1) : Rt k) ≠ 0 := T_sub_T_ne_zero (by omega)
  have h2 : (c₂ (n - 1) : Rt k) ≠ 0 := T_sub_T_ne_zero (by omega)
  refine mul_left_cancel₀ (mul_ne_zero h1 h2) ?_
  have e1 := jones_rec (k := k) (n + 1)
  have e2 := jones_rec (k := k) (n - 1)
  rw [show n + 1 + 1 = n + 2 by ring, show n + 1 - 1 = n by ring] at e1
  rw [show n - 1 + 1 = n by ring, show n - 1 - 1 = n - 2 by ring] at e2
  rw [act_P, idh]
  linear_combination c₂ (n - 1) * e1 + c₁ (n + 1) * e2 + evM n (b₀ k) * jones_rec (k := k) n
    + jones (n + 1) * id₁ (k := k) n + jones (n - 1) * id₂ (k := k) n + jones n * id₀ (k := k) n

end QOU.BraidsAndKnots.FigureEightJones
