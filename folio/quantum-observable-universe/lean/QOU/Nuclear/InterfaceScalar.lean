import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Field.Basic

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# The nucleon–nucleon interface is a single scalar

**The interface collapses to one number, and that number is bounded.**

> The title and subtitle here used to read "…and it has a floor" / "Why no
> crossing convention can bind the deuteron". Both are **withdrawn** (2026-08-09):
> the floor is convention-**C** specific and the deuteron IS reachable under the
> production convention **D**. See the retraction below.

In the `H_{3A}` atom word (`computations/mass_at_3A_proper.atom_braid_word_3A`)
the generator `σ₂` is the *only* one joining strand 2 — nucleon `k`'s last quark
— to strand 3, nucleon `k+1`'s first. So "the inter-nucleon sector" is literally
the word placed at that one generator, and the binding functional
`B = α·L(tr_free/tr_atom)` reads it through the Markov trace alone.

Two facts collapse that sector to a single number:

* The Hecke quadratic `σ² = h·σ + 1` closes `span{1, σ}` under multiplication
  (`interface_mul`), so **every** word at `σ₂`, of any length, is `a•σ + b•1`.
* The Markov property `tr(W·σ) = z·tr(W)` plus linearity then gives
  `tr(W·(a•σ + b•1)) = (a·z + b)·tr(W)` (`interface_scalar`).

Following owner rulings 2026-11-27 (`qou-dk7p`, `owner-rulings.md:225,231`), this module
is formulated purely over generic commutative rings and strict linear ordered fields
(`0` transcendental/analytic imports):

* Root-defined convention-C items carry their square root `(x : R) (hx : x ^ 2 = q)` as an
  algebraic parameter (`markov_param_root_eq`, `markov_param_root_le_half`).
* Multiplicative-to-additive strictly increasing energy comparison maps are carried by
  `OrderedLogComparison R` (`bond_energy_floor`, `alpha_upper_bound`, `logForm_extensive`,
  `binding_indep_of_free_trace`, `tilt_log_shift`, `singlet_binds_more`); the archimedean
  `Real.log` instantiation lives in `QOU/Transcendental/Nuclear/InterfaceScalarReal.lean`.

Companion audit: `docs/audits/2026-08-08-binding-functional-attack-vectors-and-li2q-guard.md`.
Beans `qou-c6gx`, `qou-h7mh`, `qou-dk7p`.
-/

namespace QOU.QBeta.InterfaceScalar

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The interface subalgebra is two-dimensional.** The Hecke quadratic
`σ² = h•σ + 1` closes `span{1, σ}` under multiplication, so a word of *any*
length at the single inter-nucleon generator is again `a•σ + b•1`. -/
theorem interface_mul (σ : A) (h a b c d : R) (hq : σ * σ = h • σ + 1) :
    (a • σ + b • (1 : A)) * (c • σ + d • (1 : A))
      = (a * c * h + a * d + b * c) • σ + (a * c + b * d) • (1 : A) := by
  have expand :
      (a • σ + b • (1 : A)) * (c • σ + d • (1 : A))
        = (a * c) • (σ * σ) + (a * d + b * c) • σ + (b * d) • (1 : A) := by
    simp [add_mul, mul_add, smul_smul, add_smul]
    module
  rw [expand, hq]
  module

/-- **The interface collapses to one scalar.** Markov stabilisation
`tr(W·σ) = z·tr(W)` plus linearity of the trace send every interface element
`a•σ + b•1` to the single number `μ = a·z + b`. -/
theorem interface_scalar (tr : A → R) (W σ : A) (z a b : R)
    (hadd : ∀ x y : A, tr (x + y) = tr x + tr y)
    (hsmul : ∀ (c : R) (x : A), tr (c • x) = c * tr x)
    (hmarkov : tr (W * σ) = z * tr W) :
    tr (W * (a • σ + b • (1 : A))) = (a * z + b) * tr W := by
  have expand : W * (a • σ + b • (1 : A)) = a • (W * σ) + b • W := by
    simp [mul_add]
  rw [expand, hadd, hsmul, hsmul, hmarkov]
  ring

end Algebra

section Ordered

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Charge independence forces the classical limit.** With `d_pp = 0` (`σ`) and
`d_nn = −h` (`σ⁻¹`), `z + 0 = z − h` iff `h = 0`. -/
theorem charge_independence_iff (z h : R) : z + 0 = z + -h ↔ h = 0 := by
  constructor
  · intro hyp
    have : (0 : R) = -h := by linarith
    linarith
  · intro hyp; rw [hyp]; ring

/-- Admissible interface offsets `d ∈ [−h, 0]` put `μ = z + d` in `[z − h, z]`. -/
theorem mu_mem_Icc (z h d : R) (hd_lo : -h ≤ d) (hd_hi : d ≤ 0) :
    z - h ≤ z + d ∧ z + d ≤ z := by
  constructor <;> linarith

/-- **The floor theorem.** A target strictly above `z` is attained by no
admissible interface element (`d ≤ 0`). -/
theorem mu_unreachable (z d μ_req : R) (hd_hi : d ≤ 0) (htarget : z < μ_req) :
    z + d ≠ μ_req := by
  intro hcontra
  have : z + d ≤ z := by linarith
  linarith [hcontra ▸ this]

/-- Stacking crossings (`σ² = h•σ + 1`) gives `h·z + 1 > 1` whenever `h, z > 0`. -/
theorem stacked_crossing_gt_one (z h : R) (hz : 0 < z) (hh : 0 < h) :
    1 < h * z + 1 := by nlinarith

/-- **AM-GM on a positive unit.** `2 ≤ x + x⁻¹` for every `x > 0`. -/
theorem two_le_add_inv (x : R) (hx : 0 < x) : 2 ≤ x + x⁻¹ := by
  have key : x + x⁻¹ - 2 = (x - 1) ^ 2 / x := by
    rw [eq_div_iff hx.ne']; linear_combination mul_inv_cancel₀ hx.ne'
  have hnn : 0 ≤ (x - 1) ^ 2 / x := by positivity
  linarith [key ▸ hnn]

/-- **`(x + x⁻¹)⁻¹ ≤ 1/2` for every `x > 0`** (convention-C Markov parameter with root parameter `x`). -/
theorem markov_param_le_half (x : R) (hx : 0 < x) : (x + x⁻¹)⁻¹ ≤ 1 / 2 := by
  have h2 : (2 : R) ≤ x + x⁻¹ := two_le_add_inv x hx
  rw [inv_eq_one_div]
  exact one_div_le_one_div_of_le (by norm_num) h2

/-- Root-parameterized convention-C rational form (`owner-rulings.md:231`):
for `x > 0` satisfying `x ^ 2 = q`, `(x + x⁻¹)⁻¹ = x / (q + 1)` and `(x + x⁻¹)⁻¹ ≤ 1 / 2`. -/
theorem markov_param_root_eq {q x : R} (hx0 : 0 < x) (hx : x ^ 2 = q) :
    (x + x⁻¹)⁻¹ = x / (q + 1) ∧ (x + x⁻¹)⁻¹ ≤ 1 / 2 := by
  refine ⟨?_, markov_param_le_half x hx0⟩
  have hq : 0 ≤ q := by rw [← hx]; exact sq_nonneg x
  have hq1 : q + 1 ≠ 0 := by linarith
  have hxne : x ≠ 0 := ne_of_gt hx0
  have hsum : x + x⁻¹ = (q + 1) / x := by
    rw [eq_div_iff hxne]
    linear_combination hx + mul_inv_cancel₀ hxne
  rw [hsum, inv_div]

/-- Every admissible interface scalar with `z ≤ 1/2` and `d ≤ 0` is at most `1/2`. -/
theorem mu_le_half (z d : R) (hz : z ≤ 1 / 2) (hd : d ≤ 0) : z + d ≤ 1 / 2 := by
  linarith

end Ordered

section OrderedLogComparison

/-- Algebraic specification of a strictly increasing multiplicative-to-additive comparison map
on positive elements of an ordered field `R` (the ring-side boundary interface of `log`,
instantiated by `Real.log` in `QOU.Transcendental.Nuclear.InterfaceScalarReal`). -/
structure OrderedLogComparison (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Comparison logarithm on `R`. -/
  log : R → R
  /-- Cauchy multiplicativity on `(0, ∞)`: products map to sums. -/
  log_mul : ∀ {x y : R}, 0 < x → 0 < y → log (x * y) = log x + log y
  /-- Strict monotonicity on `(0, ∞)`. -/
  log_lt_log : ∀ {x y : R}, 0 < x → x < y → log x < log y

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem OrderedLogComparison.log_one (L : OrderedLogComparison R) : L.log 1 = 0 := by
  have h := L.log_mul (one_pos (α := R)) (one_pos (α := R))
  rw [mul_one] at h
  linarith

theorem OrderedLogComparison.log_inv (L : OrderedLogComparison R) {x : R} (hx : 0 < x) :
    L.log x⁻¹ = -L.log x := by
  have h := L.log_mul hx (inv_pos.mpr hx)
  rw [mul_inv_cancel₀ (ne_of_gt hx), L.log_one] at h
  linarith

theorem OrderedLogComparison.log_le_log (L : OrderedLogComparison R) {x y : R}
    (hx : 0 < x) (hxy : x ≤ y) : L.log x ≤ L.log y := by
  rcases lt_or_eq_of_le hxy with hlt | rfl
  · exact (L.log_lt_log hx hlt).le
  · exact le_refl _

end OrderedLogComparison

section EnergyFloor

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The convention-C binding floor** over any strict linear ordered field equipped with
an `OrderedLogComparison`: if `0 < mu ≤ 1/2` and `0 < a`, then `a · L(2) ≤ −a · L(mu)`. -/
theorem bond_energy_floor (L : OrderedLogComparison R) (a mu : R) (ha : 0 < a) (hmu : 0 < mu)
    (h : mu ≤ 1 / 2) : a * L.log 2 ≤ -a * L.log mu := by
  have hlog : L.log mu ≤ L.log (1 / 2) := L.log_le_log hmu h
  have hhalf : L.log (1 / 2) = -L.log 2 := by
    rw [one_div]
    exact L.log_inv (by norm_num : (0 : R) < 2)
  nlinarith [hlog, hhalf]

/-- Contrapositive upper bound on the energy scale `a` when `-a * L.log mu = B` with `mu ≤ 1/2`. -/
theorem alpha_upper_bound (L : OrderedLogComparison R) (a mu B : R) (ha : 0 < a) (hmu : 0 < mu)
    (h : mu ≤ 1 / 2) (hB : -a * L.log mu = B) : a * L.log 2 ≤ B := by
  rw [← hB]
  exact bond_energy_floor L a mu ha hmu h

end EnergyFloor

section FunctionalIsTheLog

/-- **The log form is extensive.** Under any `OrderedLogComparison`, a product of positive
bond scalars becomes a sum of bond energies. -/
theorem logForm_extensive {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (L : OrderedLogComparison R) (a x y : R) (hx : 0 < x) (hy : 0 < y) :
    -a * L.log (x * y) = -a * L.log x + -a * L.log y := by
  rw [L.log_mul hx hy]
  ring

/-- **The linear form's extensivity defect, in closed form** over any commutative ring. -/
theorem linearForm_extensivity_defect {R : Type*} [CommRing R] (a x y : R) :
    a * (1 - x * y) - (a * (1 - x) + a * (1 - y)) = -(a * ((1 - x) * (1 - y))) := by
  ring

/-- **The linear form is not extensive** over any integral domain whenever `a ≠ 0` and
neither bond scalar equals `1`. -/
theorem linearForm_not_extensive {R : Type*} [CommRing R] [IsDomain R]
    (a x y : R) (ha : a ≠ 0) (hx : x ≠ 1) (hy : y ≠ 1) :
    a * (1 - x * y) - (a * (1 - x) + a * (1 - y)) ≠ 0 := by
  rw [linearForm_extensivity_defect]
  simp only [neg_ne_zero]
  exact mul_ne_zero ha (mul_ne_zero (sub_ne_zero.mpr (Ne.symm hx))
    (sub_ne_zero.mpr (Ne.symm hy)))

/-- **The linear form's ceiling:** whenever `a > 0` and `t_atom > 0`,
`a * (t_free - t_atom) < a * t_free`. -/
theorem linearForm_ceiling {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a t_free t_atom : R) (ha : 0 < a) (ht : 0 < t_atom) :
    a * (t_free - t_atom) < a * t_free := by
  nlinarith [mul_pos ha ht]

end FunctionalIsTheLog

section WeightsDetermineZ

variable {R : Type*} [Field R]

/-- **The Markov parameter is determined by the `n = 2` weights:** `z = y₂·(q + q⁻¹) − q⁻¹`. -/
theorem markov_param_determined (q y₂ y₁₁ z : R)
    (hnorm : y₂ + y₁₁ = 1)
    (htr : y₂ * q + y₁₁ * (-q⁻¹) = z) :
    z = y₂ * (q + q⁻¹) - q⁻¹ := by
  have hy : y₁₁ = 1 - y₂ := by linear_combination hnorm
  rw [← htr, hy]; ring

/-- **Inverting `markov_param_determined` reproduces the symmetric projector scalar.** -/
theorem weight_eq_proj_scalar (q y₂ z : R) (hs : q + q⁻¹ ≠ 0)
    (h : z = y₂ * (q + q⁻¹) - q⁻¹) :
    y₂ = (z + q⁻¹) / (q + q⁻¹) := by
  rw [eq_div_iff hs]
  linear_combination -h

end WeightsDetermineZ

section Mirror

/-- **The mirror splitting sees only `L_nn − L_pp`; the p–n bond cancels.** -/
theorem mirror_split_eq_L_diff {R : Type*} [CommRing R] (a L_pp L_pn L_nn : R) :
    a * (L_pn + L_nn) - a * (L_pp + L_pn) = a * (L_nn - L_pp) := by ring

/-- **The nucleon free trace cancels out of the logarithmic binding.** -/
theorem binding_indep_of_free_trace {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (L : OrderedLogComparison R) (a trf mu : R) (hf : 0 < trf) (hm : 0 < mu) :
    -a * L.log (trf * mu) - -a * L.log trf = -a * L.log mu := by
  rw [L.log_mul hf hm]
  ring

end Mirror

section FlavourTilt

/-- **The flavour tilt is an additive shift on `μ`, of size `h·δ/4`.** -/
theorem tilt_is_additive_shift {R : Type*} [Field R] (h δ : R) :
    -(h * (1 / 2 - δ / 4)) = -(h / 2) + h * δ / 4 := by ring

/-- **The logarithmic binding shift induced by `t` depends only on the ratio `t / mu0`.** -/
theorem tilt_log_shift {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    (L : OrderedLogComparison R) (a mu0 t : R) (h0 : 0 < mu0) (ht : 0 < mu0 + t) :
    -a * L.log (mu0 + t) - -a * L.log mu0 = -a * L.log (1 + t / mu0) := by
  have hpos : 0 < 1 + t / mu0 := by
    have hr : 1 + t / mu0 = (mu0 + t) / mu0 := by rw [add_div, div_self h0.ne']
    rw [hr]
    exact div_pos ht h0
  have hfac : mu0 + t = mu0 * (1 + t / mu0) := by
    linear_combination (-t) * mul_inv_cancel₀ h0.ne'
  rw [hfac, L.log_mul h0 hpos]
  ring

end FlavourTilt

section Projectors

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The isospin projectors are complementary:** `P₊ + P₋ = 1`. -/
theorem proj_add_eq_one (σ : A) (q qi s : R) (hs : s * (q + qi) = 1) :
    s • (σ + qi • (1 : A)) + s • (q • (1 : A) - σ) = 1 := by
  have expand : s • (σ + qi • (1 : A)) + s • (q • (1 : A) - σ)
      = (s * (q + qi)) • (1 : A) := by
    module
  rw [expand, hs, one_smul]

/-- **The isospin projectors are orthogonal:** `P₊ · P₋ = 0`. -/
theorem proj_mul_eq_zero (σ : A) (q qi s h : R)
    (hq : σ * σ = h • σ + 1) (hh : h = q - qi) (hqi : q * qi = 1) :
    (s • (σ + qi • (1 : A))) * (s • (q • (1 : A) - σ)) = 0 := by
  have key : (σ + qi • (1 : A)) * (q • (1 : A) - σ) = 0 := by
    have expand : (σ + qi • (1 : A)) * (q • (1 : A) - σ)
        = q • σ + (q * qi) • (1 : A) - (σ * σ + qi • σ) := by
      simp [mul_sub, add_mul, smul_smul]
    rw [expand, hq, hqi, hh]
    module
  calc (s • (σ + qi • (1 : A))) * (s • (q • (1 : A) - σ))
      = (s * s) • ((σ + qi • (1 : A)) * (q • (1 : A) - σ)) := by
        rw [smul_mul_smul_comm]
    _ = 0 := by rw [key, smul_zero]

end Projectors

section IsospinOrdering

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Convention D makes `2z − h` a manifest positive:**
`2z − h = (q⁴ + 1) / (q(q² + 1))`. -/
theorem two_z_sub_h_conventionD (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    2 * (q ^ 3 / (q ^ 2 + 1)) - (q - q⁻¹) = (q ^ 4 + 1) / (q * (q ^ 2 + 1)) := by
  have e0 := mul_inv_cancel₀ hq
  have e2 := mul_inv_cancel₀ hq2
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  generalize (q ^ 2 + 1)⁻¹ = T at e2 ⊢
  · linear_combination (-q*(2*q^2*T - 1)) * e0 + (q⁻¹*(q - 1)*(q + 1)) * e2

/-- **Hence `h < 2z` for every `q > 0` under convention D.** -/
theorem h_lt_two_z_conventionD (q : R) (hq : 0 < q) :
    q - q⁻¹ < 2 * (q ^ 3 / (q ^ 2 + 1)) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hq2 : (0 : R) < q ^ 2 + 1 := by positivity
  have hid := two_z_sub_h_conventionD q hq0 (ne_of_gt hq2)
  have hpos : (0 : R) < (q ^ 4 + 1) / (q * (q ^ 2 + 1)) := by positivity
  linarith [hid ▸ hpos]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **The two isospin channels partition the free trace:** `μ₊ + μ₋ = 1`. -/
theorem mu_sum_eq_one (q z : R) (hs : q + q⁻¹ ≠ 0) :
    (z + q⁻¹) / (q + q⁻¹) + (q - z) / (q + q⁻¹) = 1 := by
  rw [← add_div, div_eq_one_iff_eq hs]
  ring

/-- **Under convention D, `μ₋ < μ₊` for every `q > 0`.** -/
theorem mu_singlet_lt_mu_triplet (q z : R) (hq : 0 < q)
    (hz : z = q ^ 3 / (q ^ 2 + 1)) :
    (q - z) / (q + q⁻¹) < (z + q⁻¹) / (q + q⁻¹) := by
  have hinv : 0 < q⁻¹ := by positivity
  have hs : 0 < q + q⁻¹ := by linarith
  have hnum : q - z < z + q⁻¹ := by
    have := h_lt_two_z_conventionD q hq
    rw [hz]; linarith
  exact (div_lt_div_iff_of_pos_right hs).mpr hnum

/-- **Transport to binding energy:** for any `OrderedLogComparison` and positive scale `α > 0`,
`μm < μp` with `0 < μm` implies `-α * L.log μp < -α * L.log μm`. -/
theorem singlet_binds_more (L : OrderedLogComparison R) (α μp μm : R)
    (hα : 0 < α) (hm : 0 < μm) (hlt : μm < μp) :
    -α * L.log μp < -α * L.log μm := by
  have hlog : L.log μm < L.log μp := L.log_lt_log hm hlt
  nlinarith

end IsospinOrdering

section ChannelSelection

/-- **Any interface keyed on nucleon CONTENT is refuted by the two pn channels.** -/
theorem content_keyed_interface_refuted
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Channel Content : Type*} (content : Channel → Content) (B : Content → R)
    (pn_triplet pn_singlet : Channel)
    (hsame : content pn_triplet = content pn_singlet)
    (hbound : 0 < B (content pn_triplet))
    (hunbound : B (content pn_singlet) ≤ 0) : False := by
  rw [hsame] at hbound
  linarith

end ChannelSelection

section SpaceIndexSeparability

variable {R : Type*} [CommMonoid R]

/-- **A separable interface stays degenerate on the two pn channels, whatever space index it carries.** -/
theorem separable_interface_degenerate
    {Sp Is Sp3 : Type*} (fSpin : Sp → R) (fIso : Is → R) (fSpace : Sp3 → R)
    (s1 s0 : Sp) (t1 t0 : Is) (ell : Sp3)
    (hplus : fSpin s1 = fIso t1) (hminus : fSpin s0 = fIso t0) :
    fSpin s1 * fIso t0 * fSpace ell = fSpin s0 * fIso t1 * fSpace ell := by
  rw [hplus, hminus, mul_comm (fIso t1) (fIso t0)]

/-- A factor common to both channels cannot break a degeneracy that already holds. -/
theorem common_factor_preserves_degeneracy (x y g : R) (h : x = y) :
    x * g = y * g := by rw [h]

end SpaceIndexSeparability

section TensorSpaceCoupling

variable {R : Type*} [CommRing R]

/-- **An additive separable interface is likewise degenerate on `³S₁` and `¹S₀` (`qou-7zob`).** -/
theorem additive_separable_interface_degenerate
    {Sp Is Sp3 : Type*} (fSpin : Sp → R) (fIso : Is → R) (fSpace : Sp3 → R)
    (s1 s0 : Sp) (t1 t0 : Is) (ell : Sp3)
    (hplus : fSpin s1 = fIso t1) (hminus : fSpin s0 = fIso t0) :
    fSpin s1 + fIso t0 + fSpace ell = fSpin s0 + fIso t1 + fSpace ell := by
  rw [hplus, hminus]
  ring

/-- **Non-separable spin–space tensor coupling isolates the `³S₁ − ¹S₀` splitting (`qou-7zob`).** -/
theorem coupled_spin_space_splitting_identity
    {Sp Is Sp3 : Type*} (fSpin : Sp → R) (fIso : Is → R) (fSpace : Sp3 → R)
    (gTensor : Sp → Sp3 → R)
    (s1 s0 : Sp) (t1 t0 : Is) (ell : Sp3)
    (hplus : fSpin s1 = fIso t1) (hminus : fSpin s0 = fIso t0) :
    (fSpin s1 * fIso t0 * fSpace ell + gTensor s1 ell * fIso t0) -
      (fSpin s0 * fIso t1 * fSpace ell + gTensor s0 ell * fIso t1) =
      gTensor s1 ell * fIso t0 - gTensor s0 ell * fIso t1 := by
  rw [hplus, hminus]
  ring

/-- **When the spin singlet `S = 0` carries zero tensor operator (`gTensor s0 ell = 0`),
the `³S₁ − ¹S₀` splitting equals `gTensor s1 ell * fIso t0` (`qou-7zob`).** -/
theorem coupled_spin_space_splitting_of_singlet_zero
    {Sp Is Sp3 : Type*} (fSpin : Sp → R) (fIso : Is → R) (fSpace : Sp3 → R)
    (gTensor : Sp → Sp3 → R)
    (s1 s0 : Sp) (t1 t0 : Is) (ell : Sp3)
    (hplus : fSpin s1 = fIso t1) (hminus : fSpin s0 = fIso t0)
    (hsing : gTensor s0 ell = 0) :
    (fSpin s1 * fIso t0 * fSpace ell + gTensor s1 ell * fIso t0) -
      (fSpin s0 * fIso t1 * fSpace ell + gTensor s0 ell * fIso t1) =
      gTensor s1 ell * fIso t0 := by
  rw [coupled_spin_space_splitting_identity fSpin fIso fSpace gTensor s1 s0 t1 t0 ell hplus hminus,
      hsing, zero_mul, sub_zero]

end TensorSpaceCoupling

section ConjugationInvariance

variable {A : Type*} [Ring A] {K : Type*}

/-- **A conjugated interface has the same trace value** under any cyclic functional `tr`. -/
theorem trace_conj_eq (tr : A → K) (hcyc : ∀ a b : A, tr (a * b) = tr (b * a))
    (u : Aˣ) (b : A) : tr ((u : A) * b * (↑u⁻¹ : A)) = tr b := by
  rw [hcyc ((u : A) * b) (↑u⁻¹ : A), ← mul_assoc]
  simp

/-- **Conjugation enlarges no reachable set of trace values.** -/
theorem conjugation_reaches_no_new_values (tr : A → K)
    (hcyc : ∀ a b : A, tr (a * b) = tr (b * a))
    (u : Aˣ) (b : A) (S : Set K) (hb : tr b ∈ S) :
    tr ((u : A) * b * (↑u⁻¹ : A)) ∈ S := by
  rw [trace_conj_eq tr hcyc u b]; exact hb

/-- **An energy keyed on the bond multiset is well-defined on orderings inducing the same multiset.** -/
theorem multiset_keyed_energy_well_defined
    {Ordering Bonds : Type*} (bonds : Ordering → Bonds) (E : Bonds → K)
    (o₁ o₂ : Ordering) (hsame : bonds o₁ = bonds o₂) :
    E (bonds o₁) = E (bonds o₂) := by
  rw [hsame]

end ConjugationInvariance

section MarkovRepeat

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Markov stabilisation on a REPEATED generator forces `z² = h·z + 1`.** -/
theorem markov_repeat_forces_quadratic
    (tr : A → R) (σ : A) (z h : R)
    (hadd : ∀ x y : A, tr (x + y) = tr x + tr y)
    (hsmul : ∀ (c : R) (x : A), tr (c • x) = c * tr x)
    (hq : σ * σ = h • σ + 1)
    (hone : tr (1 : A) = 1)
    (hσ : tr σ = z)
    (hrepeat : tr (σ * σ) = z * tr σ) :
    z * z = h * z + 1 := by
  have hlhs : tr (σ * σ) = h * tr σ + tr (1 : A) := by
    rw [hq, hadd, hsmul]
  rw [hrepeat, hσ, hone] at hlhs
  exact hlhs

end MarkovRepeat

section MarkovRepeatConventionD

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The convention-D defect `z² - h·z - 1` in closed form, with `z = q³/(q²+1)` and `h = q - q⁻¹`. -/
theorem conventionD_markov_defect (q : R) (hq : 0 < q) :
    (q ^ 3 / (q ^ 2 + 1)) * (q ^ 3 / (q ^ 2 + 1))
        - (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) - 1
      = -((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) / (q ^ 2 + 1) ^ 2 := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hden : q ^ 2 + 1 ≠ 0 := by positivity
  have e0 := mul_inv_cancel₀ hq0
  have e2 := mul_inv_cancel₀ hden
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  generalize (q ^ 2 + 1)⁻¹ = T at e2 ⊢
  · linear_combination (-q^6*T^2 - q^4*T^2 + q^4*T - q^2*T^2 - T^2 + 1) * e0 + (q*q⁻¹*(q^4*T + T
      + 1)) * e2

/-- **The convention-D Markov parameter is never a root of `x² - h·x - 1` for `q > 0`.** -/
theorem conventionD_markov_defect_neg (q : R) (hq : 0 < q) :
    (q ^ 3 / (q ^ 2 + 1)) * (q ^ 3 / (q ^ 2 + 1))
        - (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) - 1 < 0 := by
  rw [conventionD_markov_defect q hq]
  apply div_neg_of_neg_of_pos
  · have h1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (2 * q - 1)]
    have h2 : 0 < q ^ 2 + q + 1 := by positivity
    nlinarith [mul_pos h1 h2]
  · positivity

/-- **The once-only-occurrence condition is NECESSARY, for every `q > 0`.** -/
theorem markov_stabilisation_fails_on_repeat
    {A : Type*} [Ring A] [Algebra R A]
    (tr : A → R) (σ : A) (q : R) (hq : 0 < q)
    (hadd : ∀ x y : A, tr (x + y) = tr x + tr y)
    (hsmul : ∀ (c : R) (x : A), tr (c • x) = c * tr x)
    (hhecke : σ * σ = (q - q⁻¹) • σ + 1)
    (hone : tr (1 : A) = 1)
    (hσ : tr σ = q ^ 3 / (q ^ 2 + 1)) :
    tr (σ * σ) ≠ (q ^ 3 / (q ^ 2 + 1)) * tr σ := by
  intro hrepeat
  have hquad := markov_repeat_forces_quadratic tr σ (q ^ 3 / (q ^ 2 + 1))
    (q - q⁻¹) hadd hsmul hhecke hone hσ hrepeat
  have hneg := conventionD_markov_defect_neg q hq
  linarith [hquad, hneg]

/-- **Closed form of the convention-D singlet (`T = 0`) projector weight (`qou-5d6k`).** -/
theorem mu_singlet_closed_form_conventionD (q : R) (hq : 0 < q) :
    (q - q ^ 3 / (q ^ 2 + 1)) / (q + q⁻¹) = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hden : q ^ 2 + 1 ≠ 0 := by positivity
  have hsum : q + q⁻¹ ≠ 0 := by
    have : 0 < q + q⁻¹ := by positivity
    exact ne_of_gt this
  have es := mul_inv_cancel₀ hsum
  have e0 := mul_inv_cancel₀ hq0
  have e2 := mul_inv_cancel₀ hden
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  generalize (q ^ 2 + 1)⁻¹ = T at e2 ⊢
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at es ⊢
  generalize (q + q⁻¹)⁻¹ = S at es ⊢
  have hST : S = q * T := by linear_combination (-S) * e2 + T * (q * es - S * e0)
  subst hST
  · linear_combination (-q^2*T) * e2

/-- **Closed form of the convention-D triplet (`T = 1`) projector weight (`qou-5d6k`).** -/
theorem mu_triplet_closed_form_conventionD (q : R) (hq : 0 < q) :
    (q ^ 3 / (q ^ 2 + 1) + q⁻¹) / (q + q⁻¹) = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hden : q ^ 2 + 1 ≠ 0 := by positivity
  have hsum : q + q⁻¹ ≠ 0 := by
    have : 0 < q + q⁻¹ := by positivity
    exact ne_of_gt this
  have es := mul_inv_cancel₀ hsum
  have e0 := mul_inv_cancel₀ hq0
  have e2 := mul_inv_cancel₀ hden
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  generalize (q ^ 2 + 1)⁻¹ = T at e2 ⊢
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv] at es ⊢
  generalize (q + q⁻¹)⁻¹ = S at es ⊢
  have hST : S = q * T := by linear_combination (-S) * e2 + T * (q * es - S * e0)
  subst hST
  · linear_combination (T^2*(q^2 + 1)) * e0 + (-q*T*q⁻¹) * e2

/-- **Closed form of the convention-D stacked-crossing trace `h·z + 1` (`qou-5d6k`).** -/
theorem stacked_crossing_trace_conventionD (q : R) (hq : 0 < q) :
    (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) + 1 = (q ^ 4 + 1) / (q ^ 2 + 1) := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hden : q ^ 2 + 1 ≠ 0 := by positivity
  have e0 := mul_inv_cancel₀ hq0
  have e2 := mul_inv_cancel₀ hden
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  generalize (q ^ 2 + 1)⁻¹ = T at e2 ⊢
  · linear_combination (T - 1) * e0 + (-q*q⁻¹) * e2

/-- **Package: only the log functional is extensive.** Over an ordered field with an
`OrderedLogComparison`: the log form sends products to sums; the linear form's
extensivity defect is exactly `-(a (1 - x)(1 - y))`, nonzero whenever `a ≠ 0`, `x ≠ 1`
and `y ≠ 1`; and the linear form has the ceiling `a (t_free - t_atom) < a t_free` for
`a > 0`, `t_atom > 0`. Bundles `logForm_extensive`, `linearForm_extensivity_defect`,
`linearForm_not_extensive` and `linearForm_ceiling` (stated in this section to reuse its
ordered-field variable). -/
theorem binding_functional_is_the_log_package (L : OrderedLogComparison R) :
    (∀ a x y : R, 0 < x → 0 < y →
      -a * L.log (x * y) = -a * L.log x + -a * L.log y) ∧
    (∀ a x y : R,
      a * (1 - x * y) - (a * (1 - x) + a * (1 - y)) = -(a * ((1 - x) * (1 - y)))) ∧
    (∀ a x y : R, a ≠ 0 → x ≠ 1 → y ≠ 1 →
      a * (1 - x * y) - (a * (1 - x) + a * (1 - y)) ≠ 0) ∧
    (∀ a t_free t_atom : R, 0 < a → 0 < t_atom →
      a * (t_free - t_atom) < a * t_free) :=
  ⟨fun a x y hx hy => logForm_extensive L a x y hx hy,
   fun a x y => linearForm_extensivity_defect a x y,
   fun a x y ha hx hy => linearForm_not_extensive a x y ha hx hy,
   fun a t_free t_atom ha ht => linearForm_ceiling a t_free t_atom ha ht⟩

end MarkovRepeatConventionD

end QOU.QBeta.InterfaceScalar
