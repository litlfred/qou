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
is formulated purely over generic commutative rings and ordered commutative rings, with
`Ring.inverse` and unit hypotheses where a statement divides; the field statements are
corollaries in one final `[Field R]` section (`0` transcendental/analytic imports):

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

end OrderedLogComparison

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

/-! ## Ring forms

The inverse-bearing statements above the field line hold over any commutative ring, with
`Ring.inverse` and unit hypotheses, and the ordered ones over an ordered commutative ring.
The field statements are corollaries, gathered in the final `[Field R]` section. -/

section RingFormsComm

variable {R : Type*} [CommRing R]

/-- `Ring.inverse a = b` whenever `a * b = 1`. -/
theorem ringInverse_eq_of_mul_eq_oneR {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- `Ring.inverse` is an involution on units. -/
theorem ringInverse_ringInverseR {a : R} (ha : IsUnit a) : Ring.inverse (Ring.inverse a) = a :=
  ringInverse_eq_of_mul_eq_oneR (Ring.inverse_mul_cancel a ha)

/-- `q + q⁻¹ = (q² + 1)·q⁻¹` is a unit when `q` and `q² + 1` are. -/
theorem isUnit_q_add_invR {q : R} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + Ring.inverse q) := by
  have h : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
    linear_combination (-q) * Ring.mul_inverse_cancel q hq
  rw [h]
  exact hq2.mul hq.ringInverse

/-- **The Markov parameter is determined by the `n = 2` weights**, over a commutative ring. -/
theorem markov_param_determinedR (q y₂ y₁₁ z : R)
    (hnorm : y₂ + y₁₁ = 1)
    (htr : y₂ * q + y₁₁ * (-Ring.inverse q) = z) :
    z = y₂ * (q + Ring.inverse q) - Ring.inverse q := by
  have hy : y₁₁ = 1 - y₂ := by linear_combination hnorm
  rw [← htr, hy]; ring

/-- **Inverting `markov_param_determinedR`**, over a commutative ring with `q + q⁻¹` a unit. -/
theorem weight_eq_proj_scalarR (q y₂ z : R) (hs : IsUnit (q + Ring.inverse q))
    (h : z = y₂ * (q + Ring.inverse q) - Ring.inverse q) :
    y₂ = (z + Ring.inverse q) * Ring.inverse (q + Ring.inverse q) := by
  linear_combination (-y₂) * Ring.mul_inverse_cancel _ hs - Ring.inverse (q + Ring.inverse q) * h

/-- **The flavour tilt is an additive shift on `μ`**, over a commutative ring. -/
theorem tilt_is_additive_shiftR (h δ : R) :
    -(h * (Ring.inverse 2 - δ * Ring.inverse 4))
      = -(h * Ring.inverse 2) + h * δ * Ring.inverse 4 := by ring

/-- **Convention D: `2z − h = (q⁴ + 1)·(q(q² + 1))⁻¹`**, over a commutative ring. -/
theorem two_z_sub_h_conventionDR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    2 * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) - (q - Ring.inverse q)
      = (q ^ 4 + 1) * Ring.inverse (q * (q ^ 2 + 1)) := by
  have e0 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [Ring.mul_inverse_rev]
  generalize Ring.inverse q = Q at e0 ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  linear_combination (-q * (2 * q ^ 2 * T - 1)) * e0 + (Q * (q - 1) * (q + 1)) * e2

/-- **The two isospin channels partition the free trace**, over a commutative ring. -/
theorem mu_sum_eq_oneR (q z : R) (hs : IsUnit (q + Ring.inverse q)) :
    (z + Ring.inverse q) * Ring.inverse (q + Ring.inverse q)
      + (q - z) * Ring.inverse (q + Ring.inverse q) = 1 := by
  linear_combination Ring.mul_inverse_cancel _ hs

/-- The convention-D defect `z² − h·z − 1` in closed form, over a commutative ring. -/
theorem conventionD_markov_defectR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * (q ^ 3 * Ring.inverse (q ^ 2 + 1))
        - (q - Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) - 1
      = -((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have e0 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [← Ring.inverse_pow]
  generalize Ring.inverse q = Q at e0 ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  linear_combination (-q^6*T^2 - q^4*T^2 + q^4*T - q^2*T^2 - T^2 + 1) * e0
    + (q * Q * (q^4*T + T + 1)) * e2

/-- **Convention-D singlet projector weight**, over a commutative ring. -/
theorem mu_singlet_closed_form_conventionDR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q - q ^ 3 * Ring.inverse (q ^ 2 + 1)) * Ring.inverse (q + Ring.inverse q)
      = q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have es := Ring.mul_inverse_cancel _ (isUnit_q_add_invR hq hq2)
  have e0 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [← Ring.inverse_pow]
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse q = Q at e0 es ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  have hST : S = q * T := by linear_combination (-S) * e2 + T * (q * es - S * e0)
  subst hST
  linear_combination (-q^2*T) * e2

/-- **Convention-D triplet projector weight**, over a commutative ring. -/
theorem mu_triplet_closed_form_conventionDR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q ^ 3 * Ring.inverse (q ^ 2 + 1) + Ring.inverse q) * Ring.inverse (q + Ring.inverse q)
      = (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have es := Ring.mul_inverse_cancel _ (isUnit_q_add_invR hq hq2)
  have e0 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  rw [← Ring.inverse_pow]
  generalize Ring.inverse (q + Ring.inverse q) = S at es ⊢
  generalize Ring.inverse q = Q at e0 es ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  have hST : S = q * T := by linear_combination (-S) * e2 + T * (q * es - S * e0)
  subst hST
  linear_combination (T^2*(q^2 + 1)) * e0 + (-q*T*Q) * e2

/-- **Convention-D stacked-crossing trace `h·z + 1`**, over a commutative ring. -/
theorem stacked_crossing_trace_conventionDR (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (q - Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) + 1
      = (q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) := by
  have e0 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  generalize Ring.inverse q = Q at e0 ⊢
  generalize Ring.inverse (q ^ 2 + 1) = T at e2 ⊢
  linear_combination (T - 1) * e0 + (-q*Q) * e2

end RingFormsComm

section RingFormsOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The inverse of a positive unit is positive. -/
theorem ringInverse_posR {a : R} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel a hu]; exact one_pos) ha.le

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

theorem OrderedLogComparison.log_one (L : OrderedLogComparison R) : L.log 1 = 0 := by
  have h := L.log_mul (one_pos (α := R)) (one_pos (α := R))
  rw [mul_one] at h
  linarith

theorem OrderedLogComparison.log_le_log (L : OrderedLogComparison R) {x y : R}
    (hx : 0 < x) (hxy : x ≤ y) : L.log x ≤ L.log y := by
  rcases lt_or_eq_of_le hxy with hlt | rfl
  · exact (L.log_lt_log hx hlt).le
  · exact le_refl _

/-- **Transport to binding energy:** for any `OrderedLogComparison` and positive scale `α > 0`,
`μm < μp` with `0 < μm` implies `-α * L.log μp < -α * L.log μm`. -/
theorem singlet_binds_more (L : OrderedLogComparison R) (α μp μm : R)
    (hα : 0 < α) (hm : 0 < μm) (hlt : μm < μp) :
    -α * L.log μp < -α * L.log μm := by
  have hlog : L.log μm < L.log μp := L.log_lt_log hm hlt
  nlinarith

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

/-- **AM-GM on a positive unit**, over an ordered commutative ring: `2 ≤ x + x⁻¹`. -/
theorem two_le_add_invR (x : R) (hx : 0 < x) (hu : IsUnit x) : 2 ≤ x + Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  have key : x * (x + Ring.inverse x - 2) = (x - 1) ^ 2 := by linear_combination e
  have h0 : 0 ≤ x * (x + Ring.inverse x - 2) := by rw [key]; positivity
  have := (mul_nonneg_iff_of_pos_left hx).mp h0
  linarith

/-- **`(x + x⁻¹)⁻¹ ≤ 2⁻¹`** for a positive unit `x`, over an ordered commutative ring. -/
theorem markov_param_le_halfR (x : R) (hx : 0 < x) (hu : IsUnit x) (h2 : IsUnit (2 : R))
    (hs : IsUnit (x + Ring.inverse x)) :
    Ring.inverse (x + Ring.inverse x) ≤ Ring.inverse 2 := by
  have h2le := two_le_add_invR x hx hu
  have hs0 : 0 < x + Ring.inverse x := lt_of_lt_of_le two_pos h2le
  have p1 := ringInverse_posR hs0 hs
  have p2 := ringInverse_posR (two_pos : (0 : R) < 2) h2
  have key : Ring.inverse 2 - Ring.inverse (x + Ring.inverse x)
      = Ring.inverse 2 * Ring.inverse (x + Ring.inverse x) * ((x + Ring.inverse x) - 2) := by
    linear_combination (-Ring.inverse (2 : R)) * Ring.mul_inverse_cancel _ hs
      + Ring.inverse (x + Ring.inverse x) * Ring.mul_inverse_cancel _ h2
  have : 0 ≤ Ring.inverse 2 * Ring.inverse (x + Ring.inverse x) * ((x + Ring.inverse x) - 2) :=
    mul_nonneg (mul_nonneg p2.le p1.le) (by linarith)
  linarith

/-- Every admissible interface scalar with `z ≤ c` and `d ≤ 0` is at most `c`. -/
theorem mu_leR (z d c : R) (hz : z ≤ c) (hd : d ≤ 0) : z + d ≤ c := by
  linarith

theorem OrderedLogComparison.log_invR (L : OrderedLogComparison R) {x : R} (hx : 0 < x)
    (hu : IsUnit x) : L.log (Ring.inverse x) = -L.log x := by
  have h := L.log_mul hx (ringInverse_posR hx hu)
  rw [Ring.mul_inverse_cancel x hu, L.log_one] at h
  linarith

/-- **The convention-C binding floor** over an ordered commutative ring with `2` a unit. -/
theorem bond_energy_floorR (L : OrderedLogComparison R) (a mu : R) (ha : 0 < a) (hmu : 0 < mu)
    (h2 : IsUnit (2 : R)) (h : mu ≤ Ring.inverse 2) : a * L.log 2 ≤ -a * L.log mu := by
  have hlog : L.log mu ≤ L.log (Ring.inverse 2) := L.log_le_log hmu h
  have hhalf : L.log (Ring.inverse 2) = -L.log 2 := L.log_invR two_pos h2
  nlinarith [hlog, hhalf]

/-- Upper bound on the energy scale `a`, over an ordered commutative ring. -/
theorem alpha_upper_boundR (L : OrderedLogComparison R) (a mu B : R) (ha : 0 < a) (hmu : 0 < mu)
    (h2 : IsUnit (2 : R)) (h : mu ≤ Ring.inverse 2) (hB : -a * L.log mu = B) :
    a * L.log 2 ≤ B := by
  rw [← hB]
  exact bond_energy_floorR L a mu ha hmu h2 h

/-- **The logarithmic tilt shift depends only on `t·mu0⁻¹`**, over an ordered commutative ring. -/
theorem tilt_log_shiftR (L : OrderedLogComparison R) (a mu0 t : R) (h0 : 0 < mu0)
    (hu : IsUnit mu0) (ht : 0 < mu0 + t) :
    -a * L.log (mu0 + t) - -a * L.log mu0 = -a * L.log (1 + t * Ring.inverse mu0) := by
  have e := Ring.mul_inverse_cancel mu0 hu
  have hr : 1 + t * Ring.inverse mu0 = (mu0 + t) * Ring.inverse mu0 := by linear_combination -e
  have hpos : 0 < 1 + t * Ring.inverse mu0 := by
    rw [hr]; exact mul_pos ht (ringInverse_posR h0 hu)
  have hfac : mu0 + t = mu0 * (1 + t * Ring.inverse mu0) := by linear_combination (-t) * e
  rw [hfac, L.log_mul h0 hpos]
  ring

/-- **`h < 2z` for every positive unit `q`** under convention D, over an ordered commutative ring. -/
theorem h_lt_two_z_conventionDR (q : R) (hq : 0 < q) (hu : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    q - Ring.inverse q < 2 * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) := by
  have hid := two_z_sub_h_conventionDR q hu hq2
  have hpos : 0 < (q ^ 4 + 1) * Ring.inverse (q * (q ^ 2 + 1)) :=
    mul_pos (by positivity) (ringInverse_posR (by positivity) (hu.mul hq2))
  linarith

/-- **Under convention D, `μ₋ < μ₊`**, over an ordered commutative ring. -/
theorem mu_singlet_lt_mu_tripletR (q z : R) (hq : 0 < q) (hu : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) (hz : z = q ^ 3 * Ring.inverse (q ^ 2 + 1)) :
    (q - z) * Ring.inverse (q + Ring.inverse q) < (z + Ring.inverse q) * Ring.inverse (q + Ring.inverse q) := by
  have hs : 0 < q + Ring.inverse q := by have := ringInverse_posR hq hu; linarith
  have hnum : q - z < z + Ring.inverse q := by
    have := h_lt_two_z_conventionDR q hq hu hq2
    rw [hz]; linarith
  exact mul_lt_mul_of_pos_right hnum (ringInverse_posR hs (isUnit_q_add_invR hu hq2))

/-- **The convention-D defect is negative**, over an ordered commutative ring. -/
theorem conventionD_markov_defect_negR (q : R) (hq : 0 < q) (hu : IsUnit q)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * (q ^ 3 * Ring.inverse (q ^ 2 + 1))
        - (q - Ring.inverse q) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) - 1 < 0 := by
  rw [conventionD_markov_defectR q hu hq2]
  have h1 : 0 < q ^ 2 - q + 1 := by nlinarith [sq_nonneg (2 * q - 1)]
  have h2 : 0 < q ^ 2 + q + 1 := by positivity
  have hT := ringInverse_posR (show (0 : R) < (q ^ 2 + 1) ^ 2 by positivity) (hq2.pow 2)
  have := mul_pos (mul_pos h1 h2) hT
  linarith

/-- **The once-only-occurrence condition is necessary**, over an ordered commutative ring. -/
theorem markov_stabilisation_fails_on_repeatR
    {A : Type*} [Ring A] [Algebra R A]
    (tr : A → R) (σ : A) (q : R) (hq : 0 < q) (hu : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hadd : ∀ x y : A, tr (x + y) = tr x + tr y)
    (hsmul : ∀ (c : R) (x : A), tr (c • x) = c * tr x)
    (hhecke : σ * σ = (q - Ring.inverse q) • σ + 1)
    (hone : tr (1 : A) = 1)
    (hσ : tr σ = q ^ 3 * Ring.inverse (q ^ 2 + 1)) :
    tr (σ * σ) ≠ (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * tr σ := by
  intro hrepeat
  have hquad := markov_repeat_forces_quadratic tr σ (q ^ 3 * Ring.inverse (q ^ 2 + 1))
    (q - Ring.inverse q) hadd hsmul hhecke hone hσ hrepeat
  have hneg := conventionD_markov_defect_negR q hq hu hq2
  linarith [hquad, hneg]

end RingFormsOrdered

/-! ## Field forms (corollaries of the ring forms) -/

section FieldForm

variable {R : Type*} [Field R]

/-- **AM-GM on a positive unit.** `2 ≤ x + x⁻¹` for every `x > 0`. -/
theorem two_le_add_inv [LinearOrder R] [IsStrictOrderedRing R] (x : R) (hx : 0 < x) : 2 ≤ x + x⁻¹ := by
  simpa only [Ring.inverse_eq_inv'] using two_le_add_invR x hx (isUnit_iff_ne_zero.mpr hx.ne')

/-- **`(x + x⁻¹)⁻¹ ≤ 1/2` for every `x > 0`** (convention-C Markov parameter with root parameter `x`). -/
theorem markov_param_le_half [LinearOrder R] [IsStrictOrderedRing R] (x : R) (hx : 0 < x) : (x + x⁻¹)⁻¹ ≤ 1 / 2 := by
  have h := markov_param_le_halfR x hx (isUnit_iff_ne_zero.mpr hx.ne') (isUnit_iff_ne_zero.mpr two_ne_zero)
    (isUnit_iff_ne_zero.mpr (by simp only [Ring.inverse_eq_inv']; positivity))
  simpa only [Ring.inverse_eq_inv', one_div] using h

/-- Every admissible interface scalar with `z ≤ 1/2` and `d ≤ 0` is at most `1/2`. -/
theorem mu_le_half [LinearOrder R] [IsStrictOrderedRing R] (z d : R) (hz : z ≤ 1 / 2) (hd : d ≤ 0) : z + d ≤ 1 / 2 :=
  mu_leR z d (1 / 2) hz hd

theorem OrderedLogComparison.log_inv [LinearOrder R] [IsStrictOrderedRing R] (L : OrderedLogComparison R) {x : R} (hx : 0 < x) :
    L.log x⁻¹ = -L.log x := by
  simpa only [Ring.inverse_eq_inv'] using L.log_invR hx (isUnit_iff_ne_zero.mpr hx.ne')

/-- **The convention-C binding floor** over any strict linear ordered field equipped with
an `OrderedLogComparison`: if `0 < mu ≤ 1/2` and `0 < a`, then `a · L(2) ≤ −a · L(mu)`. -/
theorem bond_energy_floor [LinearOrder R] [IsStrictOrderedRing R] (L : OrderedLogComparison R) (a mu : R) (ha : 0 < a) (hmu : 0 < mu)
    (h : mu ≤ 1 / 2) : a * L.log 2 ≤ -a * L.log mu :=
  bond_energy_floorR L a mu ha hmu (isUnit_iff_ne_zero.mpr two_ne_zero) (by simpa only [Ring.inverse_eq_inv', one_div] using h)

/-- Contrapositive upper bound on the energy scale `a` when `-a * L.log mu = B` with `mu ≤ 1/2`. -/
theorem alpha_upper_bound [LinearOrder R] [IsStrictOrderedRing R] (L : OrderedLogComparison R) (a mu B : R) (ha : 0 < a) (hmu : 0 < mu)
    (h : mu ≤ 1 / 2) (hB : -a * L.log mu = B) : a * L.log 2 ≤ B :=
  alpha_upper_boundR L a mu B ha hmu (isUnit_iff_ne_zero.mpr two_ne_zero)
    (by simpa only [Ring.inverse_eq_inv', one_div] using h) hB

/-- **The Markov parameter is determined by the `n = 2` weights:** `z = y₂·(q + q⁻¹) − q⁻¹`. -/
theorem markov_param_determined (q y₂ y₁₁ z : R)
    (hnorm : y₂ + y₁₁ = 1)
    (htr : y₂ * q + y₁₁ * (-q⁻¹) = z) :
    z = y₂ * (q + q⁻¹) - q⁻¹ := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using markov_param_determinedR q y₂ y₁₁ z hnorm (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using htr)

/-- **Inverting `markov_param_determined` reproduces the symmetric projector scalar.** -/
theorem weight_eq_proj_scalar (q y₂ z : R) (hs : q + q⁻¹ ≠ 0)
    (h : z = y₂ * (q + q⁻¹) - q⁻¹) :
    y₂ = (z + q⁻¹) / (q + q⁻¹) := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using weight_eq_proj_scalarR q y₂ z (isUnit_iff_ne_zero.mpr (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hs))
    (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using h)

/-- **The flavour tilt is an additive shift on `μ`, of size `h·δ/4`.** -/
theorem tilt_is_additive_shift (h δ : R) :
    -(h * (1 / 2 - δ / 4)) = -(h / 2) + h * δ / 4 := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using tilt_is_additive_shiftR h δ

/-- **The logarithmic binding shift induced by `t` depends only on the ratio `t / mu0`.** -/
theorem tilt_log_shift [LinearOrder R] [IsStrictOrderedRing R] (L : OrderedLogComparison R) (a mu0 t : R) (h0 : 0 < mu0) (ht : 0 < mu0 + t) :
    -a * L.log (mu0 + t) - -a * L.log mu0 = -a * L.log (1 + t / mu0) := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using tilt_log_shiftR L a mu0 t h0 (isUnit_iff_ne_zero.mpr h0.ne') ht

/-- **Convention D makes `2z − h` a manifest positive:**
`2z − h = (q⁴ + 1) / (q(q² + 1))`. -/
theorem two_z_sub_h_conventionD (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    2 * (q ^ 3 / (q ^ 2 + 1)) - (q - q⁻¹) = (q ^ 4 + 1) / (q * (q ^ 2 + 1)) := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using two_z_sub_h_conventionDR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2)

/-- **Hence `h < 2z` for every `q > 0` under convention D.** -/
theorem h_lt_two_z_conventionD [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) :
    q - q⁻¹ < 2 * (q ^ 3 / (q ^ 2 + 1)) := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using h_lt_two_z_conventionDR q hq (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **The two isospin channels partition the free trace:** `μ₊ + μ₋ = 1`. -/
theorem mu_sum_eq_one (q z : R) (hs : q + q⁻¹ ≠ 0) :
    (z + q⁻¹) / (q + q⁻¹) + (q - z) / (q + q⁻¹) = 1 := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using mu_sum_eq_oneR q z (isUnit_iff_ne_zero.mpr (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hs))

/-- **Under convention D, `μ₋ < μ₊` for every `q > 0`.** -/
theorem mu_singlet_lt_mu_triplet [LinearOrder R] [IsStrictOrderedRing R] (q z : R) (hq : 0 < q)
    (hz : z = q ^ 3 / (q ^ 2 + 1)) :
    (q - z) / (q + q⁻¹) < (z + q⁻¹) / (q + q⁻¹) := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using mu_singlet_lt_mu_tripletR q z hq (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))
    (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hz)

/-- The convention-D defect `z² - h·z - 1` in closed form, with `z = q³/(q²+1)` and `h = q - q⁻¹`. -/
theorem conventionD_markov_defect [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) :
    (q ^ 3 / (q ^ 2 + 1)) * (q ^ 3 / (q ^ 2 + 1))
        - (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) - 1
      = -((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) / (q ^ 2 + 1) ^ 2 := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using conventionD_markov_defectR q (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **The convention-D Markov parameter is never a root of `x² - h·x - 1` for `q > 0`.** -/
theorem conventionD_markov_defect_neg [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) :
    (q ^ 3 / (q ^ 2 + 1)) * (q ^ 3 / (q ^ 2 + 1))
        - (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) - 1 < 0 := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using conventionD_markov_defect_negR q hq (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **The once-only-occurrence condition is NECESSARY, for every `q > 0`.** -/
theorem markov_stabilisation_fails_on_repeat [LinearOrder R] [IsStrictOrderedRing R]
    {A : Type*} [Ring A] [Algebra R A]
    (tr : A → R) (σ : A) (q : R) (hq : 0 < q)
    (hadd : ∀ x y : A, tr (x + y) = tr x + tr y)
    (hsmul : ∀ (c : R) (x : A), tr (c • x) = c * tr x)
    (hhecke : σ * σ = (q - q⁻¹) • σ + 1)
    (hone : tr (1 : A) = 1)
    (hσ : tr σ = q ^ 3 / (q ^ 2 + 1)) :
    tr (σ * σ) ≠ (q ^ 3 / (q ^ 2 + 1)) * tr σ := by
  have h := markov_stabilisation_fails_on_repeatR tr σ q hq (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))
    hadd hsmul (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hhecke) hone (by simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using hσ)
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using h

/-- **Closed form of the convention-D singlet (`T = 0`) projector weight (`qou-5d6k`).** -/
theorem mu_singlet_closed_form_conventionD [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) :
    (q - q ^ 3 / (q ^ 2 + 1)) / (q + q⁻¹) = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using mu_singlet_closed_form_conventionDR q (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **Closed form of the convention-D triplet (`T = 1`) projector weight (`qou-5d6k`).** -/
theorem mu_triplet_closed_form_conventionD [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) :
    (q ^ 3 / (q ^ 2 + 1) + q⁻¹) / (q + q⁻¹) = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using mu_triplet_closed_form_conventionDR q (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **Closed form of the convention-D stacked-crossing trace `h·z + 1` (`qou-5d6k`).** -/
theorem stacked_crossing_trace_conventionD [LinearOrder R] [IsStrictOrderedRing R] (q : R) (hq : 0 < q) :
    (q - q⁻¹) * (q ^ 3 / (q ^ 2 + 1)) + 1 = (q ^ 4 + 1) / (q ^ 2 + 1) := by
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using stacked_crossing_trace_conventionDR q (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity))

end FieldForm

/-! The root-parameterized form carries the square root `x` of `q` as data; it stays a
field statement (no ring copy, so the half-power count does not grow). -/

section FieldRoot

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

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

end FieldRoot

end QOU.QBeta.InterfaceScalar
