import QOU.Transcendental.MassTheory.ClosureNormalisationDefect
import Mathlib.Tactic
import QOU.Core.SpuriousClosureBinding

/-!
# SpuriousClosureBinding: the archimedean step

The algebraic part of this module lives in `QOU.Core.SpuriousClosureBinding` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `spuriousBinding_eq` (kept with it, because their statements or proofs are analytic or use it: `loopValue_gt_one`, `spuriousBinding_pos`, `spuriousPerNucleon_lt_log`, `spuriousPerNucleon_mono`, `closureNorm_absorb`, `freeEnergy_absorb`, `spuriousBinding_absorbed_eq_zero`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 spuriousBinding_eq
-/
namespace QOU.Mass.SpuriousClosureBinding

open QOU.Mass.ArchimedeanTraceBridge QOU.Mass.ClosureNormalisationDefect

variable {ι : Type*}

/-- **A non-interacting assembly registers binding `m · log δ`.** The left-hand side is the
mass-deficit binding — sum over isolated components minus the assembled value — for an assembly whose
*only* difference from its parts is the closure normalisation. It is not zero. -/
theorem spuriousBinding_eq {δ : ℝ} (hδ : 0 < δ) (s : Finset ι) (k : ι → ℕ)
    {t : ι → ℝ} (ht : ∀ i ∈ s, 0 < t i) (m : ℕ) :
    (∑ i ∈ s, freeEnergy (closureNorm δ (k i) (t i)))
        - freeEnergy (closureNorm δ ((∑ i ∈ s, k i) + m) (∏ i ∈ s, t i))
      = m * Real.log δ := by
  rw [freeEnergy_closureNorm_assemble hδ s k ht m]
  ring

/-- **The substrate loop value exceeds one.** For `q > 1`, `δ = q + q⁻¹ > 1`. `loopValue_ne_one`
gives only `≠ 1`; the strict inequality is what pins the SIGN of the artefact below. -/
theorem loopValue_gt_one {q : ℝ} (hq : 1 < q) : 1 < loopValue q := by
  have hq0 : (0:ℝ) < q := lt_trans one_pos hq
  have hinv : 0 < q⁻¹ := inv_pos.mpr hq0
  unfold loopValue
  linarith

/-- **The artefact always has the sign of binding.** For `δ > 1` and at least one joining, the
spurious term is strictly positive — it can never present as anti-binding, so a sign check cannot
detect it. -/
theorem spuriousBinding_pos {δ : ℝ} (hδ : 1 < δ) {m : ℕ} (hm : 0 < m) :
    0 < (m : ℝ) * Real.log δ := by
  have hlog : 0 < Real.log δ := Real.log_pos hδ
  have hm' : (0:ℝ) < (m : ℝ) := by exact_mod_cast hm
  exact mul_pos hm' hlog

/-- **Per component the artefact is bounded by `log δ` and never reaches it.** For an `m+1`-component
assembly the spurious binding per component is `m·log δ/(m+1) < log δ`. -/
theorem spuriousPerNucleon_lt_log {δ : ℝ} (hδ : 1 < δ) (m : ℕ) :
    (m : ℝ) * Real.log δ / ((m : ℝ) + 1) < Real.log δ := by
  have hlog : 0 < Real.log δ := Real.log_pos hδ
  have hpos : (0:ℝ) < (m : ℝ) + 1 := by positivity
  rw [div_lt_iff₀ hpos]
  nlinarith

/-- **It does not vanish in the large-assembly limit — it saturates.** The per-component artefact is
monotone increasing in the component count, so it approaches the constant `log δ` from below rather
than washing out. A constant per-nucleon offset is exactly the shape of a plateau, which is why this
is worth stating rather than dismissing as small. -/
theorem spuriousPerNucleon_mono {δ : ℝ} (hδ : 1 < δ) (m : ℕ) :
    (m : ℝ) * Real.log δ / ((m : ℝ) + 1)
      ≤ ((m : ℝ) + 1) * Real.log δ / (((m : ℝ) + 1) + 1) := by
  have hlog : 0 < Real.log δ := Real.log_pos hδ
  have h1 : (0:ℝ) < (m : ℝ) + 1 := by positivity
  have h2 : (0:ℝ) < ((m : ℝ) + 1) + 1 := by positivity
  rw [div_le_div_iff₀ h1 h2]
  nlinarith

/-- **Absorbing the closure normalisation.** Multiplying by `δ^{level}` — the `d^{level}` slot of
`MarkovMoves.normFactor` with `d = δ` — recovers the unnormalised trace exactly. -/
theorem closureNorm_absorb {δ : ℝ} (hδ : δ ≠ 0) (k : ℕ) (t : ℝ) :
    δ ^ k * closureNorm δ k t = t := by
  unfold closureNorm
  field_simp

/-- The free energy of the absorbed amplitude is that of the bare trace. -/
theorem freeEnergy_absorb {δ : ℝ} (hδ : δ ≠ 0) (k : ℕ) (t : ℝ) :
    freeEnergy (δ ^ k * closureNorm δ k t) = freeEnergy t := by
  rw [closureNorm_absorb hδ]

/-- **With the level factor restored, the spurious binding is exactly zero.** The same
non-interacting assembly that registered `m · log δ` in `spuriousBinding_eq` registers nothing once
the `δ^{level}` normalisation is applied. So the artefact is a defect of the *unnormalised*
convention, not of the physics — and the fix is the normalisation the framework already uses for the
writhe. -/
theorem spuriousBinding_absorbed_eq_zero {δ : ℝ} (hδ : δ ≠ 0) (s : Finset ι) (k : ι → ℕ)
    {t : ι → ℝ} (ht : ∀ i ∈ s, 0 < t i) (m : ℕ) :
    (∑ i ∈ s, freeEnergy (δ ^ (k i) * closureNorm δ (k i) (t i)))
        - freeEnergy (δ ^ ((∑ i ∈ s, k i) + m)
            * closureNorm δ ((∑ i ∈ s, k i) + m) (∏ i ∈ s, t i))
      = 0 := by
  have hl : ∀ i ∈ s, freeEnergy (δ ^ (k i) * closureNorm δ (k i) (t i)) = freeEnergy (t i) :=
    fun i _ => freeEnergy_absorb hδ (k i) (t i)
  rw [Finset.sum_congr rfl hl, closureNorm_absorb hδ]
  unfold freeEnergy
  rw [Real.log_prod s t (fun i hi => ne_of_gt (ht i hi))]
  ring

end QOU.Mass.SpuriousClosureBinding
