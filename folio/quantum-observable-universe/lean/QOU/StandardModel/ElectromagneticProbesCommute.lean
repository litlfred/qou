import QOU.StandardModel.HeckeH3Model
import MathlibExt.CommutingBraidPairs

/-!
# Independent electromagnetic probes never commute

The probe space of electromagnetic observation is the span of `σ₀`, `σ₁` and `V = σ₀σ₁⁻¹` in the
three-strand Hecke algebra, here in its left regular representation (`HeckeH3Model`).

* `probes_commute_iff_minors`: over any commutative ring and for every `h = q - q⁻¹`, two probes
  commute exactly when the three `2 × 2` minors of their coordinates vanish. Scalar parts are
  allowed and play no role.
* `probes_commute_iff_dependent`: over an integral domain, two probes of the span commute exactly
  when they are linearly dependent. So independent directions never commute.
* `germ_commutator_determinant`: the three items of the page `prop:germ-commutator-determinant`
  in one statement.

The reason: the commutators `[σ₀, σ₁]`, `[σ₀, V]`, `[σ₁, V]` are linearly independent for every
`h` (`commutators_independent` in `HeckeH3Model`). Their coordinates at `σ₁σ₀`, `σ₁` and `σ₀` form a triangular matrix with entries `±1` on the
diagonal.
-/

set_option autoImplicit false

namespace QOU.HeckeH3Model

variable {R : Type*} [CommRing R]

/-- The probe `c + x₀σ₀ + x₁σ₁ + x₂V`. -/
def probe (h c x₀ x₁ x₂ : R) : M6 R :=
  c • (1 : M6 R) + x₀ • heckeL0 h + x₁ • heckeL1 h + x₂ • modelV h

/-- The commutator of two probes, through the minors of their coordinates. -/
theorem probe_commutator (h c x₀ x₁ x₂ d y₀ y₁ y₂ : R) :
    probe h c x₀ x₁ x₂ * probe h d y₀ y₁ y₂ - probe h d y₀ y₁ y₂ * probe h c x₀ x₁ x₂ =
      (x₀ * y₁ - x₁ * y₀) • (heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h) +
      (x₀ * y₂ - x₂ * y₀) • (heckeL0 h * modelV h - modelV h * heckeL0 h) +
      (x₁ * y₂ - x₂ * y₁) • (heckeL1 h * modelV h - modelV h * heckeL1 h) := by
  simp only [probe, smul_mul_assoc, mul_smul_comm, add_mul, mul_add, one_mul, mul_one, smul_add,
    smul_sub, smul_smul, sub_smul]
  simp only [mul_comm y₀, mul_comm y₁, mul_comm y₂, mul_comm d]
  abel

theorem probes_commute_iff_minors (h c x₀ x₁ x₂ d y₀ y₁ y₂ : R) :
    Commute (probe h c x₀ x₁ x₂) (probe h d y₀ y₁ y₂) ↔
      x₀ * y₁ = x₁ * y₀ ∧ x₀ * y₂ = x₂ * y₀ ∧ x₁ * y₂ = x₂ * y₁ := by
  rw [commute_iff_eq, ← sub_eq_zero, probe_commutator]
  constructor
  · intro hz
    obtain ⟨a, b, c⟩ := commutators_independent h hz
    exact ⟨sub_eq_zero.mp a, sub_eq_zero.mp b, sub_eq_zero.mp c⟩
  · rintro ⟨a, b, c⟩
    simp [a, b, c]

theorem probes_commute_iff_dependent [IsDomain R] (h x₀ x₁ x₂ y₀ y₁ y₂ : R) :
    Commute (probe h 0 x₀ x₁ x₂) (probe h 0 y₀ y₁ y₂) ↔
      ∃ r s : R, (r ≠ 0 ∨ s ≠ 0) ∧ r • probe h 0 x₀ x₁ x₂ + s • probe h 0 y₀ y₁ y₂ = 0 := by
  have lin : ∀ r s : R, r • probe h 0 x₀ x₁ x₂ + s • probe h 0 y₀ y₁ y₂ =
      (0 : R) • (1 : M6 R) + (r * x₀ + s * y₀) • heckeL0 h + (r * x₁ + s * y₁) • heckeL1 h +
        (r * x₂ + s * y₂) • modelV h := fun r s => by
    simp only [probe, zero_smul, zero_add, smul_add, smul_smul, add_smul]; abel
  rw [probes_commute_iff_minors]
  constructor
  · rintro ⟨a, b, c⟩
    have mk : ∀ r s : R, (r ≠ 0 ∨ s ≠ 0) → r * x₀ + s * y₀ = 0 → r * x₁ + s * y₁ = 0 →
        r * x₂ + s * y₂ = 0 → ∃ r s : R, (r ≠ 0 ∨ s ≠ 0) ∧
          r • probe h 0 x₀ x₁ x₂ + s • probe h 0 y₀ y₁ y₂ = 0 := fun r s hrs h0 h1 h2 =>
      ⟨r, s, hrs, by rw [lin, h0, h1, h2]; simp⟩
    by_cases h0 : x₀ = 0
    · by_cases h1 : x₁ = 0
      · by_cases h2 : x₂ = 0
        · exact mk 1 0 (Or.inl one_ne_zero) (by simp [h0]) (by simp [h1]) (by simp [h2])
        · exact mk y₂ (-x₂) (Or.inr (neg_ne_zero.mpr h2)) (by linear_combination b)
            (by linear_combination c) (by ring)
      · exact mk y₁ (-x₁) (Or.inr (neg_ne_zero.mpr h1)) (by linear_combination a) (by ring)
          (by linear_combination -c)
    · exact mk y₀ (-x₀) (Or.inr (neg_ne_zero.mpr h0)) (by ring) (by linear_combination -a)
        (by linear_combination -b)
  · rintro ⟨r, s, hrs, hz⟩
    rw [lin] at hz
    obtain ⟨-, h0, h1, h2⟩ := F1_independent h hz
    have key : ∀ m : R, r * m = 0 → s * m = 0 → m = 0 := fun m hr hs =>
      hrs.elim (fun h => (mul_eq_zero.mp hr).resolve_left h)
        (fun h => (mul_eq_zero.mp hs).resolve_left h)
    refine ⟨sub_eq_zero.mp (key _ ?_ ?_), sub_eq_zero.mp (key _ ?_ ?_),
      sub_eq_zero.mp (key _ ?_ ?_)⟩
    · linear_combination y₁ * h0 - y₀ * h1
    · linear_combination x₀ * h1 - x₁ * h0
    · linear_combination y₂ * h0 - y₀ * h2
    · linear_combination x₀ * h2 - x₂ * h0
    · linear_combination y₂ * h1 - y₁ * h2
    · linear_combination x₁ * h2 - x₂ * h1

/-- Scaling both factors by `h ≠ 0` does not change whether they commute. -/
theorem commute_smul_iff [IsDomain R] {h : R} (hh : h ≠ 0) (X Y : M6 R) :
    Commute (h • X) (h • Y) ↔ Commute X Y := by
  simp only [commute_iff_eq, smul_mul_smul_comm]
  exact (smul_right_injective (M6 R) (mul_ne_zero hh hh)).eq_iff

/-- **The determinant criterion, the commuting pair, and the electromagnetic directions**, in the
left regular representation of the three-strand Hecke algebra over an integral domain, for
`h = q - q⁻¹` and `q² ≠ 1`. Here `u = q⁻¹`, `T₁ = heckeL0 h`, `T₂ = heckeL1 h` and
`T₁T₂⁻¹ = modelV h`. -/
theorem germ_commutator_determinant [IsDomain R] {q u h : R} (hqu : q * u = 1) (hq : q ^ 2 ≠ 1)
    (hh : h = q - u) :
    (heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h ≠ 0 ∧
      ∀ a b c a' b' c' : R,
        (h • probe h c a b 0) * (h • probe h c' a' b' 0) -
            (h • probe h c' a' b' 0) * (h • probe h c a b 0) =
          (h ^ 2 * (a * b' - a' * b)) • (heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h) ∧
        (Commute (h • probe h c a b 0) (h • probe h c' a' b' 0) ↔ a * b' = a' * b)) ∧
    (Commute (heckeL0 h * heckeL0 h) (heckeL1 h * heckeL0 h * heckeL0 h * heckeL1 h) ∧
      ∀ r s : R, r • (heckeL0 h * heckeL0 h) +
        s • (heckeL1 h * heckeL0 h * heckeL0 h * heckeL1 h) = 0 → r = 0 ∧ s = 0) ∧
    ∀ x₀ x₁ x₂ y₀ y₁ y₂ : R,
      Commute (h • probe h 0 x₀ x₁ x₂) (h • probe h 0 y₀ y₁ y₂) ↔
        ∃ r s : R, (r ≠ 0 ∨ s ≠ 0) ∧ r • probe h 0 x₀ x₁ x₂ + s • probe h 0 y₀ y₁ y₂ = 0 := by
  have h0 : h ≠ 0 := fun e => hq (by linear_combination q * (e - hh) + hqu)
  refine ⟨⟨fun hz => ?_, fun a b c a' b' c' => ⟨?_, ?_⟩⟩, ⟨?_, fun r s hz => ?_⟩, ?_⟩
  · exact one_ne_zero (commutators_independent (r := (1 : R)) (s := 0) (t := 0) h
      (by rw [hz]; simp)).1
  · rw [smul_mul_smul_comm, smul_mul_smul_comm]
    refine (smul_sub (h * h) _ _).symm.trans ?_
    rw [probe_commutator]
    simp only [mul_zero, zero_mul, sub_zero, zero_smul, add_zero, smul_smul]
    congr 1; ring
  · rw [commute_smul_iff h0, probes_commute_iff_minors]
    simp only [mul_zero, zero_mul, and_true]
    rw [mul_comm b a']
  · exact CommutingBraidPairs.jucysMurphy_commute (model_rel h).braid
  · exact jucysMurphy_independent h (fun x hx => (mul_eq_zero.mp hx).resolve_right h0) hz
  · intro x₀ x₁ x₂ y₀ y₁ y₂
    rw [commute_smul_iff h0, probes_commute_iff_dependent]

end QOU.HeckeH3Model
