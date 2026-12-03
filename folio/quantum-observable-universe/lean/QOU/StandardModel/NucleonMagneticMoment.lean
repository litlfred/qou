import Mathlib.Tactic

/-!
# Constituent nucleon magnetic moments and the shared spin-isospin matrix element

The constituent one-body magnetic moment on a spin-up nucleon spin-flavour state is
`M = ∑ᵢ eᵢ σ_z⁽ⁱ⁾` with quark charge `eᵢ = 1/6 + τ₃⁽ⁱ⁾/2`. Writing
`S = ⟨∑ σ_z⟩` and `G = ⟨∑ σ_z τ₃⟩`, the proton and neutron moments (in units of a
constituent magneton, left open) are `μ_p = S/6 + G/2` and `μ_n = S/6 − G/2`; the
neutron is the isospin flip of the same state. The axial coupling reads the same `G`
through a depletion factor `d` (on the corpus row, `d = [3]_q/[2]_q²`):
`g_A = G · d`.

This file proves the algebra that is independent of any representation:

* `ratio_eq` : `μ_p / μ_n = (1 + 3G)/(1 − 3G)` at `S = 1`;
* `ratio_classical` : `G = 5/3` gives `−3/2`;
* `G_of_ratio` : the ratio determines `G` (the Möbius map is injective);
* `both_close_iff` : one `G` matches a ratio target `r` and an axial target `a`
  **iff** `a = d · (r − 1)/(3(r + 1))`. The targets are variables; no measured
  value enters.

The physical content — that a rank-(1,1) q-tensor operator exists whose spin-up
nucleon matrix element is the same `G` in the magnetic and the axial channel — is
not proved. It is the content of the conjecture class `SharedSpinIsospinElement`,
which has no instance.

-- Ref: [leitner2026] Precision tests, lepton magnetic-moment item (open).
-/

namespace QOU.StandardModel.NucleonMagneticMoment

variable {R : Type*} [Field R]

/-- Constituent proton moment at spin sum `S` and spin-isospin element `G`. -/
def muP (S G : R) : R := S / 6 + G / 2

/-- Constituent neutron moment: isospin flip of the same state. -/
def muN (S G : R) : R := S / 6 - G / 2

/-- Axial coupling through the depletion factor `d`. -/
def gA (d G : R) : R := G * d

/-- The magnetic ratio as a function of `G` at spin sum `S = 1`. -/
def ratioOf (G : R) : R := (1 + 3 * G) / (1 - 3 * G)

variable [CharZero R]

theorem ratio_eq (G : R) (h : 1 - 3 * G ≠ 0) :
    muP (1 : R) G / muN (1 : R) G = ratioOf G := by
  unfold muP muN ratioOf
  have h6 : (1 : R) / 6 - G / 2 = (1 - 3 * G) / 6 := by ring
  have h6' : (1 : R) / 6 + G / 2 = (1 + 3 * G) / 6 := by ring
  rw [h6, h6']
  field_simp

theorem ratio_classical : ratioOf (5 / 3 : R) = -3 / 2 := by
  unfold ratioOf
  norm_num

/-- The ratio determines `G`: `G = (r − 1)/(3(r + 1))`. -/
theorem G_of_ratio (G : R) (h : 1 - 3 * G ≠ 0) (hr : ratioOf G + 1 ≠ 0) :
    G = (ratioOf G - 1) / (3 * (ratioOf G + 1)) := by
  unfold ratioOf at hr ⊢
  have hsum : (1 + 3 * G) / (1 - 3 * G) + 1 = 2 / (1 - 3 * G) := by
    field_simp; ring
  have hdiff : (1 + 3 * G) / (1 - 3 * G) - 1 = 6 * G / (1 - 3 * G) := by
    field_simp; ring
  rw [hsum, hdiff]
  rw [eq_div_iff (mul_ne_zero three_ne_zero (div_ne_zero two_ne_zero h))]
  field_simp
  ring

/-- One `G` closes both a ratio target `r` and an axial target `a` iff the targets
satisfy `a = d · (r − 1)/(3(r + 1))`. -/
theorem both_close_iff (d r a : R) (hr : r + 1 ≠ 0) :
    (∃ G : R, 1 - 3 * G ≠ 0 ∧ ratioOf G = r ∧ gA d G = a) ↔
      a = d * ((r - 1) / (3 * (r + 1))) := by
  constructor
  · rintro ⟨G, hG, hrat, hax⟩
    have hrG : ratioOf G + 1 ≠ 0 := by rw [hrat]; exact hr
    have key := G_of_ratio G hG hrG
    rw [hrat] at key
    rw [← hax]; unfold gA; rw [key]; ring
  · intro ha
    have hden : 1 - 3 * ((r - 1) / (3 * (r + 1))) = 2 / (r + 1) := by
      field_simp; ring
    refine ⟨(r - 1) / (3 * (r + 1)), ?_, ?_, ?_⟩
    · rw [hden]; exact div_ne_zero two_ne_zero hr
    · unfold ratioOf
      have hnum : 1 + 3 * ((r - 1) / (3 * (r + 1))) = 2 * r / (r + 1) := by
        field_simp; ring
      rw [hden, hnum]
      field_simp
    · unfold gA; rw [ha]; ring

/-- **Conjecture (open, no instance).** The magnetic and axial channels read one
spin-isospin matrix element: there is a rank-(1,1) q-tensor operator whose spin-up
nucleon element `G` gives `μ_p = 1/6 + G/2`, `μ_n = 1/6 − G/2` and `g_A = G · d`.
The fields are hypotheses about given values; none is a conclusion of this file. -/
class SharedSpinIsospinElement (R : Type*) [Field R] where
  /-- Depletion factor of the axial channel. -/
  d : R
  /-- The spin-isospin element read by the magnetic operator. -/
  G_mag : R
  /-- The spin-isospin element read by the axial operator. -/
  G_ax : R
  /-- The physical proton and neutron moments and axial coupling. -/
  mu_p : R
  mu_n : R
  g_A : R
  /-- Magnetic channel. -/
  mu_p_eq : mu_p = muP 1 G_mag
  mu_n_eq : mu_n = muN 1 G_mag
  /-- Axial channel. -/
  g_A_eq : g_A = gA d G_ax
  /-- The shared-element hypothesis (SU(6)-type; the content of the conjecture). -/
  shared : G_mag = G_ax
  nondeg : 1 - 3 * G_mag ≠ 0

/-- Under the conjecture, the magnetic ratio fixes the axial coupling. -/
theorem gA_of_ratio [c : SharedSpinIsospinElement R]
    (hr : c.mu_p / c.mu_n + 1 ≠ 0) :
    c.g_A = c.d * ((c.mu_p / c.mu_n - 1) / (3 * (c.mu_p / c.mu_n + 1))) := by
  have hrat : c.mu_p / c.mu_n = ratioOf c.G_mag := by
    rw [c.mu_p_eq, c.mu_n_eq]; exact ratio_eq _ c.nondeg
  rw [hrat] at hr ⊢
  have key := G_of_ratio c.G_mag c.nondeg hr
  rw [c.g_A_eq, ← c.shared, ← key]
  unfold gA; ring

end QOU.StandardModel.NucleonMagneticMoment
