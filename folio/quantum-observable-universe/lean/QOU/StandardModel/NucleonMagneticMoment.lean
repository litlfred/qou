import Mathlib.Tactic
import QOU.Core.RingInverse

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
* `ratio_eq_q`, `G_of_ratioQ` : the same with the neutron reading `q² G`, for `1 + q²` a unit;
* `both_close_iff` : one `G` matches a ratio target `r` and an axial target `a`
  **iff** `a = d · (r − 1)/(3(r + 1))`. The targets are variables; no measured
  value enters.

The braid side is proved in `QOU.StandardModel.NucleonQTensorElement`: on the nucleon
block the `(adjoint, adjoint)` component of any `q`-tensor operator is one number times
`Z ⊗ Z`, and its spin-up neutron element is `−q²` times its spin-up proton element. The
physical content — that the magnetic and the axial channel read the same reduced element
`G` — is not proved. It is the content of the conjecture class `SharedSpinIsospinElement`,
which has no instance. That class asserts exact equality of the two channels'
elements; large-`N_c` QCD supports equality only up to a relative `1/N_c²` correction,
so the weaker class `SharedGWithinLargeNcBand` states that band, also with no instance.
The axial row on the corpus uses `G = 5/3` and the moment row `G = 3 − 4/[3]_q`; the
band class is the hypothesis under which the two forms of `g_A` are compatible.

-- Ref: [leitner2026] Precision tests, lepton magnetic-moment item (open).
-/

namespace QOU.StandardModel.NucleonMagneticMoment

variable {R : Type*} [CommRing R]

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
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
    unfold muN
    linear_combination Ring.inverse (1 - 3 * G) * e6 - 3 * G * Ring.inverse (1 - 3 * G) * e2 + eu
  rw [hi]
  unfold muP ratioOf
  linear_combination Ring.inverse (1 - 3 * G) * e6 + 3 * G * Ring.inverse (1 - 3 * G) * e2

theorem ratio_classical (h6 : IsUnit (6 : R)) :
    ratioOf (5 * Ring.inverse 3 : R) = -3 * Ring.inverse 2 := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have hi : Ring.inverse (1 - 3 * (5 * Ring.inverse 3) : R) = -Ring.inverse 2 ^ 2 := by
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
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
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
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
    refine ⟨(r - 1) * Ring.inverse (3 * (r + 1)), IsUnit.of_mul_eq_one _ hmul, ?_, ?_⟩
    · unfold ratioOf
      rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hmul, Ring.mul_inverse_rev]
      linear_combination r * e2 + (r - 1) * Ring.inverse (2 : R) * ((r + 1) * Ring.inverse (r + 1)) * e3 + (r - 1) * Ring.inverse (2 : R) * ev
    · unfold gA; rw [ha]; ring

/-- **A choice of the model (no instance).** The magnetic and axial channels read one
spin-isospin matrix element: the isovector parts of both are the `(adjoint, adjoint)`
components of `q`-tensor operators with one reduced element `G`, the spin-up proton element.
By `QOU.StandardModel.NucleonQTensorElement.neutron_up_eq` the spin-up neutron element of
such an operator is `−q² G`, so `μ_p = 1/6 + G/2`, `μ_n = 1/6 − q² G/2` and `g_A = G · d`.
At `q² = 1` this is the classical `μ_n = 1/6 − G/2`. The fields are hypotheses about given
values; none is a conclusion of this file. -/
class SharedSpinIsospinElement (R : Type*) [CommRing R] where
  /-- The deformation parameter. -/
  q : R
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
  /-- Magnetic channel: the neutron reads `−q²` times the proton element. -/
  mu_p_eq : mu_p = muP 1 G_mag
  mu_n_eq : mu_n = muN 1 (q * q * G_mag)
  /-- Axial channel. -/
  g_A_eq : g_A = gA d G_ax
  /-- The shared-element hypothesis (SU(6)-type; the content of the conjecture). -/
  shared : G_mag = G_ax
  nondeg : IsUnit (1 - 3 * q * q * G_mag)

/-- The magnetic ratio when the neutron reads `q² G`: `(1 + 3G)/(1 − 3q²G)`. -/
noncomputable def ratioOfQ (q G : R) : R := (1 + 3 * G) * Ring.inverse (1 - 3 * q * q * G)

theorem ratio_eq_q (q G : R) (h6 : IsUnit (6 : R)) (h : IsUnit (1 - 3 * q * q * G)) :
    muP (1 : R) G * Ring.inverse (muN (1 : R) (q * q * G)) = ratioOfQ q G := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have eu := Ring.mul_inverse_cancel _ h
  have hi : Ring.inverse (muN (1 : R) (q * q * G)) = 6 * Ring.inverse (1 - 3 * q * q * G) := by
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
    unfold muN
    linear_combination Ring.inverse (1 - 3 * q * q * G) * e6
      - 3 * q * q * G * Ring.inverse (1 - 3 * q * q * G) * e2 + eu
  rw [hi]
  unfold muP ratioOfQ
  linear_combination Ring.inverse (1 - 3 * q * q * G) * e6
    + 3 * G * Ring.inverse (1 - 3 * q * q * G) * e2

/-- The ratio determines `G` when `1 + q²` is a unit: `G = (r − 1)/(3(1 + q² r))`. -/
theorem G_of_ratioQ (q G : R) (h6 : IsUnit (6 : R)) (h : IsUnit (1 - 3 * q * q * G))
    (hq : IsUnit (1 + q * q)) :
    G = (ratioOfQ q G - 1) * Ring.inverse (3 * (1 + q * q * ratioOfQ q G)) := by
  obtain ⟨e2, e3, e6⟩ := two_three_mul_inverse h6
  have eu := Ring.mul_inverse_cancel _ h
  have ew := Ring.mul_inverse_cancel _ hq
  set ui := Ring.inverse (1 - 3 * q * q * G)
  set w := Ring.inverse (1 + q * q)
  set i3 := Ring.inverse (3 : R)
  have hinv : Ring.inverse (3 * (1 + q * q * ratioOfQ q G)) = (1 - 3 * q * q * G) * w * i3 := by
    apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
    unfold ratioOfQ
    linear_combination (w * ((1 - 3 * q * q * G) + q * q * (1 + 3 * G) *
      ((1 - 3 * q * q * G) * ui))) * e3 + w * q * q * (1 + 3 * G) * eu + ew
  rw [hinv]
  unfold ratioOfQ
  linear_combination (-(1 + 3 * G) * w * i3) * eu - (G * (1 + q * q) * w) * e3 - G * ew

/-- Under the conjecture, the magnetic ratio `r = μ_p/μ_n` fixes the axial coupling:
`g_A = d · (r − 1)/(3(1 + q² r))`, which is `d · (r − 1)/(3(r + 1))` at `q² = 1`. -/
theorem gA_of_ratio [c : SharedSpinIsospinElement R] (h6 : IsUnit (6 : R))
    (hq : IsUnit (1 + c.q * c.q)) :
    c.g_A = c.d * ((c.mu_p * Ring.inverse c.mu_n - 1) *
      Ring.inverse (3 * (1 + c.q * c.q * (c.mu_p * Ring.inverse c.mu_n)))) := by
  have hrat : c.mu_p * Ring.inverse c.mu_n = ratioOfQ c.q c.G_mag := by
    rw [c.mu_p_eq, c.mu_n_eq]; exact ratio_eq_q _ _ h6 c.nondeg
  rw [hrat]
  have key := G_of_ratioQ c.q c.G_mag h6 c.nondeg hq
  rw [c.g_A_eq, ← c.shared, ← key]
  unfold gA; ring

section LargeNcBand

variable (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **A choice of the model (no instance).** The two spin-isospin elements used in the corpus,
`G_mag` (the magnetic row) and `G_ax` (the axial row), agree within the large-`N_c`
relative correction `ε = 1/N_c²` (Dashen–Jenkins–Manohar, hep-ph/9405431): the ratio of
isovector moments to axial couplings is `N_c`-exact only up to `O(1/N_c²)`. This is weaker
than `SharedSpinIsospinElement`, which asserts `G_mag = G_ax`. Fields are hypotheses about
given values; no measured number enters. -/
class SharedGWithinLargeNcBand where
  /-- Depletion factor of the axial channel. -/
  d : K
  /-- Spin-isospin element read by the magnetic operator. -/
  G_mag : K
  /-- Spin-isospin element read by the axial operator. -/
  G_ax : K
  /-- The relative large-`N_c` correction `1/N_c²`. -/
  eps : K
  /-- Number of colours. -/
  Nc : K
  Nc_eq : Nc = 3
  eps_eq : eps * (Nc * Nc) = 1
  /-- The band hypothesis (the content of the conjecture). -/
  band : |G_mag - G_ax| ≤ eps * |G_ax|

/-- Under the band hypothesis the two forms of `g_A` agree within the same relative
correction. -/
theorem gA_forms_within_band_of_G_band [c : SharedGWithinLargeNcBand K] :
    |gA c.d c.G_mag - gA c.d c.G_ax| ≤ c.eps * |gA c.d c.G_ax| := by
  unfold gA
  have h : c.G_mag * c.d - c.G_ax * c.d = (c.G_mag - c.G_ax) * c.d := by ring
  rw [h, abs_mul, abs_mul]
  calc |c.G_mag - c.G_ax| * |c.d| ≤ (c.eps * |c.G_ax|) * |c.d| :=
        mul_le_mul_of_nonneg_right c.band (abs_nonneg _)
    _ = c.eps * (|c.G_ax| * |c.d|) := by ring

/-- The band is a proper weakening: exact equality gives the band for every `ε ≥ 0`. -/
theorem band_of_shared_eq (Gm Ga eps : K) (h : Gm = Ga) (he : 0 ≤ eps) :
    |Gm - Ga| ≤ eps * |Ga| := by
  rw [h, sub_self, abs_zero]; exact mul_nonneg he (abs_nonneg _)

end LargeNcBand

end QOU.StandardModel.NucleonMagneticMoment
