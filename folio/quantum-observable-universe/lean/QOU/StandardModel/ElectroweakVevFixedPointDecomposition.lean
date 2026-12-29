import Mathlib.Tactic
import QOU.Core.WeakSpectralCompleteness
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.MassTheory.BringSchwingerNormalizationDerivation

/-!
# `QOU.StandardModel.ElectroweakVevFixedPointDecomposition` — Algebraic & Ordered-Field Core

Algebraic and ordered-field decomposition of the electroweak VEV fixed point (`epic qou-dk7p`
boundary strangler, `0` analytic tokens, `0` `QOU.Transcendental` imports):
1. **Carrier product (`[CommRing R]`, `q − qi` a unit for the quantum-integer form):**
   `carrier_coeff_product`, `carrier_coeff_product_qInt`.
2. **Zero-mode counting rules (symbolic period `p ≠ 0` over `[Field K] [CharZero K]`):**
   `no_single_zero_mode_ruleP`.
3. **Loop-sign binary datum (`[Field K] [CharZero K]`):** `loop_sign_both_impP`.
4. **Strict monotonicity on `[0, 2/T]`:** `ewShapeCubic`, `ewFixedPointCubicP_eq_shape` and
   `ewShapeCubic_strictMonoOn_ring` over an ordered commutative ring; the `Set.Icc 0 (2 / T)`
   form `ewShapeCubic_strictMonoOn` over an ordered field.
5. **Symbolic hypothesis decomposition (ordered field):** `EwVevHypothesesP`,
   `ewVevHypothesesP_imp_class`.

The `ℝ` (`p = Real.pi`) specialization and the IVT root-existence theorem
(`ewShapeCubic_existsUnique_root`, `ew_vev_unique_in_window`) live in
`QOU.Transcendental.StandardModel.ElectroweakVevFixedPointDecompositionReal`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.EwVevDecomposition

open QOU.Conjectures (HeckeScalars heckeCoeff heckeCoeff_closed)
open QOU.Archimedean (gaussBonnetAreaP firstBettiP bringZeroModeValueP)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNormP)

/-! ## Section 1: The carrier product `[4]_q[6]_q[8]_q` -/

section CarrierProduct

variable {R : Type*} [CommRing R]

theorem carrier_coeff_product (h : HeckeScalars R) :
    (heckeCoeff h 4).1 * (heckeCoeff h 6).1 * (heckeCoeff h 8).1 * (h.q + h.qi) ^ 3 =
      (h.q ^ 4 - h.qi ^ 4) * (h.q ^ 6 - h.qi ^ 6) * (h.q ^ 8 - h.qi ^ 8) := by
  have e4 := (heckeCoeff_closed h 4).1
  have e6 := (heckeCoeff_closed h 6).1
  have e8 := (heckeCoeff_closed h 8).1
  have n4 : (-h.qi) ^ 4 = h.qi ^ 4 := by ring
  have n6 : (-h.qi) ^ 6 = h.qi ^ 6 := by ring
  have n8 : (-h.qi) ^ 8 = h.qi ^ 8 := by ring
  rw [n4] at e4
  rw [n6] at e6
  rw [n8] at e8
  calc
    (heckeCoeff h 4).1 * (heckeCoeff h 6).1 * (heckeCoeff h 8).1 * (h.q + h.qi) ^ 3
        = ((heckeCoeff h 4).1 * (h.q + h.qi)) * ((heckeCoeff h 6).1 * (h.q + h.qi)) *
            ((heckeCoeff h 8).1 * (h.q + h.qi)) := by ring
    _ = (h.q ^ 4 - h.qi ^ 4) * (h.q ^ 6 - h.qi ^ 6) * (h.q ^ 8 - h.qi ^ 8) := by
        rw [e4, e6, e8]

end CarrierProduct

section CarrierProductRing

variable {K : Type*} [CommRing K]

/-- Balanced quantum integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` with explicit inverse `qi`
(division by `q − qi` written with `Ring.inverse`; over a field it is the usual quotient). -/
noncomputable def balQ (q qi : K) (n : ℕ) : K := (q ^ n - qi ^ n) * Ring.inverse (q - qi)

theorem carrier_coeff_product_qInt (hs : HeckeScalars K) (hh : IsUnit (hs.q - hs.qi)) :
    (heckeCoeff hs 4).1 * (heckeCoeff hs 6).1 * (heckeCoeff hs 8).1 * (hs.q + hs.qi) ^ 3 =
      (hs.q - hs.qi) ^ 3 * (balQ hs.q hs.qi 4 * balQ hs.q hs.qi 6 * balQ hs.q hs.qi 8) := by
  rw [carrier_coeff_product hs]
  unfold balQ
  have e := Ring.mul_inverse_cancel _ hh
  generalize Ring.inverse (hs.q - hs.qi) = D at e ⊢
  linear_combination (-(hs.q - hs.qi)^3*(hs.q + hs.qi)^3*(hs.q^2 + hs.qi^2)^2*(hs.q^4
      + hs.qi^4)*(hs.q^2 - hs.q*hs.qi + hs.qi^2)*(hs.q^2 + hs.q*hs.qi
      + hs.qi^2)*(hs.q^2*D^2 - 2*hs.q*hs.qi*D^2
      + hs.q*D + hs.qi^2*D^2 - hs.qi*D
      + 1)) * e

end CarrierProductRing

/-! ## Section 2: Zero-mode counting rules over a symbolic period `p ≠ 0` -/

/-- Seifert genus of the torus knot `T(p, r)` (`gcd(p, r) = 1`): `(p − 1)(r − 1)/2`. -/
def torusKnotSeifertGenus (p r : ℕ) : ℕ := (p - 1) * (r - 1) / 2

theorem emCarrier_genera :
    torusKnotSeifertGenus 2 9 = 4 ∧ torusKnotSeifertGenus 3 5 = 4 := by decide


/-! ## Section 4: Cubic shape and strict monotonicity over ordered rings -/

/-- The cubic shape `P(α) = −σ·c·H·α³ + σ·H·α² + T·α − 1`, with `σ = ewLoopSign`. -/
def ewShapeCubic {R : Type*} [CommRing R] (T H c α : R) : R :=
  -(ewLoopSign * (c * H)) * α ^ 3 + ewLoopSign * H * α ^ 2 + T * α - 1

theorem ewFixedPointCubicP_eq_shape {K : Type*} [CommRing K] (p q α : K) :
    ewFixedPointCubicP p q α =
      ewShapeCubic (ewFixedPointConstP p q) (ewHabiroNormP p q) (ewLoopContraction q) α := by
  unfold ewFixedPointCubicP ewShapeCubic
  ring

/-- `ewShapeCubic T H c` is strictly increasing on `{a | 0 ≤ a ∧ a·T ≤ 2}` (that is, `[0, 2/T]`)
over any strictly ordered commutative ring when `T > 0`, `H ≥ 0`, `c ≥ 0`, and
`12·c·H + 4·H·T < T³`. The bound covers both loop signs. -/
theorem ewShapeCubic_strictMonoOn_ring
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {T H c : K} (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c) (hHT : 12 * c * H + 4 * H * T < T ^ 3) :
    StrictMonoOn (ewShapeCubic T H c) {a | 0 ≤ a ∧ a * T ≤ 2} := by
  intro a ha b hb hab
  have hK := ewShape_factor_pos hT hH hc hHT ha.1 hb.1 ha.2 hb.2
  have hd : ewShapeCubic T H c b - ewShapeCubic T H c a =
      (b - a) * (ewLoopSign * (H * (a + b) - c * H * (b ^ 2 + a * b + a ^ 2)) + T) := by
    unfold ewShapeCubic; ring
  have := mul_pos (sub_pos.mpr hab) hK
  linarith

/-! ## Ring twins of the zero-mode rules and of the hypothesis decomposition -/

section RingTwins

variable {K : Type*} [CommRing K]

/-- Ring twin of `carrierRuleZeroModeP`: `2 · G · (Area(Σ₄))⁻¹` with `Ring.inverse`. -/
noncomputable def carrierRuleZeroModeR (p G : K) : K := 2 * G * Ring.inverse (gaussBonnetAreaP p 4)

/-- Ring twin of `surfaceRuleZeroModeP`: `b₁(Σ_g) · (Area(Σ_g))⁻¹` with `Ring.inverse`. -/
noncomputable def surfaceRuleZeroModeR (p g : K) : K :=
  firstBettiP g * Ring.inverse (gaussBonnetAreaP p g)

theorem carrierRuleR_ew (p : K) :
    carrierRuleZeroModeR p (ewSeifertGenusSum : K) = ewBringZeroModeP p := rfl

/-- Ring twin of `EwVevHypothesesP` (zero mode stated through `carrierRuleZeroModeR`). -/
class EwVevHypothesesR [LinearOrder K] [IsStrictOrderedRing K]
    (p q Nv treeTerm zeroMode s c αloop : K) : Prop where
  Nv_pos : 0 < Nv
  assembly : Nv = treeTerm + zeroMode + s * αloop * ewHabiroNormP p q * (1 - c * αloop)
  tree : treeTerm = ewDressedTreeComplexity q
  zero_mode : zeroMode = carrierRuleZeroModeR p (ewSeifertGenusSum : K)
  sign : s = ewLoopSign
  c_loop : c = ewLoopContraction q
  self_consistency : αloop * Nv = 1

theorem ewVevHypothesesR_imp_class [LinearOrder K] [IsStrictOrderedRing K]
    (p q Nv treeTerm zeroMode s c αloop : K)
    [hyp : EwVevHypothesesR p q Nv treeTerm zeroMode s c αloop] :
    ElectroweakVevFixedPointClassP p q αloop := by
  have hNv := hyp.Nv_pos
  have hsc := hyp.self_consistency
  have hαpos : 0 < αloop := by
    by_contra hcon
    push_neg at hcon
    nlinarith
  have hinv : Ring.inverse αloop = Nv := by
    have e := Ring.mul_inverse_cancel _ (IsUnit.of_mul_eq_one (a := _) _ hsc)
    linear_combination (-Ring.inverse αloop) * hsc + Nv * e
  refine ⟨hαpos, ?_⟩
  unfold IsElectroweakVevFixedPointP ewFixedPointConstP
  rw [hinv, hyp.assembly, hyp.tree, hyp.zero_mode, carrierRuleR_ew, hyp.sign, hyp.c_loop]
  ring

end RingTwins

/-! ## Field forms: zero-mode rule comparisons, loop-sign datum, `[0, 2/T]` monotonicity, and the
symbolic decomposition of `ElectroweakVevFixedPointClassP` (one `[Field K]` section, kept so the
`ℝ` specialisations still unfold these definitions) -/

section SymbolicCountingRules

variable {K : Type*} [Field K] [CharZero K]

/-- Carrier-genus rule `2 · G / Area(Σ₄)` with period symbol `p`. -/
def carrierRuleZeroModeP (p G : K) : K := 2 * G / gaussBonnetAreaP p 4

/-- Surface-genus rule `b₁(Σ_g) / Area(Σ_g)` with period symbol `p`. -/
def surfaceRuleZeroModeP (p g : K) : K := firstBettiP g / gaussBonnetAreaP p g

omit [CharZero K] in
/-- Bridge: the field rule is its ring twin (`Ring.inverse = (·)⁻¹` over a field). -/
theorem carrierRuleZeroModeP_eq_R (p G : K) : carrierRuleZeroModeP p G = carrierRuleZeroModeR p G := by
  unfold carrierRuleZeroModeP carrierRuleZeroModeR
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

omit [CharZero K] in
/-- Bridge: the field rule is its ring twin (`Ring.inverse = (·)⁻¹` over a field). -/
theorem surfaceRuleZeroModeP_eq_R (p g : K) : surfaceRuleZeroModeP p g = surfaceRuleZeroModeR p g := by
  unfold surfaceRuleZeroModeP surfaceRuleZeroModeR
  rw [Ring.inverse_eq_inv', div_eq_mul_inv]

omit [CharZero K] in
theorem carrierRuleP_ew (p : K) :
    carrierRuleZeroModeP p (ewSeifertGenusSum : K) = ewBringZeroModeP p :=
  (carrierRuleZeroModeP_eq_R _ _).trans (carrierRuleR_ew p)


theorem surfaceRuleP_em {p : K} (hp : p ≠ 0) :
    surfaceRuleZeroModeP p 4 = bringZeroModeValueP p := by
  unfold surfaceRuleZeroModeP firstBettiP gaussBonnetAreaP bringZeroModeValueP
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  rw [div_eq_div_iff (by norm_num [hp]) (by norm_num [hp])]
  ring

theorem carrierRuleP_em {p : K} (hp : p ≠ 0) :
    carrierRuleZeroModeP p ((torusKnotSeifertGenus 2 9 : K) + torusKnotSeifertGenus 3 5) =
      4 / (3 * p) := by
  rw [emCarrier_genera.1, emCarrier_genera.2]
  unfold carrierRuleZeroModeP gaussBonnetAreaP
  push_cast
  rw [div_eq_div_iff (by norm_num [hp]) (by norm_num [hp])]
  ring

theorem carrierRuleP_em_ne {p : K} (hp : p ≠ 0) :
    carrierRuleZeroModeP p ((torusKnotSeifertGenus 2 9 : K) + torusKnotSeifertGenus 3 5) ≠
      bringZeroModeValueP p := by
  rw [carrierRuleP_em hp]
  unfold bringZeroModeValueP
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have h3p : (3 : K) * p ≠ 0 := mul_ne_zero (by norm_num) hp
  intro h
  rw [div_eq_div_iff h3p h3p] at h
  have h6 : (6 : K) * p = 0 := by linear_combination h
  exact mul_ne_zero (by norm_num) hp h6

theorem surfaceRuleP_ew_ne {p : K} (hp : p ≠ 0) :
    surfaceRuleZeroModeP p 4 ≠ ewBringZeroModeP p := by
  rw [surfaceRuleP_em hp, (show ewBringZeroModeP p = 1 / p by
    rw [ewBringZeroModeP_eq_inverse p (isUnit_iff_ne_zero.mpr two_ne_zero)
      (isUnit_iff_ne_zero.mpr three_ne_zero), Ring.inverse_eq_inv', one_div])]
  unfold bringZeroModeValueP
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have h3p : (3 : K) * p ≠ 0 := mul_ne_zero (by norm_num) hp
  intro h
  rw [div_eq_div_iff h3p hp] at h
  exact hp (by linear_combination -h)

theorem no_single_zero_mode_ruleP {p : K} (hp : p ≠ 0) :
    carrierRuleZeroModeP p ((torusKnotSeifertGenus 2 9 : K) + torusKnotSeifertGenus 3 5) ≠
        bringZeroModeValueP p ∧
      surfaceRuleZeroModeP p 4 ≠ ewBringZeroModeP p :=
  ⟨carrierRuleP_em_ne hp, surfaceRuleP_ew_ne hp⟩

/-- Symbolic unified Bring fixed-point relation with period symbol `p`. -/
def IsUnifiedBringFixedPointP (p s T G q c α : K) : Prop :=
  1 / α = (T + (2 * G) / (12 * p)) + s * α * habiroNormP p q * (1 - c * α)

theorem loop_sign_both_impP {p T G q c α : K} (hα : α ≠ 0) (hH : habiroNormP p q ≠ 0)
    (hm : IsUnifiedBringFixedPointP p (-1) T G q c α)
    (hp : IsUnifiedBringFixedPointP p 1 T G q c α) : c * α = 1 := by
  unfold IsUnifiedBringFixedPointP at hm hp
  have h0 : 2 * α * habiroNormP p q * (1 - c * α) = 0 := by linear_combination hm - hp
  have h2 : (2 : K) * α * habiroNormP p q ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) hα) hH
  rcases mul_eq_zero.mp h0 with h | h
  · exact absurd h h2
  · linear_combination -h


omit [CharZero K] in
/-- `ewShapeCubic T H c` is strictly increasing on `[0, 2/T]` over any strict ordered field when
`T > 0`, `H ≥ 0`, `c ≥ 0`, and `12·c·H + 4·H·T < T³` (field form of
`ewShapeCubic_strictMonoOn_ring`). The bound covers both loop signs. -/
theorem ewShapeCubic_strictMonoOn [LinearOrder K] [IsStrictOrderedRing K]
    {T H c : K} (hT : 0 < T) (hH : 0 ≤ H) (hc : 0 ≤ c) (hHT : 12 * c * H + 4 * H * T < T ^ 3) :
    StrictMonoOn (ewShapeCubic T H c) (Set.Icc 0 (2 / T)) := fun _ ha _ hb hab =>
  ewShapeCubic_strictMonoOn_ring hT hH hc hHT ⟨ha.1, (le_div_iff₀ hT).mp ha.2⟩
    ⟨hb.1, (le_div_iff₀ hT).mp hb.2⟩ hab

omit [CharZero K] in
class EwVevHypothesesP [LinearOrder K] [IsStrictOrderedRing K]
    (p q Nv treeTerm zeroMode s c αloop : K) : Prop where
  Nv_pos : 0 < Nv
  assembly : Nv = treeTerm + zeroMode + s * αloop * ewHabiroNormP p q * (1 - c * αloop)
  tree : treeTerm = ewDressedTreeComplexity q
  zero_mode : zeroMode = carrierRuleZeroModeP p (ewSeifertGenusSum : K)
  sign : s = ewLoopSign
  c_loop : c = ewLoopContraction q
  self_consistency : αloop * Nv = 1

omit [CharZero K] in
theorem ewVevHypothesesP_imp_class [LinearOrder K] [IsStrictOrderedRing K]
    (p q Nv treeTerm zeroMode s c αloop : K)
    [hyp : EwVevHypothesesP p q Nv treeTerm zeroMode s c αloop] :
    ElectroweakVevFixedPointClassP p q αloop := by
  haveI : EwVevHypothesesR p q Nv treeTerm zeroMode s c αloop :=
    ⟨hyp.Nv_pos, hyp.assembly, hyp.tree, hyp.zero_mode.trans (carrierRuleZeroModeP_eq_R _ _),
      hyp.sign, hyp.c_loop, hyp.self_consistency⟩
  exact ewVevHypothesesR_imp_class p q Nv treeTerm zeroMode s c αloop

end SymbolicCountingRules

end QOU.StandardModel.EwVevDecomposition
