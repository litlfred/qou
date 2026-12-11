import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.MassTheory.PhysicsProofGapsClosure
import QOU.LiftingDescent.neutron_proton_splitting

/-!
# Neutron-proton splitting from the quark words (the logarithm step)

**Remark** `rem:neutron-proton-splitting` (`mass-theory/neutron-proton-splitting.md`).

The traced volumes are built from the quark words, not taken as parameters.  The
convention-D transfer-matrix calculus of `QOU.MassTheory.PhysicsProofGapsClosure`
§1 gives, for each of the two Hecke generators, a cleared `2 × 2` transfer
matrix of the quark word (`uud` = proton, `udd` = neutron; generator 0 pairs the
first strand with each later strand, generator 1 pairs the last two).  The
per-generator traced volume is `V̂ᵢ = z · Mᵢ[1,0] + Mᵢ[1,1]` at the canonical
Markov parameter `z = q³/(q² + 1)`, with the clearing constant (`4` for the
two-crossing generator 0, `2` for generator 1) divided back out, and the traced
volume of the word is `Φ = Σᵢ log |V̂ᵢ|`.  Everything is a function of `q`; no
evaluated or measured number enters.

The splitting takes logarithms, so this module sits behind the transcendental
boundary.  Everything algebraic it rests on is ring-level and lives outside:
the cleared closed forms and the factorisation
`q²(q⁴+q²+2)(q⁴+1) − (q²+1)³ = (q²−1)(q⁸+2q⁶+4q⁴+2q²+1)`
(`conventionD_quark_traced_volumes_closed_form`), the ordering of the two
polynomials (`QOU.Torsion.splittingPolynomial_order`, any linearly ordered
commutative ring) and the symbolic splitting
(`QOU.Torsion.neutron_proton_splitting_traced_volume`).  The one archimedean
statement is `neutron_proton_splitting_from_words`; the closed forms
`Φ(uud) = log[(q⁴+q²+2)(q⁴+1)/(4q(q²+1)²)]`, `Φ(udd) = log[(q²+1)/(4q³)]` and
their difference are steps of its proof.
-/

namespace QOU.Torsion

open QOU.MassTheory.PhysicsProofGapsClosure

/-- `h = q − q⁻¹`. -/
noncomputable def heckeH (q : ℝ) : ℝ := q - q⁻¹

/-- The per-generator traced volume `V̂ = (z · M[1,0] + M[1,1]) / c` of a cleared
    transfer matrix `M = c · T` at `z = q³/(q² + 1)`. -/
noncomputable def genTracedVol (q c : ℝ) (M : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  clearedTracedVol (q ^ 3) (q ^ 2 + 1) M / (c * (q ^ 2 + 1))

/-- Traced volume of the proton word `uud`: `Φ(uud) = log|V̂₀(uud)| + log|V̂₁(uud)|`. -/
noncomputable def tracedVolumeUud (q : ℝ) : ℝ :=
  Real.log |genTracedVol q 4 (fourM0Uud (heckeH q))| +
    Real.log |genTracedVol q 2 (twoM1Uud (heckeH q))|

/-- Traced volume of the neutron word `udd`: `Φ(udd) = log|V̂₀(udd)| + log|V̂₁(udd)|`. -/
noncomputable def tracedVolumeUdd (q : ℝ) : ℝ :=
  Real.log |genTracedVol q 4 (fourM0Udd (heckeH q))| +
    Real.log |genTracedVol q 2 (twoM1Udd (heckeH q))|

/-- **Neutron–proton splitting from the quark words.**  With the traced volumes
    built from `uud` and `udd` at `z = q³/(q² + 1)`, for any binding scale
    `α ≥ 0` and any `q ≥ 1` the model splitting is
    `α · log[q²(q⁴+q²+2)(q⁴+1)/(q²+1)³]`, it is non-negative, and it is strictly
    positive exactly when `α > 0` and `q > 1`.  No value of `q` or `α` is fixed.

    Proof outline: the ring-level closed forms give
    `Φ(uud) = log[(q⁴+q²+2)(q⁴+1)/(4q(q²+1)²)]` and `Φ(udd) = log[(q²+1)/(4q³)]`,
    so `Φ(uud) − Φ(udd) = log N/D` with `N = q²(q⁴+q²+2)(q⁴+1)`, `D = (q²+1)³`.
    By `splittingPolynomial_order`, `D ≤ N` with equality only at `q = 1`, so
    `Φ(udd) ≤ Φ(uud)` with equality only at `q = 1`, and the symbolic splitting
    lemma finishes. -/
theorem neutron_proton_splitting_from_words (α q : ℝ) (hα : 0 ≤ α) (hq : 1 ≤ q) :
    splittingModel α (tracedVolumeUud q) (tracedVolumeUdd q) =
        α * Real.log (q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3) ∧
      0 ≤ splittingModel α (tracedVolumeUud q) (tracedVolumeUdd q) ∧
      (0 < splittingModel α (tracedVolumeUud q) (tracedVolumeUdd q) ↔ 0 < α ∧ 1 < q) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hq1 : (0 : ℝ) < q ^ 2 + 1 := by positivity
  have hrel : q * heckeH q = q ^ 2 - 1 := by unfold heckeH; field_simp
  obtain ⟨-, h2, h3, h4, h5, -⟩ := conventionD_quark_traced_volumes_closed_form q (heckeH q) hrel
  -- closed form of Φ(uud)
  have eUud : tracedVolumeUud q =
      Real.log ((q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (4 * q * (q ^ 2 + 1) ^ 2)) := by
    have e0 : genTracedVol q 4 (fourM0Uud (heckeH q)) =
        (q ^ 4 + q ^ 2 + 2) / (2 * (q ^ 2 + 1)) := by
      unfold genTracedVol; rw [h2]; field_simp; ring
    have e1 : genTracedVol q 2 (twoM1Uud (heckeH q)) = (q ^ 4 + 1) / (2 * q * (q ^ 2 + 1)) := by
      unfold genTracedVol
      have : clearedTracedVol (q ^ 3) (q ^ 2 + 1) (twoM1Uud (heckeH q)) = (q ^ 4 + 1) / q := by
        field_simp; linarith
      rw [this]; field_simp
    unfold tracedVolumeUud
    rw [e0, e1, Real.log_abs, Real.log_abs, ← Real.log_mul (by positivity) (by positivity)]
    congr 1; field_simp; ring
  -- closed form of Φ(udd)
  have eUdd : tracedVolumeUdd q = Real.log ((q ^ 2 + 1) / (4 * q ^ 3)) := by
    have e0 : genTracedVol q 4 (fourM0Udd (heckeH q)) = (q ^ 2 + 1) ^ 2 / (4 * q ^ 2) := by
      unfold genTracedVol
      have : clearedTracedVol (q ^ 3) (q ^ 2 + 1) (fourM0Udd (heckeH q)) =
          (q ^ 2 + 1) ^ 3 / q ^ 2 := by
        field_simp; linarith
      rw [this]; field_simp
    have e1 : genTracedVol q 2 (twoM1Udd (heckeH q)) = 1 / (q * (q ^ 2 + 1)) := by
      unfold genTracedVol
      have : clearedTracedVol (q ^ 3) (q ^ 2 + 1) (twoM1Udd (heckeH q)) = 2 / q := by
        field_simp; linarith
      rw [this]; field_simp
    unfold tracedVolumeUdd
    rw [e0, e1, Real.log_abs, Real.log_abs, ← Real.log_mul (by positivity) (by positivity)]
    congr 1; field_simp
  -- the difference
  have hden : (0 : ℝ) < (q ^ 2 + 1) ^ 3 := by positivity
  have hsub : tracedVolumeUud q - tracedVolumeUdd q =
      Real.log (q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3) := by
    rw [eUud, eUdd, ← Real.log_div (by positivity) (by positivity)]
    congr 1; field_simp
  -- the ordering, from the ring-level polynomial ordering
  obtain ⟨hple, hpeq⟩ := splittingPolynomial_order q hq
  have hratio : 1 ≤ q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3 := by
    rw [le_div_iff₀ hden]; linarith
  have hle : tracedVolumeUdd q ≤ tracedVolumeUud q := by
    have := Real.log_nonneg hratio; linarith
  have hiff : tracedVolumeUdd q = tracedVolumeUud q ↔ q = 1 := by
    constructor
    · intro he
      have h0 : Real.log (q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3) = 0 := by
        rw [← hsub, he, sub_self]
      have h1 := Real.eq_one_of_pos_of_log_eq_zero (by positivity) h0
      rw [div_eq_one_iff_eq hden.ne'] at h1
      exact hpeq.mp h1.symm
    · rintro rfl
      rw [eUdd, eUud]; norm_num
  obtain ⟨heq, hnn, hpos⟩ := neutron_proton_splitting_traced_volume α _ _ hα hle
  refine ⟨by rw [heq, hsub], hnn, ?_⟩
  rw [hpos]
  constructor
  · rintro ⟨ha, hne⟩
    refine ⟨ha, lt_of_le_of_ne hq ?_⟩
    intro h1; exact hne (hiff.mpr h1.symm)
  · rintro ⟨ha, hq1⟩
    exact ⟨ha, fun he => absurd (hiff.mp he) (ne_of_gt hq1)⟩

end QOU.Torsion
