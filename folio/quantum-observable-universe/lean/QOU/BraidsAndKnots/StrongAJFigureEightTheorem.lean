import QOU.BraidsAndKnots.FigureEightSymmetricOperator

/-!
# The strong AJ conjecture for the figure eight knot

Nguyen–Tran, *The strong AJ conjecture for the figure 8 knot*, Theorem 1, for the objects of the source as
set up in `NguyenTranTorus`: `√ε(𝒜^σ) = 𝔭` in `𝔱^σ`, where `𝒜` is the recurrence ideal of the coloured
Jones function and `𝔭 = (A · 𝔱)^σ` with `A = (L - 1)(L + L⁻¹ - M⁴ - M⁻⁴ + M² + M⁻² + 2)`.

Two inputs of the source enter as definitions and are not proved here: Habiro's formula, which gives the
coloured Jones function, and the A-polynomial above, whose symmetric ideal is the kernel of the restriction
map on `SL₂(ℂ)`-characters.

## The argument

`𝔭 ⊂ √ε(𝒜^σ)` is Lemma 2.1 of the source with the operator `P` of `FigureEightSymmetricOperator`.

For `√ε(𝒜^σ) ⊂ 𝔭` the source quotes the AJ conjecture for this knot. Here it is proved directly. Let
`Q J = 0`. Reduce: `s Q = D α' + α + β L` with `ε(s) ≠ 0`. Apply this to `J`: since `α' J = h` is a
coefficient, `α J(n) + β J(n+1)` is a coefficient. By `ShiftRecurrence.independent`, `α = β = 0` and
`D h = 0`, because at `t = -1` the recurrence has the form `x² - c x y + y²` with
`c = M⁴ + M⁻⁴ - M² - M⁻² - 2`, which has no zero over `k(M)`. Setting `t = -1` in `D h = 0` gives
`ε(D)|_{L=1} ε(h) = 0`, so `L - 1` divides `ε(D)`, and `ε(s) ε(Q) = ε(D) (M² - M⁻²) A'` is a multiple of
`(L - 1) A'`. Divisibility by `(L - 1) A'` is vanishing at `L = 1` and at a root of `A'`
(`exists_root_test`), so the factor `ε(s)` can be cancelled and the ideal is radical.

No property of character varieties and no `q`-holonomic rank is used. The base ring is any Noetherian
factorial domain; the source has `ℂ`.

`eq_zero_of_order_two` is the minimality of the recurrence: no nonzero homogeneous recurrence of order at
most two holds.

-- Ref: [nguyen-tran-2021] Theorem 1
-/

open LaurentPolynomial QOU.BraidsAndKnots.NguyenTranTorus QuantumTorus SkewMonoidAlgebra

namespace QOU.BraidsAndKnots.FigureEightJones
variable {k : Type*} [CommRing k]

/-- **The A-polynomial of the figure eight knot without the factor `L - 1`**, symmetrised:
`A' = L + L⁻¹ - M⁴ - M⁻⁴ + M² + M⁻² + 2`. -/
noncomputable def A' (k : Type*) [CommRing k] : Tcl k := T 1 + T (-1) - C (cA k)

variable [IsDomain k]

theorem cA_ne (a b : k) (n : ℤ) : cA k ≠ C a * T n + C b * T (-n) := by
  intro h
  have e (c : k) (n m : ℤ) : (C c * T n : k[T;T⁻¹]).coeff m = if n = m then c else 0 := by
    rw [← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single]; exact Finsupp.single_apply
  have h2 (m : ℤ) : (2 : k[T;T⁻¹]).coeff m = if 0 = m then 2 else 0 := by
    rw [← map_ofNat C 2, ← mul_one (C _), ← T_zero, e]
  have key (m : ℤ) := congrArg (fun f : k[T;T⁻¹] => f.coeff m) h
  have h4 := key 4
  have h5 := key 2
  simp only [cA] at h4 h5
  simp only [AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add] at h4 h5
  erw [Finsupp.sub_apply, Finsupp.sub_apply, Finsupp.sub_apply, Finsupp.add_apply, Finsupp.add_apply,
    T_apply, T_apply, T_apply, T_apply, h2, e, e] at h4 h5
  norm_num at h4 h5
  by_cases c1 : n = 4 <;> by_cases c2 : -n = 4 <;> by_cases c3 : n = 2 <;> by_cases c4 : -n = 2 <;>
    first | omega | simp [c1, c2, c3, c4] at h4 h5

/-- `h ≠ 0`, already at `t = -1`. -/
theorem epsM_h₀_ne_zero : epsM (h₀ k) ≠ 0 := by
  intro h
  rw [epsM_h₀] at h
  have := congrArg (fun f : k[T;T⁻¹] => f.coeff 5) h
  simp only [two_mul, AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add] at this
  erw [Finsupp.sub_apply, Finsupp.add_apply, Finsupp.add_apply, Finsupp.add_apply, Finsupp.add_apply,
    Finsupp.add_apply, T_apply, T_apply, T_apply, T_apply, T_apply, T_apply] at this
  simp at this

variable [UniqueFactorizationMonoid k] [IsNoetherianRing k]

/-- **`1`, `J(n)` and `J(n+1)` are linearly independent over `ℛ[M;M⁻¹]`.** -/
theorem independent_jones {α β γ : Coef k} (N₁ : ℕ)
    (hrel : ∀ N : ℕ, N₁ ≤ N → evM N α * jones N + evM N β * jones (N + 1) = evM N γ) :
    α = 0 ∧ β = 0 ∧ γ = 0 := by
  let σ : Coef k →+* Coef k := MulSemiringAction.toRingHom Ldeg (Coef k) (Multiplicative.ofAdd 1)
  have hσ (f : Coef k) : σ f = (Multiplicative.ofAdd 1 : Ldeg) • f := rfl
  have hv (N : ℕ) (f : Coef k) : evM (N : ℤ) (σ f) = evM ((N + 1 : ℕ) : ℤ) f := by
    rw [hσ, evM_smul]; rfl
  have h0 (f : Coef k) (N₁ : ℕ) (h : ∀ N : ℕ, N₁ ≤ N → evM (N : ℤ) f = 0) : f = 0 := by
    by_contra hf
    obtain ⟨N, h1, h2⟩ := exists_evM_ne_zero hf N₁
    exact h2 N le_rfl (h N h1)
  have hπ : (C (T 1 + 1) : Coef k) ≠ 0 := fun h => by
    have h1 : (T 1 + T 0 : Rt k) = 0 := by
      have := congrArg (eval₂ (RingHom.id (Rt k)) 1) h
      rwa [eval₂_C, map_zero, RingHom.id_apply, ← T_zero] at this
    have h2 := congrArg (fun f : Rt k => f.coeff 1) h1
    simp only [AddMonoidAlgebra.coeff_add] at h2
    erw [Finsupp.add_apply, T_apply, T_apply] at h2
    simp at h2
  exact ShiftRecurrence.independent (σ := σ) (ε := epsM) (π := C (T 1 + 1))
    (v := fun N => evM (N : ℤ)) (J := fun N => jones (N : ℤ)) (a := σ (a₂ k)) (b := σ (a₀ k))
    (c := σ (a₁ k)) (d := σ (h₀ k)) (N₀ := 0) hπ
    (by
      have := smul_C_mul_T (Multiplicative.ofAdd (1 : ℤ)) (T 1 + 1 : Rt k) 0
      rwa [mul_zero, T_zero, T_zero, mul_one, mul_one, mul_one] at this)
    (fun f => dvd_of_epsM_eq_zero) (fun f => epsM_smul _ f) (fun f => eq_zero_of_pow_dvd) hv h0
    eq_zero_of_mul_jones
    (fun N _ => by
      have := jones_rec (k := k) (N + 1)
      simp only [hv, evM_a₂, evM_a₀, evM_a₁, evM_h₀, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat]
      rw [add_sub_cancel_right, show (N : ℤ) + 1 + 1 = N + 2 by ring] at this
      linear_combination this)
    (fun x y h => by
      rw [hσ, hσ, hσ, epsM_smul, epsM_smul, epsM_smul, epsM_a₂, epsM_a₀, epsM_a₁] at h
      have h1 : x ^ 2 - cA k * x * (-y) + (-y) ^ 2 = 0 :=
        (mul_eq_zero.1 (Eq.trans (by ring) h)).resolve_left
          (T_sub_T_ne_zero (k := k) (a := 2) (b := -2) (by decide))
      obtain ⟨h2, h3⟩ := reciprocal_anisotropic cA_ne h1
      exact ⟨h2, neg_eq_zero.1 h3⟩)
    (N₁ := N₁) hrel

/-- **Minimality.** No nonzero homogeneous recurrence of order at most two, with coefficients in
`ℛ[M;M⁻¹]`, holds for the coloured Jones function of the figure eight knot. -/
theorem eq_zero_of_order_two {f₀ f₁ f₂ : Coef k} (N₁ : ℕ) (h : ∀ N : ℕ, N₁ ≤ N →
    evM N f₀ * jones N + evM N f₁ * jones (N + 1) + evM N f₂ * jones (N + 2) = 0) :
    f₀ = 0 ∧ f₁ = 0 ∧ f₂ = 0 := by
  let y : Ldeg := Multiplicative.ofAdd 1
  have hy (N : ℕ) (f : Coef k) : evM (N : ℤ) (y • f) = evM ((N : ℤ) + 1) f := evM_smul _ _ _
  obtain ⟨-, -, h3⟩ := independent_jones (α := f₂ * y • a₂ k - y • a₁ k * f₀)
    (β := f₂ * y • a₀ k - y • a₁ k * f₁) (γ := f₂ * y • h₀ k) N₁ fun N hN => by
      have e1 := jones_rec (k := k) (N + 1)
      rw [add_sub_cancel_right, show (N : ℤ) + 1 + 1 = N + 2 by ring] at e1
      simp only [map_sub, map_mul, hy, evM_a₂, evM_a₀, evM_a₁, evM_h₀]
      linear_combination evM N f₂ * e1 - c₁ ((N : ℤ) + 1) * h N hN
  obtain rfl : f₂ = 0 := (mul_eq_zero.1 h3).resolve_right fun h0 =>
    epsM_h₀_ne_zero (k := k) (by rw [← epsM_smul y, h0, map_zero])
  obtain ⟨h0, h1, -⟩ := independent_jones (α := f₀) (β := f₁) (γ := 0) N₁ fun N hN => by
    have := h N hN
    rwa [map_zero, zero_mul, add_zero, ← map_zero (evM (N : ℤ))] at this
  exact ⟨h0, h1, rfl⟩

/-- **Every recurrence of `J` specialises to a multiple of the A-polynomial.** -/
theorem dvd_eps_of_act_eq_zero {Q : Torus k} (hQ : act Q jones = 0) :
    ((T 1 - 1) * A' k) ∣ eps Q := by
  obtain ⟨z, hz, htest⟩ := exists_root_test (cA_ne (k := k))
  obtain ⟨s, D, α, β, hs, hred⟩ := red Q
  obtain ⟨d, hd, hd'⟩ := act_coef D (h₀ k)
  have hrel (n : ℤ) : evM n α * jones n + evM n β * jones (n + 1) = evM n (-d) := by
    have h1 := congrArg (fun R : Torus k => act R jones n) hred
    simp only [act_add] at h1
    rw [act_emb_mul, hQ, act_mul, act_alpha, hd, act_emb, act_emb_mul, act_Lpow] at h1
    rw [map_neg]
    simp only [Pi.zero_apply, mul_zero, toAdd_ofAdd] at h1
    linear_combination -h1
  obtain ⟨rfl, rfl, h3⟩ := independent_jones 0 fun N _ => hrel N
  -- the inhomogeneity forces the factor `L - 1`
  have h4 : eval₂ (RingHom.id _) 1 (eps D) = 0 := by
    rw [neg_eq_zero.1 h3, map_zero] at hd'
    exact (mul_eq_zero.1 hd'.symm).resolve_right epsM_h₀_ne_zero
  have h5 : C (epsM s) * eps Q = eps D * (C (T 2 - T (-2)) * A' k) := by
    have := congrArg eps hred
    rwa [show (emb (0 : Coef k) : Torus k) = 0 from map_zero _, zero_mul, add_zero, add_zero, map_mul, map_mul, eps_emb, eps_alpha]
      at this
  have hι : Function.Injective
      (algebraMap k[T;T⁻¹] (AlgebraicClosure (FractionRing k[T;T⁻¹]))) := by
    rw [IsScalarTower.algebraMap_eq k[T;T⁻¹] (FractionRing k[T;T⁻¹])]
    exact (algebraMap (FractionRing k[T;T⁻¹]) _).injective.comp (IsFractionRing.injective _ _)
  refine (htest _).2 ⟨?_, ?_⟩
  · have h6 := congrArg (eval₂ (RingHom.id _) 1) h5
    rw [map_mul, map_mul, h4, zero_mul, eval₂_C] at h6
    exact (mul_eq_zero.1 h6).resolve_left hs
  · have h6 := congrArg (eval₂ (algebraMap _ _) z) h5
    rw [map_mul, map_mul, map_mul, A', hz, mul_zero, mul_zero, eval₂_C] at h6
    exact (mul_eq_zero.1 h6).resolve_left fun h => hs (hι (h.trans (map_zero _).symm))

/-- Nguyen–Tran, Theorem 1, for the coloured Jones function multiplied by `t² - t⁻²`. -/
theorem strong_AJ_jones : (epsRec (jones (k := k))).radical = aIdeal ((T 1 - 1) * A' k) := by
  refine le_antisymm ?_ ?_
  · rintro u ⟨n, Q, h1, -, h2⟩
    obtain ⟨z, -, htest⟩ := exists_root_test (cA_ne (k := k))
    refine Ideal.mem_comap.2 (Ideal.mem_span_singleton.2 ?_)
    have h3 := dvd_eps_of_act_eq_zero h1
    rw [h2] at h3
    change _ ∣ (u : Tcl k) ^ n at h3
    obtain ⟨h4, h5⟩ := (htest _).1 h3
    rw [map_pow] at h4 h5
    exact (htest _).2 ⟨IsReduced.eq_zero _ ⟨n, h4⟩, IsReduced.eq_zero _ ⟨n, h5⟩⟩
  · refine nguyen_tran_lemma_2_1 jones (A' k) (P k) ⟨hP k, act_P_jones⟩ inv_P 0 0 1 ?_
    rw [eps_P, Mcl, T_zero, T_zero, map_one, one_mul, one_mul]; rfl

/-! ### The coloured Jones function in the normalisation of the source -/

/-- The quantum integer `[n] = (t^{2n} - t^{-2n}) / (t² - t⁻²)`, an odd function of `n ∈ ℤ`. -/
noncomputable def qInt (n : ℤ) : Rt k :=
  C (n.sign : k) * ∑ i ∈ Finset.range n.natAbs, T (2 * (n.natAbs - 1 - 2 * i))

omit [UniqueFactorizationMonoid k] [IsNoetherianRing k] [IsDomain k] in
theorem br_one_mul_qInt (n : ℤ) : (br 1 * qInt n : Rt k) = br n := by
  have h (m : ℕ) : (br 1 * ∑ i ∈ Finset.range m, T (2 * (m - 1 - 2 * i)) : Rt k) = br m := by
    have h1 (i : ℕ) : (br 1 * T (2 * (m - 1 - 2 * i)) : Rt k)
        = T (2 * m - 4 * i) - T (2 * m - 4 * (i + 1 : ℕ)) := by
      rw [br, sub_mul, ← T_add, ← T_add]; push_cast; ring_nf
    rw [Finset.mul_sum, Finset.sum_congr rfl fun i _ => h1 i,
      Finset.sum_range_sub' (fun i : ℕ => (T (2 * m - 4 * i) : Rt k)), br]
    push_cast; ring_nf
  rw [qInt, mul_left_comm, h]
  rcases lt_trichotomy n 0 with hn | rfl | hn
  · rw [Int.sign_eq_neg_one_of_neg hn, Int.ofNat_natAbs_of_nonpos hn.le, br_neg]; simp
  · simp [br_zero]
  · rw [Int.sign_eq_one_of_pos hn, Int.natAbs_of_nonneg hn.le]; simp

/-- **The coloured Jones function `J_E : ℤ → k[t;t⁻¹]` of the figure eight knot**, by Habiro's
formula: `[n] ∑_{j < |n|} ∏_{i=1}^{j} (t^{4n} + t^{-4n} - t^{4i} - t^{-4i})`. -/
noncomputable def colouredJones (n : ℤ) : Rt k :=
  qInt n * ∑ j ∈ Finset.range n.natAbs, ∏ i ∈ Finset.range j, fac n (i + 1)

omit [UniqueFactorizationMonoid k] [IsNoetherianRing k] in
theorem epsRec_colouredJones : epsRec (colouredJones (k := k)) = epsRec jones := by
  have h1 : (br 1 : Rt k) ≠ 0 := T_sub_T_ne_zero (by decide)
  have h2 : act (emb (C (br 1) : Coef k)) colouredJones = jones := by
    funext n
    rw [act_emb, evM, eval₂_C, RingHom.id_apply, colouredJones, ← mul_assoc, br_one_mul_qInt, jones,
      Finset.mul_sum]
    rfl
  have h3 (Q : Torus k) : act Q colouredJones = 0 ↔ act Q jones = 0 := by
    rw [← h2, ← act_mul, ← (commute_emb_C (br 1) Q).eq, act_mul]
    refine ⟨fun h => by rw [h, map_zero], fun h => funext fun n => ?_⟩
    have := congrFun h n
    rw [act_emb, evM, eval₂_C] at this
    exact (mul_eq_zero.1 this).resolve_left h1
  ext x
  exact exists_congr fun Q => and_congr_left fun _ => h3 Q

/-- **Nguyen–Tran (2021), Theorem 1: the strong AJ conjecture for the figure eight knot.**
`√ε(𝒜^σ) = 𝔭`, where `𝒜` is the recurrence ideal of the coloured Jones function and `𝔭 = (A · 𝔱)^σ`
with `A = (L - 1) A'` the A-polynomial.
Cited result: arxiv-2006.02042v1#theorem:1 -/
theorem strong_AJ_figure_eight : (epsRec (colouredJones (k := k))).radical = aIdeal ((T 1 - 1) * A' k) := by
  rw [epsRec_colouredJones, strong_AJ_jones]

end QOU.BraidsAndKnots.FigureEightJones
