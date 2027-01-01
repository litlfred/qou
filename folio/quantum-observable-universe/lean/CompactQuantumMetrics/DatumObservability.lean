import CompactQuantumMetrics.DatumUniverse
import CompactQuantumMetrics.OqSLCosemisimple

/-!
# The axioms W0 and W1 for the quantum universe of a datum

Over a field, `O_q(SL_k)` has an invariant integral if no `1 + q² + ⋯ + q^(2(m-1))`, `m ≥ 1`, is zero, and it detects every
element (`OqSLCosemisimple`). So the axioms W0 (antiparticles) and W1 (detectability) of
`def:quantum-observable-universe` hold:

* `slRibbon_observability`: for the comodules of `O_q(SL_k)`, every `k ≥ 1`;
* `UniverseDatum.observability_of_isField`: for the quantum universe of every datum;
* `UniverseDatum.flat_of_isField`: the condition of `UniverseDatum.separated` holds over a field;
* `observability_unitDatum`: for the datum of one unit `s`, if no positive power of `s` is `1`.

The crossing needs a unit `r` with `r ^ k * q = 1`. It is part of the datum. The values `q = 1` and `q = -1` are allowed in
characteristic zero (`qIntNeZero_neg_one`).
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open QOU.AlgebraicSubstrate.OqMat QOU.Core.FunctorialModels

universe u

namespace QOU.QuantumUniverse

section Strand

variable {K : Type u} [CommRing K]

/-- No `q`-integer is zero at `q = -1` in characteristic zero. -/
theorem qIntNeZero_neg_one [CharZero K] : QIntNeZero (-1 : Kˣ) := fun m hm => by
  simpa using Nat.one_le_iff_ne_zero.1 hm

/-- **W0 and W1 for the comodules of `O_q(SL_k)`**, every `k ≥ 1`, over a field. -/
theorem slRibbon_observability (hK : IsField K) (q r : Kˣ) {k : ℕ} (hk : 1 ≤ k) (h : QIntNeZero q)
    (hr : (r : K) ^ k * q = 1) : Observability (slRibbon q r hr).model := by
  obtain ⟨φ, hφ, -⟩ := existsUnique_isIntegral hK h hk
  exact (slRibbon q r hr).observability (h := φ) ⟨hφ.left, hφ.right⟩
    fun _ ha => eq_zero_of_integral_of_isField hK hφ (Or.inl ha)

end Strand

variable {K : Type u} [CommRing K]

theorem UniverseDatum.flat_of_isField (hK : IsField K) (D : UniverseDatum K) : D.Flat := fun j =>
  have := MathlibExt.HopfIntegral.free_of_isField hK (OqSL K (D.strand j).q (D.strand j).k)
  inferInstance

/-- **W0 and W1 for the quantum universe of a datum**, over a field: it is a model of a quantum observable universe, apart
from causal chirality descent, if no `1 + q² + ⋯ + q^(2(m-1))`, `m ≥ 1`, is zero for the unit `q` of a strand. -/
theorem UniverseDatum.observability_of_isField (hK : IsField K) (D : UniverseDatum K)
    (h : ∀ j, QIntNeZero (D.strand j).q) : Observability D.model := by
  have hk : ∀ j, 1 ≤ (D.strand j).k := fun j => one_le_two.trans (D.strand j).two_le
  choose φ hφ _ using fun j => existsUnique_isIntegral hK (h j) (hk j)
  exact D.observability (fun _ => MathlibExt.HopfIntegral.free_of_isField hK _) φ (fun j => ⟨(hφ j).left, (hφ j).right⟩)
    fun j _ ha => eq_zero_of_integral_of_isField hK (hφ j) (Or.inl ha)

/-- The unit `q = s ^ k` of `unitStrand` meets the condition, if no positive power of `s` is `1`. -/
theorem qIntNeZero_unitStrand (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {k : ℕ} (hk : 2 ≤ k) :
    QIntNeZero (unitStrand s k hk).q := qIntNeZero_of_pow_ne_one fun m hm => by
  change (((s ^ k : Kˣ) : K) ^ 2) ^ m ≠ 1
  rw [Units.val_pow_eq_pow_val, ← pow_mul, ← pow_mul]
  exact hs _ (Nat.mul_pos (two_pos.trans_le hk) (Nat.mul_pos two_pos hm))

/-- **W0 and W1 for the datum of one unit**, for strands of any degrees. -/
theorem observability_unitDatum (hK : IsField K) (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {n : ℕ}
    (k : Fin n → ℕ) (hk : ∀ j, 2 ≤ k j) : Observability (unitDatum s k hk).model :=
  UniverseDatum.observability_of_isField hK _ fun j => qIntNeZero_unitStrand s hs (hk j)

end QOU.QuantumUniverse
