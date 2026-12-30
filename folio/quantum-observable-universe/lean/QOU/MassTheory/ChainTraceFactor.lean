import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# The chain trace factor: `tr₂(σ + d) = z + d`, and why the canonical `L` is a sum

`computations/probes/the_canonical_mass_trace_factorises_over_the_chain_probe.py`
(bean `qou-m3sh`) measured, at 200 bits, that the Markov trace of the full `3A`-strand
canonical atom word is the product over generators of TWO-strand traces of the
per-generator Hecke polynomials — because the closure is a linear connected sum
(`QOU.Mass.TorusKnotPages`, `conj:canonical-closure-torus-chain`) and multiplicative
invariants are multiplicative under connected sum. That multiplicativity is a theorem
about the Hecke algebra which this file does NOT formalise. What it does formalise is
the pure ordered-field algebra of the factors (`qou-dk7p`), so that the arc's three bond
constants rest on an identity over every `[Field K]` / strictly ordered field `K`:

* **The affine law.** On `H₂` under convention D the two blocks are `(2)` and `(1,1)`
  with `σ ↦ q` and `σ ↦ -q⁻¹`, weighted by the Wenzl level-2 weights
  `w₊ = [3]_q / ([3]_q + 1)` and `w₋ = 1 / ([3]_q + 1)`. The two-strand trace of the
  letter `σ + d·1` is therefore `w₊(q + d) + w₋(-q⁻¹ + d)`, and this equals `z + d` with
  `z = q³/(q² + 1)` the Markov weight (`twoStrandTrace_eq`).
* **The mirror factor.** `σ⁻¹ = σ - h` with `h = q - q⁻¹` (`QStep.stepTwo q q⁻¹`),
  so the `nn` factor is `z - h = 1 / (q (q² + 1))` (`markovZ_sub_heckeH`), and the `pp`
  and `nn` factors multiply to `1/[2]_q²` (`markovZ_mul_mirror`).
* **Positivity & convexity ordering.** For `1 ≤ q` all three factors `z`, `z - h`,
  `z + d_pn` are positive (`markovZ_pos`, `mirror_pos`, `pn_factor_pos`), and for any
  strictly increasing logarithm symbol `logSym : K → K` on `(0, ∞)`, the three bond
  constants `bondConstant* logSym q = -logSym(z + d)` satisfy
  `bondConstantPP < bondConstantPN < bondConstantNN` (`L_strict_mono`).

The real-logarithm specialisations (`logSym = Real.log`, `neg_log_prod`, `L_strict_mono`)
live behind the analytic boundary in `QOU.Transcendental.MassTheory.ChainTraceFactorReal`.
The identities `L_nn = log q + log (q² + 1)` and `L_pp + L_nn = 2 log (q + q⁻¹)` are stated
on cuts in `QOU.Core.ChainTraceFactorLogCuts` (`bondNN_logCut`, `bondPPNN_logCut`).
-/

set_option autoImplicit false

namespace QOU.MassTheory.ChainTraceFactor

section RationalDefs

variable {K : Type*} [Field K]

/-- The quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qint3 (q : K) : K := q ^ 2 + 1 + (q ^ 2)⁻¹

/-- Wenzl level-2 weight of the row `(2)` in `H₂` under convention D: `[3]_q / ([3]_q + 1)`. -/
def wPlus (q : K) : K := qint3 q / (qint3 q + 1)

/-- Wenzl level-2 weight of the column `(1,1)`: `1 / ([3]_q + 1)`. -/
def wMinus (q : K) : K := 1 / (qint3 q + 1)

/-- The Markov weight `z = q³ / (q² + 1)`. -/
def markovZ (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- The Hecke parameter `h = q - q⁻¹`; the quadratic relation is `σ - σ⁻¹ = h`. -/
def heckeH (q : K) : K := QStep.stepTwo q q⁻¹

/-- The interface correction `δ = (q - 1)² (1 - q⁻⁴) / 3` of the `pn` offset. -/
def deltaPN (q : K) : K := (q - 1) ^ 2 * (1 - (q ^ 4)⁻¹) / 3

/-- The `pn` offset `d_pn = -h (1 - δ/2) / 2` (`pn_interface_offset`,
`bring_color_weighted` convention). -/
def dPN (q : K) : K := -(heckeH q) * (1 - deltaPN q / 2) / 2

/-- Two-strand Markov trace of the letter `σ + d·1`: `σ ↦ q` on `(2)`, `σ ↦ -q⁻¹` on `(1,1)`. -/
def twoStrandTrace (q d : K) : K := wPlus q * (q + d) + wMinus q * (-q⁻¹ + d)

lemma qint3_eq (q : K) (hq : q ≠ 0) : qint3 q = (q ^ 4 + q ^ 2 + 1) / q ^ 2 := by
  unfold qint3
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-(q^2 + 1)*(q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

lemma qint3_add_one (q : K) (hq : q ≠ 0) : qint3 q + 1 = (q ^ 2 + 1) ^ 2 / q ^ 2 := by
  unfold qint3
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-(q^2 + 2)*(q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)

end RationalDefs

section OrderedFieldFactors

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem wPlus_eq (q : K) (hq : q ≠ 0) : wPlus q = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  unfold wPlus
  rw [qint3_add_one q hq, qint3_eq q hq]
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination ((q ^ 2 + 1)⁻¹^2*(q*q⁻¹ + 1)*(q^2 - q + 1)*(q^2 + q
      + 1)) * (mul_inv_cancel₀ hq)

theorem wMinus_eq (q : K) (hq : q ≠ 0) : wMinus q = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  unfold wMinus
  rw [qint3_add_one q hq]
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · ring

/-- The two weights sum to one. -/
theorem wPlus_add_wMinus (q : K) (hq : q ≠ 0) : wPlus q + wMinus q = 1 := by
  rw [wPlus_eq q hq, wMinus_eq q hq]
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1) * (mul_inv_cancel₀ h1)

/-- **The affine law.** `tr₂(σ + d) = z + d`. This is the factor every interface
generator of the canonical word contributes (`rem:canonical-trace-factorises-over-chain`). -/
theorem twoStrandTrace_eq (q d : K) (hq : q ≠ 0) : twoStrandTrace q d = markovZ q + d := by
  unfold twoStrandTrace markovZ
  rw [wPlus_eq q hq, wMinus_eq q hq]
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^5*(q ^ 2 + 1)⁻¹^2 - q^4*d*(q ^ 2 + 1)⁻¹^2 - q^3*(q ^ 2 + 1)⁻¹^2
      + q^3*(q ^ 2 + 1)⁻¹ - 2*q^2*d*(q ^ 2 + 1)⁻¹^2 - q*(q ^ 2 + 1)⁻¹^2 - d*(q ^ 2 + 1)⁻¹^2
      + d) * (mul_inv_cancel₀ hq) + (q*q⁻¹*(q^3*(q ^ 2 + 1)⁻¹ + q^2*d*(q ^ 2 + 1)⁻¹ + d*(q ^ 2
      + 1)⁻¹ + d)) * (mul_inv_cancel₀ h1)

/-- `tr₂(σ) = z`. -/
theorem twoStrandTrace_zero (q : K) (hq : q ≠ 0) : twoStrandTrace q 0 = markovZ q := by
  rw [twoStrandTrace_eq q 0 hq, add_zero]

/-- **The mirror factor.** `tr₂(σ⁻¹) = tr₂(σ - h) = z - h = 1 / (q (q² + 1))`. -/
theorem markovZ_sub_heckeH (q : K) (hq : q ≠ 0) :
    markovZ q - heckeH q = 1 / (q * (q ^ 2 + 1)) := by
  unfold markovZ heckeH QStep.stepTwo
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q^3*(q ^ 2 + 1)⁻¹ + q^2*q⁻¹*(q ^ 2 + 1)⁻¹ + q + q⁻¹*(q ^ 2
      + 1)⁻¹ - q⁻¹) * (mul_inv_cancel₀ hq) + (q*q⁻¹*(q - q⁻¹)) * (mul_inv_cancel₀ h1)

/-- `tr₂(σ) · tr₂(σ⁻¹) = 1 / [2]_q²`, with `[2]_q = q + q⁻¹`. -/
theorem markovZ_mul_mirror (q : K) (hq : q ≠ 0) :
    markovZ q * (markovZ q - heckeH q) = 1 / (q + q⁻¹) ^ 2 := by
  rw [markovZ_sub_heckeH q hq]
  unfold markovZ
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hc : q + q⁻¹ ≠ 0 := fun h => h1 (by linear_combination q * h - mul_inv_cancel₀ hq)
  have ec : (q + q⁻¹) * (q + q⁻¹)⁻¹ = 1 := mul_inv_cancel₀ hc
  have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have ea : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ h1
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow, one_mul]
  generalize (q + q⁻¹)⁻¹ = c at ec ⊢
  generalize q⁻¹ = v at ev ec ⊢
  generalize (q ^ 2 + 1)⁻¹ = a at ea ⊢
  linear_combination (-a^2*c*q^4*v - a^2*c*q^3*v^2 - a^2*q^3*v) * ec
    + (-a^2*c^2*q^6*v^2 - a^2*c^2*q^5*v - 2*a^2*c^2*q^4*v^2 + c^2*q^2*v^2 + c^2*q*v + c^2) * ev
    + (a*c^2*q^5*v^3 + a*c^2*q^3*v^3 + c^2*q^3*v^3) * ea

/-- `tr₂(σ) · tr₂(σ⁻¹) = 1 / [2]_q²` via the canonical symmetric quantum integer
`[2]_q = QStep.qIntSym q q⁻¹ 2`. -/
theorem markovZ_mul_mirror_qIntSym (q : K) (hq : q ≠ 0) :
    markovZ q * (markovZ q - heckeH q) = 1 / (QStep.qIntSym q q⁻¹ 2) ^ 2 := by
  rw [markovZ_mul_mirror q hq, QStep.qIntSym_two]

/-- Expanded denominator form `w(q) = 1 / (q² + 2 + (q⁻¹)²)` of `w(q) = z(q) · z₋(q)`. -/
theorem markovZ_mul_mirror_expanded (q : K) (hq : q ≠ 0) :
    markovZ q * (markovZ q - heckeH q) = 1 / (q ^ 2 + 2 + q⁻¹ ^ 2) := by
  rw [markovZ_mul_mirror q hq]
  congr 1
  have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  linear_combination 2 * ev

/-- The bar involution `q ↦ q⁻¹` sends `z(q)` to `z₋(q) = z(q) - (q - q⁻¹)`. -/
theorem markovZ_inv (q : K) (hq : q ≠ 0) :
    markovZ q⁻¹ = markovZ q - heckeH q := by
  rw [markovZ_sub_heckeH q hq]
  unfold markovZ
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hb : q⁻¹ ^ 2 + 1 ≠ 0 := by positivity
  rw [div_eq_div_iff hb (mul_ne_zero hq h1)]
  have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  linear_combination (q⁻¹ ^ 2 * (q ^ 2 + 1) + q * q⁻¹ + 1) * ev

/-- The bar involution `q ↦ q⁻¹` sends `z₋(q)` back to `z(q)`. -/
theorem markovZ_sub_heckeH_inv (q : K) (hq : q ≠ 0) :
    markovZ q⁻¹ - heckeH q⁻¹ = markovZ q := by
  have h := markovZ_inv q⁻¹ (inv_ne_zero hq)
  rw [inv_inv] at h
  exact h.symm

/-- The loop product `w(q) = z(q) · z₋(q)` is invariant under `q ↦ q⁻¹`. -/
theorem markovZ_mul_mirror_inv (q : K) (hq : q ≠ 0) :
    markovZ q⁻¹ * (markovZ q⁻¹ - heckeH q⁻¹) = markovZ q * (markovZ q - heckeH q) := by
  rw [markovZ_sub_heckeH_inv q hq, markovZ_inv q hq, mul_comm]

/-- Toroidal coordinate identity `1 / (2 w(q)) - 1 = (q² + (q⁻¹)²) / 2` for `w(q) = z(q) · z₋(q)`. -/
theorem inv_two_mul_markovZ_mul_mirror_sub_one (q : K) (hq : q ≠ 0) :
    1 / (2 * (markovZ q * (markovZ q - heckeH q))) - 1 = (q ^ 2 + q⁻¹ ^ 2) / 2 := by
  rw [markovZ_mul_mirror q hq]
  have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have e2 : (2 : K) * (2 : K)⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
  simp only [div_eq_mul_inv, mul_inv, inv_inv, one_mul]
  generalize (2 : K)⁻¹ = t at e2 ⊢
  generalize q⁻¹ = v at ev ⊢
  linear_combination (2 * t) * ev + e2

/-- For `0 < q`, the toroidal coordinate `x = (q² + (q⁻¹)²) / 2` satisfies `1 ≤ x`, with equality
if and only if `q = 1`. -/
theorem toroidalCoord_ge_one {q : K} (hq : 0 < q) :
    1 ≤ (q ^ 2 + q⁻¹ ^ 2) / 2 ∧ ((q ^ 2 + q⁻¹ ^ 2) / 2 = 1 ↔ q = 1) := by
  have hdiff : (q ^ 2 + q⁻¹ ^ 2) / 2 - 1 = (q - q⁻¹) ^ 2 / 2 := by
    have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
    have e2 : (2 : K) * (2 : K)⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
    simp only [div_eq_mul_inv]
    generalize (2 : K)⁻¹ = t at e2 ⊢
    generalize q⁻¹ = v at ev ⊢
    linear_combination (2 * t) * ev + e2
  have hnn : 0 ≤ (q - q⁻¹) ^ 2 / 2 := by positivity
  refine ⟨by linarith, ⟨fun heq => ?_, fun h1 => by subst h1; norm_num⟩⟩
  have hsq0 : (q - q⁻¹) ^ 2 = 0 := by linarith
  have hsub0 : q - q⁻¹ = 0 := sq_eq_zero_iff.mp hsq0
  have hfac : (q - 1) * (q + 1) = 0 := by
    have ev : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
    linear_combination q * hsub0 + ev
  rcases mul_eq_zero.mp hfac with hm | hp
  · linarith
  · linarith

/-- **Bundled statement of `prop:markov-loop-product-inverse-square`.** For `q ≠ 0` in an ordered
field `K`, with `z(q) = markovZ q = q³ / (q² + 1)` and negative loop value
`z₋(q) = markovZ q - heckeH q = z(q) - (q - q⁻¹)`:
1. `z₋(q) = 1 / (q (q² + 1))`;
2. `z(q) · z₋(q) = 1 / (q + q⁻¹)² = 1 / [2]_q²` (`[2]_q = QStep.qIntSym q q⁻¹ 2`);
3. the bar involution `q ↦ q⁻¹` exchanges `z` and `z₋` (`z(q⁻¹) = z₋(q)` and `z₋(q⁻¹) = z(q)`),
   so the product `w(q) = z(q) · z₋(q)` is bar-invariant (`w(q⁻¹) = w(q)`);
4. `1 / (2 w(q)) - 1 = (q² + (q⁻¹)²) / 2` (with `w(q) = 1 / (q² + 2 + (q⁻¹)²)` and, for `0 < q`,
   `1 ≤ (q² + (q⁻¹)²) / 2` with equality iff `q = 1`). -/
theorem markov_loop_product_inverse_square (q : K) (hq : q ≠ 0) :
    markovZ q - heckeH q = 1 / (q * (q ^ 2 + 1)) ∧
    (markovZ q * (markovZ q - heckeH q) = 1 / (q + q⁻¹) ^ 2 ∧
      1 / (q + q⁻¹) ^ 2 = 1 / (QStep.qIntSym q q⁻¹ 2) ^ 2) ∧
    (markovZ q⁻¹ = markovZ q - heckeH q ∧
      markovZ q⁻¹ - heckeH q⁻¹ = markovZ q ∧
      markovZ q⁻¹ * (markovZ q⁻¹ - heckeH q⁻¹) = markovZ q * (markovZ q - heckeH q)) ∧
    (1 / (2 * (markovZ q * (markovZ q - heckeH q))) - 1 = (q ^ 2 + q⁻¹ ^ 2) / 2 ∧
      markovZ q * (markovZ q - heckeH q) = 1 / (q ^ 2 + 2 + q⁻¹ ^ 2) ∧
      (0 < q → 1 ≤ (q ^ 2 + q⁻¹ ^ 2) / 2 ∧ ((q ^ 2 + q⁻¹ ^ 2) / 2 = 1 ↔ q = 1))) :=
  ⟨markovZ_sub_heckeH q hq,
   ⟨markovZ_mul_mirror q hq, by rw [QStep.qIntSym_two]⟩,
   ⟨markovZ_inv q hq, markovZ_sub_heckeH_inv q hq, markovZ_mul_mirror_inv q hq⟩,
   ⟨inv_two_mul_markovZ_mul_mirror_sub_one q hq,
    markovZ_mul_mirror_expanded q hq,
    fun hqpos => toroidalCoord_ge_one hqpos⟩⟩

theorem markovZ_pos {q : K} (hq : 0 < q) : 0 < markovZ q := by
  unfold markovZ
  positivity

theorem mirror_pos {q : K} (hq : 0 < q) : 0 < markovZ q - heckeH q := by
  rw [markovZ_sub_heckeH q hq.ne']
  positivity

theorem heckeH_nonneg {q : K} (hq : 1 ≤ q) : 0 ≤ heckeH q := by
  unfold heckeH QStep.stepTwo
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have : q - q⁻¹ = (q ^ 2 - 1) / q := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-q) * (mul_inv_cancel₀ hq0.ne')
  rw [this]
  apply div_nonneg _ hq0.le
  nlinarith

theorem deltaPN_nonneg {q : K} (hq : 1 ≤ q) : 0 ≤ deltaPN q := by
  unfold deltaPN
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have h4 : (q ^ 4)⁻¹ ≤ 1 := by
    rw [inv_le_one₀ (by positivity)]
    nlinarith [sq_nonneg (q - 1), sq_nonneg (q + 1), sq_nonneg (q ^ 2 - 1)]
  have : 0 ≤ 1 - (q ^ 4)⁻¹ := by linarith
  positivity

/-- The `pn` factor `z + d_pn` is at least the `nn` factor `z - h`, hence positive, for `1 ≤ q`:
`d_pn = -h/2 + hδ/4 ≥ -h`. -/
theorem pn_factor_pos {q : K} (hq : 1 ≤ q) : 0 < markovZ q + dPN q := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have hh := heckeH_nonneg hq
  have hd := deltaPN_nonneg hq
  have hm := mirror_pos hq0
  unfold dPN
  nlinarith [mul_nonneg hh hd]

/-!
## The `pn` bond can never be the strongest (`qou-mu1h`)
-/

/-- The `pn` offset written as the convex combination of the `pp` offset `0` and the
`nn` offset `-h` with weights `1/2 + δ/4` and `1/2 - δ/4`, which sum to `1`. -/
theorem dPN_eq_convex (q : K) :
    dPN q = (1 / 2 + deltaPN q / 4) * 0 + (1 / 2 - deltaPN q / 4) * (-(heckeH q)) := by
  unfold dPN
  ring

theorem convex_weights_sum (q : K) :
    (1 / 2 + deltaPN q / 4) + (1 / 2 - deltaPN q / 4) = 1 := by
  ring

/-- The `pn` offset lies strictly between the `nn` offset `-h` and the `pp` offset `0`,
whenever `0 < h` and `0 < δ < 2`. -/
theorem dPN_strict_between {q : K} (hh : 0 < heckeH q) (hd0 : 0 < deltaPN q)
    (hd2 : deltaPN q < 2) : -(heckeH q) < dPN q ∧ dPN q < 0 := by
  unfold dPN
  constructor <;> nlinarith [mul_pos hh hd0]

/-- **The forced ordering.** With the offsets strictly ordered and `tr₂(σ + d) = z + d`
affine, the three trace factors are strictly ordered the same way. -/
theorem factors_strict_mono {q : K} (hh : 0 < heckeH q) (hd0 : 0 < deltaPN q)
    (hd2 : deltaPN q < 2) :
    markovZ q - heckeH q < markovZ q + dPN q ∧ markovZ q + dPN q < markovZ q := by
  obtain ⟨h1, h2⟩ := dPN_strict_between hh hd0 hd2
  constructor <;> linarith

/-- The `pp` bond constant `-logSym(z)` for a logarithm symbol `logSym : K → K`. -/
def bondConstantPP (logSym : K → K) (q : K) : K := -logSym (markovZ q)

/-- The `nn` bond constant `-logSym(z - h)` for a logarithm symbol `logSym : K → K`. -/
def bondConstantNN (logSym : K → K) (q : K) : K := -logSym (markovZ q - heckeH q)

/-- The `pn` bond constant `-logSym(z + d_pn)` for a logarithm symbol `logSym : K → K`. -/
def bondConstantPN (logSym : K → K) (q : K) : K := -logSym (markovZ q + dPN q)

/-- **`L_pp < L_pn < L_nn`, for every `q > 0`, every `δ ∈ (0,2)`, and every strictly
increasing logarithm symbol `logSym : K → K` on `(0, ∞)`** (`rem:pn-bond-cannot-be-extremal`). -/
theorem L_strict_mono {logSym : K → K}
    (hlog : ∀ {x y : K}, 0 < x → x < y → logSym x < logSym y)
    {q : K} (hq : 0 < q) (hh : 0 < heckeH q) (hd0 : 0 < deltaPN q)
    (hd2 : deltaPN q < 2) :
    bondConstantPP logSym q < bondConstantPN logSym q ∧
      bondConstantPN logSym q < bondConstantNN logSym q := by
  obtain ⟨hlo, hhi⟩ := factors_strict_mono hh hd0 hd2
  have hnn : 0 < markovZ q - heckeH q := mirror_pos hq
  have hpn : 0 < markovZ q + dPN q := by linarith
  unfold bondConstantPP bondConstantPN bondConstantNN
  exact ⟨neg_lt_neg (hlog hpn hhi), neg_lt_neg (hlog hnn hlo)⟩

/-- `h = q - q⁻¹ > 0` for `q > 1`: the hypothesis the substrate supplies. -/
theorem heckeH_pos {q : K} (hq : 1 < q) : 0 < heckeH q := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  unfold heckeH QStep.stepTwo
  have : q⁻¹ < 1 := by rw [inv_lt_one₀ hq0]; exact hq
  linarith

end OrderedFieldFactors

end QOU.MassTheory.ChainTraceFactor
