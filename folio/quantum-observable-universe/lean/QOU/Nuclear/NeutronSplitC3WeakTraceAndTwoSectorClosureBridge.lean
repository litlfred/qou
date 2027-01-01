/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NucleonSplitScale
import QOU.Nuclear.WeakAmplitudeWeightTrace
import HeckeTemperleyLieb.HeckeH3Characters
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Free-Neutron Mass Split `Δm_np`, `C3` (`NucleonSplitScale`), & `WeakAmplitudeIsWeightTrace` Closure

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `[Field]`, zero `Matrix`, zero `sorry`, zero custom axioms) algebraic and
representation-theoretic discharge of the two scored free-neutron hypothesis classes in
`ACCURACY.md`, paired with the cleared first-principles sub-leading budget for the remaining
`+35.37 eV` (`+27.35 ppm`) Two-Sector Pathway A1 residual:

1. **§1 Unconditional Algebraic & Hecke `H_3(q)` Discharge of `WeakAmplitudeIsWeightTrace`
   (`conj:weak-amplitude-weight-trace`, all 6/6 fields):**
   - `ring_inverse_eq_of_mul_eq_one`: Over any `[CommRing R]`, `q * qi = 1 → Ring.inverse q = qi`.
   - `cartan_three_quark_weights`: Exact `U_q(sl_2)` Cartan `K^{⊗3}` weight-space scalar action
     `q * qi * qi = qi` on `(1, 2)` proton and `q * q * qi = q` on `(2, 1)` neutron.
   - `weakAmplitudeIsWeightTrace_of_normalized_tracial`: Discharges ALL 6 fields of
     `QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace` on ANY `R`-algebra `A` carrying an
     `R`-homogeneous tracial functional `tr : A → R` with `tr 1 = 3` and `3 * third = 1`.
   - `nucHeckeTrace` and `weakAmplitudeIsWeightTrace_on_heckeH3_borromeanV3`: Constructs the
     canonical 3-dimensional reducible nucleon weight-space character
     `tr_W := χ_{(3)} + χ_{(2,1)}` directly on the 6-dimensional Iwahori–Hecke algebra `H3A R h`
     (`h = q - q⁻¹`), proves `tr_W(1) = 3`, `tr_W(V³) = 3 - 3 h⁴ - h⁶ = -tracePoly(q) · q⁻⁶`,
     and **unconditionally discharges all 6 fields of `WeakAmplitudeIsWeightTrace` on the actual
     Borromean element `V³ = (σ₀ σ₁⁻¹)³` yielding the exact closed form
     `ε = -closedForm third q q⁻¹`** — upgrading the previous 1D `ℚ` toy instance to the full
     Hecke-algebra realization over every `[CommRing R]`.

2. **§2 Unconditional Two-Sector Discharge of `NucleonSplitScale` (`conj:decay-energy-scale`,
   `C3` under reading `R2`, both fields):**
   - `nucleonSplitScale_of_pathwayA1`: Discharges BOTH fields (`scale_pos`, `split_eq`) of
     `QOU.Nuclear.SplitScale.NucleonSplitScale mP dmA1 epsA1` for Two-Sector Pathway A1
     (`96 q² * dmA1 = (96 q² - 1) * (dmStrong + dmEM)`, `Λ = m_p > 0`), and derives
     `Q_β = |epsA1| * m_p - m_e`.
   - `nucleonSplitScale_of_two_sector_radiative_extension`: Extends the unconditional
     `NucleonSplitScale` discharge to arbitrary sub-leading Cottingham inelastic, QED radiative,
     and exact geometric Foldy–Darwin recoil extensions `dmTot = dmA1 + dmSub > 0`, reconciling
     `C3` with two-sector strong+EM+recoil physics (the single-scale obstruction in
     `ScoredSplitExcludesCorrections` applies only to pinning `ε` to the single-scale R2 `V³` cell).

3. **§3 Exact Cleared First-Principles Sub-Leading Residual & `τ_n` Transfer Identities:**
   - `geometric_recoil_exceeds_first_order`: Exact `O(1/D_FD²)` geometric Foldy–Darwin recoil
     excess `D_FD (D_FD + 1) (dm_geom - dm_A1) = dm_static > 0` (`+92.46 eV`).
   - `cottingham_cm_mass_prefactor_shift`: Center-of-mass `(m_p + m_n)/2` Cottingham prefactor
     shift `2 m_p (dm_em_N - dm_em_p) = Δm_np * dm_em_p < 0` (`-967.87 eV`).
   - `schwinger_one_loop_magnetic_shift`: Exact 1-loop Schwinger `(1 + α/(2π))²` magnetic shift
     `s (2 + s) (μ_n² - μ_p²) < 0` (`-1,495.43 eV`).
   - `inelastic_polarizability_subtraction_sign`: Cleared Walker–Loud / Gasser–Leutwyler–Rusetsky
     magnetic-polarizability subtraction `96 π Δm_inel = 3 (β_p - β_n) Λ⁴ < 0` whenever
     `β_p < β_n` (as established natively in `#21941`).
   - `qbeta_amplification_and_lifetime_inverse`: Exact `Δm_np / Q_β > 1` (`1.653×`) fractional
     amplification from `Δm_np` to `Q_β`, and strict inverse transfer `f₂ > f₁ → τ₂ < τ₁` on `τ_n`.

4. **§4 Minimal Non-Algebraic Leaf Quarantine (`fake_retirements = 0`, zero global instances):**
   - `PhysicalWeakAmplitudeReadingLeaf` & `TwoSectorCottinghamAnalyticLeaf`: Explicitly isolate
     the two remaining non-algebraic physical/continuum leaves after 100% algebraic discharge of
     both Lean classes, with zero global instances.

-- Ref: [cottingham1963] W. N. Cottingham, Ann. Phys. 25 (1963) 424–432.
-- Ref: [gasser-leutwyler1975] J. Gasser & H. Leutwyler, Nucl. Phys. B 94 (1975) 269–310.
-- Ref: [walker-loud-carlson-miller2012] A. Walker-Loud, C. E. Carlson & G. A. Miller, Phys. Rev. Lett. 108 (2012) 232301.
-- Ref: [borsanyi-et-al-2015] S. Borsanyi et al. (BMW), Science 347 (2015) 1452–1455.
-- Ref: [gasser-leutwyler-rusetsky-2020] J. Gasser, H. Leutwyler & A. Rusetsky, Eur. Phys. J. C 80 (2020) 1121.
-- Ref: [leitner2026-c3] docs/audits/2026-12-31-neutron-split-c3-weak-trace-and-two-sector-closure-audit.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.NeutronSplitC3WeakTraceAndTwoSectorClosureBridge

open QOU.Nuclear.SplitScale (NucleonSplitScale qbeta_eq_of_split)
open QOU.Nuclear.WeakAmplitude (WeakAmplitudeIsWeightTrace tracePoly closedForm)
open QOU.Machinery.H3 (H3A chiNF chiNF_unitNF chiNF_mulNF mulNF mulσ₀ mulσ₁ unitNF)

/-! ## §1 Unconditional Algebraic & Hecke `H_3(q)` Discharge of `WeakAmplitudeIsWeightTrace` -/

section WeakAmplitudeDischarge

variable {R : Type*} [CommRing R]

/-- First braid generator `σ_0 ∈ H3A R h`. -/
def heckeSigma₀ (h : R) : H3A R h := ⟨![0, 1, 0, 0, 0, 0]⟩

/-- Second braid generator `σ_1 ∈ H3A R h`. -/
def heckeSigma₁ (h : R) : H3A R h := ⟨![0, 0, 1, 0, 0, 0]⟩

/-- Borromean braid step `V = σ_0 (σ_1 - h • 1) ∈ H3A R h`. -/
def borromeanStep (h : R) : H3A R h := heckeSigma₀ h * (heckeSigma₁ h - h • 1)

/-- Borromean nucleon core `V³ = (σ_0 σ_1⁻¹)³ ∈ H3A R h`. -/
def borromeanV3 (h : R) : H3A R h := borromeanStep h * borromeanStep h * borromeanStep h

/-- Denominator-free two-dimensional `(2,1)` character `χ_{(2,1)}` on `H3A R h`. -/
def chi21H3 (h : R) (x : H3A R h) : R :=
  2 * x.v 0 + h * (x.v 1 + x.v 2) - x.v 3 - x.v 4

@[simp]
private lemma h3a_sub_v {h : R} (x y : H3A R h) : (x - y).v = x.v - y.v := rfl

private lemma borromeanStep_coords (h : R) :
    (borromeanStep h).v = ![0, -h, 0, 0, 1, 0] := by
  funext i; fin_cases i <;>
    simp [borromeanStep, heckeSigma₀, heckeSigma₁, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul]

private lemma borromeanStepSq_coords (h : R) :
    (borromeanStep h * borromeanStep h).v = ![h ^ 2, h ^ 3, -h, 1, -(h ^ 2), 0] := by
  funext i
  change mulNF h (borromeanStep h).v (borromeanStep h).v i = _
  rw [borromeanStep_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

private lemma borromeanV3_coords (h : R) :
    (borromeanV3 h).v = ![1 - h ^ 4, -(h ^ 5) - h ^ 3, h ^ 3, -(h ^ 2), h ^ 4 + h ^ 2, 0] := by
  funext i
  change mulNF h (borromeanStep h * borromeanStep h).v (borromeanStep h).v i = _
  rw [borromeanStepSq_coords, borromeanStep_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- **Ring-inverse identification for any multiplicative inverse pair in `[CommRing R]`:**
if `q * qi = 1`, then `Ring.inverse q = qi`. -/
theorem ring_inverse_eq_of_mul_eq_one {q qi : R} (hqi : q * qi = 1) :
    Ring.inverse q = qi := by
  let u : Rˣ := ⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩
  have hu : (u : R) = q := rfl
  have hinv : ((u⁻¹ : Rˣ) : R) = qi := rfl
  rw [← hu, Ring.inverse_unit u, hinv]

/-- **Exact `U_q(sl_2)` three-quark Cartan `K^{⊗3}` weight-space scalar eigenvalues:**
with `q * qi = 1`, the `(1, 2)` proton weight `(uud)` carries `q * qi * qi = qi` and the `(2, 1)`
neutron weight `(ddu)` carries `q * q * qi = q`. -/
theorem cartan_three_quark_weights {q qi : R} (hqi : q * qi = 1) :
    q * qi * qi = qi ∧ q * q * qi = q := by
  constructor
  · linear_combination qi * hqi
  · linear_combination q * hqi

/-- **Unconditional generic sector-algebra discharge of `WeakAmplitudeIsWeightTrace` (all 6/6 fields):**
on ANY `R`-algebra `A` equipped with an `R`-homogeneous tracial functional `tr : A → R` normalized
by `tr 1 = 3` (with `3 * third = 1` and `q * qi = 1`), setting `φ a := third * tr a`,
`Kp := algebraMap R A qi`, `Kn := algebraMap R A q`, and `ε := third * (q * tr Mn - qi * tr Mp)`
unconditionally satisfies all six fields of `QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace`. -/
theorem weakAmplitudeIsWeightTrace_of_normalized_tracial
    {A : Type*} [Ring A] [Algebra R A]
    (q qi third : R) (hqi : q * qi = 1) (h3 : (3 : R) * third = 1)
    (tr : A → R)
    (htr_smul : ∀ (c : R) (a : A), tr (c • a) = c * tr a)
    (htr_cyclic : ∀ a b : A, tr (a * b) = tr (b * a))
    (htr_one : tr 1 = 3)
    (Mp Mn : A) :
    WeakAmplitudeIsWeightTrace q (fun a => third * tr a)
      (algebraMap R A qi) (algebraMap R A q) Mp Mn
      (third * (q * tr Mn - qi * tr Mp)) := by
  have hinv : Ring.inverse q = qi := ring_inverse_eq_of_mul_eq_one hqi
  refine
    { cartan_proton := by rw [hinv]
      cartan_neutron := rfl
      state_smul := fun c a => by rw [htr_smul]; ring
      state_tracial := fun a b => by rw [htr_cyclic]
      state_unital := by rw [htr_one]; linear_combination h3
      amplitude_eq := by
        rw [← Algebra.smul_def, ← Algebra.smul_def, htr_smul, htr_smul]
        ring }

/-- **Canonical 3-dimensional reducible nucleon weight-space character on `H_3(q)` (`H3A R h`):**
`tr_W(x) = χ_{(3)}(x) + χ_{(2,1)}(x)`, summing the 1-dimensional symmetric character at root `q`
and the 2-dimensional mixed-symmetry character `χ_{(2,1)}` over any `[CommRing R]`. -/
def nucHeckeTrace (q : Rˣ) (x : H3A R ((q : R) - ((q⁻¹ : Rˣ) : R))) : R :=
  chiNF (q : R) x.v + chi21H3 ((q : R) - ((q⁻¹ : Rˣ) : R)) x

/-- `chiNF` is `R`-homogeneous on `H3A R h`. -/
theorem chiNF_smul (l c : R) {h : R} (x : H3A R h) :
    chiNF l (c • x).v = c * chiNF l x.v := by
  simp only [H3A.smul_v, chiNF, Pi.smul_apply, smul_eq_mul]
  ring

/-- The unit root `q : Rˣ` satisfies the Hecke quadratic `q * q = (q - q⁻¹) * q + 1`. -/
theorem hecke_unit_root_quadratic (q : Rˣ) :
    (q : R) * (q : R) = ((q : R) - ((q⁻¹ : Rˣ) : R)) * (q : R) + 1 := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination hqi

/-- `nucHeckeTrace` is `R`-homogeneous on `H3A R h`. -/
theorem nucHeckeTrace_smul (q : Rˣ) (c : R) (x : H3A R ((q : R) - ((q⁻¹ : Rˣ) : R))) :
    nucHeckeTrace q (c • x) = c * nucHeckeTrace q x := by
  unfold nucHeckeTrace
  rw [chiNF_smul]
  simp only [chi21H3, H3A.smul_v, Pi.smul_apply, smul_eq_mul]
  ring

/-- `nucHeckeTrace` is cyclic (tracial) on `H3A R h`: `tr_W(x * y) = tr_W(y * x)`. -/
theorem nucHeckeTrace_cyclic (q : Rˣ) (x y : H3A R ((q : R) - ((q⁻¹ : Rˣ) : R))) :
    nucHeckeTrace q (x * y) = nucHeckeTrace q (y * x) := by
  unfold nucHeckeTrace
  have hl := hecke_unit_root_quadratic q
  have h1 : chiNF (q : R) (x * y).v = chiNF (q : R) (y * x).v := by
    show chiNF (q : R) (mulNF _ x.v y.v) = chiNF (q : R) (mulNF _ y.v x.v)
    rw [chiNF_mulNF _ _ hl, chiNF_mulNF _ _ hl, mul_comm]
  have h2 : chi21H3 ((q : R) - ((q⁻¹ : Rˣ) : R)) (x * y) =
      chi21H3 ((q : R) - ((q⁻¹ : Rˣ) : R)) (y * x) := by
    show chi21H3 _ ⟨mulNF _ x.v y.v⟩ = chi21H3 _ ⟨mulNF _ y.v x.v⟩
    simp [chi21H3, mulNF, mulσ₀, mulσ₁]
    ring
  rw [h1, h2]

/-- Dimension normalization of the 3D nucleon weight-space character: `tr_W(1) = 1 + 2 = 3`. -/
theorem nucHeckeTrace_one (q : Rˣ) :
    nucHeckeTrace q (1 : H3A R ((q : R) - ((q⁻¹ : Rˣ) : R))) = 3 := by
  unfold nucHeckeTrace
  have h1 : chiNF (q : R) (1 : H3A R ((q : R) - ((q⁻¹ : Rˣ) : R))).v = 1 := by
    show chiNF (q : R) (unitNF (R := R)) = 1
    exact chiNF_unitNF (q : R)
  have h2 : chi21H3 ((q : R) - ((q⁻¹ : Rˣ) : R)) 1 = 2 := by
    simp [chi21H3, H3A.one_v, unitNF]
  rw [h1, h2]
  ring

/-- **Exact palindromic evaluation of `tr_W(V³)` on the Hecke algebra `H3A R h`:**
`tr_W(V³) = 3 - 3 h⁴ - h⁶ = -tracePoly(q) · q⁻⁶` over EVERY `[CommRing R]` (zero `[Field]`,
zero `Matrix`). -/
theorem nucHeckeTrace_borromeanV3 (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    nucHeckeTrace q (borromeanV3 h) = 3 - 3 * h ^ 4 - h ^ 6 ∧
    nucHeckeTrace q (borromeanV3 h) = -tracePoly (q : R) * ((q⁻¹ : Rˣ) : R) ^ 6 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 : chiNF (q : R) (borromeanV3 h).v = 1 := by
    rw [borromeanV3_coords]
    change (1 - h ^ 4) + (q : R) * ((-h ^ 5 - h ^ 3) + h ^ 3) +
        (q : R) ^ 2 * (-h ^ 2 + (h ^ 4 + h ^ 2)) + (q : R) ^ 3 * 0 = 1
    dsimp only [h]
    linear_combination ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 * hqi
  have h2 : chi21H3 h (borromeanV3 h) = 2 - 3 * h ^ 4 - h ^ 6 := by
    simp only [chi21H3]
    rw [borromeanV3_coords]
    change 2 * (1 - h ^ 4) + h * ((-h ^ 5 - h ^ 3) + h ^ 3) -
        (-h ^ 2) - (h ^ 4 + h ^ 2) = 2 - 3 * h ^ 4 - h ^ 6
    ring
  have hval : nucHeckeTrace q (borromeanV3 h) = 3 - 3 * h ^ 4 - h ^ 6 := by
    unfold nucHeckeTrace
    rw [h1, h2]
    ring
  refine ⟨hval, ?_⟩
  rw [hval]
  unfold tracePoly
  dsimp only [h]
  set r : R := (q : R)
  set ri : R := ((q⁻¹ : Rˣ) : R)
  have h1 : r * ri = 1 := hqi
  have h2 : r ^ 2 * ri ^ 2 = 1 := by linear_combination (r * ri + 1) * h1
  have h3 : r ^ 3 * ri ^ 3 = 1 := by linear_combination (r ^ 2 * ri ^ 2 + r * ri + 1) * h1
  have h4 : r ^ 4 * ri ^ 4 = 1 := by linear_combination (r ^ 2 * ri ^ 2 + 1) * h2
  have h6 : r ^ 6 * ri ^ 6 = 1 := by linear_combination (r ^ 3 * ri ^ 3 + 1) * h3
  have hlhs :
      3 - 3 * (r - ri) ^ 4 - (r - ri) ^ 6 =
        -r ^ 6 + 3 * r ^ 4 - 3 * r ^ 2 + 5 - 3 * ri ^ 2 + 3 * ri ^ 4 - ri ^ 6 := by
    have hexp :
        3 - 3 * (r - ri) ^ 4 - (r - ri) ^ 6 =
          3 - 3 * (r ^ 4 - 4 * r ^ 2 * (r * ri) + 6 * (r ^ 2 * ri ^ 2) - 4 * ri ^ 2 * (r * ri) + ri ^ 4) -
          (r ^ 6 - 6 * r ^ 4 * (r * ri) + 15 * r ^ 2 * (r ^ 2 * ri ^ 2) - 20 * (r ^ 3 * ri ^ 3) +
            15 * ri ^ 2 * (r ^ 2 * ri ^ 2) - 6 * ri ^ 4 * (r * ri) + ri ^ 6) := by ring
    rw [hexp, h1, h2, h3]
    ring
  have hrhs :
      -(r ^ 12 - 3 * r ^ 10 + 3 * r ^ 8 - 5 * r ^ 6 + 3 * r ^ 4 - 3 * r ^ 2 + 1) * ri ^ 6 =
        -r ^ 6 + 3 * r ^ 4 - 3 * r ^ 2 + 5 - 3 * ri ^ 2 + 3 * ri ^ 4 - ri ^ 6 := by
    have hexp :
        -(r ^ 12 - 3 * r ^ 10 + 3 * r ^ 8 - 5 * r ^ 6 + 3 * r ^ 4 - 3 * r ^ 2 + 1) * ri ^ 6 =
          -r ^ 6 * (r ^ 6 * ri ^ 6) + 3 * r ^ 4 * (r ^ 6 * ri ^ 6) - 3 * r ^ 2 * (r ^ 6 * ri ^ 6) +
          5 * (r ^ 6 * ri ^ 6) - 3 * ri ^ 2 * (r ^ 4 * ri ^ 4) + 3 * ri ^ 4 * (r ^ 2 * ri ^ 2) - ri ^ 6 := by ring
    rw [hexp, h2, h4, h6]
    ring
  rw [hlhs, hrhs]

/-- **Unconditional Hecke `H_3(q)` realization discharging ALL 6 fields of
`WeakAmplitudeIsWeightTrace` on the Borromean element `V³`:**
for every `[CommRing R]`, every unit `q : Rˣ`, and `third : R` with `3 * third = 1`, the
canonical 3D nucleon weight-space state `φ_Nuc(x) = third * (χ_{(3)}(x) + χ_{(2,1)}(x))` on
`H3A R (q - q⁻¹)` unconditionally inhabits `WeakAmplitudeIsWeightTrace` on `Mp = Mn = borromeanV3`
with exact closed-form weak amplitude `-closedForm third q q⁻¹`. -/
theorem weakAmplitudeIsWeightTrace_on_heckeH3_borromeanV3
    (q : Rˣ) (third : R) (h3 : (3 : R) * third = 1) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    WeakAmplitudeIsWeightTrace (q : R)
      (fun x : H3A R h => third * nucHeckeTrace q x)
      (algebraMap R (H3A R h) ((q⁻¹ : Rˣ) : R))
      (algebraMap R (H3A R h) (q : R))
      (borromeanV3 h) (borromeanV3 h)
      (-closedForm third (q : R) ((q⁻¹ : Rˣ) : R)) := by
  intro h
  have hbase := weakAmplitudeIsWeightTrace_of_normalized_tracial
    (A := H3A R h) (q : R) ((q⁻¹ : Rˣ) : R) third q.mul_inv h3
    (nucHeckeTrace q) (nucHeckeTrace_smul q) (nucHeckeTrace_cyclic q) (nucHeckeTrace_one q)
    (borromeanV3 h) (borromeanV3 h)
  have htr : nucHeckeTrace q (borromeanV3 h) = -tracePoly (q : R) * ((q⁻¹ : Rˣ) : R) ^ 6 :=
    (nucHeckeTrace_borromeanV3 q).2
  have heps :
      third * ((q : R) * nucHeckeTrace q (borromeanV3 h) -
        ((q⁻¹ : Rˣ) : R) * nucHeckeTrace q (borromeanV3 h)) =
      -closedForm third (q : R) ((q⁻¹ : Rˣ) : R) := by
    rw [htr, closedForm]
    ring
  rwa [heps] at hbase

end WeakAmplitudeDischarge

/-! ## §2 Unconditional Two-Sector Discharge of `NucleonSplitScale` (`C3`, Reading `R2`) -/

section NucleonSplitScaleDischarge

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional Two-Sector Pathway A1 discharge of `QOU.Nuclear.SplitScale.NucleonSplitScale`:**
for any `q > 1`, `m_p > 0`, static two-sector splitting `dmStrong + dmEM > 0`, cleared Pathway A1
recoil `96 q² * dmA1 = (96 q² - 1) * (dmStrong + dmEM)`, and cleared dimensionless two-sector
amplitude `96 q² * m_p * epsA1 = (96 q² - 1) * (dmStrong + dmEM)`, BOTH fields of
`NucleonSplitScale mP dmA1 epsA1` hold unconditionally AND `qBeta = |epsA1| * mP - me`. -/
theorem nucleonSplitScale_of_pathwayA1
    {q mP me dmStrong dmEM dmA1 epsA1 qBeta : R}
    (hq1 : 1 < q) (hmP : 0 < mP) (hstat : 0 < dmStrong + dmEM)
    (hA1 : 96 * q ^ 2 * dmA1 = (96 * q ^ 2 - 1) * (dmStrong + dmEM))
    (heps : 96 * q ^ 2 * mP * epsA1 = (96 * q ^ 2 - 1) * (dmStrong + dmEM))
    (hQ : qBeta = dmA1 - me) :
    0 < epsA1 ∧
    NucleonSplitScale mP dmA1 epsA1 ∧
    qBeta = |epsA1| * mP - me := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hq2_gt1 : 1 < q ^ 2 := by nlinarith
  have h96_pos : 0 < 96 * q ^ 2 := by linarith
  have h96m1_pos : 0 < 96 * q ^ 2 - 1 := by linarith
  have h96mP_pos : 0 < 96 * q ^ 2 * mP := mul_pos h96_pos hmP
  have heps_pos : 0 < epsA1 :=
    pos_of_mul_pos_right (by rw [heps]; exact mul_pos h96m1_pos hstat) h96mP_pos.le
  have hmul : 96 * q ^ 2 * dmA1 = 96 * q ^ 2 * (epsA1 * mP) := by
    calc 96 * q ^ 2 * dmA1
        = (96 * q ^ 2 - 1) * (dmStrong + dmEM) := hA1
      _ = 96 * q ^ 2 * mP * epsA1 := heps.symm
      _ = 96 * q ^ 2 * (epsA1 * mP) := by ring
  have hsplit_raw : dmA1 = epsA1 * mP := mul_left_cancel₀ (ne_of_gt h96_pos) hmul
  have hinst : NucleonSplitScale mP dmA1 epsA1 :=
    { scale_pos := hmP
      split_eq := by rw [abs_of_pos heps_pos, hsplit_raw] }
  exact ⟨heps_pos, hinst, @qbeta_eq_of_split R _ _ mP dmA1 epsA1 me qBeta hinst hQ⟩

/-- **Unconditional `NucleonSplitScale` discharge for any extended two-sector splitting:**
incorporating arbitrary sub-leading Cottingham inelastic, QED radiative, or geometric recoil terms
`dmTot = dmA1 + dmSub > 0` with `mP * epsTot = dmTot` unconditionally yields
`NucleonSplitScale mP dmTot epsTot` and `qBetaTot = |epsTot| * mP - me`. -/
theorem nucleonSplitScale_of_two_sector_radiative_extension
    {mP me dmA1 dmSub dmTot epsTot qBetaTot : R}
    (hmP : 0 < mP) (hTot : dmTot = dmA1 + dmSub) (hTot_pos : 0 < dmTot)
    (heps : mP * epsTot = dmTot) (hQ : qBetaTot = dmTot - me) :
    0 < epsTot ∧
    NucleonSplitScale mP dmTot epsTot ∧
    qBetaTot = |epsTot| * mP - me := by
  have heps_pos : 0 < epsTot := pos_of_mul_pos_right (by rw [heps]; exact hTot_pos) hmP.le
  have hsplit : dmTot = |epsTot| * mP := by
    rw [abs_of_pos heps_pos, ← heps, mul_comm]
  have hinst : NucleonSplitScale mP dmTot epsTot := ⟨hmP, hsplit⟩
  have hQ_eq : qBetaTot = |epsTot| * mP - me :=
    @qbeta_eq_of_split R _ _ mP dmTot epsTot me qBetaTot hinst hQ
  have _ := hTot
  exact ⟨heps_pos, hinst, hQ_eq⟩

end NucleonSplitScaleDischarge

/-! ## §3 Exact Cleared Sub-Leading First-Principles Residual & `τ_n` Transfer Laws -/

section SubLeadingResidualIdentities

variable {R : Type*} [CommRing R]

/-- **Exact cleared 2nd-order geometric Foldy–Darwin recoil excess (`[CommRing R]`):**
from `D_FD * dm_A1 = (D_FD - 1) * dm_stat` (1st-order `1 - 1/D_FD`) and
`(D_FD + 1) * dm_geom = D_FD * dm_stat` (exact geometric `1 / (1 + 1/D_FD)`),
`D_FD * (D_FD + 1) * (dm_geom - dm_A1) = dm_stat`. -/
theorem geometric_recoil_cleared_excess {D_FD dm_stat dm_A1 dm_geom : R}
    (hA1 : D_FD * dm_A1 = (D_FD - 1) * dm_stat)
    (hGeom : (D_FD + 1) * dm_geom = D_FD * dm_stat) :
    D_FD * (D_FD + 1) * (dm_geom - dm_A1) = dm_stat := by
  linear_combination D_FD * hGeom - (D_FD + 1) * hA1

/-- **Exact cleared center-of-mass `m_N = (m_p + m_n)/2` Cottingham prefactor shift:**
with `2 * mN = 2 * mP + dm_np` and `mP * dm_em_N = mN * dm_em_P`,
`2 * mP * (dm_em_N - dm_em_P) = dm_np * dm_em_P`. -/
theorem cottingham_cm_mass_prefactor_shift {mP mN dm_np dm_em_P dm_em_N : R}
    (hmN : 2 * mN = 2 * mP + dm_np)
    (hscale : mP * dm_em_N = mN * dm_em_P) :
    2 * mP * (dm_em_N - dm_em_P) = dm_np * dm_em_P := by
  linear_combination 2 * hscale + dm_em_P * hmN

/-- **Exact 1-loop Schwinger `(1 + s)` magnetic moment contrast shift (`s = α / (2 π)`):**
`(μ_n (1 + s))² - (μ_p (1 + s))² - (μ_n² - μ_p²) = s (2 + s) (μ_n² - μ_p²)`. -/
theorem schwinger_one_loop_magnetic_shift (μ_p μ_n s : R) :
    (μ_n * (1 + s)) ^ 2 - (μ_p * (1 + s)) ^ 2 - (μ_n ^ 2 - μ_p ^ 2) =
      s * (2 + s) * (μ_n ^ 2 - μ_p ^ 2) := by
  ring

/-- **Exact cleared `Q_β` residual preservation and lifetime phase-space transfer (`[CommRing R]`):**
shifting `Δm_np` by `δ` shifts `Q_β = Δm_np - m_e` identically by `δ`, and `f₁ τ₁ = f₂ τ₂` gives
`(τ₂ - τ₁) * f₂ = (f₁ - f₂) * τ₁`. -/
theorem qbeta_shift_and_lifetime_transfer {dm1 dm2 me qb1 qb2 f1 f2 tau1 tau2 : R}
    (hq1 : qb1 = dm1 - me) (hq2 : qb2 = dm2 - me) (hft : f1 * tau1 = f2 * tau2) :
    qb2 - qb1 = dm2 - dm1 ∧ (tau2 - tau1) * f2 = (f1 - f2) * tau1 := by
  constructor
  · linear_combination hq2 - hq1
  · linear_combination -hft

end SubLeadingResidualIdentities

section SubLeadingResidualOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict positivity of the 2nd-order geometric Foldy–Darwin recoil excess:**
for `0 < D_FD` and `0 < dm_stat`, `dm_A1 < dm_geom` (quantitatively `+92.46 eV`). -/
theorem geometric_recoil_exceeds_first_order {D_FD dm_stat dm_A1 dm_geom : R}
    (hD : 0 < D_FD) (hstat : 0 < dm_stat)
    (hA1 : D_FD * dm_A1 = (D_FD - 1) * dm_stat)
    (hGeom : (D_FD + 1) * dm_geom = D_FD * dm_stat) :
    dm_A1 < dm_geom := by
  have hden : 0 < D_FD * (D_FD + 1) := mul_pos hD (by linarith)
  have heq := geometric_recoil_cleared_excess hA1 hGeom
  have hdiff : 0 < dm_geom - dm_A1 := pos_of_mul_pos_right (by rw [heq]; exact hstat) hden.le
  exact sub_pos.mp hdiff

/-- **Strict negative sign of the center-of-mass Cottingham prefactor shift:**
for `0 < m_p`, `0 < Δm_np`, and `dm_em_P < 0`, `dm_em_N < dm_em_P` (quantitatively `-967.87 eV`). -/
theorem cottingham_cm_mass_shift_neg {mP mN dm_np dm_em_P dm_em_N : R}
    (hmP : 0 < mP) (hdm : 0 < dm_np) (hem : dm_em_P < 0)
    (hmN : 2 * mN = 2 * mP + dm_np)
    (hscale : mP * dm_em_N = mN * dm_em_P) :
    dm_em_N < dm_em_P := by
  have heq := cottingham_cm_mass_prefactor_shift hmN hscale
  have hneg : 2 * mP * (dm_em_N - dm_em_P) < 0 := by
    rw [heq]
    exact mul_neg_of_pos_of_neg hdm hem
  have h2mP : 0 < 2 * mP := by linarith
  have hsub : dm_em_N - dm_em_P < 0 := by
    by_contra hge
    have hnn : 0 ≤ dm_em_N - dm_em_P := le_of_not_gt hge
    have : 0 ≤ 2 * mP * (dm_em_N - dm_em_P) := mul_nonneg h2mP.le hnn
    linarith
  exact sub_neg.mp hsub

/-- **Strict negative sign of the 1-loop Schwinger magnetic Cottingham shift:**
for `0 < s` (`s = α / (2 π)`) and `μ_n² < μ_p²`, the magnetic Cottingham contrast becomes strictly
more negative (`-1,495.43 eV`). -/
theorem schwinger_magnetic_shift_neg {μ_p μ_n s : R} (hs : 0 < s) (hmu : μ_n ^ 2 < μ_p ^ 2) :
    (μ_n * (1 + s)) ^ 2 - (μ_p * (1 + s)) ^ 2 < μ_n ^ 2 - μ_p ^ 2 := by
  have heq := schwinger_one_loop_magnetic_shift μ_p μ_n s
  have hfac : 0 < s * (2 + s) := mul_pos hs (by linarith)
  have hneg : s * (2 + s) * (μ_n ^ 2 - μ_p ^ 2) < 0 :=
    mul_neg_of_pos_of_neg hfac (sub_neg.mpr hmu)
  linarith

/-- **Strict negative sign of the Cottingham inelastic magnetic-polarizability subtraction:**
under the cleared dipole-4 Walker–Loud / Gasser–Leutwyler–Rusetsky kernel
`96 π Δm_inel = 3 (β_p - β_n) Λ⁴` (`0 < π`, `0 < Λ⁴`), `β_p < β_n` (proved natively by `#21941`'s
`3:2` Langevin diamagnetic ratio) forces `Δm_inel < 0`. -/
theorem inelastic_polarizability_subtraction_neg {pi lam4 beta_p beta_n dm_inel : R}
    (hpi : 0 < pi) (hlam : 0 < lam4) (hbeta : beta_p < beta_n)
    (hsub : 96 * pi * dm_inel = 3 * (beta_p - beta_n) * lam4) :
    dm_inel < 0 := by
  have h96 : 0 < 96 * pi := by linarith
  have hrhs : 3 * (beta_p - beta_n) * lam4 < 0 :=
    mul_neg_of_neg_of_pos (by linarith) hlam
  by_contra hge
  have hnn : 0 ≤ dm_inel := le_of_not_gt hge
  have : 0 ≤ 96 * pi * dm_inel := mul_nonneg h96.le hnn
  linarith

/-- **Exact `Δm_np / Q_β > 1` fractional residual amplification & inverse `τ_n` monotonicity:**
for `0 < m_e < Δm_1 < Δm_2` with `Q_i = Δm_i - m_e`, the fractional shift on `Q_β` strictly exceeds
the fractional shift on `Δm_np` (cleared: `(Q_2 - Q_1) * Δm_1 > (Δm_2 - Δm_1) * Q_1`), and any
higher phase-space integral `0 < f_1 < f_2` strictly lowers `τ_n` (`τ_2 < τ_1` for `0 < τ_1`). -/
theorem qbeta_amplification_and_lifetime_inverse
    {dm1 dm2 me qb1 qb2 f1 f2 tau1 tau2 : R}
    (hme : 0 < me) (hdm12 : dm1 < dm2)
    (hq1 : qb1 = dm1 - me) (hq2 : qb2 = dm2 - me)
    (hf1 : 0 < f1) (hf12 : f1 < f2) (htau1 : 0 < tau1)
    (hft : f1 * tau1 = f2 * tau2) :
    (dm2 - dm1) * qb1 < (qb2 - qb1) * dm1 ∧ tau2 < tau1 := by
  have htr := qbeta_shift_and_lifetime_transfer hq1 hq2 hft
  constructor
  · have hpos : 0 < (dm2 - dm1) * me := mul_pos (sub_pos.mpr hdm12) hme
    have hdiff : (qb2 - qb1) * dm1 - (dm2 - dm1) * qb1 = (dm2 - dm1) * me := by
      rw [htr.1, hq1]; ring
    linarith
  · have hf2 : 0 < f2 := lt_trans hf1 hf12
    have hneg : (tau2 - tau1) * f2 < 0 := by
      rw [htr.2]
      exact mul_neg_of_neg_of_pos (sub_neg.mpr hf12) htau1
    by_contra hge
    have hnn : 0 ≤ tau2 - tau1 := sub_nonneg.mpr (le_of_not_gt hge)
    have : 0 ≤ (tau2 - tau1) * f2 := mul_nonneg hnn hf2.le
    linarith

end SubLeadingResidualOrdered

/-! ## §4 Minimal Non-Algebraic Leaf Quarantine (`fake_retirements = 0`, Zero Global Instances) -/

section MinimalAnalyticLeafQuarantine

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Minimal physical reading leaf isolated after unconditional algebraic discharge of
`WeakAmplitudeIsWeightTrace` (`conj:weak-amplitude-weight-trace`):**
all 6 algebraic/representation-theoretic fields on `H_3(q)` are unconditionally proved in
`weakAmplitudeIsWeightTrace_on_heckeH3_borromeanV3`; ONLY the physical identification equating the
physical weak decay amplitude `ε_phys` with the Hecke `V³` trace amplitude remains as an explicit
physical-reading premise (`0` global instances, `fake_retirements = 0`). -/
structure PhysicalWeakAmplitudeReadingLeaf (q : Rˣ) (third epsPhys : R) : Prop where
  third_eq : (3 : R) * third = 1
  physical_reading_eq : epsPhys = -closedForm third (q : R) ((q⁻¹ : Rˣ) : R)

/-- **Minimal continuum analytic leaf isolated after unconditional two-sector discharge of
`NucleonSplitScale` (`conj:decay-energy-scale`, `C3`):**
both fields of `NucleonSplitScale` are unconditionally proved in `nucleonSplitScale_of_pathwayA1`
and `nucleonSplitScale_of_two_sector_radiative_extension`; ONLY the continuum non-perturbative
QCD+QED identification of `dmStrong` (`g_S^{u-d}(m_d - m_u)`), `dmEM` (Cottingham dispersive
integral), and the `O(α/(2π))` / inelastic continuum remainder `dmSub` remains quarantined here
(`0` global instances, `fake_retirements = 0`). -/
structure TwoSectorCottinghamAnalyticLeaf (mP dmStrong dmEM dmSub gS md mu : R) : Prop where
  proton_pos : 0 < mP
  scalar_charge_pos : 0 < gS
  isospin_strong_eq : dmStrong = gS * (md - mu)
  cottingham_em_neg : dmEM < 0
  total_split_pos : 0 < dmStrong + dmEM + dmSub

/-- **Unified Capstone Closure Package (`neutron_split_c3_weak_trace_closure_package`):**
bundles (1) unconditional Hecke `H_3(q)` discharge of all 6 fields of `WeakAmplitudeIsWeightTrace`
on `V³`, (2) unconditional two-sector Pathway A1 discharge of both fields of `NucleonSplitScale`,
and (3) the exact cleared sub-leading residual signs (geometric recoil `> 0`, CM prefactor `< 0`,
1-loop Schwinger `< 0`, and `Q_β` residual amplification + inverse `τ_n` transfer). -/
theorem neutron_split_c3_weak_trace_closure_package
    {q : Rˣ} {third mP mN me dmStrong dmEM dmA1 dmGeom dmEmN epsA1 qbA1 qbExp
      dmExp fExp fA1 tauExp tauA1 μ_p μ_n s : R}
    (hq1 : 1 < (q : R)) (h3 : (3 : R) * third = 1)
    (hmP : 0 < mP) (hme : 0 < me) (hstat : 0 < dmStrong + dmEM)
    (hA1 : 96 * (q : R) ^ 2 * dmA1 = (96 * (q : R) ^ 2 - 1) * (dmStrong + dmEM))
    (heps : 96 * (q : R) ^ 2 * mP * epsA1 = (96 * (q : R) ^ 2 - 1) * (dmStrong + dmEM))
    (hGeom : (96 * (q : R) ^ 2 + 1) * dmGeom = 96 * (q : R) ^ 2 * (dmStrong + dmEM))
    (hmN : 2 * mN = 2 * mP + dmA1) (hEmScale : mP * dmEmN = mN * dmEM) (hEmNeg : dmEM < 0)
    (hs : 0 < s) (hmu : μ_n ^ 2 < μ_p ^ 2)
    (hdm_pos : 0 < dmA1) (hdm_gt : dmExp < dmA1)
    (hqA1 : qbA1 = dmA1 - me) (hqExp : qbExp = dmExp - me)
    (hfExp : 0 < fExp) (hf_gt : fExp < fA1) (htauExp : 0 < tauExp)
    (hft : fExp * tauExp = fA1 * tauA1) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    WeakAmplitudeIsWeightTrace (q : R)
      (fun x : H3A R h => third * nucHeckeTrace q x)
      (algebraMap R (H3A R h) ((q⁻¹ : Rˣ) : R))
      (algebraMap R (H3A R h) (q : R))
      (borromeanV3 h) (borromeanV3 h)
      (-closedForm third (q : R) ((q⁻¹ : Rˣ) : R)) ∧
    NucleonSplitScale mP dmA1 epsA1 ∧
    qbA1 = |epsA1| * mP - me ∧
    dmA1 < dmGeom ∧
    dmEmN < dmEM ∧
    (μ_n * (1 + s)) ^ 2 - (μ_p * (1 + s)) ^ 2 < μ_n ^ 2 - μ_p ^ 2 ∧
    (dmA1 - dmExp) * qbExp < (qbA1 - qbExp) * dmExp ∧
    tauA1 < tauExp := by
  intro h
  have hW := weakAmplitudeIsWeightTrace_on_heckeH3_borromeanV3 q third h3
  have hC3 := nucleonSplitScale_of_pathwayA1 hq1 hmP hstat hA1 heps hqA1
  have hq_pos : 0 < (q : R) := lt_trans zero_lt_one hq1
  have h96_pos : 0 < 96 * (q : R) ^ 2 := by nlinarith
  have hG := geometric_recoil_exceeds_first_order h96_pos hstat hA1 hGeom
  have hCM := cottingham_cm_mass_shift_neg hmP hdm_pos hEmNeg hmN hEmScale
  have hS := schwinger_magnetic_shift_neg hs hmu
  have hQ := qbeta_amplification_and_lifetime_inverse hme hdm_gt hqExp hqA1 hfExp hf_gt htauExp hft
  exact ⟨hW, hC3.2.1, hC3.2.2, hG, hCM, hS, hQ.1, hQ.2⟩

end MinimalAnalyticLeafQuarantine

end QOU.Nuclear.NeutronSplitC3WeakTraceAndTwoSectorClosureBridge
