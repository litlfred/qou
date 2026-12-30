import HeckeTemperleyLieb.JonesClosedBraidValues
import QOU.BraidsAndKnots.LinkCarrierLinking
import Mathlib.Algebra.DualNumber

/-!
# The derivative of the Jones polynomial at `t = 1`, and divisibility for knots

Let `c` be a closed braid with `p` components and `L = linking c`, the sum of the linking numbers over ordered pairs of
components. To first order at `√t = 1`,

  `2 V = (−2)^{p − 1} (2 + 3 L ε)`  at  `√t = 1 + ε`, `ε² = 0`  (`IsJones.first_order`).

The right-hand side has the properties of a Jones polynomial because reversal of a crossing between two components changes
`L` by `2` and smoothing it joins them, while a crossing of a component with itself does not count in `L` and smoothing it
splits the component. So `V'(1) = −3 (−2)^{p − 2} lk`, with `lk = L / 2` the total linking number, and `V'(1) = 0` for a
knot: Jones 1985, Theorem 16.

For a knot, `1 − V(t)` is then divisible by `(1 − t)(1 − t³)` with integer coefficients (`jones_knot_dvd`), the statement
behind Definition 17: `V` is `1` to first order at `t = 1`, and `1` at a primitive cube root of unity. The same holds with
`√t` replaced by `−√t`. The four factors `(√t ∓ 1)²` and `t ∓ √t + 1` differ from each other by non-zero integer
multiples of `√t`, and a monic factor can be cancelled against such a multiple.

Cited result: s0273-0979-1985-15304-2#theorem:16 (closed-braid form)
Cited result: s0273-0979-1985-15304-2#definition:17 (closed-braid form)
-/

namespace QOU.LinkCarrier

open LaurentPolynomial

section FirstOrder

variable {R : Type*} [CommRing R] {s : Rˣ} {V : BraidClosure → R}

theorem components_cross_inv {m : ℕ} (β γ : Braid m) (i : Fin m) :
    components (close ⟨m, β * (σ i)⁻¹ * γ⟩) = components (close ⟨m, β * σ i * γ⟩) := by
  have hi : (QOU.SchurWeyl.MarkovTraceAtOne.genPerm i)⁻¹ = QOU.SchurWeyl.MarkovTraceAtOne.genPerm i :=
    inv_eq_of_mul_eq_one_left (QOU.SchurWeyl.MarkovTraceAtOne.genPerm_mul_self i)
  simp only [components_close, braidComponents, _root_.map_mul, _root_.map_inv, permHom_σ, hi]

theorem components_stab (m : ℕ) (b : Braid m) :
    components (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = components (close ⟨m, b⟩) + 1 := by
  simp only [components_close, braidComponents, permHom_stab]
  exact QOU.SchurWeyl.MarkovTraceAtOne.cycleCount_extHom m _

/-- **The Jones polynomial to first order at `√t = 1`**, for a closed braid with `p` components. -/
theorem IsJones.first_order (h : IsJones s V) {ε : R} (hs : (s : R) = 1 + ε) (hε : ε * ε = 0) (c : BraidClosure) :
    2 * V c = (-2) ^ (components c - 1) * (2 + 3 * (linking c : R) * ε) := by
  have hsi : ((s⁻¹ : Rˣ) : R) = 1 - ε := by
    have h1 : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s
    rw [hs] at h1
    linear_combination (1 - ε) * h1 + ((s⁻¹ : Rˣ) : R) * hε
  have hsum : (s : R) + ↑s⁻¹ = 2 := by rw [hs, hsi]; ring
  have hu : components QOU.LinkCarrier.unknot = 1 := by
    have := components_pos QOU.LinkCarrier.unknot
    have h2 : components QOU.LinkCarrier.unknot ≤ Fintype.card (Fin 1) := Equiv.Perm.cycleCount_le _
    simp only [Fintype.card_fin] at h2
    omega
  refine congrFun (IsSkein.eq_of_stab (q := (s : R)) (qi := ↑s⁻¹) (a := s⁻¹ ^ 2) (δ := -2) (f := fun c => 2 * V c)
    (g := fun c => (-2) ^ (components c - 1) * (2 + 3 * (linking c : R) * ε)) ?_ ?_ (Units.mul_inv s) ?_ ?_ ?_) c
  · refine isSkein_iff_jones.2 fun m β γ i => ?_
    linear_combination 2 * h.skein m β γ i
  · refine isSkein_iff_jones.2 fun m β γ i => ?_
    have h1 := linking_cross β γ i
    have h2 := components_smooth β γ i
    have h3 : (linking (close ⟨m, β * σ i * γ⟩) : R)
        = linking (close ⟨m, β * (σ i)⁻¹ * γ⟩) + ((if SameComponent i (γ * β) then 0 else 2 : ℤ) : R) := by
      rw [← h1]; push_cast; ring
    have p1 := components_pos (close ⟨m, β * σ i * γ⟩)
    have p0 := components_pos (close ⟨m, β * γ⟩)
    simp only [Units.val_pow_eq_pow_val, components_cross_inv, h3, hs, hsi]
    by_cases hc : SameComponent i (γ * β)
    · rw [if_pos hc] at h2 ⊢
      rw [h2, Nat.add_sub_cancel]
      obtain ⟨k, hk⟩ : ∃ k, components (close ⟨m, β * σ i * γ⟩) = k + 1 := ⟨_, (Nat.succ_pred_eq_of_pos p1).symm⟩
      rw [hk, Nat.add_sub_cancel, pow_succ]
      push_cast
      linear_combination (12 * (-2) ^ k * ((linking (close ⟨m, β * γ⟩) : R) - linking (close ⟨m, β * (σ i)⁻¹ * γ⟩))) * hε
    · rw [if_neg hc] at h2 ⊢
      obtain ⟨k, hk⟩ : ∃ k, components (close ⟨m, β * γ⟩) = k + 1 := ⟨_, (Nat.succ_pred_eq_of_pos p0).symm⟩
      rw [← h2, hk, Nat.add_sub_cancel, Nat.add_sub_cancel, pow_succ]
      push_cast
      linear_combination ((-2) ^ k * (24 * (linking (close ⟨m, β * (σ i)⁻¹ * γ⟩) : R) + 24 - 12 * ε
        - 6 * linking (close ⟨m, β * γ⟩))) * hε
  · simp only [h.unknot, hu]
    have : linking QOU.LinkCarrier.unknot = 0 := linking_unknot
    rw [this]; simp
  · intro m b
    simp only [h.stab, hsum, smul_eq_mul]; ring
  · intro m b
    have p1 := components_pos (close ⟨m, b⟩)
    obtain ⟨k, hk⟩ : ∃ k, components (close ⟨m, b⟩) = k + 1 := ⟨_, (Nat.succ_pred_eq_of_pos p1).symm⟩
    simp only [linking_stab, components_stab, hk, Nat.add_sub_cancel, pow_succ, smul_eq_mul]; ring

end FirstOrder

/-! ## The derivative over the integers -/

/-- `Σ n aₙ` for `p = Σ aₙ √tⁿ`: the derivative of `p` in `√t` at `√t = 1`. For `p` a polynomial in `t` it is
`2 p'(1)`. -/
noncomputable def derivOne : ℤ[T;T⁻¹] →+ ℤ :=
  (Finsupp.liftAddHom fun n => AddMonoidHom.mulLeft n).comp
    (AddMonoidAlgebra.coeffAddEquiv (R := ℤ) (M := ℤ)).toAddMonoidHom

theorem derivOne_C_mul_T (a n : ℤ) : derivOne (LaurentPolynomial.C a * T n) = n * a := by
  rw [← single_eq_C_mul_T]
  change Finsupp.liftAddHom _ (AddMonoidAlgebra.single n a).coeff = _
  rw [AddMonoidAlgebra.coeff_single]
  exact Finsupp.liftAddHom_apply_single _ _ _

/-- `1 + ε` as a unit of the dual numbers. -/
def onePlusEps : (DualNumber ℤ)ˣ :=
  ⟨1 + DualNumber.eps, 1 - DualNumber.eps, by linear_combination -DualNumber.eps_mul_eps (R := ℤ),
    by linear_combination -DualNumber.eps_mul_eps (R := ℤ)⟩

theorem snd_onePlusEps_zpow (n : ℤ) :
    ((onePlusEps ^ n : (DualNumber ℤ)ˣ) : DualNumber ℤ) = 1 + (n : DualNumber ℤ) * DualNumber.eps := by
  have he := DualNumber.eps_mul_eps (R := ℤ)
  induction n with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Units.val_mul, ih]
    change _ * (1 + DualNumber.eps) = _
    push_cast; linear_combination (n : DualNumber ℤ) * he
  | pred n ih =>
    rw [zpow_sub_one, Units.val_mul, ih]
    change _ * (1 - DualNumber.eps) = _
    push_cast; linear_combination (n : DualNumber ℤ) * he

theorem snd_eval_onePlusEps (p : ℤ[T;T⁻¹]) :
    TrivSqZeroExt.snd (eval₂ (Int.castRingHom (DualNumber ℤ)) onePlusEps p) = derivOne p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, TrivSqZeroExt.snd_add, hp, hq]
  | C_mul_T n a =>
    rw [derivOne_C_mul_T, map_mul, eval₂_C, eval₂_T, snd_onePlusEps_zpow]
    have e1 : ((Int.castRingHom (DualNumber ℤ)) a) = TrivSqZeroExt.inl a := rfl
    have e2 : ((n : ℤ) : DualNumber ℤ) = TrivSqZeroExt.inl n := rfl
    rw [e1, e2]
    simp [mul_comm]

/-- **Derivative of the Jones polynomial at `t = 1`, for closed braids.** With `Σ n aₙ = 2 V'(1)` and
`linking c = 2 lk`, this is `V'(1) = −3 (−2)^{p − 2} lk`. -/
theorem jones_derivOne {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (c : BraidClosure) :
    2 * derivOne (V c) = 3 * (-2) ^ (components c - 1) * linking c := by
  have h1 := h.map (eval₂ (Int.castRingHom (DualNumber ℤ)) onePlusEps)
  have hs : Units.map (eval₂ (Int.castRingHom (DualNumber ℤ)) onePlusEps).toMonoidHom sqrtT = onePlusEps := by
    ext1
    change eval₂ (Int.castRingHom (DualNumber ℤ)) onePlusEps (T 1) = _
    rw [eval₂_T, zpow_one]
  rw [hs] at h1
  have h2 := congrArg TrivSqZeroExt.snd (h1.first_order (ε := DualNumber.eps) rfl DualNumber.eps_mul_eps c)
  have e3 : (2 : DualNumber ℤ) = TrivSqZeroExt.inl 2 := rfl
  have e4 : (3 : DualNumber ℤ) = TrivSqZeroExt.inl 3 := rfl
  have e5 : ((-2 : DualNumber ℤ)) ^ (components c - 1) = TrivSqZeroExt.inl ((-2) ^ (components c - 1)) := by
    rw [show (-2 : DualNumber ℤ) = TrivSqZeroExt.inl (-2) from rfl, ← TrivSqZeroExt.inl_pow]
  have e6 : ((linking c : ℤ) : DualNumber ℤ) = TrivSqZeroExt.inl (linking c) := rfl
  rw [e5, e6, e3, e4] at h2
  simp only [TrivSqZeroExt.snd_mul, TrivSqZeroExt.fst_inl, TrivSqZeroExt.snd_inl, snd_eval_onePlusEps, TrivSqZeroExt.snd_add,
    TrivSqZeroExt.fst_add, TrivSqZeroExt.fst_mul, DualNumber.fst_eps, DualNumber.snd_eps, smul_eq_mul, MulOpposite.smul_eq_mul_unop,
    MulOpposite.unop_op] at h2
  linear_combination h2

/-- **Jones 1985, Theorem 16, on closed braids**: `V_K'(1) = 0` for a knot `K`. -/
theorem jones_knot_derivOne {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) {c : BraidClosure}
    (hc : components c = 1) : derivOne (V c) = 0 := by
  have := jones_derivOne h c
  rw [linking_eq_zero hc] at this
  omega

/-! ## Divisibility for knots -/

/-- A monic polynomial that divides a non-zero integer multiple of a Laurent polynomial divides it. -/
theorem dvd_of_dvd_int_mul {q : Polynomial ℤ} (hq : q.Monic) {n : ℤ} (hn : n ≠ 0) {g : ℤ[T;T⁻¹]}
    (h : Polynomial.toLaurent q ∣ LaurentPolynomial.C n * g) : Polynomial.toLaurent q ∣ g := by
  obtain ⟨k, hk⟩ := h
  obtain ⟨N, g', hg'⟩ := exists_T_pow g
  obtain ⟨M, k', hk'⟩ := exists_T_pow k
  have e : q * (k' * Polynomial.X ^ N) = n • (g' * Polynomial.X ^ M) := by
    apply Polynomial.toLaurent_injective
    rw [zsmul_eq_mul, ← Polynomial.C_eq_intCast]
    simp only [map_mul, map_pow, Polynomial.toLaurent_X, Polynomial.toLaurent_C, hg', hk', T_pow, mul_one]
    linear_combination -(T (N : ℤ) * T (M : ℤ)) * hk
  have e2 : (g' * Polynomial.X ^ M) %ₘ q = 0 := by
    have h1 : (n • (g' * Polynomial.X ^ M)) %ₘ q = 0 :=
      (Polynomial.modByMonic_eq_zero_iff_dvd hq).2 ⟨_, e.symm⟩
    rw [Polynomial.smul_modByMonic] at h1
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_left hn
  obtain ⟨r, hr⟩ := (Polynomial.modByMonic_eq_zero_iff_dvd hq).1 e2
  have h3 := congrArg Polynomial.toLaurent hr
  simp only [map_mul, map_pow, Polynomial.toLaurent_X, hg', T_pow, mul_one, mul_assoc, ← T_add] at h3
  exact ((isUnit_T _).dvd_mul_right).1 ⟨_, h3⟩

/-- If a monic `q` differs from `q₁` by a non-zero integer multiple of `√t`, then `q₁` can be cancelled in
`q ∣ q₁ g`. -/
theorem dvd_of_dvd_mul_of_sub {q : Polynomial ℤ} (hq : q.Monic) {q₁ g : ℤ[T;T⁻¹]} {n : ℤ} (hn : n ≠ 0)
    (e : Polynomial.toLaurent q - q₁ = LaurentPolynomial.C n * T 1) (h : Polynomial.toLaurent q ∣ q₁ * g) :
    Polynomial.toLaurent q ∣ g := by
  refine dvd_of_dvd_int_mul hq hn (((isUnit_T 1).dvd_mul_left).1 (?_ : _ ∣ T 1 * (LaurentPolynomial.C n * g)))
  have : T 1 * (LaurentPolynomial.C n * g) = Polynomial.toLaurent q * g - q₁ * g := by
    linear_combination -g * e
  rw [this]
  exact dvd_sub (dvd_mul_right _ _) h

theorem jones_knot_even {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) {c : BraidClosure}
    (hc : components c = 1) : eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT) (V c) = V c := by
  ext n
  rw [laurent_eval_neg_apply]
  by_cases hn : Even n
  · rw [Int.negOnePow_even _ hn]; simp
  · rw [jones_coeff_eq_zero h c (n := n) (by rw [hc]; simpa using hn), mul_zero]

/-- For a knot, `2 (1 − V)` is divisible by `(√t − 1)²`. -/
theorem jones_knot_dvd_one {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) {c : BraidClosure}
    (hc : components c = 1) : (T 1 - 1 : ℤ[T;T⁻¹]) ^ 2 ∣ 2 * (1 - V c) := by
  let φ := Ideal.Quotient.mk (Ideal.span {(T 1 - 1 : ℤ[T;T⁻¹]) ^ 2})
  have h1 := (h.map φ).first_order (ε := φ (T 1 - 1)) (by
    change φ (T 1) = _; rw [← map_one φ, ← map_add]; congr 1; ring) (by
    rw [← map_mul, ← pow_two]
    exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton_self _)) c
  rw [linking_eq_zero hc, hc] at h1
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq_zero_iff_mem]
  change φ (2 * (1 - V c)) = 0
  rw [map_mul, map_sub, map_one, map_ofNat]
  simp only [Int.cast_zero, mul_zero, zero_mul, add_zero, Nat.sub_self, pow_zero, one_mul] at h1
  linear_combination -h1

/-- For a knot, `1 − V` is divisible by `t − √t + 1`. -/
theorem jones_knot_dvd_omega {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) {c : BraidClosure}
    (hc : components c = 1) : (T 1 ^ 2 - T 1 + 1 : ℤ[T;T⁻¹]) ∣ 1 - V c := by
  let φ := Ideal.Quotient.mk (Ideal.span {(T 1 ^ 2 - T 1 + 1 : ℤ[T;T⁻¹])})
  have h0 : φ (T 1 ^ 2 - T 1 + 1) = 0 := Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton_self _)
  have ht : (T 1 * T (-1) : ℤ[T;T⁻¹]) = 1 := by rw [← T_add]; simp
  have h1 := (h.map φ).knot_eq_one (by
    rw [← _root_.map_inv]
    change φ (T 1) + φ (T (-1)) = 1
    have : (T 1 + T (-1) : ℤ[T;T⁻¹]) = 1 + T (-1) * (T 1 ^ 2 - T 1 + 1) := by
      linear_combination (1 - T 1) * ht
    rw [← map_add, this, map_add, map_mul, h0, mul_zero, add_zero, map_one]) hc
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq_zero_iff_mem]
  change φ (1 - V c) = 0
  rw [map_sub, map_one, h1, sub_self]

/-- **The divisibility behind Jones 1985, Definition 17, on closed braids.** For a knot, `1 − V_K(t)` is divisible by
`(1 − t)(1 − t³)` over the integers (`t = √t ^ 2`). -/
theorem jones_knot_dvd {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) {c : BraidClosure}
    (hc : components c = 1) : ((1 - T 2) * (1 - T 6) : ℤ[T;T⁻¹]) ∣ 1 - V c := by
  let ν := eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT)
  have hν : ν (T 1) = -T 1 := by
    change eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT) (T 1) = _
    rw [eval₂_T, zpow_one]; rfl
  have hV : ν (V c) = V c := jones_knot_even h hc
  let q₁ : Polynomial ℤ := Polynomial.X ^ 2 + Polynomial.C (-2) * Polynomial.X + Polynomial.C 1
  let q₂ : Polynomial ℤ := Polynomial.X ^ 2 + Polynomial.C (-1) * Polynomial.X + Polynomial.C 1
  let q₃ : Polynomial ℤ := Polynomial.X ^ 2 + Polynomial.C 2 * Polynomial.X + Polynomial.C 1
  let q₄ : Polynomial ℤ := Polynomial.X ^ 2 + Polynomial.C 1 * Polynomial.X + Polynomial.C 1
  have m₁ : q₁.Monic := by simp only [q₁]; monicity!
  have m₂ : q₂.Monic := by simp only [q₂]; monicity!
  have m₃ : q₃.Monic := by simp only [q₃]; monicity!
  have m₄ : q₄.Monic := by simp only [q₄]; monicity!
  have e₁ : Polynomial.toLaurent q₁ = (T 1 - 1) ^ 2 := by
    simp only [q₁, map_add, map_mul, map_pow, Polynomial.toLaurent_X, map_neg, map_ofNat, map_one]; ring
  have e₂ : Polynomial.toLaurent q₂ = T 1 ^ 2 - T 1 + 1 := by
    simp only [q₂, map_add, map_mul, map_pow, Polynomial.toLaurent_X, map_neg, map_one]; ring
  have e₃ : Polynomial.toLaurent q₃ = (T 1 + 1) ^ 2 := by
    simp only [q₃, map_add, map_mul, map_pow, Polynomial.toLaurent_X, map_ofNat, map_one]; ring
  have e₄ : Polynomial.toLaurent q₄ = T 1 ^ 2 + T 1 + 1 := by
    simp only [q₄, map_add, map_mul, map_pow, Polynomial.toLaurent_X, map_one]; ring
  have two : (2 : ℤ[T;T⁻¹]) = LaurentPolynomial.C 2 := by simp
  have d₁ : Polynomial.toLaurent q₁ ∣ 1 - V c :=
    dvd_of_dvd_int_mul m₁ two_ne_zero (by rw [e₁, ← two]; exact jones_knot_dvd_one h hc)
  have d₂ : Polynomial.toLaurent q₂ ∣ 1 - V c := by rw [e₂]; exact jones_knot_dvd_omega h hc
  have d₃ : Polynomial.toLaurent q₃ ∣ 1 - V c := by
    have := map_dvd ν d₁
    rw [e₁, map_sub, map_one, hV, map_pow, map_sub, map_one, hν] at this
    rwa [e₃, show (T 1 + 1 : ℤ[T;T⁻¹]) ^ 2 = (-T 1 - 1) ^ 2 by ring]
  have d₄ : Polynomial.toLaurent q₄ ∣ 1 - V c := by
    have := map_dvd ν d₂
    rw [e₂, map_sub ν 1, map_one, hV, map_add, map_sub, map_pow, map_one, hν] at this
    rwa [e₄, show (T 1 ^ 2 + T 1 + 1 : ℤ[T;T⁻¹]) = (-T 1) ^ 2 - -T 1 + 1 by ring]
  obtain ⟨g₁, h₁⟩ := d₁
  rw [h₁] at d₂ d₃ d₄
  have d₂ := dvd_of_dvd_mul_of_sub m₂ (n := 1) (by decide) (by rw [e₁, e₂]; simp only [map_one]; ring) d₂
  have d₃ := dvd_of_dvd_mul_of_sub m₃ (n := 4) (by decide) (by rw [e₁, e₃]; simp only [map_ofNat]; ring) d₃
  have d₄ := dvd_of_dvd_mul_of_sub m₄ (n := 3) (by decide) (by rw [e₁, e₄]; simp only [map_ofNat]; ring) d₄
  obtain ⟨g₂, h₂⟩ := d₂
  rw [h₂] at d₃ d₄
  have d₃ := dvd_of_dvd_mul_of_sub m₃ (n := 3) (by decide) (by rw [e₂, e₃]; simp only [map_ofNat]; ring) d₃
  have d₄ := dvd_of_dvd_mul_of_sub m₄ (n := 2) (by decide) (by rw [e₂, e₄]; simp only [map_ofNat]; ring) d₄
  obtain ⟨g₃, h₃⟩ := d₃
  rw [h₃] at d₄
  obtain ⟨g₄, h₄⟩ := dvd_of_dvd_mul_of_sub m₄ (n := -1) (by decide) (by rw [e₃, e₄]; simp only [map_neg, map_one]; ring) d₄
  refine ⟨g₄, ?_⟩
  have t2 : (T 2 : ℤ[T;T⁻¹]) = T 1 ^ 2 := by rw [T_pow]; norm_num
  have t6 : (T 6 : ℤ[T;T⁻¹]) = T 1 ^ 6 := by rw [T_pow]; norm_num
  rw [h₁, h₂, h₃, h₄, e₁, e₂, e₃, e₄, t2, t6]
  ring

/-- **Jones 1985, Definition 17, on closed braids.** For a knot there is exactly one Laurent polynomial `W_K(t)` over the
integers with `1 − V_K(t) = (1 − t)(1 − t³) W_K(t)`. -/
theorem existsUnique_jonesW {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) {c : BraidClosure}
    (hc : components c = 1) : ∃! w : ℤ[T;T⁻¹], 1 - V c = ofT ((1 - T 1) * (1 - T 3) * w) := by
  have hT : ∀ n : ℤ, ofT (T n) = T (2 * n) := fun n => by simpa using ofT_C_mul_T 1 n
  have hD : ofT ((1 - T 1) * (1 - T 3)) = (1 - T 2) * (1 - T 6) := by
    rw [map_mul, map_sub, map_sub, map_one, hT, hT]; norm_num
  have hne : ∀ n : ℤ, n ≠ 0 → (1 - T n : ℤ[T;T⁻¹]) ≠ 0 := fun n hn h0 => by
    have h1 := congrArg (fun p : ℤ[T;T⁻¹] => p.coeff n) (sub_eq_zero.1 h0)
    rw [← T_zero] at h1
    simp only [T_apply] at h1
    simp [hn.symm] at h1
  have hD0 : ((1 - T 2) * (1 - T 6) : ℤ[T;T⁻¹]) ≠ 0 := mul_ne_zero (hne 2 (by decide)) (hne 6 (by decide))
  have inj : Function.Injective ofT := by
    rw [injective_iff_map_eq_zero]
    intro p hp
    ext n
    have key : ∀ q : ℤ[T;T⁻¹], (ofT q).coeff (2 * n) = q.coeff n := fun q => by
      induction q using LaurentPolynomial.induction_on' with
      | add p q hp hq =>
        rw [map_add, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
          Finsupp.add_apply, hp, hq]
      | C_mul_T k a =>
        rw [ofT_C_mul_T, ← single_eq_C_mul_T, ← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single,
          AddMonoidAlgebra.coeff_single, Finsupp.single_apply, Finsupp.single_apply]
        simp
    rw [← key p, hp]; rfl
  let ν := eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT)
  obtain ⟨g, hg⟩ := jones_knot_dvd h hc
  have hνT : ∀ n : ℤ, Even n → ν (T n) = T n := fun n hn => by
    ext k
    rw [laurent_eval_neg_apply]
    by_cases hk : Even k
    · rw [Int.negOnePow_even _ hk]; simp
    · have : (T n : ℤ[T;T⁻¹]).coeff k = 0 := by
        rw [T_apply, if_neg fun (e : n = k) => hk (e ▸ hn)]
      rw [this, mul_zero]
  have hνg : ν g = g := by
    have h1 := congrArg ν hg
    rw [map_sub, map_one, jones_knot_even h hc, map_mul, map_mul, map_sub, map_sub, map_one, hνT 2 (by decide),
      hνT 6 (by decide), hg] at h1
    exact (mul_left_cancel₀ hD0 h1).symm
  obtain ⟨w, hw⟩ := exists_ofT_eq (p := g) fun n hn => by
    have h1 := congrArg (fun p : ℤ[T;T⁻¹] => p.coeff n) hνg
    simp only [ν, laurent_eval_neg_apply, Int.negOnePow_odd _ (Int.not_even_iff_odd.1 hn)] at h1
    simp at h1; omega
  refine ⟨w, ?_, fun w' hw' => inj (mul_left_cancel₀ hD0 ?_)⟩
  · change 1 - V c = ofT ((1 - T 1) * (1 - T 3) * w)
    rw [map_mul, hD, hw, hg]
  · change 1 - V c = ofT ((1 - T 1) * (1 - T 3) * w') at hw'
    rw [map_mul, hD] at hw'
    rw [← hw', hw, hg]

end QOU.LinkCarrier
