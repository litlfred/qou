import Mathlib.Tactic
import QOU.StandardModel.NucleonMagneticMoment

/-!
# The spin-up nucleon as a two-sector state: one weight from the state, a second from the magnetons

The spin-up proton of the constituent model is supported on two quark-occupation sectors:

* sector `a` : `u↑ u↑ d↓` (and its permutations),
* sector `b` : `u↑ u↓ d↑` (and its permutations).

Any normalised spin-up proton state, classical or built from `q`-Clebsch–Gordan coefficients,
puts weight `P_a` on sector `a` and `P_b` on sector `b`. The axial operator `∑ᵢ σ_z⁽ⁱ⁾ τ₃⁽ⁱ⁾`,
the spin `∑ᵢ σ_z⁽ⁱ⁾` and every flavour-diagonal magnetic operator `∑ᵢ μ_{f(i)} σ_z⁽ⁱ⁾` are
diagonal on the occupation basis, so their expectations are linear in `(P_a, P_b)` with the
sector values computed here from the quark labels.

This file proves, over a commutative ring:

* `axial_sectorA`, `axial_sectorB`, `spin_sectorA`, `spin_sectorB`, `charge3_*` : the sector
  values `3, −1` (axial), `1, 1` (spin), `5, −1` (three times the charge-weighted moment of the
  proton) and `−4, 2` (of the neutron), each computed from the three quark labels;
* `twoSector_muP`, `twoSector_muN` : with charge-proportional magnetons the moments are
  `muP 1 G` and `muN 1 G` of `NucleonMagneticMoment` at **the same** `G = 3 P_a − P_b` that the
  axial operator reads;
* `twoSector_reads_one_G` : so for the undeformed flavour-diagonal one-body operators the
  equality `G_mag = G_ax` is not a further hypothesis once both channels act on one state (the
  rank-one `q`-tensor operator of `conj:shared-spin-isospin-element` is not constructed here);
* `Gstate_one_sub` : the magnetic row's `G(q) = 3 − 4/[3]_q` is the state with `P_b = 1/[3]_q`,
  the classical `5/3` of the axial row the state with `P_b = 1/3`;
* `magneton_ratio_closes_iff` : with flavour magnetons `μ_u, μ_d` (the moment of a spin-up `u`
  and `d` quark), a ratio target `r` is met iff `μ_u (2P_a + rP_a − rP_b) = μ_d (P_a − P_b + 2rP_a)`;
* `magneton_ratio_classical` : at the classical weights `P_a = 2 P_b` (`2/3`, `1/3`) the target
  `r = −3/2` is met by the charge ratio `μ_u = −2 μ_d`.

Reading. Together with `NucleonMagneticMoment.both_close_iff`, the state contributes exactly
one weight `P_a` (equivalently `G`) to both channels. A pair of targets that `both_close_iff`
rules out for one `G` therefore cannot be reached by changing the state, including by any choice
of `q`-Clebsch–Gordan coefficients. The second weight has to be the magneton ratio `μ_d/μ_u`
(`magneton_ratio_closes_iff`) or a deformation of the operators themselves (a non-primitive
coproduct); which of the two is not decided here. The targets are variables: no measured value
enters any statement.

-- Ref: [leitner2026] Precision tests, lepton magnetic-moment item (open).
-/

namespace QOU.StandardModel.NucleonTwoSectorState

open QOU.StandardModel.NucleonMagneticMoment

/-- A constituent quark label: flavour `t` (`1` for `u`, `−1` for `d`) and spin `s` (`±1`). -/
abbrev Quark := ℤ × ℤ

/-- Sector `a` of the spin-up proton: `u↑ u↑ d↓`. -/
def sectorA : List Quark := [(1, 1), (1, 1), (-1, -1)]

/-- Sector `b` of the spin-up proton: `u↑ u↓ d↑`. -/
def sectorB : List Quark := [(1, 1), (1, -1), (-1, 1)]

/-- Isospin flip `u ↔ d` (the neutron sector of the same spin configuration). -/
def flip (L : List Quark) : List Quark := L.map fun x => (-x.1, x.2)

/-- Value of `∑ σ_z τ₃` on an occupation configuration. -/
def axialVal (L : List Quark) : ℤ := (L.map fun x => x.1 * x.2).sum

/-- Value of `∑ σ_z`. -/
def spinVal (L : List Quark) : ℤ := (L.map fun x => x.2).sum

/-- Three times the charge-weighted moment `∑ 3eᵢ σ_z`, with `3e_u = 2`, `3e_d = −1`
(`3e = (1 + 3t)/2`). -/
def charge3Val (L : List Quark) : ℤ := (L.map fun x => (1 + 3 * x.1) / 2 * x.2).sum

theorem axial_sectorA : axialVal sectorA = 3 := by decide
theorem axial_sectorB : axialVal sectorB = -1 := by decide
theorem spin_sectorA : spinVal sectorA = 1 := by decide
theorem spin_sectorB : spinVal sectorB = 1 := by decide
theorem charge3_sectorA : charge3Val sectorA = 5 := by decide
theorem charge3_sectorB : charge3Val sectorB = -1 := by decide
theorem charge3_flip_sectorA : charge3Val (flip sectorA) = -4 := by decide
theorem charge3_flip_sectorB : charge3Val (flip sectorB) = 2 := by decide

variable {R : Type*} [CommRing R]

/-- The axial element of a two-sector state with weights `P_a`, `P_b`. -/
def Gstate (Pa Pb : R) : R := Pa * (axialVal sectorA : R) + Pb * (axialVal sectorB : R)

theorem Gstate_eq (Pa Pb : R) : Gstate Pa Pb = 3 * Pa - Pb := by
  unfold Gstate; rw [axial_sectorA, axial_sectorB]; push_cast; ring

/-- Proton moment with charge-proportional magnetons (unit: the quark magneton). -/
noncomputable def muPstate (Pa Pb : R) : R :=
  Ring.inverse 3 * (Pa * (charge3Val sectorA : R) + Pb * (charge3Val sectorB : R))

/-- Neutron moment: the isospin flip of the same state. -/
noncomputable def muNstate (Pa Pb : R) : R :=
  Ring.inverse 3 * (Pa * (charge3Val (flip sectorA) : R) + Pb * (charge3Val (flip sectorB) : R))

theorem twoSector_muP (Pa Pb : R) (h6 : IsUnit (6 : R)) (hn : Pa + Pb = 1) :
    muPstate Pa Pb = muP 1 (Gstate Pa Pb) := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  unfold muPstate muP
  rw [Gstate_eq, charge3_sectorA, charge3_sectorB]
  have h2 : Ring.inverse (2 : R) = 3 * Ring.inverse 6 := by
    have : (2 : R) * (3 * Ring.inverse 6) = 1 := by linear_combination e6
    exact Ring.inverse_unit (⟨2, 3 * Ring.inverse 6, this, by rw [mul_comm]; exact this⟩ : Rˣ)
  have h3 : Ring.inverse (3 : R) = 2 * Ring.inverse 6 := by
    have : (3 : R) * (2 * Ring.inverse 6) = 1 := by linear_combination e6
    exact Ring.inverse_unit (⟨3, 2 * Ring.inverse 6, this, by rw [mul_comm]; exact this⟩ : Rˣ)
  rw [h2, h3]; push_cast
  linear_combination Ring.inverse (6 : R) * hn

theorem twoSector_muN (Pa Pb : R) (h6 : IsUnit (6 : R)) (hn : Pa + Pb = 1) :
    muNstate Pa Pb = muN 1 (Gstate Pa Pb) := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  unfold muNstate muN
  rw [Gstate_eq, charge3_flip_sectorA, charge3_flip_sectorB]
  have h2 : Ring.inverse (2 : R) = 3 * Ring.inverse 6 := by
    have : (2 : R) * (3 * Ring.inverse 6) = 1 := by linear_combination e6
    exact Ring.inverse_unit (⟨2, 3 * Ring.inverse 6, this, by rw [mul_comm]; exact this⟩ : Rˣ)
  have h3 : Ring.inverse (3 : R) = 2 * Ring.inverse 6 := by
    have : (3 : R) * (2 * Ring.inverse 6) = 1 := by linear_combination e6
    exact Ring.inverse_unit (⟨3, 2 * Ring.inverse 6, this, by rw [mul_comm]; exact this⟩ : Rˣ)
  rw [h2, h3]; push_cast
  linear_combination Ring.inverse (6 : R) * hn

/-- On every two-sector state, with charge-proportional magnetons, the magnetic and the axial
channel read the same `G = 3 P_a − P_b`. This is a statement about the undeformed
flavour-diagonal one-body operators; it does not construct the rank-one `q`-tensor operator of
`conj:shared-spin-isospin-element`, so it is not an instance of `SharedSpinIsospinElement`. -/
theorem twoSector_reads_one_G (Pa Pb : R) (h6 : IsUnit (6 : R)) (hn : Pa + Pb = 1) :
    muPstate Pa Pb = muP 1 (Gstate Pa Pb) ∧ muNstate Pa Pb = muN 1 (Gstate Pa Pb) ∧
      Gstate Pa Pb = 3 * Pa - Pb :=
  ⟨twoSector_muP Pa Pb h6 hn, twoSector_muN Pa Pb h6 hn, Gstate_eq Pa Pb⟩

/-- The magnetic row's element `G(q) = 3 − 4/[3]_q` is the two-sector state with
`P_b = 1/[3]_q` (here `x`), and the classical `G = 5/3` is `P_b = 1/3`. So the corpus axial row
(`5/3`) and magnetic row (`3 − 4/[3]_q`) evaluate the same operator on two different states. -/
theorem Gstate_one_sub (x : R) : Gstate (1 - x) x = 3 - 4 * x := by
  rw [Gstate_eq]; ring

/-- Proton moment with flavour magnetons `μ_u`, `μ_d` (moments of a spin-up `u`, `d` quark). -/
def muPflav (Pa Pb mu md : R) : R := Pa * (2 * mu - md) + Pb * md

/-- Neutron moment with flavour magnetons: the isospin flip. -/
def muNflav (Pa Pb mu md : R) : R := Pa * (2 * md - mu) + Pb * mu

/-- The magnetic ratio target `r` (`μ_p = r μ_n`) is a linear condition on the magnetons. -/
theorem magneton_ratio_closes_iff (Pa Pb mu md r : R) :
    muPflav Pa Pb mu md = r * muNflav Pa Pb mu md ↔
      mu * (2 * Pa + r * Pa - r * Pb) = md * (Pa - Pb + 2 * r * Pa) := by
  unfold muPflav muNflav
  constructor <;> intro h <;> linear_combination h

/-- Classical check: at the classical sector weights `P_a = 2 P_b` (`2/3` and `1/3`; the
condition is homogeneous in the weights, so normalisation does not enter) the target
`r = −3/2` (written `2r = −3`) is met by the charge ratio `μ_u = −2 μ_d`. -/
theorem magneton_ratio_classical (Pa Pb md r : R) (ha : Pa = 2 * Pb) (hr : 2 * r = -3) :
    (-2 * md) * (2 * Pa + r * Pa - r * Pb) = md * (Pa - Pb + 2 * r * Pa) := by
  linear_combination md * ha + md * (-2 * Pa + Pb) * hr

end QOU.StandardModel.NucleonTwoSectorState
