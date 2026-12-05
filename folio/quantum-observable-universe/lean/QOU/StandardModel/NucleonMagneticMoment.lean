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

Over a commutative ring in which `6` is a unit (`x / y` read as `x * Ring.inverse y`):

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

variable {R : Type*} [CommRing R]

private theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Rˣ)

/-- Constituent proton moment at spin sum `S` and spin-isospin element `G`
(`x / n` read as `x * Ring.inverse n`, the quotient over a field). -/
noncomputable def muP (S G : R) : R := S * Ring.inverse 6 + G * Ring.inverse 2

/-- Constituent neutron moment: isospin flip of the same state. -/
noncomputable def muN (S G : R) : R := S * Ring.inverse 6 - G * Ring.inverse 2

/-- Axial coupling through the depletion factor `d`. -/
def gA (d G : R) : R := G * d

/-- The magnetic ratio as a function of `G` at spin sum `S = 1`. -/
noncomputable def ratioOf (G : R) : R := (1 + 3 * G) * Ring.inverse (1 - 3 * G)

/-! The rational coefficients need `6` to be a unit (over a field: characteristic not `2, 3`;
the original statements assumed characteristic zero). -/

theorem two_three_mul_inverse (h6 : IsUnit (6 : R)) :
    (2 : R) * Ring.inverse 2 = 1 ∧ (3 : R) * Ring.inverse 3 = 1 ∧ (6 : R) * Ring.inverse 6 = 1 := by
  have h23 : IsUnit ((2 : R) * 3) := by rwa [show (2 : R) * 3 = 6 by norm_num]
  exact ⟨Ring.mul_inverse_cancel _ (isUnit_of_mul_isUnit_left h23),
    Ring.mul_inverse_cancel _ (isUnit_of_mul_isUnit_right h23), Ring.mul_inverse_cancel _ h6⟩

theorem ratio_eq (G : R) (h6 : IsUnit (6 : R)) (h : IsUnit (1 - 3 * G)) :
    muP (1 : R) G * Ring.inverse (muN (1 : R) G) = ratioOf G := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have eu := Ring.mul_inverse_cancel _ h
  have hi : Ring.inverse (muN (1 : R) G) = 6 * Ring.inverse (1 - 3 * G) := by
    apply inverse_eq_of_mul_eq_one
    unfold muN
    linear_combination Ring.inverse (1 - 3 * G) * e6 - 3 * G * Ring.inverse (1 - 3 * G) * e2 + eu
  rw [hi]
  unfold muP ratioOf
  linear_combination Ring.inverse (1 - 3 * G) * e6 + 3 * G * Ring.inverse (1 - 3 * G) * e2

theorem ratio_classical (h6 : IsUnit (6 : R)) :
    ratioOf (5 * Ring.inverse 3 : R) = -3 * Ring.inverse 2 := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have hi : Ring.inverse (1 - 3 * (5 * Ring.inverse 3) : R) = -Ring.inverse 2 ^ 2 := by
    apply inverse_eq_of_mul_eq_one
    linear_combination 5 * Ring.inverse (2 : R) ^ 2 * e3 + (2 * Ring.inverse (2 : R) + 1) * e2
  unfold ratioOf
  rw [hi]
  linear_combination -5 * Ring.inverse (2 : R) ^ 2 * e3 - 3 * Ring.inverse (2 : R) * e2

/-- The ratio determines `G`: `G = (r − 1)/(3(r + 1))`. Over a field the old hypothesis
`r + 1 ≠ 0` is automatic (`r + 1 = 2/(1 − 3G)`), so it is dropped. -/
theorem G_of_ratio (G : R) (h6 : IsUnit (6 : R)) (h : IsUnit (1 - 3 * G)) :
    G = (ratioOf G - 1) * Ring.inverse (3 * (ratioOf G + 1)) := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have eu := Ring.mul_inverse_cancel _ h
  have hi : Ring.inverse (3 * (ratioOf G + 1)) = (1 - 3 * G) * Ring.inverse 6 := by
    apply inverse_eq_of_mul_eq_one
    unfold ratioOf
    linear_combination e6 + 3 * Ring.inverse (6 : R) * (1 + 3 * G) * eu
  rw [hi]
  unfold ratioOf
  linear_combination -G * e6 - Ring.inverse (6 : R) * (1 + 3 * G) * eu

/-- One `G` closes both a ratio target `r` and an axial target `a` iff the targets
satisfy `a = d · (r − 1)/(3(r + 1))`. -/
theorem both_close_iff (d r a : R) (h6 : IsUnit (6 : R)) (hr : IsUnit (r + 1)) :
    (∃ G : R, IsUnit (1 - 3 * G) ∧ ratioOf G = r ∧ gA d G = a) ↔
      a = d * ((r - 1) * Ring.inverse (3 * (r + 1))) := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have ev := Ring.mul_inverse_cancel _ hr
  constructor
  · rintro ⟨G, hG, hrat, hax⟩
    have key := G_of_ratio G h6 hG
    rw [hrat] at key
    rw [← hax]; unfold gA; rw [key]; ring
  · intro ha
    have hmul : (1 - 3 * ((r - 1) * Ring.inverse (3 * (r + 1)))) * ((r + 1) * Ring.inverse 2) = 1 := by
      rw [Ring.mul_inverse_rev]
      linear_combination e2 - (r - 1) * Ring.inverse (2 : R) * ((r + 1) * Ring.inverse (r + 1)) * e3 - (r - 1) * Ring.inverse (2 : R) * ev
    refine ⟨(r - 1) * Ring.inverse (3 * (r + 1)), isUnit_of_mul_eq_one _ _ hmul, ?_, ?_⟩
    · unfold ratioOf
      rw [inverse_eq_of_mul_eq_one hmul, Ring.mul_inverse_rev]
      linear_combination r * e2 + (r - 1) * Ring.inverse (2 : R) * ((r + 1) * Ring.inverse (r + 1)) * e3 + (r - 1) * Ring.inverse (2 : R) * ev
    · unfold gA; rw [ha]; ring

/-- **Conjecture (open, no instance).** The magnetic and axial channels read one
spin-isospin matrix element: there is a rank-(1,1) q-tensor operator whose spin-up
nucleon element `G` gives `μ_p = 1/6 + G/2`, `μ_n = 1/6 − G/2` and `g_A = G · d`.
The fields are hypotheses about given values; none is a conclusion of this file. -/
class SharedSpinIsospinElement (R : Type*) [CommRing R] where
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
  nondeg : IsUnit (1 - 3 * G_mag)

/-- Under the conjecture, the magnetic ratio fixes the axial coupling. (Over a field the old
hypothesis `μ_p/μ_n + 1 ≠ 0` is automatic and is dropped.) -/
theorem gA_of_ratio [c : SharedSpinIsospinElement R] (h6 : IsUnit (6 : R)) :
    c.g_A = c.d * ((c.mu_p * Ring.inverse c.mu_n - 1) *
      Ring.inverse (3 * (c.mu_p * Ring.inverse c.mu_n + 1))) := by
  have hrat : c.mu_p * Ring.inverse c.mu_n = ratioOf c.G_mag := by
    rw [c.mu_p_eq, c.mu_n_eq]; exact ratio_eq _ h6 c.nondeg
  rw [hrat]
  have key := G_of_ratio c.G_mag h6 c.nondeg
  rw [c.g_A_eq, ← c.shared, ← key]
  unfold gA; ring

end QOU.StandardModel.NucleonMagneticMoment
