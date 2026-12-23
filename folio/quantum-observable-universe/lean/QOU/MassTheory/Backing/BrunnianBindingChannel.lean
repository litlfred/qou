import BraidKnotOctonion.BrunnianBindingChannel

/-!
# Backing for `prop:brunnian-binding-channel`

Bundles the claims proved in `QOU.Mass.BrunnianBindingChannel` with two additions:

* every balanced `q`-integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` is bar-even (the generator of the
  bar-evenness of quantum dimensions, hence of the mass self-trace);
* a nonzero count channel differs from **every** bar-even function at some `q`, so it cannot be
  the (bar-even) mass self-trace.

Over `ℝ` because the positivity `q − q⁻¹ > 0` for `q > 1` is an order statement.
-/

namespace QOU.MassTheory.Backing.BrunnianBindingChannel

open QOU.Mass.BrunnianBindingChannel

/-- Balanced `q`-integers are bar-even. -/
theorem qInt_barEven (n : ℕ) :
    BarEven (fun q : ℝ => (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)) := by
  intro q hq
  simp only [inv_inv]
  rw [← neg_div_neg_eq, neg_sub, neg_sub]

/-- **`prop:brunnian-binding-channel`.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/brunnian-binding-channel.md
theorem brunnian_binding_channel :
    -- decomposition into the signed and count channels
    (∀ (np nn : ℕ) (q : ℝ), pairEnergy np nn q = signedChannel np nn q + countChannel np nn q) ∧
    -- Brunnian: signed channel zero, energy = count channel = m (q - q⁻¹)
    (∀ (m : ℕ) (q : ℝ), signedChannel m m q = 0 ∧ pairEnergy m m q = countChannel m m q ∧
      countChannel m m q = (m : ℝ) * (q - q⁻¹)) ∧
    -- the count channel survives and grows for q > 1
    (∀ (m : ℕ), 0 < m → ∀ q : ℝ, 1 < q → 0 < countChannel m m q) ∧
    (∀ (m : ℕ) (q : ℝ), 1 < q → countChannel m m q < countChannel (m + 1) (m + 1) q) ∧
    -- multiplicities: agree iff no negative crossings; Hopf; minimal bond; cluster count
    (∀ np nn : ℕ, signedMultiplicity np nn = countMultiplicity np nn ↔ nn = 0) ∧
    (signedMultiplicity 2 0 = 2 ∧ countMultiplicity 2 0 = 2) ∧
    (∀ q : ℝ, countChannel 1 1 q = q - q⁻¹) ∧
    (∀ A : ℕ, (A.choose 2 : ℝ) = (A : ℝ) * ((A : ℝ) - 1) / 2) ∧
    -- bar-parity
    (∀ np nn : ℕ, BarEven (signedChannel np nn) ∧ BarOdd (countChannel np nn)) ∧
    (∀ n : ℕ, BarEven (fun q : ℝ => (q ^ n - q⁻¹ ^ n) / (q - q⁻¹))) ∧
    (∀ (np nn : ℕ) (q : ℝ), q ≠ 0 → countChannel np nn q ≠ 0 →
      ∀ f : ℝ → ℝ, BarEven f → f ≠ countChannel np nn) := by
  refine ⟨pairEnergy_decomp, fun m q => ⟨brunnian_signedChannel_zero m q,
    brunnian_energy_is_count_channel m q, brunnian_countChannel_eq m q⟩,
    brunnian_binding_survives, fun m q hq => (brunnian_channels_strict_mono m q hq).2,
    fun np nn => ?_, hopf_multiplicities, minimal_brunnian_bond, cluster_coordination_count,
    fun np nn => ⟨signedChannel_barEven np nn, countChannel_barOdd np nn⟩, qInt_barEven,
    fun np nn q hq hne f hf hfe => binding_not_mass_sector np nn q hq hne (hfe ▸ hf)⟩
  unfold signedMultiplicity countMultiplicity
  constructor
  · intro h; have : (nn : ℝ) = 0 := by linarith
    exact_mod_cast this
  · rintro rfl; simp

end QOU.MassTheory.Backing.BrunnianBindingChannel
