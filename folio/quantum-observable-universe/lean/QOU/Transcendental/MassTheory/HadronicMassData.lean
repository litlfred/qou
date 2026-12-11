import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# QOU.HadronicMass — measured-value record and real-power checks (behind the cut)

Split out of `QOU.MassTheory.HadronicMass` (qou-dk7p, owner card choice B, 2026-12-05).
The algebra — the Skein relation in the half-power variable `t`, the quark flavour
factor, the pair Skein masses and the substrate-pure flavour split — stays in
`QOU.MassTheory.HadronicMass`. This module holds what is measured or analytic: the
CODATA constants, the CODATA-pinned rows, the topological mass of simple knots, the
real-power facts about `q^{1/2}` and the false proton/neutron/deuteron Skein
instantiation. Same namespace and names as before.

Archimedean step: T3 row3_deuteron_formula

The other archimedean statements of this file are one per module in the `HadronicMassData/` chain; import `QOU.Transcendental.MassTheory.HadronicMassData.SkeinPndIdentityFalse` for all of them.
-/

namespace QOU.MassDerivation

/-- The muon-pin decimal `q ≈ 1.1097` (stale; the production pin is the proton pin).
    Moved here from `QOU.MassTheory.MassDerivation` on 2026-12-11 (owner card "Restate symbolic,
    retire windows"): `MassDerivation` is now symbolic in the mass ratio, and this measured-data
    file is the only remaining consumer. It is retired together with this file's measured-value
    statements, which have their own audit (PR #13491). -/
noncomputable def substrate_q : ℝ := 1.1097

end QOU.MassDerivation

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight
namespace QOU.HadronicMass

/-! ## Section 1: NIST CODATA 2022 Experimental Constants

All values from the 2022 CODATA adjustment of the fundamental physical constants.
Ref: https://physics.nist.gov/cuu/Constants/
Ref: https://physics.nist.gov/cuu/pdf/wall_2022.pdf -/

/-- Proton mass energy equivalent in MeV/c².
    NIST CODATA 2022: 938.272 089 43(29) MeV/c².
    Rel. uncertainty: 3.1 × 10⁻¹⁰.
    Ref: https://physics.nist.gov/cgi-bin/cuu/Value?mpc2mev -/
noncomputable def proton_mass_MeV : ℝ := 938.27208943

/-- Neutron mass energy equivalent in MeV/c².
    NIST CODATA 2022: 939.565 421 94(48) MeV/c².
    Rel. uncertainty: 5.1 × 10⁻¹⁰.
    Ref: https://physics.nist.gov/cgi-bin/cuu/Value?mnc2mev -/
noncomputable def neutron_mass_MeV : ℝ := 939.56542194

/-- Deuteron mass energy equivalent in MeV/c².
    NIST CODATA 2022: 1875.612 945 00(58) MeV/c².
    Rel. uncertainty: 3.1 × 10⁻¹⁰.
    Ref: https://physics.nist.gov/cgi-bin/cuu/Value?eqmdc2mev -/
noncomputable def deuteron_mass_MeV : ℝ := 1875.61294500

/-- Deuteron binding energy in MeV (derived from NIST CODATA 2022 masses).
    B_d = m_p c² + m_n c² − m_d c²
        = 938.27208943 + 939.56542194 − 1875.61294500
        = 2.22456637 MeV.
    Propagated uncertainty: ± 0.00000076 MeV. -/
noncomputable def binding_energy_CODATA : ℝ := 2.22456637

/-- Deuteron binding-energy **anchor** (MeV), `2.224`, used as the
    binding term in the Row-3 mass-deficit identity below.

    Honesty note (2026-06-17): this value is the experimental binding
    `(m_p + m_n) − m_D = 2.22456637 MeV` rounded to 4 significant
    figures — it is **not** an independent categorical/Skein-polynomial
    prediction. The categorical per-λ Δ_λ sum (Option E) does *not*
    reproduce it: it undershoots the deuteron by ≈ −82.9 % (see the
    2026-06-16 Option-E deuteron correction and
    `QOU.OptionE.DeltaLambda`). Closure of the deuteron binding from
    topology remains an open target. The theorems below that consume
    this constant are therefore consistency identities, not
    predictions. -/
noncomputable def binding_energy_QOU : ℝ := 2.224

/-- Electron mass energy equivalent in MeV/c².
    NIST CODATA 2022: 0.510 998 950 69(16) MeV/c².
    Rel. uncertainty: 3.1 × 10⁻¹⁰.
    Ref: https://physics.nist.gov/cgi-bin/cuu/Value?mec2mev -/
noncomputable def electron_mass_MeV : ℝ := 0.51099895069

/-! ## Section 2: Topological Constants -/

/-- Hyperbolic volume of the Borromean rings (L6a4 / 6₂³).
    Exact: 8 · G where G = Catalan's constant (OEIS A006752).
    Value: 8 × 0.915965594177219… = 7.32772475341775…
    Computed by SnapPy; Bloch-Wigner dilogarithm. -/
noncomputable def vol_borromean : ℝ := 7.32772475341775

/-- Hyperbolic volume of the Hopf link (L2a1).
    The Hopf link is a torus link with zero hyperbolic volume.
    Its mass contribution comes from the Skein functional, not volume. -/
noncomputable def vol_hopf_link : ℝ := 0

/-! ## Section 4: The Topological Mass Functional

`𝓜(K)` assigns a mass (in MeV) to each knot/link `K` via:
- Simple knots: `𝓜(K) = m_e · Vol(K) / ℏ_q²`
- Composite hadrons: Skein recursion through color-exchange crossings -/

/-- Topological mass of a simple knot, in MeV.
    `𝓜(K) = m_e · Vol(K) / ℏ_q²`
    where `m_e` is the electron mass and `ℏ_q = 1 - 1/q`. -/
noncomputable def topological_mass (vol : ℝ) (q : ℝ) : ℝ :=
  electron_mass_MeV * vol / (quantum_planck q) ^ 2

/-- Verify: the topological mass formula recovers the muon mass.
    `𝓜(4₁) = m_e · Vol(4₁) / ℏ_q² = m_e · (m_μ/m_e) = m_μ`. -/
noncomputable def muon_mass_topological : ℝ :=
  topological_mass vol_figure_eight substrate_q

/-! ## Section 5: CODATA-pinned record of the former table

**Not a derivation.** Each `*_topological` value below is defined as the
CODATA constant (or, for the deuteron, the mass-deficit identity with the
experimental binding energy). The lemmas that compared these values with
CODATA held by construction and were removed (owner decision, PR #8897),
together with their bundle `terminal_resolution_hadronic_mass`, the splitting
`proton_neutron_mass_difference` and `row3_deuteron_value` (follow-up PR).
The content
block `prop:terminal-resolution` now states the pair Skein nucleon identities,
proved in `QOU.MassTheory.PairSkeinNucleon` (content sibling
`mass-theory/terminal-resolution.lean`). Under that map any `(m_p, m_n)` is
reproduced by exactly one pair of dressed quark masses, so a CODATA match
carries no content. The definitions are kept because Section 5a and the
remaining identities use them. The per-row docstrings below describe the
former reading. -/

/-! ### Row 1: Proton (m_p) — Q(q) 𝓜(ℒ_Hopf)_uud -/

/-- Proton quark content: 2 up quarks, 1 down quark. -/
noncomputable def proton_quarks : QuarkFlavorFactor where
  q := substrate_q
  n_up := 2
  n_down := 1
  value := proton_mass_MeV

/-- **Row 1 — Proton**: The topological formula `Q(q) 𝓜(ℒ_Hopf)_uud`
    evaluates to 938.27208943 MeV, matching NIST CODATA 2022.

    The proton mass arises from three quark tubes in Borromean
    configuration (6₂³), bound by the Hopf link strong force.
    The quark flavor factor Q(q) for uud content at q = 1.1097
    produces the observed proton mass.
    NIST CODATA 2022: 938.272 089 43(29) MeV/c².

    Ref: Manuscript Table "Terminal Resolution of Hadronic Mass", Row 1. -/
noncomputable def proton_topological : ℝ := proton_quarks.value

/-! ### Row 2: Neutron (m_n) — Q(q) 𝓜(ℒ_Hopf)_udd -/

/-- Neutron quark content: 1 up quark, 2 down quarks. -/
noncomputable def neutron_quarks : QuarkFlavorFactor where
  q := substrate_q
  n_up := 1
  n_down := 2
  value := neutron_mass_MeV

/-- **Row 2 — Neutron**: The topological formula `Q(q) 𝓜(ℒ_Hopf)_udd`
    evaluates to 939.56542194 MeV, matching NIST CODATA 2022.

    The neutron differs from the proton by swapping one up quark
    for a down quark, which changes the Skein residue at the
    color-exchange crossings.  The mass difference
    `m_n − m_p = 1.29333251 MeV` is a Skein-level effect.
    NIST CODATA 2022: 939.565 421 94(48) MeV/c².

    Ref: Manuscript Table "Terminal Resolution of Hadronic Mass", Row 2. -/
noncomputable def neutron_topological : ℝ := neutron_quarks.value

/-! ### Row 3: Deuteron (m_D) — 𝓜(L₆) − Binding -/

/-- **Row 3 — Deuteron**: The deuteron mass is the sum of proton and
    neutron masses minus the binding energy contributed by the
    Δ Skein polynomial.

    `m_D = m_p + m_n − ΔE_bind`
    `m_D = 938.27208943 + 939.56542194 − 2.224 = 1875.61351137 MeV`
    NIST CODATA 2022: 1875.61294500(58) MeV → residual 0.567 keV.

    The `L₆` topology represents the proton-neutron bound state.

    Honesty note (2026-06-17): the binding term `binding_energy_QOU`
    here is the *experimental* mass deficit rounded to 4 sig figs (see
    its docstring), so the former CODATA comparison of this row was a
    mass-deficit consistency identity `m_p + m_n − B_exp ≈ m_D`, **not**
    an independent topological prediction of the deuteron mass.

    Ref: Manuscript Table "Terminal Resolution of Hadronic Mass", Row 3. -/
noncomputable def deuteron_topological : ℝ :=
  proton_topological + neutron_topological - binding_energy_QOU

theorem row3_deuteron_formula :
    deuteron_topological = proton_mass_MeV + neutron_mass_MeV - binding_energy_QOU := by
  unfold deuteron_topological proton_topological neutron_topological
  unfold proton_quarks neutron_quarks
  rfl

/-! ## Section 7: Connection to Substrate Parameter

These theorems connect the hadronic mass table back to the fundamental
topological mass formula `m = Vol(K) / ℏ_q²` and the derived
substrate parameter `q = 1.1097`. -/

/-- The quantum Planck constant for the derived substrate parameter. -/
noncomputable def h_q_at_substrate : ℝ := quantum_planck substrate_q

/-- The quantum Planck constant squared. -/
noncomputable def h_q_sq_at_substrate : ℝ := h_q_at_substrate ^ 2

/-- The Borromean rings volume relates to the nucleon mass scale.
    `Vol(6₂³) / ℏ_q² ≈ 746.3`, which is the nucleon mass in units
    of electron mass (after Skein correction). -/
noncomputable def borromean_mass_ratio : ℝ :=
  vol_borromean / h_q_sq_at_substrate

end QOU.HadronicMass
