/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BringA4SeesawPMNSAudit

set_option autoImplicit false

/-!
# The full-twist Majorana condensate and its scale premise

Owner card 2026-12-18 ("Hecke H2, keep Majorana"): the neutrino's lepton number is read in
the two-strand Hecke quotient `H₂ = R[g]/(g² - h g - 1)`, `h = q - q⁻¹`, where framing is not a
grading (`BringA4SeesawPMNSAudit.no_framing_projector`). The `B - L` condensate of clause 1 of
`ident:bring-a4-seesaw-pmns-weinberg-lock` is the full twist `Δ² = σ₁² = g²` (framing `+2`,
central), whose traced pairing is nonzero (`BringA4SeesawPMNSAudit.majorana_pairing_trace`).
The Majorana mass scale `M_R` is a named premise, recorded here as the class
`MajoranaCondensateScalePremise`, which has no instance.

This file also records why `H₂` cannot supply that scale by itself (§2):

* `full_twist_eigen_plus`, `full_twist_eigen_minus`: on the two eigenlines `g + q⁻¹` and
  `g - q` of `g`, the full twist acts by `q²` and `q⁻²` (the `n = 2` case of the full-twist
  eigenvalue `q^{2·content(λ)}` on the Specht module `S^λ`, Elias–Hogancamp).
* `full_twist_pow_eigen_plus`, `full_twist_pow_eigen_minus`: `Δ^{2m}` acts by `q^{2m}`, `q^{-2m}`.
* `twist_eigen_majorana_no_hierarchy`: if `M_R` is the twist eigenvalue times the Dirac mass,
  the seesaw gives `λ · m_ν = m_D`: the light mass is the Dirac mass up to a factor `q^{±2}`,
  so the twist alone produces no seesaw hierarchy.
* `seesaw_scale_exponent_free`: when `q² - 1` and the reference scale `M_Z` are units, every
  exponent `k` has a solution of the scale premise together with the cleared seesaw, so no
  identity among `q`, the premise and the seesaw fixes `k`; it is an input.

Ring-first, no fractions, no measured values.

## References

- [elias-hogancamp-full-twists] B. Elias, M. Hogancamp, *Categorical diagonalization of full twists*,
  arXiv:1801.00191 (full twist acts on `S^λ` by `v^{2 x(λ)}`, `x(λ)` the total content)
- [minkowski1977] type-I seesaw
- [leitner2026] `ident:bring-a4-seesaw-pmns-weinberg-lock`, `conj:majorana-condensate-scale`
-/

namespace QOU.StandardModel.MajoranaCondensateScale

open QOU.StandardModel.BringA4SeesawPMNSAudit

/-! ## §1. The scale premise (no instance) -/

/-- **Premise (Majorana scale of the full-twist condensate), `conj:majorana-condensate-scale`.**
The Majorana mass `MR` carried by the full-twist condensate `Δ² = σ₁²` is the electroweak
reference scale `MZ` divided by the `k`-th power of `r = q² - 1`. Nothing in the corpus
derives `k`; the comparison remark uses `k = 14` as a fit (owner ruling 2026-12-15). No instance
is provided: supplying one with `k` fixed by ring data is the open derivation. -/
class MajoranaCondensateScalePremise (R : Type*) [CommRing R] (q MZ MR : R) (k : ℕ) : Prop where
  /-- Cleared scale relation `MR · (q² - 1)^k = MZ`. -/
  scale_lock : MR * (q ^ 2 - 1) ^ k = MZ

/-- Under the premise, each cleared type-I seesaw relation `MR · mν = mD²` becomes a relation
with the reference scale: `MZ · mν = mD² · (q² - 1)^k`. -/
theorem seesaw_under_scale_premise {R : Type*} [CommRing R] (q MZ MR mD mNu : R) (k : ℕ)
    [hP : MajoranaCondensateScalePremise R q MZ MR k] (hs : MR * mNu = mD ^ 2) :
    MZ * mNu = mD ^ 2 * (q ^ 2 - 1) ^ k := by
  rw [← hP.scale_lock, ← hs]
  ring

/-! ## §2. Why `H₂` alone does not fix the scale -/

/-- The full twist `g² = (1, h)` in `H₂`. -/
theorem full_twist_coords {R : Type*} [CommRing R] (h : R) :
    hecke2Mul h (0, 1) (0, 1) = (1, h) := by
  simp only [hecke2Mul, Prod.mk.injEq]
  constructor <;> ring

/-- The full twist `g²` acts on the eigenline `g + q⁻¹ = (qi, 1)` of `g` by `q²`. -/
theorem full_twist_eigen_plus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    hecke2Mul (q - qi) (hecke2Mul (q - qi) (0, 1) (0, 1)) (qi, 1) = (q ^ 2 * qi, q ^ 2) := by
  simp only [hecke2Mul, Prod.mk.injEq]
  constructor
  · linear_combination (-q) * hq
  · linear_combination (-1 : R) * hq

/-- The full twist `g²` acts on the eigenline `g - q = (-q, 1)` of `g` by `q⁻² = qi²`. -/
theorem full_twist_eigen_minus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    hecke2Mul (q - qi) (hecke2Mul (q - qi) (0, 1) (0, 1)) (-q, 1) = (qi ^ 2 * (-q), qi ^ 2) := by
  simp only [hecke2Mul, Prod.mk.injEq]
  constructor
  · linear_combination qi * hq
  · linear_combination (-1 : R) * hq

/-- Left multiplication in `H₂` commutes with scalars. -/
theorem hecke2Mul_smul_right {R : Type*} [CommRing R] (h c : R) (x y : R × R) :
    hecke2Mul h x (c * y.1, c * y.2) = (c * (hecke2Mul h x y).1, c * (hecke2Mul h x y).2) := by
  simp only [hecke2Mul, Prod.mk.injEq]
  constructor <;> ring

/-- `Δ^{2m}` acts on the eigenline `(qi, 1)` by `q^{2m}`. -/
theorem full_twist_pow_eigen_plus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1)
    (m : ℕ) :
    (fun x => hecke2Mul (q - qi) (hecke2Mul (q - qi) (0, 1) (0, 1)) x)^[m] (qi, 1) =
      (q ^ (2 * m) * qi, q ^ (2 * m)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih]
    have e := hecke2Mul_smul_right (q - qi) (q ^ (2 * m))
      (hecke2Mul (q - qi) (0, 1) (0, 1)) (qi, 1)
    simp only [mul_one] at e
    rw [e, full_twist_eigen_plus q qi hq]
    simp only [Prod.mk.injEq]
    constructor <;> ring

/-- `Δ^{2m}` acts on the eigenline `(-q, 1)` by `q^{-2m} = qi^{2m}`. -/
theorem full_twist_pow_eigen_minus {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1)
    (m : ℕ) :
    (fun x => hecke2Mul (q - qi) (hecke2Mul (q - qi) (0, 1) (0, 1)) x)^[m] (-q, 1) =
      (qi ^ (2 * m) * (-q), qi ^ (2 * m)) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih]
    have e := hecke2Mul_smul_right (q - qi) (qi ^ (2 * m))
      (hecke2Mul (q - qi) (0, 1) (0, 1)) (-q, 1)
    simp only [mul_one] at e
    rw [e, full_twist_eigen_minus q qi hq]
    simp only [Prod.mk.injEq]
    constructor <;> ring

/-- **No hierarchy from the twist alone.** If the Majorana mass is a full-twist eigenvalue
(`q²` or `q⁻² = qi²`) times the Dirac mass, the cleared seesaw `MR · mν = mD²` gives
`λ · mν = mD`: the light mass equals the Dirac mass up to the factor `q^{±2}`. -/
theorem twist_eigen_majorana_no_hierarchy {R : Type*} [CommRing R] (q qi MR mD mNu : R)
    (hreg : IsLeftRegular mD) (hlam : MR = q ^ 2 * mD ∨ MR = qi ^ 2 * mD)
    (hs : MR * mNu = mD ^ 2) :
    q ^ 2 * mNu = mD ∨ qi ^ 2 * mNu = mD := by
  rcases hlam with h | h
  · left
    apply hreg
    show mD * (q ^ 2 * mNu) = mD * mD
    rw [h] at hs
    linear_combination hs
  · right
    apply hreg
    show mD * (qi ^ 2 * mNu) = mD * mD
    rw [h] at hs
    linear_combination hs

/-- **The exponent `k` is not fixed by ring data.** Let `r = q² - 1` be a unit (`r · ri = 1`)
and the reference scale `MZ` a unit (`MZ · MZi = 1`). For every exponent `k` and every Dirac
mass `mD` there is a solution of the scale premise at `k` together with the cleared seesaw:
`MR = MZ · ri^k`, `mν = mD² · r^k · MZi`. So no identity among `q`, the premise and the seesaw
selects `k`; a derivation of `k` needs structure beyond these. -/
theorem seesaw_scale_exponent_free {R : Type*} [CommRing R] (q ri MZ MZi mD : R)
    (hr : (q ^ 2 - 1) * ri = 1) (hZ : MZ * MZi = 1) (k : ℕ) :
    MajoranaCondensateScalePremise R q MZ (MZ * ri ^ k) k ∧
      (MZ * ri ^ k) * (mD ^ 2 * (q ^ 2 - 1) ^ k * MZi) = mD ^ 2 := by
  have hk : ri ^ k * (q ^ 2 - 1) ^ k = 1 := by rw [← mul_pow, mul_comm, hr, one_pow]
  refine ⟨⟨?_⟩, ?_⟩
  · linear_combination MZ * hk
  · linear_combination mD ^ 2 * MZ * MZi * hk + mD ^ 2 * hZ

/-! ## §3. Fibre rank two fixes the trace normalisation, not the scale

With fibre rank `n = 2` the Markov trace is the rank-two (Temperley–Lieb, Jones) trace: the
weights of the two `H₂` channels are the quantum dimensions `[3]` and `1` over `[2]²`, with
`[2] = q + q⁻¹`, `[3] = q² + 1 + q⁻²`. The corpus trace parameter `z (q² + 1) = q³` is exactly
that trace (`rank_two_trace_parameter`), and the full-twist pairing is the quantum-dimension
average of the twist eigenvalues `q²`, `q⁻²` (`rank_two_pairing_decomposition`). So rank two
removes any freedom in the pairing's normalisation; it adds nothing that fixes `k`
(`seesaw_scale_exponent_free` holds for every `q`). -/

/-- The corpus trace parameter is the rank-two one: `[2]² z = q [3] - q⁻¹`. -/
theorem rank_two_trace_parameter {R : Type*} [CommRing R] (q qi z : R) (hq : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q + qi) ^ 2 * z = q * (q ^ 2 + 1 + qi ^ 2) - qi := by
  have hd : q + qi = (q ^ 2 + 1) * qi := by linear_combination (-q) * hq
  rw [hd]
  linear_combination ((q ^ 2 + 1) * qi ^ 2) * hz
    + (q ^ 3 * (q * qi + 1) + q * (q * qi + 1) - qi) * hq

/-- The traced full-twist pairing is the quantum-dimension average of the twist eigenvalues:
`[2]² τ(Δ²) = [3] q² + 1 · q⁻²`. -/
theorem rank_two_pairing_decomposition {R : Type*} [CommRing R] (q qi z : R) (hq : q * qi = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    let gg := hecke2Mul (q - qi) (0, 1) (0, 1)
    (q + qi) ^ 2 * (gg.1 + gg.2 * z) = (q ^ 2 + 1 + qi ^ 2) * q ^ 2 + qi ^ 2 := by
  have ht := rank_two_trace_parameter q qi z hq hz
  simp only [hecke2Mul]
  linear_combination (q - qi) * ht + (-qi ^ 2 - q ^ 2) * hq

end QOU.StandardModel.MajoranaCondensateScale
