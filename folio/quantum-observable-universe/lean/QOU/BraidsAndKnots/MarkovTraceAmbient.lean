import QOU.BraidsAndKnots.GenBraid.LinkTypes

/-!
# The Markov trace gives an invariant of links in three-space

A Markov trace `T` on the braid groups is a class function on each group that is multiplied by `z₊` under a positive and by `z₋`
under a negative stabilisation (`QOU.LinkCarrier.MarkovTrace`). For units `λ, μ` the normalised trace of a braid `b` on `m + 1`
strands is `λ^(writhe b) μ^m T(b)`.

* `inv_iff`: the normalised trace is unchanged by the Markov moves exactly when `λ z₊ μ = 1` and `λ⁻¹ z₋ μ = 1`.
* `tr_iff`: the trace itself is unchanged exactly when `z₊ = z₋ = 1`.
* `existsUnique_linkInvariant`: under the two conditions there is exactly one function on the links in `ℝ³` with this value on
  every closed braid.

*Proof.* The two conditions are what a stabilisation needs, and a conjugation changes neither factor. Conversely, the braid `1` on one
strand and its two stabilisations have the traces `1`, `z₊`, `z₋`. By the theorems of Alexander and Markov the links in `ℝ³` are the
braids modulo the moves, so an invariant function on braids is a function on links. ∎
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.MarkovTrace

open QOU.MathlibExt.PL.GeomBraid

variable {R : Type*} [CommRing R] (T : MarkovTrace R)

theorem inv_one (lam mu : Rˣ) : T.inv lam mu ⟨0, 1⟩ = T.tr 0 1 := by simp [inv]

theorem inv_pos (lam mu : Rˣ) : T.inv lam mu ⟨1, stab 0 1 * σlast 0⟩ = lam * mu * (T.zp * T.tr 0 1) := by
  simp only [inv]
  rw [T.stab_pos, _root_.map_mul, _root_.map_one, _root_.map_one, one_mul, σlast, writhe_σ, toAdd_ofAdd, zpow_one, pow_one]

theorem inv_neg (lam mu : Rˣ) : T.inv lam mu ⟨1, stab 0 1 * (σlast 0)⁻¹⟩ = ((lam⁻¹ : Rˣ) : R) * mu * (T.zm * T.tr 0 1) := by
  simp only [inv]
  rw [T.stab_neg, _root_.map_mul, _root_.map_one, _root_.map_one, one_mul, _root_.map_inv, σlast, writhe_σ, toAdd_inv, toAdd_ofAdd,
    zpow_neg, zpow_one, pow_one]

/-- **The normalisation that makes the trace invariant.** -/
theorem inv_iff (h0 : T.tr 0 1 = 1) (lam mu : Rˣ) : 
    (∀ a b : AnyBraid, MarkovEquiv a b → T.inv lam mu a = T.inv lam mu b) ↔
    (lam : R) * T.zp * mu = 1 ∧ ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1 := by
  refine ⟨fun H => ⟨?_, ?_⟩, fun h a b => T.inv_eq_of_markovEquiv lam mu h.1 h.2⟩
  · have h := H _ _ (.rel _ _ (.stabPos 0 1))
    rw [T.inv_one, T.inv_pos, h0] at h
    linear_combination h
  · have h := H _ _ (.rel _ _ (.stabNeg 0 1))
    rw [T.inv_one, T.inv_neg, h0] at h
    linear_combination h

/-- **The trace itself** is invariant only without a stabilisation factor. -/
theorem tr_iff (h0 : T.tr 0 1 = 1) :
    (∀ a b : AnyBraid, MarkovEquiv a b → T.tr a.1 a.2 = T.tr b.1 b.2) ↔ T.zp = 1 ∧ T.zm = 1 := by
  have h := T.inv_iff h0 1 1
  have e : ∀ a : AnyBraid, T.inv 1 1 a = T.tr a.1 a.2 := fun a => by simp [inv]
  simpa only [e, _root_.inv_one, Units.val_one, one_mul, mul_one] using h

/-- **The invariant of links in `ℝ³`.** -/
theorem existsUnique_linkInvariant (lam mu : Rˣ) (h1 : (lam : R) * T.zp * mu = 1) (h2 : ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1) :
    ∃! F : linkTypes.carrier → R, ∀ a : AnyBraid, F (linkTypes.close a) = T.inv lam mu a := by
  refine ⟨(linkInvariantEquiv R).symm ⟨T.inv lam mu, fun a b => T.inv_eq_of_markovEquiv lam mu h1 h2⟩, fun a => ?_, fun F hF => ?_⟩
  · exact congrFun (congrArg Subtype.val ((linkInvariantEquiv R).apply_symm_apply
      ⟨T.inv lam mu, fun a b => T.inv_eq_of_markovEquiv lam mu h1 h2⟩)) a
  · rw [Equiv.eq_symm_apply]
    exact Subtype.ext (funext hF)

/-- **The Markov trace and links in three-space.** Links are nonempty polygonal links in `ℝ³` up to Δ-moves.

1. Every link is the closure of a braid (Alexander).
2. Two braids have the same closure exactly when they are Markov equivalent (Markov).
3. Let `T` be a Markov trace over a commutative ring with `T(1) = 1` on one strand and stabilisation factors `z₊`, `z₋`. It is unchanged
   by the Markov moves exactly when `z₊ = z₋ = 1`.
4. For units `λ, μ`, the function `λ^(writhe) μ^m T` is unchanged by the Markov moves exactly when `λ z₊ μ = 1` and
   `λ⁻¹ z₋ μ = 1`.
5. Then there is exactly one function on links with this value on every closed braid.
6. Let `u = q + q⁻¹` be a unit, `z₊ u = q²` and `z₋ = z₊ - (q - q⁻¹)`, as for the trace on the Hecke algebras. Then the two
   conditions hold for `λ = q⁻²` and `μ = u`. The trace itself is unchanged by the moves, that is `z₊ = z₋ = 1`, exactly when
   `3 = 0` in the ring and `q = -1`. -/
theorem markov_trace_ambient_every_item :
    AlexanderTheorem linkTypes ∧ MarkovTheorem linkTypes ∧
    (∀ (R : Type*) [CommRing R] (T : MarkovTrace R), T.tr 0 1 = 1 →
      ((∀ a b : AnyBraid, MarkovEquiv a b → T.tr a.1 a.2 = T.tr b.1 b.2) ↔ T.zp = 1 ∧ T.zm = 1) ∧
      ∀ lam mu : Rˣ, (∀ a b : AnyBraid, MarkovEquiv a b → T.inv lam mu a = T.inv lam mu b) ↔
        (lam : R) * T.zp * mu = 1 ∧ ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1) ∧
    (∀ (R : Type*) [CommRing R] (T : MarkovTrace R) (lam mu : Rˣ), (lam : R) * T.zp * mu = 1 →
      ((lam⁻¹ : Rˣ) : R) * T.zm * mu = 1 →
      ∃! F : linkTypes.carrier → R, ∀ a : AnyBraid, F (linkTypes.close a) = T.inv lam mu a) ∧
    ∀ (R : Type*) [CommRing R] (T : MarkovTrace R) (q u : Rˣ), (u : R) = q + ((q⁻¹ : Rˣ) : R) → T.zp * u = (q : R) ^ 2 →
      T.zm = T.zp - (q - ((q⁻¹ : Rˣ) : R)) →
      ((q⁻¹ ^ 2 : Rˣ) : R) * T.zp * u = 1 ∧ (((q⁻¹ ^ 2)⁻¹ : Rˣ) : R) * T.zm * u = 1 ∧
        (T.zp = 1 ∧ T.zm = 1 ↔ (3 : R) = 0 ∧ (q : R) = -1) := by
  refine ⟨alexanderTheorem_linkTypes, markovTheorem_linkTypes, fun R _ T h0 => ⟨T.tr_iff h0, T.inv_iff h0⟩,
    fun R _ T lam mu => T.existsUnique_linkInvariant lam mu, fun R _ T q u hu hp hz => ?_⟩
  have e : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  have hm : T.zm * u = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [hz, sub_mul, hp, hu]; ring
  have e' : (((q⁻¹ ^ 2)⁻¹ : Rˣ) : R) = (q : R) ^ 2 := by rw [inv_pow, inv_inv, Units.val_pow_eq_pow_val]
  rw [e', Units.val_pow_eq_pow_val, mul_assoc, hp, mul_assoc, hm, ← mul_pow, ← mul_pow, e, mul_comm (q : R), e, one_pow]
  refine ⟨rfl, rfl, fun ⟨h1, h2⟩ => ?_, fun ⟨h3, hq⟩ => ?_⟩
  · rw [h1, one_mul] at hp
    rw [h2, one_mul] at hm
    -- `u = q² = q⁻²` and `u = q + q⁻¹`, so `q³ = q² + 1` and `q⁴ = 1`
    have k1 : (q : R) ^ 2 * q = q ^ 2 + 1 := by linear_combination (q : R) * hu - (q : R) * hp + e
    have k2 : (q : R) ^ 2 * q ^ 2 = 1 := by
      linear_combination (-(q : R) ^ 2) * hp + (q : R) ^ 2 * hm + (((q⁻¹ : Rˣ) : R) * q + 1) * e
    have k3 : (q : R) = ((q⁻¹ : Rˣ) : R) := by linear_combination h1 - h2 + hz
    have k4 : (q : R) ^ 2 = 1 := by linear_combination (q : R) * k3 + e
    have k5 : (q : R) = 2 := by linear_combination k1 + (1 - (q : R)) * k4
    have k6 : (3 : R) = 0 := by linear_combination k4 - ((q : R) + 2) * k5
    exact ⟨k6, by linear_combination k5 + k6⟩
  · have hi : ((q⁻¹ : Rˣ) : R) = -1 := by linear_combination -e + ((q⁻¹ : Rˣ) : R) * hq
    have hu1 : (u : R) = 1 := by rw [hu, hq, hi]; linear_combination -h3
    rw [hu1, mul_one, hq] at hp
    have : T.zp = 1 := by rw [hp]; ring
    exact ⟨this, by rw [hz, this, hq, hi]; ring⟩

end QOU.LinkCarrier.MarkovTrace
