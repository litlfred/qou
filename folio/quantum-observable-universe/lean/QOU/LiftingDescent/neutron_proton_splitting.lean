import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-!
# Neutron-proton mass splitting from the quark-ordering volumes (symbolic)

**Remark** `rem:neutron-proton-splitting`
(`mass-theory/neutron-proton-splitting.md`).

*The model neutron–proton splitting is*

```
  Δm := α · |Φ(udd) − Φ(uud)|
```

*where `Φ(uud)` and `Φ(udd)` are the traced volumes of the proton and neutron
quark orderings and `α` is the binding scale.*

Everything here is stated for **arbitrary** `α`, `Φ(uud)`, `Φ(udd)` in a
linearly ordered commutative ring: no measured or fitted number enters a
statement or a proof (owner ruling 2026-12-11, "Symbolic + remark
(Recommended)").  The evaluation at the aether value `q₀`
(`Φ(uud) ≈ −0.6149`, `Φ(udd) ≈ −0.8964`, `α = m_e·8G ≈ 3.7449`, model value
`≈ 1.054 MeV`) and its comparison with the CODATA splitting are in
`rem:neutron-proton-mass-splitting-comparison` (observations chapter).  The
previous version of this file pinned those decimals as class fields
(`NeutronProtonSplittingNumerics`) and proved `Δm = 3.7449 · 0.2815`; it is
kept byte-identical in the Recycle Bin at
`fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/lean/QOU/LiftingDescent/neutron_proton_splitting.lean`
(fsh-guts commit 7726067ad).

The main theorem was called `QOU.Torsion.neutron_proton_splitting`, the same
name as a different theorem in `knots-particles-confinement/categorical-neutron.lean`.
It is renamed `QOU.Torsion.neutron_proton_splitting_traced_volume`.

The traced volumes themselves (`Φ(K) = Σᵢ log|V̂ᵢ(K)|`) are built from the
quark words in `QOU.Transcendental.LiftingDescent.NeutronProtonSplittingWords`,
behind the transcendental boundary, since they take logarithms.  Its theorem
`neutron_proton_splitting_from_words` gives the splitting
`α · log[q²(q⁴+q²+2)(q⁴+1)/(q²+1)³]` for `q ≥ 1`.  The algebraic step it rests on,
the ordering `(q²+1)³ ≤ q²(q⁴+q²+2)(q⁴+1)` for `q ≥ 1` with equality only at
`q = 1`, is `splittingPolynomial_order` below, over any linearly ordered
commutative ring.  The symbolic lemma `neutron_proton_splitting_traced_volume`
takes the volumes as variables; the word-level theorem applies it.

-- Ref: [leitner2026] mass-theory/neutron-proton-splitting.md
-/

namespace QOU.Torsion

section Ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The model splitting `α · |Φ(udd) − Φ(uud)|` for a binding scale `α` and
    quark-ordering volumes `Φ(uud)`, `Φ(udd)`. -/
def splittingModel (α Φ_uud Φ_udd : R) : R :=
  α * |Φ_udd - Φ_uud|

/-- **Neutron-proton splitting from the traced volumes (symbolic).**
    For any binding scale `α ≥ 0` and any volumes with `Φ(udd) ≤ Φ(uud)`
    (the `dd` crossing carries more confinement energy), the model
    splitting is `α · (Φ(uud) − Φ(udd))`, it is non-negative, and it is
    strictly positive exactly when `α > 0` and the two volumes differ. -/
theorem neutron_proton_splitting_traced_volume (α Φ_uud Φ_udd : R)
    (hα : 0 ≤ α) (hΦ : Φ_udd ≤ Φ_uud) :
    splittingModel α Φ_uud Φ_udd = α * (Φ_uud - Φ_udd) ∧
    0 ≤ splittingModel α Φ_uud Φ_udd ∧
    (0 < splittingModel α Φ_uud Φ_udd ↔ 0 < α ∧ Φ_udd ≠ Φ_uud) := by
  have habs : |Φ_udd - Φ_uud| = Φ_uud - Φ_udd := by
    rw [abs_sub_comm]; exact abs_of_nonneg (sub_nonneg.mpr hΦ)
  have heq : splittingModel α Φ_uud Φ_udd = α * (Φ_uud - Φ_udd) := by
    rw [splittingModel, habs]
  refine ⟨heq, ?_, ?_⟩
  · rw [heq]; exact mul_nonneg hα (sub_nonneg.mpr hΦ)
  · rw [heq]
    constructor
    · intro h
      have hd : 0 ≤ Φ_uud - Φ_udd := sub_nonneg.mpr hΦ
      refine ⟨?_, ?_⟩
      · rcases hα.lt_or_eq with h' | h'
        · exact h'
        · rw [← h', zero_mul] at h; exact absurd h (lt_irrefl 0)
      · intro he; rw [he, sub_self, mul_zero] at h; exact absurd h (lt_irrefl 0)
    · rintro ⟨hα', hne⟩
      exact mul_pos hα' (sub_pos.mpr (lt_of_le_of_ne hΦ hne))

omit [IsStrictOrderedRing R] in
/-- The model splitting does not depend on the order of the two volumes. -/
theorem splittingModel_symm (α Φ_uud Φ_udd : R) :
    splittingModel α Φ_uud Φ_udd = splittingModel α Φ_udd Φ_uud := by
  simp only [splittingModel, abs_sub_comm]

end Ring

section PolynomialOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Ordering of the splitting polynomials.**  For `q ≥ 1` in a linearly ordered
    commutative ring, `(q² + 1)³ ≤ q²(q⁴ + q² + 2)(q⁴ + 1)`, with equality exactly
    at `q = 1`.  The cause is the factorisation
    `q²(q⁴+q²+2)(q⁴+1) − (q²+1)³ = (q²−1)(q⁸+2q⁶+4q⁴+2q²+1)`: the first factor is
    non-negative for `q ≥ 1` and vanishes only at `q = 1`, the second is positive.
    This is the algebraic content of `Φ(udd) ≤ Φ(uud)`. -/
theorem splittingPolynomial_order (q : R) (hq : 1 ≤ q) :
    (q ^ 2 + 1) ^ 3 ≤ q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) ∧
      ((q ^ 2 + 1) ^ 3 = q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) ↔ q = 1) := by
  have hfac : q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) - (q ^ 2 + 1) ^ 3 =
      (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) := by ring
  have hpoly : 0 < q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1 := by positivity
  have hq0 : 0 ≤ q := le_trans zero_le_one hq
  have hq2 : 0 ≤ q ^ 2 - 1 := by nlinarith
  refine ⟨?_, ?_⟩
  · have := mul_nonneg hq2 hpoly.le
    linarith
  · constructor
    · intro he
      have h0 : (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) = 0 := by
        rw [← hfac, he, sub_self]
      rcases mul_eq_zero.mp h0 with h | h
      · nlinarith
      · exact absurd h hpoly.ne'
    · rintro rfl
      ring

end PolynomialOrder

/-- Inputs for the neutron-proton splitting: the binding scale `α`, the
    proton/neutron quark-ordering volumes `Φ(uud)`, `Φ(udd)`, and the
    physical masses `m_p`, `m_n`.  All are free; no value is pinned. -/
class NeutronProtonSplittingContext where
  /-- Binding scale `α`. -/
  α : ℝ
  /-- Traced volume of the proton (uud) ordering. -/
  Φ_uud : ℝ
  /-- Traced volume of the neutron (udd) ordering. -/
  Φ_udd : ℝ
  /-- Proton rest mass. -/
  m_p : ℝ
  /-- Neutron rest mass. -/
  m_n : ℝ

/-- The framework-predicted neutron-proton mass difference
    (`α · |Φ(udd) − Φ(uud)|`). -/
noncomputable def predictedNeutronProtonSplitting [ctx : NeutronProtonSplittingContext] : ℝ :=
  splittingModel ctx.α ctx.Φ_uud ctx.Φ_udd

/-- **The exact-equality form is refutable as written**: the context never
    relates the masses to the volumes, so `∀ contexts` admits ones that
    disagree.  Kept as the reason the remark states the model value and
    puts the comparison with the measured splitting in a separate remark
    (bean qou-octr). -/
theorem neutron_proton_splitting_unconstrained_false :
    ¬ ∀ ctx : NeutronProtonSplittingContext,
        ctx.m_n - ctx.m_p = ctx.α * |ctx.Φ_udd - ctx.Φ_uud| := by
  intro h
  have := h { α := 0, Φ_uud := 0, Φ_udd := 0, m_p := 0, m_n := 1 }
  norm_num at this

end QOU.Torsion
