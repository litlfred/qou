/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HeckeH3Characters
import QOU.Nuclear.NucleonSplitScale
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Pre-Fibre Borromean Diquark Polarization & Trace-Free Quark Charge Quadrupole Split in `H_3(q)`

Stage-`T2` pre-fibre `[CommRing R]` formalization of the three-strand Borromean nucleon core
`V^3 = (σ_0 σ_1⁻¹)^3 ∈ H_3(q)` (`H3A R h`, `h = q - q⁻¹`) and the trace-free quark electric charge
quadrupole operator `Q_iso`, formulated purely via Iwahori–Hecke central, Jucys–Murphy, and two-strand
diquark projectors and characters (`0` array representations, `0` radicals, `0` field divisions):

1. **§1 Stage-`T2` Borromean Core `V^3` & Jucys–Murphy Central `(2,1)` Projector in `H3A R h`:**
   - `borromeanV3_sub_one_eq`: exact six-word Coxeter normal-form expansion
     `V^3 - 1 = -h^4 • 1 - h^3 (h^2 + 1) • σ_0 + h^3 • σ_1 + h^2 (h^2 + 1) • (σ_0 σ_1) - h^2 • (σ_1 σ_0)`,
     vanishing identically at `h = 0` (`borromeanV3_at_zero`).
   - Multiplicative Jucys–Murphy elements `jm₂ = σ_0^2` and `jm₃ = σ_1 σ_0^2 σ_1` commute
     (`jm₂_comm_jm₃`), their sum `jmSum = jm₂ + jm₃` is strictly central in `H3A R h`
     (`jmSum_central`), and the denominator-free central `(2,1)` Wedderburn projector
     `centralProj21 h = jmSum^2 - (h^4 + 5 h^2 + 4) • jmSum + (h^2 + 4) • 1` is central
     (`centralProj21_central`), annihilates both one-dimensional characters `(3)` and `(1^3)`
     (`chi3_centralProj21`, `chi111_centralProj21`), satisfies the scaled idempotent law
     `centralProj21 h * centralProj21 h = (-h^2 * (h^2 + 3)^2) • centralProj21 h`, and annihilates
     both the `(2,1)` quadratic polynomial `V^2 + (1 + h^2) • V + 1` and the cube reduction
     `V^3 - h^2 (h^2 + 2) • V - (1 + h^2) • 1` directly inside `H3A R h`.

2. **§2 Radical-Free `(2,1)` Character & Diquark Polarization Split (`P_scalar` vs `P_axial`):**
   - `chi21R`: denominator-free `(2,1)` character functional on `H3A R h`, cyclic (`chi21R_cyclic`),
     with `chi3_borromeanV3 = 1`, `chi111_borromeanV3 = 1`, `chi21R(V) = -(1 + h^2)`,
     `chi21R(V^3) = 2 - 3 h^4 - h^6`, and cleared Borromean trace factor identity
     `[2]_q · chi21R(V^3) + [4]_q = [2]_q^3 - [2]_q (3 h^4 + h^6)`.
   - Two-strand diquark projectors `diquarkScalarProj q = q • 1 - σ_0` (`σ_0 ↦ -q⁻¹`, spin-`0`
     scalar diquark) and `diquarkAxialProj q = σ_0 + q⁻¹ • 1` (`σ_0 ↦ +q`, spin-`1` axial diquark)
     form an orthogonal decomposition of `[2]_q • 1` with `chi21R` trace `[2]_q` each and polynomial
     contrast `diquarkContrast h = h • 1 - 2 • σ_0`.
   - `chi21R_diquarkContrast_borromeanV3`: exact Stage-`T2` diquark polarization trace
     `chi21R((P_scalar - P_axial) * V^3) = h^3 (h^2 + 2) (h^2 + 3) = h^3 (q^2 + q⁻²) [3]_q`,
     bar-odd under `h ↦ -h`, producing the fourth-order splitting numerator
     `borromeanSplitNum h = h^4 (h^2 + 2) (h^2 + 3)`.

3. **§3 Trace-Free Quark Charge Quadrupole `Q_iso` & Radical-Free Spin–Flavour Contraction:**
   - Cleared constituent quark charges (`3 Q_u = 2`, `3 Q_d = -1`) for proton `(2, 2, -1)` and
     neutron `(-1, -1, 2)`: the diquark-vs.-spectator quadrupole `chargeQuad(e_1, e_2, e_3) = (e_1 + e_2) - 2 e_3`
     is invariant under constant hypercharge shifts (`chargeQuad_hypercharge_invariant`), has
     vanishing cyclic placement sum (`(+6) + (-3) + (-3) = 0`, `(-6) + 3 + 3 = 0`), is negated under
     `u ↔ d` Weyl reflection, and has opposite-sign pairwise/self-energy electromagnetic contrast
     (`3 (Q_pair(n) - Q_pair(p)) = -1`, `3 (Q_self(n) - Q_self(p)) = -1` in cleared units `-3`).
   - Radical-free quadratic-form evaluation on unnormalized mixed-symmetry flavour vectors
     `v_scalar = (0, 1, -1)` (norm `2`) and `v_axial = (2, -1, -1)` (norm `6`): the `q`-Cartan
     quadrupole contrast `2 ΔQ_iso = (-4 h, 2 h, 2 h)` has exact normalized eigenvalues `+h` on the
     scalar diquark and `-h` on the axial diquark with `0` off-diagonal interference, contracting
     with `(P_scalar, P_axial)` on `V^3` to `h^4 (h^2 + 2) (h^2 + 3)`.

4. **§4 Balanced Ribbon Twist, `q^{-1/2}` Framing Separation & `NucleonSplitScale` Bridge:**
   - Radical-free half-unit `q_half : Rˣ` (`q_half^2 = q`): balanced `j = 3/2` over `j = 1/2` ribbon
     ratio `q_half^15 * (q_half⁻¹)^3 = q^6` and additive separation of the `q^{-1/2}` framed split
     into positive strong diquark term `borromeanSplitNum h * m_p` plus negative quadrupole framing
     shift `(q_half⁻¹ - 1) * borromeanSplitNum h * m_p`.
   - Explicit physical bridge class `BorromeanDiquarkQuadrupoleSplitClass` (`0` global instances,
     nontrivial `ℚ` consistency witness at `q_half = 2, q = 4`) and conditional discharge theorem
     `nucleonSplitScale_of_borromeanDiquarkQuadrupole` instantiating
     `QOU.Nuclear.SplitScale.NucleonSplitScale` at `Λ = m_p`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit

open QOU.Machinery.H3
open QOU.Nuclear.SplitScale

/-! ## §1 Stage-`T2` Borromean Core `V^3` & Jucys–Murphy Central `(2,1)` Projector in `H3A R h` -/

section StageT2HeckeH3

variable {R : Type*} [CommRing R]

@[simp]
private lemma H3A_sub_v {h : R} (x y : H3A R h) : (x - y).v = x.v - y.v := rfl

/-- First braid generator `σ_0 ∈ H3A R h` (diquark strand exchange `(1, 2)`). -/
def sigma₀ (h : R) : H3A R h := ⟨![0, 1, 0, 0, 0, 0]⟩

/-- Second braid generator `σ_1 ∈ H3A R h` (spectator hinge exchange `(2, 3)`). -/
def sigma₁ (h : R) : H3A R h := ⟨![0, 0, 1, 0, 0, 0]⟩

/-- Inverse generator `σ_1⁻¹ = σ_1 - h • 1 ∈ H3A R h`. -/
def sigma₁Inv (h : R) : H3A R h := sigma₁ h - h • 1

/-- Chiral Borromean step `V = σ_0 σ_1⁻¹ ∈ H3A R h` (`writhe = 0`). -/
def borromeanV (h : R) : H3A R h := sigma₀ h * sigma₁Inv h

/-- Square `V^2 ∈ H3A R h`. -/
def borromeanV2 (h : R) : H3A R h := borromeanV h * borromeanV h

/-- Three-strand Borromean nucleon core `V^3 = (σ_0 σ_1⁻¹)^3 ∈ H3A R h` (`writhe = 0`). -/
def borromeanV3 (h : R) : H3A R h := borromeanV2 h * borromeanV h

/-- Quadratic Hecke law `σ_0^2 = h • σ_0 + 1` in `H3A R h`. -/
theorem sigma₀_hecke (h : R) :
    sigma₀ h * sigma₀ h = h • sigma₀ h + 1 := by
  apply H3A.ext; funext i
  fin_cases i <;>
    simp [sigma₀, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul]

/-- Quadratic Hecke law `σ_1^2 = h • σ_1 + 1` in `H3A R h`. -/
theorem sigma₁_hecke (h : R) :
    sigma₁ h * sigma₁ h = h • sigma₁ h + 1 := by
  apply H3A.ext; funext i
  fin_cases i <;>
    simp [sigma₁, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul]

/-- Right inverse identity `σ_1 * σ_1⁻¹ = 1` in `H3A R h`. -/
theorem sigma₁_mul_inv (h : R) :
    sigma₁ h * sigma₁Inv h = 1 := by
  apply H3A.ext; funext i
  fin_cases i <;>
    (simp [sigma₁, sigma₁Inv, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul]; try ring)

/-- Left inverse identity `σ_1⁻¹ * σ_1 = 1` in `H3A R h`. -/
theorem sigma₁Inv_mul (h : R) :
    sigma₁Inv h * sigma₁ h = 1 := by
  apply H3A.ext; funext i
  fin_cases i <;>
    (simp [sigma₁, sigma₁Inv, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul]; try ring)

/-- Artin braid identity `σ_0 σ_1 σ_0 = σ_1 σ_0 σ_1` in `H3A R h`. -/
theorem sigma_braid (h : R) :
    sigma₀ h * sigma₁ h * sigma₀ h = sigma₁ h * sigma₀ h * sigma₁ h := by
  apply H3A.ext; funext i
  fin_cases i <;>
    simp [sigma₀, sigma₁, mulNF, mulσ₀, mulσ₁]

/-- Exact coordinates of `V = σ_0 σ_1⁻¹` on `H3A R h`. -/
lemma borromeanV_coords (h : R) :
    (borromeanV h).v = ![0, -h, 0, 0, 1, 0] := by
  funext i; fin_cases i <;>
    simp [borromeanV, sigma₀, sigma₁, sigma₁Inv, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul]

/-- Exact coordinates of `V^2` on `H3A R h`. -/
lemma borromeanV2_coords (h : R) :
    (borromeanV2 h).v = ![h ^ 2, h ^ 3, -h, 1, -(h ^ 2), 0] := by
  funext i
  change mulNF h (borromeanV h).v (borromeanV h).v i = _
  rw [borromeanV_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- Exact coordinates of `V^3` on `H3A R h`. -/
lemma borromeanV3_coords (h : R) :
    (borromeanV3 h).v = ![1 - h ^ 4, -(h ^ 5) - h ^ 3, h ^ 3, -(h ^ 2), h ^ 4 + h ^ 2, 0] := by
  funext i
  change mulNF h (borromeanV2 h).v (borromeanV h).v i = _
  rw [borromeanV2_coords, borromeanV_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- **Exact six-word Coxeter normal-form expansion of `V^3 - 1` in `H3A R h`:**
`V^3 - 1 = -h^4 • 1 - h^3 (h^2 + 1) • σ_0 + h^3 • σ_1 + h^2 (h^2 + 1) • (σ_0 σ_1) - h^2 • (σ_1 σ_0)`.
Every coordinate of `V^3 - 1` vanishes at `O(1)` and `O(h^1)`, while `σ_0` and `σ_1` already carry
asymmetric `O(h^3)` coefficients `-h^3 (h^2 + 1)` vs `+h^3`. -/
theorem borromeanV3_sub_one_eq (h : R) :
    borromeanV3 h - 1 =
      -(h ^ 4) • (1 : H3A R h) -
      (h ^ 3 * (h ^ 2 + 1)) • sigma₀ h +
      (h ^ 3) • sigma₁ h +
      (h ^ 2 * (h ^ 2 + 1)) • (sigma₀ h * sigma₁ h) -
      (h ^ 2) • (sigma₁ h * sigma₀ h) := by
  apply H3A.ext; funext i
  simp only [H3A.add_v, H3A_sub_v, H3A.smul_v, H3A.one_v,
    Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  rw [borromeanV3_coords]
  fin_cases i <;>
    (simp [sigma₀, sigma₁, mulNF, mulσ₀, mulσ₁, unitNF]; try ring)

/-- At `h = 0` (`q = 1`), the Borromean core reduces to `1` in `H3A R 0`. -/
theorem borromeanV3_at_zero :
    borromeanV3 (0 : R) = 1 := by
  have h0 := borromeanV3_sub_one_eq (0 : R)
  simp at h0
  exact sub_eq_zero.mp h0

/-- Second multiplicative Jucys–Murphy element `J_2 = σ_0^2 = 1 + h • σ_0 ∈ H3A R h`. -/
def jm₂ (h : R) : H3A R h := sigma₀ h * sigma₀ h

/-- Third multiplicative Jucys–Murphy element `J_3 = σ_1 σ_0^2 σ_1 ∈ H3A R h`. -/
def jm₃ (h : R) : H3A R h := sigma₁ h * jm₂ h * sigma₁ h

/-- Symmetric Jucys–Murphy central sum `C_JM = J_2 + J_3 ∈ Z(H3A R h)`. -/
def jmSum (h : R) : H3A R h := jm₂ h + jm₃ h

/-- Denominator-free central `(2,1)` Wedderburn projector in `H3A R h`:
`E_{(2,1)}(h) = C_JM^2 - (h^4 + 5 h^2 + 4) • C_JM + (h^2 + 4) • 1`. -/
def centralProj21 (h : R) : H3A R h :=
  jmSum h * jmSum h - (h ^ 4 + 5 * h ^ 2 + 4) • jmSum h + (h ^ 2 + 4) • 1

lemma jm₂_coords (h : R) : (jm₂ h).v = ![1, h, 0, 0, 0, 0] := by
  funext i; fin_cases i <;> simp [jm₂, sigma₀, mulNF, mulσ₀, mulσ₁]

lemma jm₃_coords (h : R) : (jm₃ h).v = ![1, 0, h, 0, 0, h] := by
  have hstep : (sigma₁ h * jm₂ h).v = ![0, 0, 1, h, 0, 0] := by
    funext i
    change mulNF h (sigma₁ h).v (jm₂ h).v i = _
    rw [jm₂_coords]
    fin_cases i <;> simp [sigma₁, mulNF, mulσ₀, mulσ₁]
  funext i
  change mulNF h (sigma₁ h * jm₂ h).v (sigma₁ h).v i = _
  rw [hstep]
  fin_cases i <;> simp [sigma₁, mulNF, mulσ₀, mulσ₁]

lemma jmSum_coords (h : R) : (jmSum h).v = ![2, h, h, 0, 0, h] := by
  funext i
  change ((jm₂ h).v + (jm₃ h).v) i = _
  simp only [Pi.add_apply, jm₂_coords, jm₃_coords]
  fin_cases i <;> (simp; try ring)

lemma centralProj21_coords (h : R) :
    (centralProj21 h).v =
      ![-(2 * h ^ 4 + 6 * h ^ 2), -(h ^ 5 + 3 * h ^ 3), -(h ^ 5 + 3 * h ^ 3),
        h ^ 4 + 3 * h ^ 2, h ^ 4 + 3 * h ^ 2, 0] := by
  funext i
  simp only [centralProj21, H3A.add_v, H3A_sub_v, H3A.mul_v, H3A.smul_v, H3A.one_v,
    Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  rw [jmSum_coords]
  fin_cases i <;> (simp [mulNF, mulσ₀, mulσ₁, unitNF]; try ring)

/-- Jucys–Murphy commutativity `J_2 * J_3 = J_3 * J_2` in `H3A R h`. -/
theorem jm₂_comm_jm₃ (h : R) :
    jm₂ h * jm₃ h = jm₃ h * jm₂ h := by
  apply H3A.ext; funext i
  simp only [H3A.mul_v]
  rw [jm₂_coords, jm₃_coords]
  fin_cases i <;> (simp [mulNF, mulσ₀, mulσ₁]; try ring)

/-- `jmSum = J_2 + J_3` lies in the center of `H3A R h`. -/
theorem jmSum_central (h : R) (x : H3A R h) :
    jmSum h * x = x * jmSum h := by
  apply H3A.ext; funext i
  simp only [H3A.mul_v]
  rw [jmSum_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- `centralProj21 h` lies in the center of `H3A R h`. -/
theorem centralProj21_central (h : R) (x : H3A R h) :
    centralProj21 h * x = x * centralProj21 h := by
  apply H3A.ext; funext i
  simp only [H3A.mul_v]
  rw [centralProj21_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- When `h = q - q⁻¹` (`q : Rˣ`), `centralProj21 h` factors as
`(C_JM - (q^2 + q^4) • 1) * (C_JM - (q⁻² + q⁻⁴) • 1)`. -/
theorem centralProj21_factored (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    centralProj21 h =
      (jmSum h - (qv ^ 2 + qv ^ 4) • 1) * (jmSum h - (qi ^ 2 + qi ^ 4) • 1) := by
  intro qv qi h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hsum : (qv ^ 2 + qv ^ 4) + (qi ^ 2 + qi ^ 4) = h ^ 4 + 5 * h ^ 2 + 4 := by
    dsimp only [qv, qi, h]
    linear_combination
      (4 * (q : R) ^ 2 - 6 * (q : R) * ((q⁻¹ : Rˣ) : R) +
        4 * (((q⁻¹ : Rˣ) : R) ^ 2) + 4) * hqi
  have hprod : (qv ^ 2 + qv ^ 4) * (qi ^ 2 + qi ^ 4) = h ^ 2 + 4 := by
    dsimp only [qv, qi, h]
    linear_combination
      ((q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) +
        (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
        (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) +
        (q : R) ^ 2 +
        (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) +
        2 * (q : R) * ((q⁻¹ : Rˣ) : R) +
        (((q⁻¹ : Rˣ) : R) ^ 2) + 4) * hqi
  apply H3A.ext; funext i
  have hsub :
      ((jmSum h - (qv ^ 2 + qv ^ 4) • (1 : H3A R h)) *
        (jmSum h - (qi ^ 2 + qi ^ 4) • (1 : H3A R h))).v i =
      (jmSum h * jmSum h -
        ((qv ^ 2 + qv ^ 4) + (qi ^ 2 + qi ^ 4)) • jmSum h +
        ((qv ^ 2 + qv ^ 4) * (qi ^ 2 + qi ^ 4)) • (1 : H3A R h)).v i := by
    fin_cases i <;>
      simp [mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul] <;>
      ring
  rw [hsub, hsum, hprod]
  rfl

/-- `centralProj21 h` annihilates the `(3)` one-dimensional character (`σ_i ↦ q`). -/
theorem chi3_centralProj21 (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chiNF (q : R) (centralProj21 h).v = 0 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [centralProj21_coords]
  simp [chiNF]
  dsimp only [h]
  linear_combination
    (2 * (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 + 3 * ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2)) * hqi

/-- `centralProj21 h` annihilates the `(1,1,1)` one-dimensional character (`σ_i ↦ -q⁻¹`). -/
theorem chi111_centralProj21 (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chiNF (-((q⁻¹ : Rˣ) : R)) (centralProj21 h).v = 0 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [centralProj21_coords]
  simp [chiNF]
  dsimp only [h]
  linear_combination
    (2 * (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 + 3 * ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2)) * hqi

/-- **Scaled central idempotent law for `centralProj21 h` over every `[CommRing R]`:**
`E_{(2,1)}(h)^2 = (-h^2 (h^2 + 3)^2) • E_{(2,1)}(h)` (`-h^2 [3]_q^2` when `h = q - q⁻¹`). -/
theorem centralProj21_sq (h : R) :
    centralProj21 h * centralProj21 h =
      (-(h ^ 2) * (h ^ 2 + 3) ^ 2) • centralProj21 h := by
  apply H3A.ext; funext i
  simp only [H3A.mul_v, H3A.smul_v, Pi.smul_apply, smul_eq_mul]
  rw [centralProj21_coords]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- **Pre-fibre `(2,1)` quadratic characteristic identity for `V` in `H3A R h`:**
`E_{(2,1)}(h) * (V^2 + (1 + h^2) • V + 1) = 0` for every `[CommRing R]` and `h : R`. -/
theorem centralProj21_annihilates_borromeanV_quadratic (h : R) :
    centralProj21 h * (borromeanV2 h + (1 + h ^ 2) • borromeanV h + 1) = 0 := by
  have hquad : (borromeanV2 h + (1 + h ^ 2) • borromeanV h + 1).v =
      ![h ^ 2 + 1, -h, -h, 1, 1, 0] := by
    funext i
    simp only [H3A.add_v, H3A.smul_v, H3A.one_v, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [borromeanV2_coords, borromeanV_coords]
    fin_cases i <;> (simp [unitNF]; try ring)
  apply H3A.ext; funext i
  simp only [H3A.mul_v, H3A.zero_v]
  rw [centralProj21_coords, hquad]
  fin_cases i <;> (simp [mulNF, mulσ₀, mulσ₁]; try ring)

/-- **Pre-fibre `(2,1)` Borromean cube reduction in `H3A R h` (Theorem 2.3(3) without arrays):**
`E_{(2,1)}(h) * (V^3 - h^2 (h^2 + 2) • V - (1 + h^2) • 1) = 0` over every `[CommRing R]`. -/
theorem centralProj21_borromeanV3_reduction (h : R) :
    centralProj21 h *
      (borromeanV3 h - (h ^ 2 * (h ^ 2 + 2)) • borromeanV h - (1 + h ^ 2) • 1) = 0 := by
  have hcube :
      (borromeanV3 h - (h ^ 2 * (h ^ 2 + 2)) • borromeanV h - (1 + h ^ 2) • 1).v =
      ![-(h ^ 4) - h ^ 2, h ^ 3, h ^ 3, -(h ^ 2), -(h ^ 2), 0] := by
    funext i
    simp only [H3A_sub_v, H3A.smul_v, H3A.one_v, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    rw [borromeanV3_coords, borromeanV_coords]
    fin_cases i <;> (simp [unitNF]; try ring)
  apply H3A.ext; funext i
  simp only [H3A.mul_v, H3A.zero_v]
  rw [centralProj21_coords, hcube]
  fin_cases i <;> (simp [mulNF, mulσ₀, mulσ₁]; try ring)

end StageT2HeckeH3

/-! ## §2 Radical-Free `(2,1)` Character & Diquark Polarization Split (`P_scalar` vs `P_axial`) -/

section DiquarkPolarization

variable {R : Type*} [CommRing R]

/-- Denominator-free two-dimensional irreducible character `χ_{(2,1)}` on `H3A R h`, taking
basis values `(2, h, h, -1, -1, 0)` on `[1, σ_0, σ_1, σ_1 σ_0, σ_0 σ_1, σ_0 σ_1 σ_0]`. -/
def chi21R (h : R) (x : H3A R h) : R :=
  2 * x.v 0 + h * (x.v 1 + x.v 2) - x.v 3 - x.v 4

/-- `chi21R` is additive on `H3A R h`. -/
theorem chi21R_add (h : R) (x y : H3A R h) :
    chi21R h (x + y) = chi21R h x + chi21R h y := by
  simp [chi21R]; ring

/-- `chi21R` is `R`-homogeneous on `H3A R h`. -/
theorem chi21R_smul (h c : R) (x : H3A R h) :
    chi21R h (c • x) = c * chi21R h x := by
  simp [chi21R, smul_eq_mul]; ring

/-- **`chi21R` is a cyclic trace on `H3A R h`:** `χ_{(2,1)}(x * y) = χ_{(2,1)}(y * x)`. -/
theorem chi21R_cyclic (h : R) (x y : H3A R h) :
    chi21R h (x * y) = chi21R h (y * x) := by
  simp [chi21R, mulNF, mulσ₀, mulσ₁]; ring

/-- Dimension of the `(2,1)` sector: `χ_{(2,1)}(1) = 2`. -/
@[simp]
theorem chi21R_one (h : R) : chi21R h (1 : H3A R h) = 2 := by
  simp [chi21R, unitNF]

/-- **Triviality of `V^3` on both one-dimensional sectors `(3)` and `(1,1,1)` (Theorem 2.3(1)):**
`χ_{(3)}(V^3) = 1` and `χ_{(1,1,1)}(V^3) = 1` over every `[CommRing R]`. -/
theorem chi1D_borromeanV3 (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chiNF (q : R) (borromeanV3 h).v = 1 ∧
    chiNF (-((q⁻¹ : Rˣ) : R)) (borromeanV3 h).v = 1 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  constructor
  · rw [borromeanV3_coords]; simp [chiNF]; dsimp only [h]
    linear_combination
      ((q : R) ^ 4 - 4 * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
        6 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) -
        4 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) +
        (((q⁻¹ : Rˣ) : R) ^ 4)) * hqi
  · rw [borromeanV3_coords]; simp [chiNF]; dsimp only [h]
    linear_combination
      ((q : R) ^ 4 - 4 * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
        6 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) -
        4 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) +
        (((q⁻¹ : Rˣ) : R) ^ 4)) * hqi

/-- **`(2,1)` character values of `V` and `V^3` (Theorem 2.3(2)–(3)):**
`χ_{(2,1)}(V) = -(1 + h^2)` and `χ_{(2,1)}(V^3) = 2 - 3 h^4 - h^6`. -/
theorem chi21R_borromeanV_and_V3 (h : R) :
    chi21R h (borromeanV h) = -(1 + h ^ 2) ∧
    chi21R h (borromeanV3 h) = 2 - 3 * h ^ 4 - h ^ 6 := by
  constructor
  · simp only [chi21R]; rw [borromeanV_coords]; simp; ring
  · simp only [chi21R]; rw [borromeanV3_coords]; simp; ring

/-- **Cleared Borromean trace factor identity (Theorem 2.3(3)):**
`[2]_q · χ_{(2,1)}(V^3) + [4]_q · 1 = [2]_q^3 - [2]_q · (3 h^4 + h^6)`, where
`[2]_q = q + q⁻¹` and `[4]_q = (h^2 + 2) [2]_q = q^3 + q + q⁻¹ + q⁻³`. -/
theorem borromean_trace_factor_cleared (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let twoQ : R := qv + qi
    let fourQ : R := (h ^ 2 + 2) * twoQ
    twoQ * chi21R h (borromeanV3 h) + fourQ =
      twoQ ^ 3 - twoQ * (3 * h ^ 4 + h ^ 6) := by
  intro qv qi h twoQ fourQ
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [(chi21R_borromeanV_and_V3 h).2]
  dsimp only [twoQ, fourQ, h, qv, qi]
  linear_combination (-4 * (q : R) - 4 * ((q⁻¹ : Rˣ) : R)) * hqi

/-- Unnormalized spin-`0` **scalar diquark projector** `P_scalar = q • 1 - σ_0 ∈ H3A R h`
(projects onto `σ_0 = -q⁻¹` inside `H_2(q) ⊂ H_3(q)`). -/
def diquarkScalarProj (q : Rˣ) :
    H3A R ((q : R) - ((q⁻¹ : Rˣ) : R)) :=
  (q : R) • 1 - sigma₀ ((q : R) - ((q⁻¹ : Rˣ) : R))

/-- Unnormalized spin-`1` **axial-vector diquark projector** `P_axial = σ_0 + q⁻¹ • 1 ∈ H3A R h`
(projects onto `σ_0 = +q` inside `H_2(q) ⊂ H_3(q)`). -/
def diquarkAxialProj (q : Rˣ) :
    H3A R ((q : R) - ((q⁻¹ : Rˣ) : R)) :=
  sigma₀ ((q : R) - ((q⁻¹ : Rˣ) : R)) + (((q⁻¹ : Rˣ) : R)) • 1

/-- Polynomial **scalar-minus-axial diquark contrast** `P_scalar - P_axial = h • 1 - 2 • σ_0 ∈ H3A R h`
(defined over every `[CommRing R]` and `h : R`). -/
def diquarkContrast (h : R) : H3A R h :=
  h • 1 - (2 : R) • sigma₀ h

/-- **Diquark projector algebra in `H3A R h`:**
`P_scalar + P_axial = [2]_q • 1`, `P_scalar - P_axial = h • 1 - 2 • σ_0`,
`P_scalar^2 = [2]_q • P_scalar`, `P_axial^2 = [2]_q • P_axial`,
`P_scalar * P_axial = 0`, `P_axial * P_scalar = 0`, and each has rank-`1` `(2,1)` trace `[2]_q`. -/
theorem diquarkProj_laws (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let twoQ : R := qv + qi
    diquarkScalarProj q + diquarkAxialProj q = twoQ • (1 : H3A R h) ∧
    diquarkScalarProj q - diquarkAxialProj q = diquarkContrast h ∧
    diquarkScalarProj q * diquarkScalarProj q = twoQ • diquarkScalarProj q ∧
    diquarkAxialProj q * diquarkAxialProj q = twoQ • diquarkAxialProj q ∧
    diquarkScalarProj q * diquarkAxialProj q = 0 ∧
    diquarkAxialProj q * diquarkScalarProj q = 0 ∧
    chi21R h (diquarkScalarProj q) = twoQ ∧
    chi21R h (diquarkAxialProj q) = twoQ := by
  intro qv qi h twoQ
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply H3A.ext; funext i
    fin_cases i <;>
      (simp [diquarkScalarProj, diquarkAxialProj, sigma₀, unitNF, smul_eq_mul, twoQ, qv, qi]; try ring)
  · apply H3A.ext; funext i
    fin_cases i <;>
      (simp [diquarkScalarProj, diquarkAxialProj, diquarkContrast, sigma₀, unitNF,
        smul_eq_mul, h, qv, qi]; try ring)
  · apply H3A.ext; funext i
    fin_cases i <;>
      (simp [diquarkScalarProj, sigma₀, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul,
        twoQ, qv, qi]; try ring; try (linear_combination -hqi); try (linear_combination hqi))
  · apply H3A.ext; funext i
    fin_cases i <;>
      (simp [diquarkAxialProj, sigma₀, mulNF, mulσ₀, mulσ₁, unitNF, smul_eq_mul,
        twoQ, qv, qi]; try ring; try (linear_combination -hqi); try (linear_combination hqi))
  · apply H3A.ext; funext i
    fin_cases i <;>
      (simp [diquarkScalarProj, diquarkAxialProj, sigma₀, mulNF, mulσ₀, mulσ₁,
        unitNF, smul_eq_mul]; try ring; try (linear_combination hqi); try (linear_combination -hqi))
  · apply H3A.ext; funext i
    fin_cases i <;>
      (simp [diquarkScalarProj, diquarkAxialProj, sigma₀, mulNF, mulσ₀, mulσ₁,
        unitNF, smul_eq_mul]; try ring; try (linear_combination hqi); try (linear_combination -hqi))
  · simp [chi21R, diquarkScalarProj, sigma₀, unitNF, smul_eq_mul, twoQ, h, qv, qi]
    ring
  · simp [chi21R, diquarkAxialProj, sigma₀, unitNF, smul_eq_mul, twoQ, h, qv, qi]
    ring

/-- Cubic bar-odd diquark polarization numerator `h^3 (h^2 + 2) (h^2 + 3)`. -/
def diquarkPolarizationNum (h : R) : R :=
  h ^ 3 * (h ^ 2 + 2) * (h ^ 2 + 3)

/-- Fourth-order bar-even Borromean diquark splitting numerator `h^4 (h^2 + 2) (h^2 + 3)`. -/
def borromeanSplitNum (h : R) : R :=
  h ^ 4 * (h ^ 2 + 2) * (h ^ 2 + 3)

/-- **Exact Stage-`T2` Borromean Diquark Polarization Split (Theorem 2.3(4) without radicals or arrays):**
In `H3A R h`, `χ_{(2,1)}((P_scalar - P_axial) * V^3) = χ_{(2,1)}((h • 1 - 2 • σ_0) * V^3) = h^3 (h^2 + 2) (h^2 + 3)`.
When `h = q - q⁻¹` (`q : Rˣ`), this equals `h^3 (q^2 + q⁻²) (q^2 + 1 + q⁻²) = [2]_q · Δ_diag(V^3)`. -/
theorem chi21R_diquarkContrast_borromeanV3 (h : R) :
    chi21R h (diquarkContrast h * borromeanV3 h) = diquarkPolarizationNum h := by
  have hd : (diquarkContrast h).v = ![h, -2, 0, 0, 0, 0] := by
    funext i; fin_cases i <;> simp [diquarkContrast, sigma₀, unitNF, smul_eq_mul]
  simp only [chi21R, H3A.mul_v]
  rw [hd, borromeanV3_coords]
  simp [diquarkPolarizationNum, mulNF, mulσ₀, mulσ₁]
  ring

/-- Equivalence of `diquarkPolarizationNum (q - q⁻¹)` with `h^3 (q^2 + q⁻²) [3]_q` and
`borromeanSplitNum (q - q⁻¹)` with `h^4 (q^2 + q⁻²) [3]_q`. -/
theorem borromeanSplitNum_q_form (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let threeQ : R := qv ^ 2 + 1 + qi ^ 2
    chi21R h ((diquarkScalarProj q - diquarkAxialProj q) * borromeanV3 h) =
      h ^ 3 * (qv ^ 2 + qi ^ 2) * threeQ ∧
    h * chi21R h ((diquarkScalarProj q - diquarkAxialProj q) * borromeanV3 h) =
      borromeanSplitNum h ∧
    borromeanSplitNum h = h ^ 4 * (qv ^ 2 + qi ^ 2) * threeQ := by
  intro qv qi h threeQ
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [(diquarkProj_laws q).2.1, chi21R_diquarkContrast_borromeanV3]
  have hq2 : h ^ 2 + 2 = qv ^ 2 + qi ^ 2 := by
    dsimp only [h, qv, qi]; linear_combination -2 * hqi
  have hq3 : h ^ 2 + 3 = threeQ := by
    dsimp only [h, threeQ, qv, qi]; linear_combination -2 * hqi
  refine ⟨?_, ?_, ?_⟩
  · unfold diquarkPolarizationNum; rw [hq2, hq3]
  · unfold diquarkPolarizationNum borromeanSplitNum; ring
  · unfold borromeanSplitNum; rw [hq2, hq3]

/-- Bar-odd parity of `diquarkPolarizationNum` (`h ↦ -h`) and bar-even parity of `borromeanSplitNum`. -/
theorem diquarkPolarization_bar_parity (h : R) :
    diquarkPolarizationNum (-h) = -diquarkPolarizationNum h ∧
    borromeanSplitNum (-h) = borromeanSplitNum h := by
  constructor <;> simp [diquarkPolarizationNum, borromeanSplitNum] <;> ring

end DiquarkPolarization

/-! ## §3 Trace-Free Quark Charge Quadrupole `Q_iso` & Radical-Free Spin–Flavour Contraction -/

section TraceFreeChargeQuadrupole

variable {R : Type*} [CommRing R]

/-- Cleared constituent quark charges (`3 Q_u = +2`, `3 Q_d = -1`). -/
def clearedUpCharge : R := 2
def clearedDownCharge : R := -1

/-- Cleared diquark-vs.-spectator electric charge quadrupole
`Q_quad(e_1, e_2, e_3) = (e_1 + e_2) - 2 e_3 = 6 · ((Q_1 + Q_2)/2 - Q_3)`. -/
def chargeQuad (e₁ e₂ e₃ : R) : R := (e₁ + e₂) - 2 * e₃

/-- Cleared pairwise Coulomb charge product sum `e_1 e_2 + e_1 e_3 + e_2 e_3 = 9 Q_pair`. -/
def clearedPairCharge (e₁ e₂ e₃ : R) : R := e₁ * e₂ + e₁ * e₃ + e₂ * e₃

/-- Cleared constituent self-charge sum `e_1^2 + e_2^2 + e_3^2 = 9 Q_self`. -/
def clearedSelfCharge (e₁ e₂ e₃ : R) : R := e₁ ^ 2 + e₂ ^ 2 + e₃ ^ 2

/-- **Exact hypercharge cancellation (Theorem 2.4):** shifting all three strand charges by any
constant `y : R` cancels identically in `chargeQuad`. -/
theorem chargeQuad_hypercharge_invariant (e₁ e₂ e₃ y : R) :
    chargeQuad (e₁ + y) (e₂ + y) (e₃ + y) = chargeQuad e₁ e₂ e₃ := by
  unfold chargeQuad; ring

/-- **Proton `{uud, udu, duu}` vs. Neutron `{ddu, dud, udd}` Charge Quadrupole & EM Contrast (Theorem 2.4(1)):**
1. Proton cleared quadrupole values across `(uud, udu, duu)` are `(+6, -3, -3)`, with cyclic sum `0`;
2. Neutron cleared quadrupole values across `(ddu, dud, udd)` are `(-6, +3, +3)`, with cyclic sum `0`;
3. `u ↔ d` Weyl isospin reflection negates `chargeQuad` on every placement (`Q_quad^{(n)} = -Q_quad^{(p)}`);
4. Cleared pairwise and self-charge contrasts satisfy `Q_pair(n) - Q_pair(p) = -3` (`= 9 · (-1/3)`)
   and `Q_self(n) - Q_self(p) = -3` (`= 9 · (-1/3)`), opposite in sign to the strong diquark split. -/
theorem chargeQuad_bulk_cancel_and_em_contrast :
    let u : R := clearedUpCharge
    let d : R := clearedDownCharge
    chargeQuad u u d = 6 ∧
    chargeQuad u d u = -3 ∧
    chargeQuad d u u = -3 ∧
    chargeQuad u u d + chargeQuad u d u + chargeQuad d u u = 0 ∧
    chargeQuad d d u = -6 ∧
    chargeQuad d u d = 3 ∧
    chargeQuad u d d = 3 ∧
    chargeQuad d d u + chargeQuad d u d + chargeQuad u d d = 0 ∧
    chargeQuad d d u = -chargeQuad u u d ∧
    chargeQuad d u d = -chargeQuad u d u ∧
    chargeQuad u d d = -chargeQuad d u u ∧
    clearedPairCharge d d u - clearedPairCharge u u d = -3 ∧
    clearedSelfCharge d d u - clearedSelfCharge u u d = -3 := by
  dsimp only [clearedUpCharge, clearedDownCharge, chargeQuad, clearedPairCharge, clearedSelfCharge]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Cleared `q`-Cartan quadrupole `2 Q_iso^{(p)} = (+2 h, -h, -h)` on proton placements `[uud, udu, duu]`
and `2 Q_iso^{(n)} = (-2 h, +h, +h)` on neutron placements `[ddu, dud, udd]`. -/
def qCartanQuadProton (h : R) : Fin 3 → R
  | ⟨0, _⟩ => 2 * h
  | ⟨1, _⟩ => -h
  | ⟨2, _⟩ => -h

def qCartanQuadNeutron (h : R) : Fin 3 → R
  | ⟨0, _⟩ => -(2 * h)
  | ⟨1, _⟩ => h
  | ⟨2, _⟩ => h

/-- Neutron-minus-proton `q`-Cartan quadrupole contrast `2 ΔQ_iso = 2 (Q_iso^{(n)} - Q_iso^{(p)}) = (-4 h, 2 h, 2 h)`. -/
def qCartanQuadContrast (h : R) (k : Fin 3) : R :=
  qCartanQuadNeutron h k - qCartanQuadProton h k

/-- Unnormalized mixed-symmetry `(2,1)` flavour vectors on `[uud, udu, duu]` (`0` radicals!):
* `flavourScalarVec = (0, 1, -1)` (scalar diquark, squared norm `2`),
* `flavourAxialVec  = (2, -1, -1)` (axial-vector diquark, squared norm `6`),
* `flavourSymVec    = (1, 1, 1)` (totally symmetric `(3)` decuplet, squared norm `3`). -/
def flavourScalarVec : Fin 3 → R
  | ⟨0, _⟩ => 0
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => -1

def flavourAxialVec : Fin 3 → R
  | ⟨0, _⟩ => 2
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => -1

def flavourSymVec : Fin 3 → R
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => 1

/-- Three-component bilinear dot product on `Fin 3 → R` (no array imports). -/
def dot₃ (u v : Fin 3 → R) : R :=
  u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- Three-component weighted quadratic pairing `∑_{k=0}^2 u_k · w_k · v_k` on `Fin 3 → R`. -/
def quadPair₃ (w u v : Fin 3 → R) : R :=
  u 0 * w 0 * v 0 + u 1 * w 1 * v 1 + u 2 * w 2 * v 2

/-- **Radical-Free `(2,1)` Flavour Quadrupole Diagonalization & Double Oddness (Theorem 2.4(1)–(2)):**
1. Cyclic bulk trace of `qCartanQuadProton` and `qCartanQuadNeutron` vanishes, and both are doubly odd
   (negated by `u ↔ d` Weyl reflection and by `h ↦ -h` bar involution);
2. `(flavourSymVec, flavourScalarVec, flavourAxialVec)` are pairwise orthogonal with squared norms `(3, 2, 6)`;
3. On `(flavourScalarVec, flavourAxialVec)`, `2 ΔQ_iso` is strictly diagonal (`0` scalar–axial cross term)
   with cleared expectations `(+2 h) · ‖v_scalar‖² = +4 h` (normalized eigenvalue `+h` on `ΔQ_iso`)
   and `(-2 h) · ‖v_axial‖² = -12 h` (normalized eigenvalue `-h` on `ΔQ_iso`). -/
theorem qCartanQuad_flavour_diagonalization (h : R) :
    (qCartanQuadProton h 0 + qCartanQuadProton h 1 + qCartanQuadProton h 2 = 0) ∧
    (∀ k : Fin 3, qCartanQuadNeutron h k = -qCartanQuadProton h k) ∧
    (∀ k : Fin 3, qCartanQuadProton (-h) k = -qCartanQuadProton h k) ∧
    dot₃ (flavourScalarVec : Fin 3 → R) flavourScalarVec = 2 ∧
    dot₃ (flavourAxialVec : Fin 3 → R) flavourAxialVec = 6 ∧
    dot₃ (flavourSymVec : Fin 3 → R) flavourSymVec = 3 ∧
    dot₃ (flavourScalarVec : Fin 3 → R) flavourAxialVec = 0 ∧
    dot₃ (flavourScalarVec : Fin 3 → R) flavourSymVec = 0 ∧
    dot₃ (flavourAxialVec : Fin 3 → R) flavourSymVec = 0 ∧
    quadPair₃ (qCartanQuadContrast h) flavourScalarVec flavourAxialVec = 0 ∧
    quadPair₃ (qCartanQuadContrast h) flavourScalarVec flavourScalarVec =
      (2 * h) * dot₃ flavourScalarVec flavourScalarVec ∧
    quadPair₃ (qCartanQuadContrast h) flavourAxialVec flavourAxialVec =
      (-(2 * h)) * dot₃ flavourAxialVec flavourAxialVec := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [qCartanQuadProton]; ring
  · intro k; fin_cases k <;> (simp [qCartanQuadNeutron, qCartanQuadProton]; try ring)
  · intro k; fin_cases k <;> (simp [qCartanQuadProton]; try ring)
  · simp [dot₃, flavourScalarVec]; norm_num
  · simp [dot₃, flavourAxialVec]; norm_num
  · simp [dot₃, flavourSymVec]; norm_num
  · simp [dot₃, flavourScalarVec, flavourAxialVec]
  · simp [dot₃, flavourScalarVec, flavourSymVec]
  · simp [dot₃, flavourAxialVec, flavourSymVec]; norm_num
  · simp [quadPair₃, qCartanQuadContrast, qCartanQuadNeutron, qCartanQuadProton,
      flavourScalarVec, flavourAxialVec]; ring
  · simp [quadPair₃, dot₃, qCartanQuadContrast, qCartanQuadNeutron, qCartanQuadProton,
      flavourScalarVec]; ring
  · simp [quadPair₃, dot₃, qCartanQuadContrast, qCartanQuadNeutron, qCartanQuadProton,
      flavourAxialVec]; ring

/-- **Exact Radical-Free `SU(6)` Spin–Flavour Borromean Contraction (Theorem 2.4(2)):**
Pairing the spin-`(2,1)` diquark projections `χ_{(2,1)}(P_scalar V^3)` and `χ_{(2,1)}(P_axial V^3)`
with the normalized flavour-`(2,1)` quadrupole eigenvalues `(+h, -h)` yields
`h · χ_{(2,1)}(P_scalar V^3) - h · χ_{(2,1)}(P_axial V^3) = borromeanSplitNum h = h^4 (h^2 + 2) (h^2 + 3)`. -/
theorem su6_spin_flavour_borromean_contraction (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    h * chi21R h (diquarkScalarProj q * borromeanV3 h) +
      (-h) * chi21R h (diquarkAxialProj q * borromeanV3 h) =
      borromeanSplitNum h := by
  intro h
  have hlin :
      chi21R h (diquarkScalarProj q * borromeanV3 h) -
        chi21R h (diquarkAxialProj q * borromeanV3 h) =
      chi21R h ((diquarkScalarProj q - diquarkAxialProj q) * borromeanV3 h) := by
    have hsub :
        (diquarkScalarProj q - diquarkAxialProj q) * borromeanV3 h =
          diquarkScalarProj q * borromeanV3 h - diquarkAxialProj q * borromeanV3 h :=
      sub_mul (diquarkScalarProj q) (diquarkAxialProj q) (borromeanV3 h)
    rw [hsub]
    simp [chi21R]
    ring
  calc
    h * chi21R h (diquarkScalarProj q * borromeanV3 h) +
        (-h) * chi21R h (diquarkAxialProj q * borromeanV3 h)
      = h * (chi21R h (diquarkScalarProj q * borromeanV3 h) -
          chi21R h (diquarkAxialProj q * borromeanV3 h)) := by ring
    _ = h * chi21R h ((diquarkScalarProj q - diquarkAxialProj q) * borromeanV3 h) := by rw [hlin]
    _ = borromeanSplitNum h := (borromeanSplitNum_q_form q).2.1

end TraceFreeChargeQuadrupole

/-! ## §4 Balanced Ribbon Twist, `q^{-1/2}` Framing Separation & `NucleonSplitScale` Bridge -/

section FramingAndNucleonSplitScale

/-- **Balanced ribbon Casimir ratio & `q^{-1/2}` R-matrix framing separation (Proposition 2.2 & Theorem 2.4(3)):**
Given a half-step unit `q_half : Rˣ` with `q_half^2 = q` (so `θ_{1/2} = q_half^3`, `θ_{3/2} = q_half^15`,
and `(q_half⁻¹ : R) = q^{-1/2}`):
1. Full ribbon twist ratio `θ_{3/2} · θ_{1/2}⁻¹ = q^6`;
2. Cleared additive separation of the `q^{-1/2}` framed split into the strong diquark polarization
   term `borromeanSplitNum h * m_p` plus the opposite-sign quadrupole framing shift
   `(q^{-1/2} - 1) * borromeanSplitNum h * m_p`;
3. Half-unit-free squared identity `q · [2]_q^6 · Δm_net^2 = (borromeanSplitNum h · m_p)^2` whenever
   `[2]_q^3 · Δm_net = q^{-1/2} · borromeanSplitNum h · m_p`. -/
theorem ribbon_ratio_and_framing_separation {R : Type*} [CommRing R]
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R))
    (mP dmStrong dmQuad dmNet : R)
    (hStrong : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * dmStrong =
      borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP)
    (hQuad : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * dmQuad =
      ((((q_half⁻¹ : Rˣ) : R)) - 1) * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP)
    (hNet : dmNet = dmStrong + dmQuad) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    let twoQ : R := (q : R) + ((q⁻¹ : Rˣ) : R)
    ((q_half : R) ^ 15 * (((q_half⁻¹ : Rˣ) : R) ^ 3) = (q : R) ^ 6) ∧
    (twoQ ^ 3 * dmNet = (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum h * mP) ∧
    ((q : R) * (twoQ ^ 6) * (dmNet ^ 2) = (borromeanSplitNum h * mP) ^ 2) := by
  intro h twoQ
  have hqhi : (q_half : R) * ((q_half⁻¹ : Rˣ) : R) = 1 := q_half.mul_inv
  have hnet_cl : twoQ ^ 3 * dmNet = (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum h * mP := by
    rw [hNet, mul_add]
    dsimp only [twoQ, h]
    linear_combination hStrong + hQuad
  refine ⟨?_, hnet_cl, ?_⟩
  · calc
      (q_half : R) ^ 15 * (((q_half⁻¹ : Rˣ) : R) ^ 3)
        = ((q_half : R) ^ 2) ^ 6 * ((q_half : R) * ((q_half⁻¹ : Rˣ) : R)) ^ 3 := by ring
      _ = (q : R) ^ 6 * 1 ^ 3 := by rw [hhalf, hqhi]
      _ = (q : R) ^ 6 := by ring
  · have hsq : (q : R) * (((q_half⁻¹ : Rˣ) : R) ^ 2) = 1 := by
      rw [← hhalf]
      calc
        (q_half : R) ^ 2 * (((q_half⁻¹ : Rˣ) : R) ^ 2)
          = ((q_half : R) * ((q_half⁻¹ : Rˣ) : R)) ^ 2 := by ring
        _ = 1 ^ 2 := by rw [hqhi]
        _ = 1 := by ring
    calc
      (q : R) * (twoQ ^ 6) * (dmNet ^ 2)
        = (q : R) * (twoQ ^ 3 * dmNet) ^ 2 := by ring
      _ = (q : R) * ((((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum h * mP) ^ 2 := by rw [hnet_cl]
      _ = ((q : R) * (((q_half⁻¹ : Rˣ) : R) ^ 2)) * (borromeanSplitNum h * mP) ^ 2 := by ring
      _ = (borromeanSplitNum h * mP) ^ 2 := by rw [hsq, one_mul]

/-- **Opposite-sign separation over any ordered commutative ring:** for `1 < q_half` (`q_half^2 = q`,
`h = q - q⁻¹ ≠ 0`) and `0 < m_p`, the strong Borromean diquark numerator is strictly positive while
the quadrupole framing shift numerator `(q^{-1/2} - 1) · borromeanSplitNum h · m_p` is strictly negative. -/
theorem strong_pos_and_quadrupole_neg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R))
    (mP : R) (hqh1 : (1 : R) < (q_half : R)) (hmP : 0 < mP) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    0 < borromeanSplitNum h * mP ∧
    ((((q_half⁻¹ : Rˣ) : R)) - 1) * borromeanSplitNum h * mP < 0 := by
  intro h
  have hqh_pos : (0 : R) < (q_half : R) := lt_trans zero_lt_one hqh1
  have hq_gt1 : (1 : R) < (q : R) := by
    rw [← hhalf]
    nlinarith
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one hq_gt1
  have hqi_eq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hh_pos : 0 < h := by
    have hmul : (q : R) * h = (q : R) ^ 2 - 1 := by
      dsimp only [h]; linear_combination -hqi_eq
    have hq2 : 0 < (q : R) ^ 2 - 1 := by nlinarith
    rw [← hmul] at hq2
    exact (mul_pos_iff_of_pos_left hq_pos).mp hq2
  have hnum_pos : 0 < borromeanSplitNum h := by
    unfold borromeanSplitNum
    have h4 : 0 < h ^ 4 := pow_pos hh_pos 4
    have h2 : 0 < h ^ 2 + 2 := by nlinarith
    have h3 : 0 < h ^ 2 + 3 := by nlinarith
    exact mul_pos (mul_pos h4 h2) h3
  have hstrong_pos : 0 < borromeanSplitNum h * mP := mul_pos hnum_pos hmP
  have hqhi_eq : (q_half : R) * ((q_half⁻¹ : Rˣ) : R) = 1 := q_half.mul_inv
  have hqhi_lt1 : (((q_half⁻¹ : Rˣ) : R)) - 1 < 0 := by
    have hprod : (q_half : R) * (1 - (((q_half⁻¹ : Rˣ) : R))) = (q_half : R) - 1 := by
      linear_combination -hqhi_eq
    have hpos_prod : 0 < (q_half : R) * (1 - (((q_half⁻¹ : Rˣ) : R))) := by linarith
    have hpos_diff : 0 < 1 - (((q_half⁻¹ : Rˣ) : R)) :=
      (mul_pos_iff_of_pos_left hqh_pos).mp hpos_prod
    linarith
  refine ⟨hstrong_pos, ?_⟩
  have hrew :
      ((((q_half⁻¹ : Rˣ) : R)) - 1) * borromeanSplitNum h * mP =
        ((((q_half⁻¹ : Rˣ) : R)) - 1) * (borromeanSplitNum h * mP) := by ring
  rw [hrew]
  exact mul_neg_of_neg_of_pos hqhi_lt1 hstrong_pos

/-- **Conditional physical-bridge hypothesis class (`ident:borromean-diquark-quadrupole-split`):**
Packages the zero-parameter `[CommRing R]` identification of the physical nucleon mass split
`Δm_{np} = m_n - m_p` and free-neutron decay energy `Q_{β⁻}(n) = Δm_{np} - m_e` with the `[2]_q^3`-normalized,
`q^{-1/2}`-framed `SU(6)` `(2,1) ⊗ (2,1)` Borromean diquark–quadrupole contraction at scale `m_p`.
Strictly `0` global instances are declared. -/
class BorromeanDiquarkQuadrupoleSplitClass (R : Type*) [CommRing R]
    (q q_half : Rˣ)
    (mP mN me deltaMStrong deltaMQuad deltaMnp qBeta : R) : Prop where
  /-- Half-step relation `q_half^2 = q`. -/
  half_sq : (q_half : R) ^ 2 = (q : R)
  /-- Cleared strong Borromean diquark polarization split `[2]_q^3 · Δm_strong = borromeanSplitNum(h) · m_p`. -/
  strong_diquark_split :
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMStrong =
      borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP
  /-- Cleared trace-free quadrupole R-framing shift `[2]_q^3 · Δm_quad = (q^{-1/2} - 1) · borromeanSplitNum(h) · m_p`. -/
  quadrupole_framing_shift :
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMQuad =
      ((((q_half⁻¹ : Rˣ) : R)) - 1) * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP
  /-- Additive two-term nucleon mass split `Δm_{np} = Δm_strong + Δm_quad`. -/
  net_np_split : deltaMnp = deltaMStrong + deltaMQuad
  /-- Neutron mass assembly `m_n = m_p + Δm_{np}`. -/
  neutron_mass_eq : mN = mP + deltaMnp
  /-- Free-neutron `β⁻` decay energy `Q_{β⁻}(n) = Δm_{np} - m_e`. -/
  free_neutron_qbeta_eq : qBeta = deltaMnp - me

/-- Derived consequences of `BorromeanDiquarkQuadrupoleSplitClass` over `[CommRing R]`. -/
theorem borromeanDiquarkQuadrupoleSplitClass_consequences {R : Type*} [CommRing R]
    (q q_half : Rˣ) (mP mN me deltaMStrong deltaMQuad deltaMnp qBeta : R)
    [hc : BorromeanDiquarkQuadrupoleSplitClass R q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta] :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    let twoQ : R := (q : R) + ((q⁻¹ : Rˣ) : R)
    twoQ ^ 3 * deltaMnp = (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum h * mP ∧
    (q : R) * (twoQ ^ 6) * (deltaMnp ^ 2) = (borromeanSplitNum h * mP) ^ 2 ∧
    mN = mP + me + qBeta := by
  intro h twoQ
  have hrib := ribbon_ratio_and_framing_separation q q_half hc.half_sq
    mP deltaMStrong deltaMQuad deltaMnp hc.strong_diquark_split hc.quadrupole_framing_shift hc.net_np_split
  refine ⟨hrib.2.1, hrib.2.2, ?_⟩
  rw [hc.neutron_mass_eq, hc.free_neutron_qbeta_eq]
  ring

/-- **Conditional discharge bridge to `QOU.Nuclear.SplitScale.NucleonSplitScale` (`C3`, reading `R2`):**
Whenever `[BorromeanDiquarkQuadrupoleSplitClass]` holds over an ordered commutative ring where `[2]_q^3`
is cancellable (`twoQ_pos : 0 < q + q⁻¹`), `0 < m_p`, and `epsBor ≥ 0` satisfies the cleared dimensionless
amplitude relation `[2]_q^3 · epsBor = q^{-1/2} · borromeanSplitNum(h)`, `NucleonSplitScale mP deltaMnp epsBor`
holds (`Λ = m_p`, `Δm_{np} = |epsBor| · m_p`, and `Q_{β⁻}(n) = |epsBor| · m_p - m_e`). -/
theorem nucleonSplitScale_of_borromeanDiquarkQuadrupole
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_half : Rˣ) (mP mN me deltaMStrong deltaMQuad deltaMnp qBeta epsBor : R)
    [hc : BorromeanDiquarkQuadrupoleSplitClass R q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta]
    (hmP : 0 < mP)
    (htwoQ : 0 < (q : R) + ((q⁻¹ : Rˣ) : R))
    (heps_nonneg : 0 ≤ epsBor)
    (heps : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * epsBor =
      (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R))) :
    NucleonSplitScale mP deltaMnp epsBor ∧
    qBeta = |epsBor| * mP - me := by
  have hcons := borromeanDiquarkQuadrupoleSplitClass_consequences
    q q_half mP mN me deltaMStrong deltaMQuad deltaMnp qBeta
  have hden_pos : 0 < ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 := pow_pos htwoQ 3
  have hden_ne : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 ≠ 0 := ne_of_gt hden_pos
  have hmul_eq :
      ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMnp =
        ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * (epsBor * mP) := by
    calc
      ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * deltaMnp
        = (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP := hcons.1
      _ = (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * epsBor) * mP := by rw [← heps]
      _ = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * (epsBor * mP) := by ring
  have hsplit_raw : deltaMnp = epsBor * mP := mul_left_cancel₀ hden_ne hmul_eq
  have habs : |epsBor| = epsBor := abs_of_nonneg heps_nonneg
  have hinst : NucleonSplitScale mP deltaMnp epsBor :=
    { scale_pos := hmP
      split_eq := by rw [habs, hsplit_raw] }
  exact ⟨hinst, @qbeta_eq_of_split R _ _ mP deltaMnp epsBor me qBeta hinst hc.free_neutron_qbeta_eq⟩

/-- **Non-vacuity / nontrivial rational consistency witness for `BorromeanDiquarkQuadrupoleSplitClass`:**
Instantiates `q_half = 2`, `q = 4` (`q ≠ 1`, `Δm_{np} ≠ 0`) over `ℚ` with zero free parameters. -/
theorem borromeanDiquarkQuadrupoleSplitClass_consistent :
    ∃ (q q_half : ℚˣ) (mP mN me dmStrong dmQuad dmNet qBeta : ℚ),
      (q : ℚ) ≠ 1 ∧ dmNet ≠ 0 ∧
      BorromeanDiquarkQuadrupoleSplitClass ℚ q q_half mP mN me dmStrong dmQuad dmNet qBeta := by
  let q_half : ℚˣ := Units.mk0 2 (by norm_num)
  let q : ℚˣ := Units.mk0 4 (by norm_num)
  let h : ℚ := (q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)
  let twoQ : ℚ := (q : ℚ) + ((q⁻¹ : ℚˣ) : ℚ)
  let mP : ℚ := twoQ ^ 3
  let me : ℚ := 1
  let dmStrong : ℚ := borromeanSplitNum h
  let dmQuad : ℚ := ((((q_half⁻¹ : ℚˣ) : ℚ)) - 1) * borromeanSplitNum h
  let dmNet : ℚ := dmStrong + dmQuad
  let mN : ℚ := mP + dmNet
  let qBeta : ℚ := dmNet - me
  refine ⟨q, q_half, mP, mN, me, dmStrong, dmQuad, dmNet, qBeta,
    by norm_num [q], ?_, ?_⟩
  · dsimp only [dmNet, dmStrong, dmQuad, borromeanSplitNum, h, q, q_half]
    norm_num
  · exact {
      half_sq := by norm_num [q, q_half]
      strong_diquark_split := by dsimp only [dmStrong, mP, twoQ, h]; ring
      quadrupole_framing_shift := by dsimp only [dmQuad, mP, twoQ, h]; ring
      net_np_split := rfl
      neutron_mass_eq := rfl
      free_neutron_qbeta_eq := rfl
    }

/-- **Bundled Stage-`T2` `[CommRing R]` package theorem for `prop:borromean-diquark-quadrupole-split`:**
Combines (1) the six-word `V^3 - 1` expansion and central Jucys–Murphy `(2,1)` Wedderburn projector
identities in `H3A R h`, (2) the `(3)/(1^3)/(2,1)` Borromean character evaluations and radical-free
`P_scalar - P_axial` diquark polarization trace `h^3 (h^2 + 2) (h^2 + 3)`, (3) the trace-free quark
charge quadrupole hypercharge cancellation, cyclic bulk vanishing, Weyl/bar double oddness, diagonal
flavour `(2,1)` action, and `SU(6)` spin–flavour contraction `h^4 (h^2 + 2) (h^2 + 3)`, and (4) the
balanced ribbon `q^6` ratio and `q^{-1/2}` R-framing additive separation. -/
theorem borromean_diquark_quadrupole_split_package {R : Type*} [CommRing R]
    (q q_half : Rˣ) (hhalf : (q_half : R) ^ 2 = (q : R))
    (mP dmStrong dmQuad dmNet : R)
    (hStrong : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * dmStrong =
      borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP)
    (hQuad : ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 * dmQuad =
      ((((q_half⁻¹ : Rˣ) : R)) - 1) * borromeanSplitNum ((q : R) - ((q⁻¹ : Rˣ) : R)) * mP)
    (hNet : dmNet = dmStrong + dmQuad) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    let twoQ : R := (q : R) + ((q⁻¹ : Rˣ) : R)
    (borromeanV3 h - 1 =
       -(h ^ 4) • (1 : H3A R h) -
       (h ^ 3 * (h ^ 2 + 1)) • sigma₀ h +
       (h ^ 3) • sigma₁ h +
       (h ^ 2 * (h ^ 2 + 1)) • (sigma₀ h * sigma₁ h) -
       (h ^ 2) • (sigma₁ h * sigma₀ h) ∧
     jm₂ h * jm₃ h = jm₃ h * jm₂ h ∧
     (∀ x : H3A R h, centralProj21 h * x = x * centralProj21 h) ∧
     centralProj21 h * centralProj21 h = (-(h ^ 2) * (h ^ 2 + 3) ^ 2) • centralProj21 h ∧
     centralProj21 h * (borromeanV2 h + (1 + h ^ 2) • borromeanV h + 1) = 0 ∧
     centralProj21 h *
       (borromeanV3 h - (h ^ 2 * (h ^ 2 + 2)) • borromeanV h - (1 + h ^ 2) • 1) = 0) ∧
    (chiNF (q : R) (borromeanV3 h).v = 1 ∧
     chiNF (-((q⁻¹ : Rˣ) : R)) (borromeanV3 h).v = 1 ∧
     chi21R h (borromeanV h) = -(1 + h ^ 2) ∧
     chi21R h (borromeanV3 h) = 2 - 3 * h ^ 4 - h ^ 6 ∧
     diquarkScalarProj q + diquarkAxialProj q = twoQ • (1 : H3A R h) ∧
     diquarkScalarProj q * diquarkAxialProj q = 0 ∧
     chi21R h (diquarkContrast h * borromeanV3 h) = diquarkPolarizationNum h) ∧
    ((∀ e₁ e₂ e₃ y : R, chargeQuad (e₁ + y) (e₂ + y) (e₃ + y) = chargeQuad e₁ e₂ e₃) ∧
     chargeQuad (clearedUpCharge : R) clearedUpCharge clearedDownCharge +
       chargeQuad clearedUpCharge clearedDownCharge clearedUpCharge +
       chargeQuad clearedDownCharge clearedUpCharge clearedUpCharge = 0 ∧
     clearedPairCharge (clearedDownCharge : R) clearedDownCharge clearedUpCharge -
       clearedPairCharge clearedUpCharge clearedUpCharge clearedDownCharge = -3 ∧
     quadPair₃ (qCartanQuadContrast h) flavourScalarVec flavourAxialVec = 0 ∧
     h * chi21R h (diquarkScalarProj q * borromeanV3 h) +
       (-h) * chi21R h (diquarkAxialProj q * borromeanV3 h) = borromeanSplitNum h) ∧
    ((q_half : R) ^ 15 * (((q_half⁻¹ : Rˣ) : R) ^ 3) = (q : R) ^ 6 ∧
     twoQ ^ 3 * dmNet = (((q_half⁻¹ : Rˣ) : R)) * borromeanSplitNum h * mP ∧
     (q : R) * (twoQ ^ 6) * (dmNet ^ 2) = (borromeanSplitNum h * mP) ^ 2) := by
  intro h twoQ
  have h1d := chi1D_borromeanV3 q
  have h21 := chi21R_borromeanV_and_V3 h
  have hdp := diquarkProj_laws q
  have hcq := chargeQuad_bulk_cancel_and_em_contrast (R := R)
  have hfl := qCartanQuad_flavour_diagonalization h
  have hrf := ribbon_ratio_and_framing_separation q q_half hhalf mP dmStrong dmQuad dmNet hStrong hQuad hNet
  exact ⟨⟨borromeanV3_sub_one_eq h, jm₂_comm_jm₃ h, centralProj21_central h,
          centralProj21_sq h, centralProj21_annihilates_borromeanV_quadratic h,
          centralProj21_borromeanV3_reduction h⟩,
         ⟨h1d.1, h1d.2, h21.1, h21.2, hdp.1, hdp.2.2.2.2.1,
          chi21R_diquarkContrast_borromeanV3 h⟩,
         ⟨chargeQuad_hypercharge_invariant, hcq.2.2.2.1, hcq.2.2.2.2.2.2.2.2.2.2.2.1,
          hfl.2.2.2.2.2.2.2.2.2.1, su6_spin_flavour_borromean_contraction q⟩,
         ⟨hrf.1, hrf.2.1, hrf.2.2⟩⟩

end FramingAndNucleonSplitScale

end QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit
