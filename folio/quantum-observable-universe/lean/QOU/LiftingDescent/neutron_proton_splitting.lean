import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.MassTheory.PhysicsProofGapsClosure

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

The traced volumes themselves (`Φ(K) = Σᵢ log|V̂ᵢ(K)|`) are constructed from
the quark words in §"The traced volumes from the quark words" (added
2026-12-11), from the ring-level transfer-matrix closed forms of
`QOU.MassTheory.PhysicsProofGapsClosure` §1: `tracedVolumeUud`,
`tracedVolumeUdd`, their closed forms, the ordering `Φ(udd) ≤ Φ(uud)` for
`q ≥ 1` with equality only at `q = 1` (`tracedVolume_order`), and the splitting
`α · log[q²(q⁴+q²+2)(q⁴+1)/(q²+1)³]` (`neutron_proton_splitting_from_words`).
The symbolic lemma `neutron_proton_splitting_traced_volume` above still takes
the volumes as variables; the word-level theorem applies it.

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

/-! ## The traced volumes from the quark words (added 2026-12-11)

The volumes are now built from the words, not taken as parameters.  The
convention-D transfer-matrix calculus of `QOU.MassTheory.PhysicsProofGapsClosure`
§1 gives, for each of the two Hecke generators, a cleared `2 × 2` transfer
matrix of the quark word (`uud` = proton, `udd` = neutron; generator 0 pairs the
first strand with each later strand, generator 1 pairs the last two).  The
per-generator traced volume is `V̂ᵢ = z · Mᵢ[1,0] + Mᵢ[1,1]` at the canonical
Markov parameter `z = q³/(q² + 1)`, with the clearing constant (`4` for the
two-crossing generator 0, `2` for generator 1) divided back out, and the traced
volume of the word is `Φ = Σᵢ log |V̂ᵢ|`.  Everything is a function of `q`; no
evaluated or measured number enters.  The splitting is archimedean (it takes
logarithms), so this section is over `ℝ`; the closed forms it rests on are the
ring-level identities of `conventionD_quark_traced_volumes_closed_form`. -/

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

private lemma heckeH_rel {q : ℝ} (hq : q ≠ 0) : q * heckeH q = q ^ 2 - 1 := by
  unfold heckeH; field_simp

/-- **Closed form of `Φ(uud)`** for `q > 0`:
    `Φ(uud) = log[(q⁴ + q² + 2)(q⁴ + 1) / (4q(q² + 1)²)]`. -/
theorem tracedVolumeUud_eq {q : ℝ} (hq : 0 < q) :
    tracedVolumeUud q =
      Real.log ((q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (4 * q * (q ^ 2 + 1) ^ 2)) := by
  obtain ⟨-, h2, h3, -, -, -⟩ :=
    conventionD_quark_traced_volumes_closed_form q (heckeH q) (heckeH_rel hq.ne')
  have hq1 : (0 : ℝ) < q ^ 2 + 1 := by positivity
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

/-- **Closed form of `Φ(udd)`** for `q > 0`: `Φ(udd) = log[(q² + 1) / (4q³)]`. -/
theorem tracedVolumeUdd_eq {q : ℝ} (hq : 0 < q) :
    tracedVolumeUdd q = Real.log ((q ^ 2 + 1) / (4 * q ^ 3)) := by
  obtain ⟨-, -, -, h4, h5, -⟩ :=
    conventionD_quark_traced_volumes_closed_form q (heckeH q) (heckeH_rel hq.ne')
  have hq1 : (0 : ℝ) < q ^ 2 + 1 := by positivity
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

/-- **The volume difference.**  For `q > 0`,
    `Φ(uud) − Φ(udd) = log[q²(q⁴ + q² + 2)(q⁴ + 1) / (q² + 1)³]`. -/
theorem tracedVolume_sub {q : ℝ} (hq : 0 < q) :
    tracedVolumeUud q - tracedVolumeUdd q =
      Real.log (q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3) := by
  rw [tracedVolumeUud_eq hq, tracedVolumeUdd_eq hq, ← Real.log_div (by positivity) (by positivity)]
  congr 1; field_simp

/-- **Ordering of the traced volumes, from the words.**  At `q = 1` the two
    volumes are equal (isospin symmetry), and for every `q > 1` the neutron
    volume is strictly below the proton volume: `Φ(udd) < Φ(uud)`.  The cause
    is the factorisation
    `q²(q⁴+q²+2)(q⁴+1) − (q²+1)³ = (q²−1)(q⁸+2q⁶+4q⁴+2q²+1)`. -/
theorem tracedVolume_order (q : ℝ) (hq : 1 ≤ q) :
    tracedVolumeUdd q ≤ tracedVolumeUud q ∧
      (tracedVolumeUdd q = tracedVolumeUud q ↔ q = 1) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hden : (0 : ℝ) < (q ^ 2 + 1) ^ 3 := by positivity
  have hfac : q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) - (q ^ 2 + 1) ^ 3 =
      (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) := by ring
  have hpoly : 0 < q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1 := by positivity
  have hsub := tracedVolume_sub hq0
  have hq2 : 0 ≤ q ^ 2 - 1 := by nlinarith
  -- the ratio is at least 1
  have hratio : 1 ≤ q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3 := by
    rw [le_div_iff₀ hden]; nlinarith [mul_nonneg hq2 hpoly.le]
  refine ⟨?_, ?_⟩
  · have := Real.log_nonneg hratio
    linarith
  · constructor
    · intro he
      have h0 : Real.log (q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3) = 0 := by
        linarith
      have hpos : 0 < q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3 := by
        positivity
      have h1 := Real.eq_one_of_pos_of_log_eq_zero hpos h0
      rw [div_eq_one_iff_eq hden.ne'] at h1
      have h2 : (q ^ 2 - 1) * (q ^ 8 + 2 * q ^ 6 + 4 * q ^ 4 + 2 * q ^ 2 + 1) = 0 := by
        linarith
      rcases mul_eq_zero.mp h2 with h | h
      · nlinarith
      · linarith
    · rintro rfl
      rw [tracedVolumeUdd_eq one_pos, tracedVolumeUud_eq one_pos]; norm_num

/-- **Neutron–proton splitting from the quark words.**  With the traced volumes
    built from `uud` and `udd` at `z = q³/(q² + 1)`, for any binding scale
    `α ≥ 0` and any `q ≥ 1` the model splitting is
    `α · log[q²(q⁴+q²+2)(q⁴+1)/(q²+1)³]`, it is non-negative, and it is strictly
    positive exactly when `α > 0` and `q > 1`.  No value of `q` or `α` is fixed. -/
theorem neutron_proton_splitting_from_words (α q : ℝ) (hα : 0 ≤ α) (hq : 1 ≤ q) :
    splittingModel α (tracedVolumeUud q) (tracedVolumeUdd q) =
        α * Real.log (q ^ 2 * (q ^ 4 + q ^ 2 + 2) * (q ^ 4 + 1) / (q ^ 2 + 1) ^ 3) ∧
      0 ≤ splittingModel α (tracedVolumeUud q) (tracedVolumeUdd q) ∧
      (0 < splittingModel α (tracedVolumeUud q) (tracedVolumeUdd q) ↔ 0 < α ∧ 1 < q) := by
  obtain ⟨hle, hiff⟩ := tracedVolume_order q hq
  obtain ⟨heq, hnn, hpos⟩ := neutron_proton_splitting_traced_volume α _ _ hα hle
  refine ⟨by rw [heq, tracedVolume_sub (lt_of_lt_of_le one_pos hq)], hnn, ?_⟩
  rw [hpos]
  constructor
  · rintro ⟨ha, hne⟩
    refine ⟨ha, lt_of_le_of_ne hq ?_⟩
    intro h1; exact hne (hiff.mpr h1.symm)
  · rintro ⟨ha, hq1⟩
    exact ⟨ha, fun he => absurd (hiff.mp he) (ne_of_gt hq1)⟩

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
