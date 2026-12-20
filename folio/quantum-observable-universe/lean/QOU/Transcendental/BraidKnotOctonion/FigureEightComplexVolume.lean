/-
  Figure-eight (4₁) deformed complex volume 𝔙₄₁(u) = Vol(u) + i·CS(u) — the
  concrete Neumann–Zagier leading form that realizes the abstract `V` field of
  the keystone class `QOU.QBeta.PhiBSArgumentIdentification.SDeformedVolumeChannel`.

  GOAL (bean qou-6s8k, T1 of docs/coordination/keystone-sdeformedvolume-channel-attack.md).
  The keystone §3b class carries `V : ℂ → ℂ` — the figure-eight deformed complex
  volume — as an ABSTRACT field. This file makes it CONCRETE, reducing the class's
  open surface from {u, V, S_eq} to S_eq}. `V₄₁` is assembled the
  figure-eight geometry ALONE (Thurston gluing / the CCGLS A-polynomial), NOT
  fitted to any S target (anti-fit). No `SDeformedVolumeChannel` instance is
  fabricated — `u(q₀)` and `S_eq` stay OPEN (anti-laundering).

  THE LITERATURE OBJECT (Gukov 2003; H. Murakami; Ohtsuki 2016; Murakami–Yokota).
  The parametrized volume conjecture for 4₁ is a THEOREM (Murakami–Yokota) for u
  in a neighbourhood of 0 (r near 1): the limit
        H(4₁; u) := (u + 2πi) · lim_{N→∞} log J_N(4₁; e^{(u+2πi)/N}) / N
  exists and determines the volume of the u-deformed structure
  (u = log meridian holonomy), V(4₁;u) = Im H − π·Re u − ¼·Im(u·v(u)) − (π/2)·length(γ)
  ([murakami2006] §2); it is this limit, not J_N itself, that converges, and it is
  read here as the complex volume 𝔙(u) = Vol(u) + i·CS(u). Near the
  complete structure it is the Neumann–Zagier series. The leading term is fixed by
  the figure-eight CUSP MODULUS, the leading longitude coefficient
        τ = ± i·√3   (PURELY IMAGINARY, ℚ(√−3); v(u) = τ·u + O(u³)),
  recognised exactly from the A-polynomial by
  `computations/probes/qbeta_nz_even_series_fourone_probe.py` (τ = (0,∓1,1)).
  With the NZ relation 𝔙′(u) ∝ v(u) (real proportionality), the leading
  complex-volume coefficient `a₂ = 𝔙″(0)/2` is PURELY IMAGINARY, `a₂ = i·√3/4`, so

        𝔙₄₁(u) = Vol(4₁) + i·(√3/4)·u² + O(u⁴)          (even; O(u⁴) even),
        Vol(4₁) = 2·Cl₂(π/3)  (QOU.Knot.FigureEightVolume.VOL_4_1),
        Im 𝔙₄₁(u) = (√3/4)·Re(u²) = (√3/4)·(Re²u − Im²u).

  This file DEFINES `V₄₁` as this leading NZ form (the sole geometric datum being
  the cusp modulus √3/4 = sin(π/3) = Im ω, ω = e^{iπ/3}; NOT a fit). The exact
  literature object differs by an EVEN O(u⁴) tail (`QOU.Knot.NeumannZagierParity`:
  the classical potential is even, no odd rung), carried as a cited residual — it
  does not change the sign structure of `Im 𝔙₄₁` established here.

  WHAT IS PROVED SORRY-FREE:
   * `V₄₁_zero_re`     — 𝔙₄₁(0) on the Vol axis = 2·Cl₂(π/3) (EXACT, since a₂ is
                         purely imaginary: no residual needed here);
   * `V₄₁_even`        — 𝔙₄₁(−u) = 𝔙₄₁(u) (Neumann–Zagier evenness), and
                         `nzPoly₄₁_no_u3` — no u³ rung, via the proved
                         `NeumannZagierParity.no_cubic_rung` on the concrete
                         polynomial;
   * `imV₄₁`           — Im 𝔙₄₁(u) = (√3/4)(Re²u − Im²u): the CS part is a
                         HARMONIC quadratic form vanishing on the DIAGONALS
                         |Re u| = |Im u|, NOT on the axes;
   * `imV₄₁_pos_iff`, `signflip_forces_diagonal_cross`, `f3_re_linear_same_sign`
                       — the T2 sign-flip invariant: because Im 𝔙₄₁ = κ(Re²−Im²)
                         with κ>0, the measured flip S(muon)>0>S(proton) FORCES
                         u(q₀) to cross the diagonal |Re u|=|Im u|; the #3773
                         "surviving" family F3 (one component linear-through-zero,
                         the other anchor-constant) keeps both anchors on the SAME
                         side of the diagonal, so it CANNOT sign-flip (companion
                         probe `sdeformed_channel_signflip_probe.py`).

  Archimedean (ℂ/ℝ): genuinely archimedean (Real.sqrt, Complex) — §7c.

  -- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
  -- Ref: [murakami2006] §1 (records the Murakami–Yokota theorem: for 4₁ the limit
  --      of log J_N(4₁; exp(2πr√−1))/N exists for r near 1 and gives the volume of
  --      the corresponding Dehn-surgered manifold; Gukov's version differs by the
  --      choice of polarization)
  -- Ref: [murakami2004] figure-eight & Dehn surgery spaces (math/0401084)
  -- Ref: [leitner2026] conj:binding-qbeta-complex-volume;
       docs/audits/2026-07-11-complex-volume-conditional-mass-binding.md;
       docs/audits/2026-07-26-sdeformed-channel-signflip.md
  -- Ref: [leitner2026] O(u⁴) even NZ tail: exact literature 𝔙₄₁ beyond the
       leading a₂·u² is even (QOU.Knot.NeumannZagierParity.no_odd_rung); the
       higher even coefficients (v₃ = ∓i√3/3, ℚ(√−3)) are the residual carried
       by this citation and do not alter the Im-sign structure proved below.
-/

import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import BraidKnotOctonion.NeumannZagierParity
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace QOU.Knot.FigureEightComplexVolume

/-! The theorems on `V₄₁` and the T2 sign-flip invariant are one per module under
`FigureEightComplexVolume/`, in a chain whose end is
`QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt`.
Names and namespaces are unchanged. -/


open QOU.Knot.FigureEightVolume
open scoped Real

/-- The figure-eight cusp modulus `κ = √3/4 = |a₂|` — the magnitude of the
    (purely imaginary) leading Neumann–Zagier complex-volume coefficient.
    `√3/2 = sin(π/3) = Im(e^{iπ/3})` is the cusp shape's imaginary part; the
    factor `1/2` is the NZ potential normalisation. Geometric datum, not fitted. -/
noncomputable def cuspModulus : ℝ := Real.sqrt 3 / 4

theorem cuspModulus_pos : 0 < cuspModulus := by
  unfold cuspModulus
  positivity

/-- The leading complex-volume coefficient `a₂ = i·(√3/4)` — PURELY IMAGINARY
    (real part 0), the algebraic fingerprint of the ℚ(√−3) cusp modulus
    `τ = −i√3`. This is why `Im 𝔙₄₁` is a harmonic quadratic form in `u`. -/
noncomputable def a₂ : ℂ := ⟨0, cuspModulus⟩

@[simp] theorem a₂_re : a₂.re = 0 := rfl
@[simp] theorem a₂_im : a₂.im = cuspModulus := rfl

/-- **The figure-eight deformed complex volume, leading Neumann–Zagier form.**
    `𝔙₄₁(u) = Vol(4₁) + i·(√3/4)·u²`, `Vol(4₁) = 2·Cl₂(π/3)`. This concrete
    `ℂ → ℂ` realizes the abstract `SDeformedVolumeChannel.V` field. -/
noncomputable def V₄₁ (u : ℂ) : ℂ := (VOL_4_1 : ℂ) + a₂ * u ^ 2

/-- The classical (Vol-axis) potential of the leading form as a polynomial,
    `Φ₄₁ = Vol(4₁)·1 + κ·X²` — even, and hence with NO cubic (u³) rung by the
    proved `NeumannZagierParity.no_cubic_rung`. This ties the concrete `V₄₁` to
    the corpus parity prune. -/
noncomputable def nzPoly₄₁ : Polynomial ℝ :=
  Polynomial.C VOL_4_1 + Polynomial.C cuspModulus * Polynomial.X ^ 2

theorem nzPoly₄₁_even : nzPoly₄₁.comp (-Polynomial.X) = nzPoly₄₁ := by
  simp [nzPoly₄₁, Polynomial.comp, pow_two]

/-- The concrete leading potential instantiates the NZ even-potential class —
    the parity hypothesis is genuinely satisfied (not fabricated: `Φ₄₁` IS even).
    This is the §3b-cond parity class of `NeumannZagierParity`, NOT the keystone
    conjecture; no `SDeformedVolumeChannel` instance is produced. -/
-- Ref: [neumann-zagier1985] §4, Lemma 4.1(b) (parity of the deformed cusp potential)
noncomputable instance : QOU.Knot.NeumannZagierParity.NeumannZagierEvenPotential ℝ where
  potential := nzPoly₄₁
  even_potential := nzPoly₄₁_even

end QOU.Knot.FigureEightComplexVolume
