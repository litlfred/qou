import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# Andersen–Mistegård, Theorem 2: the Borel transform of the Ohtsuki series of `Σ(p₁,…,pₙ)`

-- Ref: [andersen-mistegard2020] J. E. Andersen, W. E. Mistegård, *Resurgence analysis of quantum
--   invariants of Seifert fibered homology spheres*, Thm 2 (= `thm 2.1` of the source),
--   eqs. (3)–(5), `source/files/Intro.tex` l. 87–103; proof `WRTSeifert.tex` l. 20–50, 489–518.

## Scope modelled

`X = Σ(p₁,…,pₙ)`, `n ≥ 3`, the `p_j ≥ 2` pairwise coprime, `P = ∏ p_j`, `κ = √(2πiP)`
(principal root). The theorem has three clauses:

1. unique polynomials `Z_θ` (`θ ∈ CS*_ℂ(X)`) of degree `≤ n − 3` and a series
   `Z₀ ∈ x^{-1/2} ℂ[[x^{-1}]]` with `Z̃_k(X) ∼ Σ_θ e^{2πikθ} Z_θ(k)` (Poincaré sense);
2. the Borel transform of `Z₀` is the explicit function of `√ζ` in eq. (4);
3. its pole set is `Ω = −2πi CS*_ℂ(X) + 2πiℤ`.

## What is a named hypothesis

Mathlib has no WRT invariants, no moduli space of flat `SL₂ℂ` connections with its
Chern–Simons action, and no resurgence. `SeifertWRTData` carries them as data: the integers
`p_j`, the sequence `k ↦ Z̃_k(X)` and a finite set of representatives of `CS*_ℂ(X) ⊂ ℂ/ℤ`.
`AndersenMistegardThm2` is the theorem, relative to any such data; it is a `def … : Prop`,
not an axiom. No field is constrained beyond the topological setting; a wrong instance makes
the Prop false, never vacuously true: clause 3 forces `csStar` to be the explicit non-empty
set of `pole_set_eq` (`m = 1` always qualifies), and clause 2 forces the coefficients `c_l`,
hence (by clause 1) the asymptotics of `wrt`, to be non-zero.

## Proved here (unconditional)

* `meromorphicOrderAt_borelCore` — in the variable `w = κ√ζ`, the function
  `h(w) = ∏_j sinh(w/p_j) / (w · sinh(w)^{n−2})` has order exactly
  `#{j : p_j ∣ m} − (n − 2)` at `w = iπm`, `m ≠ 0`.
* `borelCore_pole_iff` — so for `w ≠ 0`, `h` has a pole at `w` iff `w = iπm` with `m ≠ 0`
  divisible by at most `n − 3` of the `p_j` (Mathlib's `meromorphicOrderAt`). Coprimality is
  not used.
* `pole_set_eq` — the pole set in `ζ = (w/κ)²` is `{iπm²/(2P) : m ≠ 0, …}`;
  `thm2_poles_iff` — so clause 3 is equivalent to
  `−2πi CS*_ℂ + 2πiℤ = {iπm²/(2P)}`, i.e. `CS*_ℂ(X) = {[−m²/4P]}` (the source's Thm 1).
* `G_exp_eq` and `borel_constant_mismatch` — the source error below.

## Source error (eq. (4); found by the triage, confirmed here)

With `z = e^x`, `G(z) = 4 ∏ sinh(Px/p_j) / sinh(Px)^{n−2}` (`G_exp_eq`), so the middle
expression of eq. (4) is `(−4iκ/π) ∏ sinh(κ√ζ/p_j)/(√ζ sinh(κ√ζ)^{n−2})`, while the printed
right-hand side has `iκ/(4π)`: a factor `−16` (`borel_constant_mismatch`). Neither agrees with
the paper's own definition of `Z₀` (`WRTSeifert.tex` l. 43, `Z₀ = (2πi)^{-1} √(8πiP) Σ
F^{(2l)}(0)(8πiP)^l Γ(l+½)/((2l)! x^{l+½})` with `F(y) = ¼ sinh(y/2)^{2−n} ∏ sinh(y/2p_j)`)
and with its eq. (BORELLO) `B₀(ζ) = √(2P)/√(πiζ) · F(√(8πiPζ))`: these give
`B(Z₀)(ζ) = κ/(πi√ζ) · F(2κ√ζ) = (κ/(4πi)) ∏ sinh(κ√ζ/p_j)/(√ζ sinh(κ√ζ)^{n−2})`,
i.e. `1/16` of the middle expression and `−1` times the right-hand one. The steepest-descent
substitution `y = 2κ√t` in `Z^I(k) = (2πi)^{-1}∫_γ F e^{kg}` gives the same constant.
**Reading chosen:** clause 2 below uses `κ/(4πi)`, the constant consistent with the paper's
definition of `Z₀` and with its proof. The pole set (5) does not depend on the constant.

## Other readings

* `Z_θ ∈ ℂ[z]` is evaluated at `z = k` (`WRTSeifert.tex` l. 25), and `CS*_ℂ(X) ⊂ ℂ/ℤ` is
  represented by a finite set of complex numbers, distinct mod `ℤ` and not in `ℤ`.
* `Z₀ = Σ_l c_l x^{-l-1/2}`; its Borel transform is `Σ_l c_l ζ^{l−1/2}/Γ(l+½)`
  (Definition `def:Bor`). Clause 2 is stated after multiplying by `√ζ = s`, where both sides
  are even in `s`, so no branch of `√ζ` is chosen. "Is the resurgent function" is read as
  equality of germs near `0` (the series converges there, eq. `zetanearzero`); the continuation
  is the explicit meromorphic function of `√ζ`.
* Clause 3 is stated in `w = κ√ζ`, `ζ = (w/κ)²`, where the explicit function is single-valued;
  `w = 0` (the branch point `ζ = 0`) is excluded. "The Ohtsuki series" clause is not modelled:
  the normalisation of Ohtsuki's series is not available; `Z₀` is the series of clause 1.

## Errata (departures from the source)

Every place this file departs from the printed source is listed here, and is marked
`-- Erratum (x)` at the declaration that uses it.
**Status of every entry: unconfirmed reading.** The owner ruled on 2026-11-29 that these are
flagged as unconfirmed until the source PDF is checked. A statement here that rests on an
entry is the source's result *under that reading*, not the result as printed.

(a) *Eq. (4), the constant on the right.* Printed: `iκ/(4π)`. Used: `κ/(4πi)`, the constant
given by the paper's own definition of `Z₀` (`WRTSeifert.tex` l. 43) and its eq. (BORELLO); the
printed middle expression is a further factor `−16` off (`borel_constant_mismatch`, proved).
Used in `BorelClause` (clause 2). Clause 3, the pole set, does not depend on it.

## Provenance

Source: Andersen–Mistegård, arXiv:1811.05376v4, from the TeX source held at
`library/arxiv-1811.05376v4/source/` (`files/Intro.tex` l. 87–103, `WRTSeifert.tex`). The
statement follows that text. Every change from it is the erratum above or a reading under
"Other readings". Added 2026-11-29.

## Base ring (§7c)

`ℂ`: WRT invariants, Chern–Simons values and the Borel plane are complex in the source.
-/

namespace QOU.Mass.AndersenMistegard

open Complex Filter Asymptotics Finset
open scoped Real

/-! ## The pole-set sub-claim, in the variable `w = κ√ζ` -/

section Poles

/-- A zero with non-vanishing derivative is simple. -/
theorem analyticOrderAt_eq_one {f : ℂ → ℂ} {x : ℂ} (hf : AnalyticAt ℂ f x) (h0 : f x = 0)
    (hd : deriv f x ≠ 0) : analyticOrderAt f x = 1 := by
  rw [show (1 : ℕ∞) = ((1 : ℕ) : ℕ∞) from rfl, hf.analyticOrderAt_eq_natCast]
  obtain ⟨p, hp⟩ := hf
  refine ⟨dslope f x, ⟨_, hp.has_fpower_series_dslope_fslope⟩, by rwa [dslope_same], ?_⟩
  filter_upwards with z
  rw [pow_one, sub_smul_dslope, h0, sub_zero]

/-- The order of a finite product of analytic functions is the sum of the orders. -/
theorem analyticOrderAt_prod {ι : Type*} (s : Finset ι) (f : ι → ℂ → ℂ) {x : ℂ}
    (hf : ∀ i, AnalyticAt ℂ (f i) x) :
    AnalyticAt ℂ (fun z => ∏ i ∈ s, f i z) x ∧
      analyticOrderAt (fun z => ∏ i ∈ s, f i z) x = ∑ i ∈ s, analyticOrderAt (f i) x := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [prod_empty, sum_empty]
    exact ⟨analyticAt_const, analyticOrderAt_eq_zero.mpr (Or.inr one_ne_zero)⟩
  | insert a s ha ih =>
    have he : (fun z => ∏ i ∈ insert a s, f i z) = f a * fun z => ∏ i ∈ s, f i z := by
      funext z; simp [prod_insert ha]
    rw [he, sum_insert ha, analyticOrderAt_mul (hf a) ih.1, ih.2]
    exact ⟨(hf a).mul ih.1, rfl⟩

lemma analyticAt_div_const (c x : ℂ) : AnalyticAt ℂ (fun z : ℂ => z / c) x := by
  simpa [div_eq_mul_inv] using (analyticAt_id (𝕜 := ℂ) (z := x)).mul (analyticAt_const (v := c⁻¹))

lemma analyticAt_sinh_div (c x : ℂ) : AnalyticAt ℂ (fun z : ℂ => sinh (z / c)) x :=
  analyticAt_sinh.comp (analyticAt_div_const c x)

/-- The point `w = iπm`. -/
noncomputable def polePt (m : ℤ) : ℂ := (m : ℂ) * π * I

lemma sinh_div_polePt_eq_zero_iff {p : ℕ} (hp : p ≠ 0) (m : ℤ) :
    sinh (polePt m / p) = 0 ↔ (p : ℤ) ∣ m := by
  have hp' : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp
  have e : polePt m / p = ((m : ℂ) * π / p) * I := by unfold polePt; ring
  rw [e, sinh_mul_I, mul_eq_zero, or_iff_left I_ne_zero, sin_eq_zero_iff]
  constructor
  · rintro ⟨k, hk⟩
    have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
    have hm : (m : ℂ) = p * k := by
      field_simp at hk
      linear_combination hk
    exact ⟨k, by exact_mod_cast hm⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k, by push_cast; field_simp⟩

lemma cosh_ne_zero_of_sinh_eq_zero {z : ℂ} (h : sinh z = 0) : cosh z ≠ 0 := by
  intro hc
  have := cosh_sq z
  rw [h, hc] at this
  norm_num at this

lemma hasDerivAt_sinh_div (p w : ℂ) :
    HasDerivAt (fun z => sinh (z / p)) (cosh (w / p) * (1 / p)) w := by
  have := ((hasDerivAt_id w).div_const p).csinh
  simpa [div_eq_mul_inv] using this

/-- Order of `w ↦ sinh(w/p)` at `iπm`: one if `p ∣ m`, zero otherwise. -/
theorem analyticOrderAt_sinh_div {p : ℕ} (hp : p ≠ 0) (m : ℤ) :
    analyticOrderAt (fun z => sinh (z / p)) (polePt m) = if (p : ℤ) ∣ m then 1 else 0 := by
  have hA : AnalyticAt ℂ (fun z => sinh (z / p)) (polePt m) :=
    analyticAt_sinh_div _ _
  split_ifs with h
  · refine analyticOrderAt_eq_one hA ((sinh_div_polePt_eq_zero_iff hp m).2 h) ?_
    rw [(hasDerivAt_sinh_div _ _).deriv]
    have hp' : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp
    exact mul_ne_zero (cosh_ne_zero_of_sinh_eq_zero ((sinh_div_polePt_eq_zero_iff hp m).2 h))
      (one_div_ne_zero hp')
  · exact analyticOrderAt_eq_zero.mpr (Or.inr ((sinh_div_polePt_eq_zero_iff hp m).not.2 h))

variable {n : ℕ}

/-- The explicit function of eq. (4) in the variable `w = κ√ζ`, without its constant and
without the factor `κ`: `h(w) = ∏_j sinh(w/p_j) / (w · sinh(w)^{n−2})`. -/
noncomputable def borelCore (p : Fin n → ℕ) (w : ℂ) : ℂ :=
  (∏ j, sinh (w / p j)) / (w * sinh w ^ (n - 2))

/-- The number of `p_j` dividing `m`. -/
def divCount (p : Fin n → ℕ) (m : ℤ) : ℕ := (univ.filter fun j => (p j : ℤ) ∣ m).card

/-- **The order of `h` at `iπm`, `m ≠ 0`, is `#{j : p_j ∣ m} − (n − 2)`.** -/
theorem meromorphicOrderAt_borelCore (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {m : ℤ} (hm : m ≠ 0) :
    meromorphicOrderAt (borelCore p) (polePt m) =
      (((divCount p m : ℤ) - ((n - 2 : ℕ) : ℤ) : ℤ) : WithTop ℤ) := by
  set N : ℂ → ℂ := fun z => ∏ j, sinh (z / p j)
  set D : ℂ → ℂ := fun z => z * sinh z ^ (n - 2)
  have hsinh : AnalyticAt ℂ sinh (polePt m) := analyticAt_sinh
  have hNi := analyticOrderAt_prod univ (fun j z => sinh (z / p j)) (x := polePt m)
    (fun j => analyticAt_sinh_div _ _)
  have hNo : analyticOrderAt N (polePt m) = (divCount p m : ℕ∞) := by
    rw [hNi.2]
    simp_rw [analyticOrderAt_sinh_div (hp _) m]
    rw [Finset.sum_boole]
    rfl
  have hpt : polePt m ≠ 0 := by
    unfold polePt
    exact mul_ne_zero (mul_ne_zero (Int.cast_ne_zero.mpr hm)
      (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero
  have hsinh1 : analyticOrderAt sinh (polePt m) = 1 := by
    have := analyticOrderAt_sinh_div (p := 1) one_ne_zero m
    simp only [Nat.cast_one, div_one, one_dvd, if_true] at this
    exact this
  have hDa : AnalyticAt ℂ D (polePt m) := analyticAt_id.mul (hsinh.pow _)
  have hDo : analyticOrderAt D (polePt m) = ((n - 2 : ℕ) : ℕ∞) := by
    have e : D = id * sinh ^ (n - 2) := by funext z; simp [D]
    have hid : analyticOrderAt (id : ℂ → ℂ) (polePt m) = 0 :=
      analyticOrderAt_eq_zero.mpr (Or.inr hpt)
    rw [e, analyticOrderAt_mul analyticAt_id (hsinh.pow _), analyticOrderAt_pow hsinh,
      hsinh1, hid]
    simp
  have hfun : borelCore p = N * D⁻¹ := by
    funext z; simp [borelCore, N, D, div_eq_mul_inv]
  rw [hfun, meromorphicOrderAt_mul hNi.1.meromorphicAt hDa.meromorphicAt.inv,
    meromorphicOrderAt_inv, hNi.1.meromorphicOrderAt_eq, hDa.meromorphicOrderAt_eq, hNo, hDo]
  simp only [ENat.map_coe, WithTop.coe_natCast]
  rw [sub_eq_add_neg, WithTop.coe_add, WithTop.LinearOrderedAddCommGroup.coe_neg]
  norm_cast

lemma sinh_eq_zero_imp {w : ℂ} (h : sinh w = 0) : ∃ m : ℤ, w = polePt m := by
  have e : w = (-I * w) * I := by ring_nf; rw [I_sq]; ring
  rw [e, sinh_mul_I, mul_eq_zero, or_iff_left I_ne_zero, sin_eq_zero_iff] at h
  obtain ⟨k, hk⟩ := h
  refine ⟨k, ?_⟩
  unfold polePt
  linear_combination I * hk + w * I_sq

/-- **Pole set of `h`.** For `w ≠ 0`, `h` has a pole at `w` iff `w = iπm` with `m ≠ 0` and at
most `n − 3` of the `p_j` dividing `m`. -/
theorem borelCore_pole_iff (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {w : ℂ} (hw : w ≠ 0) :
    meromorphicOrderAt (borelCore p) w < 0 ↔
      ∃ m : ℤ, m ≠ 0 ∧ w = polePt m ∧ divCount p m + 3 ≤ n := by
  constructor
  · intro hlt
    by_contra hno
    have hs : sinh w ≠ 0 := by
      intro h0
      obtain ⟨m, rfl⟩ := sinh_eq_zero_imp h0
      have hm : m ≠ 0 := by rintro rfl; simp [polePt] at hw
      rw [meromorphicOrderAt_borelCore p hp hm] at hlt
      have : (divCount p m : ℤ) - ((n - 2 : ℕ) : ℤ) < 0 := by exact_mod_cast hlt
      exact hno ⟨m, hm, rfl, by omega⟩
    have hA : AnalyticAt ℂ (borelCore p) w := by
      unfold borelCore
      refine AnalyticAt.div ?_ (analyticAt_id.mul (analyticAt_sinh.pow _))
        (mul_ne_zero hw (pow_ne_zero _ hs))
      exact (analyticOrderAt_prod univ (fun j z => sinh (z / p j)) (x := w)
        (fun j => analyticAt_sinh_div _ _)).1
    exact absurd hA.meromorphicOrderAt_nonneg (not_le.mpr hlt)
  · rintro ⟨m, hm, rfl, hc⟩
    rw [meromorphicOrderAt_borelCore p hp hm]
    have : (divCount p m : ℤ) - ((n - 2 : ℕ) : ℤ) < 0 := by omega
    exact_mod_cast this

/-- In `ζ = (w/κ)²` with `κ² = 2πiP`, the point `w = iπm` is `ζ = iπm²/(2P)`. -/
lemma polePt_zeta {κ : ℂ} {P : ℕ} (hκ : κ ^ 2 = 2 * π * I * P) (hP : P ≠ 0) (m : ℤ) :
    (polePt m / κ) ^ 2 = (m : ℂ) ^ 2 * π * I / (2 * P) := by
  have hκ0 : κ ≠ 0 := by
    rintro rfl
    have : (2 * π * I * P : ℂ) ≠ 0 := by
      have := Nat.cast_ne_zero (R := ℂ).mpr hP
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero
        (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero) this
    exact this (by rw [← hκ]; ring)
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  rw [div_pow, hκ]
  unfold polePt
  field_simp

/-- **The pole set in the Borel plane.** -/
theorem pole_set_eq (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {κ : ℂ} {P : ℕ}
    (hκ : κ ^ 2 = 2 * π * I * P) (hP : P ≠ 0) :
    {ζ : ℂ | ∃ w ≠ 0, ζ = (w / κ) ^ 2 ∧ meromorphicOrderAt (borelCore p) w < 0} =
      {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount p m + 3 ≤ n ∧
        ζ = (m : ℂ) ^ 2 * π * I / (2 * P)} := by
  ext ζ
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨w, hw, rfl, hpole⟩
    obtain ⟨m, hm, rfl, hc⟩ := (borelCore_pole_iff p hp hw).1 hpole
    exact ⟨m, hm, hc, polePt_zeta hκ hP m⟩
  · rintro ⟨m, hm, hc, rfl⟩
    have hw : polePt m ≠ 0 := by
      unfold polePt
      exact mul_ne_zero (mul_ne_zero (Int.cast_ne_zero.mpr hm)
        (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero
    exact ⟨polePt m, hw, (polePt_zeta hκ hP m).symm,
      (borelCore_pole_iff p hp hw).2 ⟨m, hm, rfl, hc⟩⟩

end Poles

/-! ## The constant in eq. (4) -/

section Constant

/-- `G(e^x)` with `z^{P/p_j} = e^{(P/p_j)x}`: the factor form of `G` evaluated on the
exponential, for integer exponents `a_j = P/p_j` and `P`. -/
noncomputable def Gexp {n : ℕ} (a : Fin n → ℕ) (P : ℕ) (x : ℂ) : ℂ :=
  (∏ j, (exp (a j * x) - exp (-(a j * x)))) * (exp (P * x) - exp (-(P * x))) ^ (2 - (n : ℤ))

/-- `G(e^x) = 4 ∏ sinh(a_j x) / sinh(Px)^{n−2}` (for `n ≥ 2`). -/
theorem G_exp_eq {n : ℕ} (hn : 2 ≤ n) (a : Fin n → ℕ) (P : ℕ) (x : ℂ) :
    Gexp a P x = 4 * (∏ j, sinh (a j * x)) * (sinh (P * x) ^ (n - 2))⁻¹ := by
  have h2 : ∀ y : ℂ, exp y - exp (-y) = 2 * sinh y := fun y => by
    rw [sinh]; ring
  unfold Gexp
  simp_rw [h2]
  rw [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, mul_zpow,
    show (2 - (n : ℤ)) = -((n - 2 : ℕ) : ℤ) by omega, zpow_neg, zpow_neg, zpow_natCast,
    zpow_natCast]
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  simp only [Nat.add_sub_cancel, pow_add]
  have h2k : (2 : ℂ) ^ k ≠ 0 := pow_ne_zero _ two_ne_zero
  field_simp
  have hc : ∀ y : ℂ, sinh (x * y) = sinh (y * x) := fun y => by rw [mul_comm]
  simp only [hc]
  ring

/-- **The `−16` of eq. (4).** The middle constant `κ/(πi) · 4` (from `G_exp_eq`) is `−16`
times the printed right-hand constant `κi/(4π)`. The constant of the paper's own `Z₀`
(eq. BORELLO) is `κ/(πi) · ¼ = κ/(4πi)`, which is `−1` times the printed one. -/
theorem borel_constant_mismatch (κ : ℂ) :
    κ / (π * I) * 4 = -16 * (κ * I / (4 * π)) ∧
      κ / (π * I) * (1 / 4) = -(κ * I / (4 * π)) := by
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  constructor <;>
  · field_simp
    ring_nf
    rw [I_sq]
    ring

end Constant

/-! ## The setting and the theorem -/

/-- **Data of a Seifert fibered integral homology sphere `X = Σ(p₁,…,pₙ)` and its quantum
invariants.** Mathlib has no Witten–Reshetikhin–Turaev invariants and no moduli space of flat
`SL₂ℂ` connections; this structure carries them as data, and `AndersenMistegardThm2` is stated
relative to any instance.

* `p` — the Seifert invariants, `n ≥ 3`, `p_j ≥ 2`, pairwise coprime (this pins `X`);
* `wrt k` — the normalised invariant `Z̃_k(X) = ς q_k^{φ/4} τ_k(X)/τ_k(S² × S¹)`,
  `q_k = e^{2πi/k}`;
* `csStar` — representatives in `ℂ` of `CS*_ℂ(X) = CS_ℂ(X) ∖ {[0]} ⊂ ℂ/ℤ`, the non-zero
  Chern–Simons values of flat `SL₂ℂ` connections: none is an integer, and no two are
  congruent mod `ℤ`. -/
structure SeifertWRTData where
  n : ℕ
  three_le : 3 ≤ n
  p : Fin n → ℕ
  two_le : ∀ j, 2 ≤ p j
  coprime : Pairwise fun i j => Nat.Coprime (p i) (p j)
  wrt : ℕ → ℂ
  csStar : Finset ℂ
  csStar_not_int : ∀ θ ∈ csStar, ∀ k : ℤ, θ ≠ k
  csStar_distinct : ∀ θ ∈ csStar, ∀ θ' ∈ csStar, (∃ k : ℤ, θ - θ' = k) → θ = θ'

namespace SeifertWRTData

variable (X : SeifertWRTData)

/-- `P = ∏ p_j`. -/
def P : ℕ := ∏ j, X.p j

/-- `κ = √(2πiP)`, principal branch. -/
noncomputable def κ : ℂ := (2 * π * I * X.P : ℂ) ^ (1 / 2 : ℂ)

/-- The Poincaré asymptotic expansion
`Z̃_k(X) − Σ_{θ ∈ CS*} e^{2πikθ} Z_θ(k) = Σ_{l<N} c_l k^{−l−½} + O(k^{−N−½})` for every `N`,
with `Z₀ = Σ_l c_l x^{−l−½}` the `θ = 0` term. -/
def HasAsymptoticExpansion (Z : X.csStar → Polynomial ℂ) (c : ℕ → ℂ) : Prop :=
  ∀ N : ℕ,
    (fun k : ℕ => X.wrt k - ∑ θ : X.csStar, exp (2 * π * I * k * θ) * (Z θ).eval (k : ℂ)
        - ∑ l ∈ range N, c l * (k : ℂ) ^ (-((l : ℂ) + 1 / 2)))
      =O[atTop] fun k : ℕ => (k : ℝ) ^ (-((N : ℝ) + 1 / 2))

-- Erratum (a): constant `κ/(4πi)`, not the printed `iκ/(4π)` of eq. (4).
/-- Clause 2 for coefficients `c`: near `0`, with `s = √ζ`,
`s · B(Z₀)(ζ) = Σ_l c_l s^{2l}/Γ(l+½) = (κ/(4πi)) ∏ sinh(κs/p_j) / sinh(κs)^{n−2}`
(constant corrected as in the module docstring). -/
def BorelClause (c : ℕ → ℂ) : Prop :=
  ∃ r > 0, ∀ s : ℂ, s ≠ 0 → ‖s‖ < r →
    HasSum (fun l : ℕ => c l * s ^ (2 * l) / Gamma (l + 1 / 2))
      (X.κ / (4 * π * I) * (∏ j, sinh (X.κ * s / X.p j)) / sinh (X.κ * s) ^ (X.n - 2))

/-- Clause 3: the pole set `Ω` of the Borel transform, computed in `w = κ√ζ`, is
`−2πi CS*_ℂ(X) + 2πiℤ`. -/
def PoleClause : Prop :=
  {ζ : ℂ | ∃ w ≠ 0, ζ = (w / X.κ) ^ 2 ∧ meromorphicOrderAt (borelCore X.p) w < 0} =
    {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k}

end SeifertWRTData

open SeifertWRTData in
-- Erratum (a) applies to clause 2 (`BorelClause`); clauses 1 and 3 are as printed.
/-- **Andersen–Mistegård, Theorem 2**, relative to the data `X`: unique `Z_θ` of degree
`≤ n − 3` and a unique `Z₀` give the full asymptotic expansion of `Z̃_k(X)`; the Borel
transform of `Z₀` is the explicit function of eq. (4) (corrected constant); its pole set is
`−2πi CS*_ℂ(X) + 2πiℤ`.

Cited result: arxiv-1811.05376v4#theorem:2 -/
def AndersenMistegardThm2 (X : SeifertWRTData) : Prop :=
  ∃! Zc : (X.csStar → Polynomial ℂ) × (ℕ → ℂ),
    ((∀ θ, (Zc.1 θ).natDegree ≤ X.n - 3) ∧ X.HasAsymptoticExpansion Zc.1 Zc.2) ∧
      X.BorelClause Zc.2 ∧ X.PoleClause

lemma SeifertWRTData.κ_sq (X : SeifertWRTData) : X.κ ^ 2 = 2 * π * I * X.P := by
  unfold κ
  rw [show (1 / 2 : ℂ) = ((2 : ℕ) : ℂ)⁻¹ by norm_num]
  exact cpow_nat_inv_pow _ two_ne_zero

/-- **Clause 3 reduces to number theory.** With the proved pole set, the pole clause says
exactly that `−2πi CS*_ℂ(X) + 2πiℤ = {iπm²/(2P) : m ≠ 0 divisible by at most n − 3 of the
p_j}`, i.e. `CS*_ℂ(X) = {[−m²/4P]}` (the source's Theorem 1). -/
theorem thm2_poles_iff (X : SeifertWRTData) :
    X.PoleClause ↔
      {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount X.p m + 3 ≤ X.n ∧
          ζ = (m : ℂ) ^ 2 * π * I / (2 * X.P)} =
        {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k} := by
  have hp : ∀ j, X.p j ≠ 0 := fun j => by have := X.two_le j; omega
  have hP : X.P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => hp j
  unfold SeifertWRTData.PoleClause
  rw [pole_set_eq X.p hp X.κ_sq hP]

end QOU.Mass.AndersenMistegard
