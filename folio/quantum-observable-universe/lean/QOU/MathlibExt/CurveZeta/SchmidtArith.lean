import QOU.MathlibExt.CurveZeta.WeightedMultisets
import QOU.MathlibExt.CurveZeta.RationalityArith
import QOU.MathlibExt.CurveZeta.Numerator
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.Algebra.Polynomial.Derivative

/-!
# F. K. Schmidt's argument, for weighted points

Suppose every weight `deg p` is divisible by `δ`, and `P' → P` splits each `p` into
`gcd(deg p, r)` points of weight `deg p / gcd(deg p, r)`. Then `pointCount deg' s =
pointCount deg (r s)` (`pointCount_of_split`). For `r = δ` the zeta series `Z'` of `P'` satisfies
`Z' = Y ^ δ` with `Y (X ^ δ) = Z`. If both are rational with the denominators of `Z4` and
`L(1) ≠ 0`, comparing the orders of vanishing at `1` gives `δ = 1`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset Polynomial

namespace RiemannRoch

section split

variable {P P' : Type*} {deg : P → ℕ} {deg' : P' → ℕ}

theorem pointCount_eq' (hfin : ∀ n, {p | deg p = n}.Finite) {r : ℕ}
    (hr : 0 < r) {T : Finset P} (hT : ∀ p, p ∈ T ↔ deg p ∣ r) : pointCount deg r = ∑ p ∈ T, deg p := by
  rw [pointCount_eq hfin (n := r) (mem_Icc.2 ⟨hr, le_rfl⟩)]
  refine sum_congr ?_ fun _ _ => rfl
  ext p
  simp only [mem_filter, Set.Finite.mem_toFinset, Set.mem_setOf_eq, hT]
  exact ⟨fun h => h.2, fun h => ⟨Nat.le_of_dvd hr h, h⟩⟩

theorem div_gcd_dvd_iff {d r s : ℕ} (hd : 0 < d) : d / d.gcd r ∣ s ↔ d ∣ r * s := by
  have hg : 0 < d.gcd r := Nat.gcd_pos_of_pos_left _ hd
  constructor
  · intro h
    calc d = d.gcd r * (d / d.gcd r) := (Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)).symm
      _ ∣ r * s := Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) h
  · intro h
    refine (Nat.coprime_div_gcd_div_gcd hg).dvd_of_dvd_mul_left (n := s) ?_
    refine Nat.dvd_of_mul_dvd_mul_left hg ?_
    rw [Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _), ← mul_assoc,
      Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)]
    exact h

variable (hpos : ∀ p, 0 < deg p) (hfin : ∀ n, {p | deg p = n}.Finite)
  (hpos' : ∀ p, 0 < deg' p) (hfin' : ∀ n, {p | deg' p = n}.Finite)

include hpos hfin hpos' hfin' in
/-- **Point counts after a constant field extension** of degree `r`: `N'_s = N_{r s}`. -/
theorem pointCount_of_split {r : ℕ} (hr : 0 < r) (π : P' → P)
    (hcard : ∀ p, Nat.card {w // π w = p} = (deg p).gcd r)
    (hdeg : ∀ w, deg' w = deg (π w) / (deg (π w)).gcd r) (s : ℕ) :
    pointCount deg' s = pointCount deg (r * s) := by
  rcases Nat.eq_zero_or_pos s with rfl | hs
  · simp [pointCount]
  have hrs := Nat.mul_pos hr hs
  let T : Finset P := {p ∈ (finite_deg_le hfin (r * s)).toFinset | deg p ∣ r * s}
  let T' : Finset P' := {p ∈ (finite_deg_le hfin' s).toFinset | deg' p ∣ s}
  have hT : ∀ p, p ∈ T ↔ deg p ∣ r * s := fun p => by
    simp only [T, mem_filter, Set.Finite.mem_toFinset, Set.mem_setOf_eq]
    exact ⟨fun h => h.2, fun h => ⟨Nat.le_of_dvd hrs h, h⟩⟩
  have hT' : ∀ p, p ∈ T' ↔ deg' p ∣ s := fun p => by
    simp only [T', mem_filter, Set.Finite.mem_toFinset, Set.mem_setOf_eq]
    exact ⟨fun h => h.2, fun h => ⟨Nat.le_of_dvd hs h, h⟩⟩
  have hTT : ∀ w, w ∈ T' ↔ π w ∈ T := fun w => by rw [hT, hT', hdeg, div_gcd_dvd_iff (hpos _)]
  have hf : ∀ p : T, Finite {w // π w = p.1} := fun p =>
    Nat.finite_of_card_ne_zero (by rw [hcard]; exact (Nat.gcd_pos_of_pos_left _ (hpos _)).ne')
  letI : ∀ p : T, Fintype {w // π w = p.1} := fun p => Fintype.ofFinite _
  -- the points of weight dividing `s`, sorted by their images
  let E : T' ≃ Σ p : T, {w // π w = p.1} :=
    { toFun := fun w => ⟨⟨π w, (hTT w).1 w.2⟩, ⟨w, rfl⟩⟩
      invFun := fun x => ⟨x.2.1, (hTT _).2 (by rw [x.2.2]; exact x.1.2)⟩
      left_inv := fun _ => rfl
      right_inv := by rintro ⟨⟨p, hp⟩, ⟨w, h⟩⟩; obtain rfl : π w = p := h; rfl }
  rw [pointCount_eq' hfin hrs hT, pointCount_eq' hfin' hs hT', ← sum_coe_sort T',
    ← sum_coe_sort T, ← E.symm.sum_comp, Fintype.sum_sigma]
  refine sum_congr rfl fun p _ => ?_
  have h1 : ∀ w : {w // π w = p.1}, deg' (E.symm ⟨p, w⟩ : T') = deg p.1 / (deg p.1).gcd r :=
    fun w => by
      change deg' w.1 = _
      rw [hdeg, w.2]
  rw [sum_congr rfl fun w _ => h1 w, sum_const, card_univ, ← Nat.card_eq_fintype_card, hcard,
    smul_eq_mul, Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)]

/-- **Rational points**: `pointCount deg 1` is the number of points of weight one. -/
theorem pointCount_one : pointCount deg 1 = Nat.card {p : P // deg p = 1} := by
  simp [pointCount]

end split

section unique

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- A series is determined by its constant coefficient and its logarithmic derivative. -/
theorem IsLogDeriv.eq_of_eq {Q Q' N : PowerSeries K} (h : IsLogDeriv Q N) (h' : IsLogDeriv Q' N)
    (hN : PowerSeries.coeff 0 N = 0) (h0 : PowerSeries.coeff 0 Q = PowerSeries.coeff 0 Q') :
    Q = Q' := by
  have key : ∀ {R : PowerSeries K}, IsLogDeriv R N → ∀ n : ℕ, -((n + 1 : ℕ) : K) *
      PowerSeries.coeff (n + 1) R =
      ∑ x ∈ antidiagonal n, PowerSeries.coeff (x.1 + 1) N * PowerSeries.coeff x.2 R := by
    intro R hR n
    have := congrArg (PowerSeries.coeff (n + 1)) hR
    rw [map_neg, mul_comm PowerSeries.X, PowerSeries.coeff_succ_mul_X,
      PowerSeries.coeff_derivative, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_succ, hN,
      zero_mul, zero_add] at this
    rw [← this]; push_cast; ring
  ext n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases n with _ | n
    · exact h0
    · have e : ∑ x ∈ antidiagonal n, PowerSeries.coeff (x.1 + 1) N * PowerSeries.coeff x.2 Q =
          ∑ x ∈ antidiagonal n, PowerSeries.coeff (x.1 + 1) N * PowerSeries.coeff x.2 Q' :=
        sum_congr rfl fun x hx => by
          rw [ih x.2 (by have := mem_antidiagonal.1 hx; omega)]
      rw [← key h, ← key h'] at e
      exact mul_left_cancel₀ (neg_ne_zero.2 (by exact_mod_cast n.succ_ne_zero)) e

theorem IsLogDeriv.pow {Q N : PowerSeries K} (h : IsLogDeriv Q N) (n : ℕ) :
    IsLogDeriv (Q ^ n) (n • N) := by
  induction n with
  | zero => simpa using isLogDeriv_one
  | succ n ih => rw [pow_succ, succ_nsmul]; exact ih.mul h

end unique

section schmidt

variable {P P' : Type*} {deg : P → ℕ} {deg' : P' → ℕ}
variable (hpos : ∀ p, 0 < deg p) (hfin : ∀ n, {p | deg p = n}.Finite)
  (hpos' : ∀ p, 0 < deg' p) (hfin' : ∀ n, {p | deg' p = n}.Finite)

/-- `Z(X)` as a series `Y` in `X ^ δ`. -/
noncomputable def rootSeries (deg : P → ℕ) (δ : ℕ) : PowerSeries ℤ :=
  PowerSeries.mk fun m => (effCard deg (δ * m) : ℤ)

theorem dvd_wt {δ : ℕ} (h : ∀ p, δ ∣ deg p) (f : P →₀ ℕ) : δ ∣ wt deg f :=
  Finset.dvd_sum fun p _ => Dvd.dvd.mul_left (h p) _

theorem effCard_eq_zero {δ : ℕ} (h : ∀ p, δ ∣ deg p) {n : ℕ} (hn : ¬δ ∣ n) : effCard deg n = 0 := by
  haveI : IsEmpty (Eff deg n) := ⟨fun f => hn (f.2 ▸ dvd_wt h f.1)⟩
  exact Nat.card_of_isEmpty

include hpos hfin hpos' hfin' in
/-- `Z' = Y ^ δ`. -/
theorem zetaSeries_eq_pow {δ : ℕ} (hδ : 0 < δ) (hdvd : ∀ p, δ ∣ deg p)
    (hN : ∀ s, pointCount deg' s = pointCount deg (δ * s)) :
    zetaSeries deg' = rootSeries deg δ ^ δ := by
  set M : PowerSeries ℤ := PowerSeries.mk fun s => (pointCount deg' s : ℤ) with hM
  have h1 : IsLogDeriv (zetaSeries deg') (-M) := by
    unfold IsLogDeriv; rw [X_mul_derivative_zetaSeries hpos' hfin', neg_mul]
  -- `δ X Y' = N' Y`
  have h2 : (δ : PowerSeries ℤ) * (PowerSeries.X * PowerSeries.derivative (R := ℤ) (rootSeries deg δ)) =
      M * rootSeries deg δ := by
    ext m
    have hd : PowerSeries.coeff m (PowerSeries.X * PowerSeries.derivative (R := ℤ) (rootSeries deg δ)) =
        m * (effCard deg (δ * m) : ℤ) := by
      cases m with
      | zero => simp
      | succ m =>
        rw [mul_comm PowerSeries.X, PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_derivative,
          rootSeries, PowerSeries.coeff_mk]; push_cast; ring
    rw [← nsmul_eq_mul, map_nsmul, hd, PowerSeries.coeff_mul, nsmul_eq_mul]
    have h3 := mul_effCard hpos hfin (δ * m)
    have h4 : ∑ x ∈ antidiagonal (δ * m), pointCount deg x.1 * effCard deg x.2 =
        ∑ x ∈ antidiagonal m, pointCount deg (δ * x.1) * effCard deg (δ * x.2) := by
      symm
      refine sum_of_injOn (fun x => (δ * x.1, δ * x.2)) ?_ ?_ ?_ fun _ _ => rfl
      · rintro ⟨a, b⟩ _ ⟨a', b'⟩ _ h
        simp only [Prod.mk.injEq] at h
        exact Prod.ext (Nat.eq_of_mul_eq_mul_left hδ h.1) (Nat.eq_of_mul_eq_mul_left hδ h.2)
      · rintro ⟨a, b⟩ h
        rw [mem_coe, mem_antidiagonal] at h ⊢
        simp only at h ⊢
        rw [← mul_add, h]
      · rintro ⟨a, b⟩ h h'
        rw [mem_antidiagonal] at h
        simp only at h ⊢
        by_cases hb : δ ∣ b
        · exfalso; apply h'
          have ha : δ ∣ a := (Nat.dvd_add_left hb).1 (h ▸ dvd_mul_right _ _)
          obtain ⟨a, rfl⟩ := ha
          obtain ⟨b, rfl⟩ := hb
          refine ⟨(a, b), ?_, rfl⟩
          rw [mem_coe, mem_antidiagonal]
          exact Nat.eq_of_mul_eq_mul_left hδ (by rw [mul_add]; exact h)
        · rw [effCard_eq_zero hdvd hb, mul_zero]
    rw [h4] at h3
    simp only [hM, rootSeries, PowerSeries.coeff_mk, hN]
    rw [← mul_assoc]
    exact_mod_cast h3
  have h5 : IsLogDeriv (rootSeries deg δ ^ δ) (-M) := by
    unfold IsLogDeriv
    rw [Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul]
    obtain ⟨d, rfl⟩ : ∃ d, δ = d + 1 := ⟨δ - 1, by omega⟩
    rw [Nat.add_sub_cancel, pow_succ]
    linear_combination -(rootSeries deg (d + 1) ^ d) * h2
  refine h1.eq_of_eq h5 (by simp [hM, pointCount]) ?_
  rw [PowerSeries.coeff_zero_eq_constantCoeff, map_pow, ← PowerSeries.coeff_zero_eq_constantCoeff]
  simp [zetaSeries, rootSeries, effCard_zero hpos, effCard_zero hpos']

/-- `(1 - X) (1 - q ^ δ X) Y` is a polynomial, `L` in the variable `X ^ δ`. -/
theorem rootSeries_mul {q δ : ℕ} (hδ : 0 < δ) {Q : ℤ[X]}
    (hQ : (zetaDenom q δ : PowerSeries ℤ) * zetaSeries deg = (Q : PowerSeries ℤ)) :
    (zetaDenom (q ^ δ) 1 : PowerSeries ℤ) * rootSeries deg δ = (Q.contract δ : ℤ[X]) := by
  have hden : ∀ a b : ℕ, (zetaDenom a b : PowerSeries ℤ) =
      1 - PowerSeries.C (1 + (a : ℤ) ^ b) * PowerSeries.X ^ b
      + PowerSeries.C ((a : ℤ) ^ b) * PowerSeries.X ^ (2 * b) := fun a b => by
    rw [zetaDenom]
    push_cast [Polynomial.coe_mul, Polynomial.coe_sub, Polynomial.coe_pow]
    simp only [map_add, map_one, map_pow]
    ring
  ext m
  rw [Polynomial.coeff_coe, coeff_contract hδ.ne', ← Polynomial.coeff_coe, ← hQ, hden, hden]
  simp only [add_mul, sub_mul, one_mul, mul_assoc, map_add (PowerSeries.coeff _), map_sub,
    PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow_mul']
  simp only [zetaSeries, rootSeries, PowerSeries.coeff_mk]
  have c1 : δ ≤ m * δ ↔ 1 ≤ m := by
    conv_lhs => rw [← one_mul δ, ← mul_assoc, mul_one]
    exact Nat.mul_le_mul_right_iff hδ
  have c2 : 2 * δ ≤ m * δ ↔ 2 * 1 ≤ m := Nat.mul_le_mul_right_iff hδ
  have e1 : m * δ - δ = δ * (m - 1) := by rw [mul_comm δ, Nat.sub_mul, one_mul]
  have e2 : m * δ - 2 * δ = δ * (m - 2 * 1) := by rw [mul_comm δ, Nat.sub_mul]
  simp only [c1, c2, e1, e2]
  simp only [mul_comm m δ]
  push_cast
  simp

theorem eval_one_contract {δ : ℕ} (hδ : 0 < δ) {Q : ℤ[X]} (h : ∀ n, ¬δ ∣ n → Q.coeff n = 0) :
    (Q.contract δ).eval 1 = Q.eval 1 := by
  have : Q = expand ℤ δ (Q.contract δ) := by
    ext n
    rw [coeff_expand hδ]
    split_ifs with hn
    · rw [coeff_contract hδ.ne', Nat.div_mul_cancel hn]
    · exact h n hn
  conv_rhs => rw [this, expand_eval, one_pow]

/-- `(X - 1) ^ 2` does not divide the denominator. -/
theorem not_sq_dvd_denom {q δ : ℕ} (hq : 1 < q) (hδ : 0 < δ) :
    ¬(X - C (1 : ℤ)) ^ 2 ∣ zetaDenom q δ := by
  rintro ⟨R, hR⟩
  have h := congrArg (fun p : ℤ[X] => (derivative p).eval 1) hR
  have h1 : (1 : ℤ) < (q : ℤ) ^ δ := one_lt_pow₀ (by exact_mod_cast hq) hδ.ne'
  simp [zetaDenom, derivative_mul, derivative_pow] at h
  rcases h with h | h <;> omega

include hpos hfin hpos' hfin' in
/-- **F. K. Schmidt's theorem, for weighted points.** -/
theorem schmidt {q δ δ' : ℕ} (hq : 1 < q) (hδ : 0 < δ) (hδ' : 0 < δ') (hdvd : ∀ p, δ ∣ deg p)
    (hN : ∀ s, pointCount deg' s = pointCount deg (δ * s)) {Q Q' : ℤ[X]}
    (hQ : (zetaDenom q δ : PowerSeries ℤ) * zetaSeries deg = (Q : PowerSeries ℤ))
    (hQ' : (zetaDenom (q ^ δ) δ' : PowerSeries ℤ) * zetaSeries deg' = (Q' : PowerSeries ℤ))
    (h1 : Q.eval 1 ≠ 0) (hQd : ∀ n, ¬δ ∣ n → Q.coeff n = 0) : δ = 1 := by
  have hY := rootSeries_mul hδ hQ
  set M := Q.contract δ
  have key : Q' * zetaDenom (q ^ δ) 1 ^ δ = M ^ δ * zetaDenom (q ^ δ) δ' := by
    apply Polynomial.coe_injective
    rw [Polynomial.coe_mul, Polynomial.coe_mul, Polynomial.coe_pow, Polynomial.coe_pow, ← hQ',
      ← hY, zetaSeries_eq_pow hpos hfin hpos' hfin' hδ hdvd hN]
    ring
  have hM1 : M.eval 1 ≠ 0 := by rwa [eval_one_contract hδ hQd]
  have hdiv : (X - C (1 : ℤ)) ^ δ ∣ M ^ δ * zetaDenom (q ^ δ) δ' := by
    rw [← key]
    refine Dvd.dvd.mul_left (pow_dvd_pow_of_dvd ?_ _) _
    rw [dvd_iff_isRoot]
    simp [zetaDenom]
  have hprime : Prime (X - C (1 : ℤ)) := prime_X_sub_C 1
  have hnd : ¬(X - C (1 : ℤ)) ∣ M ^ δ := fun h => by
    have := hprime.dvd_of_dvd_pow h
    rw [dvd_iff_isRoot] at this
    exact hM1 this
  have h2 := hprime.pow_dvd_of_dvd_mul_left δ hnd hdiv
  by_contra hne
  exact not_sq_dvd_denom (one_lt_pow₀ hq hδ.ne') hδ' ((pow_dvd_pow _ (by omega)).trans h2)

end schmidt

end RiemannRoch
