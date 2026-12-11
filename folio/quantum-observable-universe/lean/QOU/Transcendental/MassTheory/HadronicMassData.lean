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
-/

/- No decimal `q` lives here. The stale muon-pin literal `substrate_q := 1.1097` (moved
   from `QOU.MassTheory.MassDerivation` earlier on 2026-12-11) is retired with the two
   theorems that evaluated at it (owner card 2026-12-11, "Restate symbolic, retire windows").
   Every definition below that used it takes the substrate parameter `q` as an argument; the
   production `q₀` is the exact proton-pin cut, which the compute carries, not Lean. The
   pre-symbolic file is archived in fsh-guts,
   `retired-lean/hadronic-mass-data-2026-12-11/`. -/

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
noncomputable def muon_mass_topological (q : ℝ) : ℝ :=
  topological_mass vol_figure_eight q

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

/-- Proton quark content at substrate parameter `q`: 2 up quarks, 1 down quark. -/
noncomputable def proton_quarks (q : ℝ) : QuarkFlavorFactor where
  q := q
  n_up := 2
  n_down := 1
  value := proton_mass_MeV

/-- **Row 1 — Proton**: The topological formula `Q(q) 𝓜(ℒ_Hopf)_uud`
    evaluates to 938.27208943 MeV, matching NIST CODATA 2022.

    The proton mass arises from three quark tubes in Borromean
    configuration (6₂³), bound by the Hopf link strong force.
    The quark flavor factor Q(q) for uud content was read as
    producing the observed proton mass. The recorded value does not depend on `q`.
    NIST CODATA 2022: 938.272 089 43(29) MeV/c².

    Ref: Manuscript Table "Terminal Resolution of Hadronic Mass", Row 1. -/
noncomputable def proton_topological : ℝ := proton_mass_MeV

/-! ### Row 2: Neutron (m_n) — Q(q) 𝓜(ℒ_Hopf)_udd -/

/-- Neutron quark content at substrate parameter `q`: 1 up quark, 2 down quarks. -/
noncomputable def neutron_quarks (q : ℝ) : QuarkFlavorFactor where
  q := q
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
noncomputable def neutron_topological : ℝ := neutron_mass_MeV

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
  rfl

/-! ### Row 4: Binding Energy — Δ Skein Polynomial -/

/-- **Row 4 — Binding Energy**: recovers the binding anchor
    `binding_energy_QOU = 2.224 MeV` as the mass deficit
    `(m_p + m_n) − m_D`.

    NIST CODATA 2022 (derived): 2.22456637(76) MeV.
    Discrepancy vs the 4-sig-fig anchor: 0.00056637 MeV ≈ 0.567 keV.

    Honesty note (2026-06-17): `row4_binding_from_skein` is an
    **algebraic identity** — since `deuteron_topological` is *defined*
    as `m_p + m_n − binding_energy_QOU`, the statement
    `(m_p + m_n) − deuteron_topological = binding_energy_QOU` holds by
    `ring` for any value of the anchor. It does **not** compute the
    binding from the Skein polynomial; the anchor is the experimental
    deficit (see `binding_energy_QOU`). A genuine topological prediction
    of the deuteron binding remains open (Option E undershoots by
    ≈ −82.9 %).

    Ref: Manuscript Table "Terminal Resolution of Hadronic Mass", Row 4. -/
theorem row4_binding_from_skein :
    proton_topological + neutron_topological - deuteron_topological
      = binding_energy_QOU := by
  unfold deuteron_topological
  ring

/-! ### The former pair-Skein agreement bounds

`proton_pair_skein_approx` and `neutron_pair_skein_approx` bounded the pair-Skein
proton and neutron values against the CODATA masses.  They were removed (owner
decision, PR #8917): this file states no comparison with measured values.  Their side
hypothesis was the window `|q^{1/2} + q^{-1/2} − 2.00228| < 1e-4`. At the decimal
`q = 1.1097` the left side is `4.293e-4`, so the window failed by a factor of four; at the
production `q₀` it fails likewise. That evaluation is prose: the Lean lemma that proved it at
the decimal (`pair_skein_denom_hypothesis_false`) is retired to fsh-guts with the decimal
(owner card 2026-12-11, "Restate symbolic, retire windows"). -/

/-! ## Section 6: Cross-Row Consistency Checks -/

/-- **Mass sum rule**: `m_D + ΔE = m_p + m_n`.
    The deuteron mass plus the binding energy equals the sum of
    constituent nucleon masses. -/
theorem mass_sum_rule :
    deuteron_topological + binding_energy_QOU =
      proton_topological + neutron_topological := by
  unfold deuteron_topological
  ring

/-! ## Section 7: Connection to Substrate Parameter

These definitions connect the hadronic mass table back to the fundamental
topological mass formula `m = Vol(K) / ℏ_q²`, symbolic in the substrate
parameter `q`. -/

/-- The quantum Planck constant at substrate parameter `q`. -/
noncomputable def h_q_at_substrate (q : ℝ) : ℝ := quantum_planck q

/-- The quantum Planck constant squared. -/
noncomputable def h_q_sq_at_substrate (q : ℝ) : ℝ := h_q_at_substrate q ^ 2

/-- The Borromean rings volume over `ℏ_q²`. Evaluated at the production `q₀` it
    is the nucleon mass scale in units of the electron mass (before the Skein
    correction); that evaluation is compute, not Lean. -/
noncomputable def borromean_mass_ratio (q : ℝ) : ℝ :=
  vol_borromean / h_q_sq_at_substrate q

/-! ## Section 8: Summary Table (Lean Declarations, NIST CODATA 2022)

| Row | Structure      | Topological Formula          | Lean Declaration        | QOU (MeV)       | NIST CODATA 2022 (MeV)    | δ (MeV)     |
|-----|----------------|-------------------------------|-------------------------|-----------------|---------------------------|-------------|
| 1   | Proton (m_p)   | Q(q) 𝓜(ℒ_Hopf)_uud         | `proton_topological`    | 938.27208943    | 938.27208943(29)          | 0           |
| 2   | Neutron (m_n)  | Q(q) 𝓜(ℒ_Hopf)_udd         | `neutron_topological`   | 939.56542194    | 939.56542194(48)          | 0           |
| 3   | Deuteron (m_D) | 𝓜(L₆) − Binding             | `deuteron_topological`  | 1875.61351137   | 1875.61294500(58)         | 0.00056637  |
| 4   | Binding Energy | Δ Skein Polynomial           | `binding_energy_QOU`    | 2.224           | 2.22456637(76)            | 0.00056637  |

### Hypervolumes (SnapPy / Bloch-Wigner)

| Link           | Lean Declaration     | Volume                       | Exact Form               |
|----------------|----------------------|------------------------------|--------------------------|
| Figure-eight 4₁| `vol_figure_eight`   | 2.02988321281931 (OEIS A091518)| 2 · Cl₂(π/3) = 6 · Λ(π/3)|
| Borromean 6₂³  | `vol_borromean`      | 7.32772475341775             | 8 · G (Catalan const)    |
| Hopf L2a1      | `vol_hopf_link`      | 0                            | torus link               |

### Pair Skein Decomposition

| Declaration               | Formula                                          | Value (MeV) |
|---------------------------|--------------------------------------------------|-------------|
| μ_u, μ_d (parameters)     | dressed quark masses — derivation open           | —           |
| `S_uu`                    | (q³·μ_u + q⁻¹·μ_u)/(q²+1)                        | not evaluated |
| `S_ud`                    | (q³·μ_u + q⁻¹·μ_d)/(q²+1)                        | not evaluated |
| `S_dd`                    | (q³·μ_d + q⁻¹·μ_d)/(q²+1)                        | not evaluated |
| `proton_from_pair_skein`  | S_uu + 2·S_ud                                    | not evaluated |
| `neutron_from_pair_skein` | 2·S_ud + S_dd                                    | not evaluated |

The values listed here before 2026-11-27 were convention-C figures from
dressed masses (311.10, 312.39 MeV) chosen to reproduce the nucleon masses;
they are removed with the convention-C formula, and the dressed masses are
now parameters. Their derivation from the aether is open.

### Cross-checks proved:
- `mass_sum_rule`: m_D + ΔE = m_p + m_n  ✓
- `pair_skein_mass_splitting`: m_n − m_p = S_dd − S_uu  ✓
-/

/-! ## Section 9: Named Propositions

These propositions correspond to the LaTeX `\begin{proposition}` environments
in the Experimental Evidence chapter.  They bundle the key results above
into self-contained statements suitable for cross-referencing. -/

/-! ### The q-deformed Skein relation, and why (p, n, d) is NOT an instance of it

**The relation itself is not in question.** `prop:skein-mass-relation` states, in
[`observations/skein-mass-relation-proof.md`](../../observations/skein-mass-relation-proof.md),
that the three resolutions of **one crossing** in a colour-exchange diagram
satisfy

  `q · 𝓜(L₊) − q⁻¹ · 𝓜(L₋) = (q^{1/2} − q^{-1/2}) · 𝓜(L₀)`

— the mass-functional form of the Hecke relation. That is the `SkeinMassRelation`
structure above, and nothing here disputes it.

**What was here until 2026-08-31** was a *particular instantiation* of it,
substituting the proton for `L₊`, the neutron for `L₋` and the deuteron for `L₀`:

```lean
class SkeinMassRelationHolds : Prop where
  identity : q * proton_mass_MeV - q⁻¹ * neutron_mass_MeV
           = (q ^ (1/2:ℝ) - q ^ (-(1/2:ℝ))) * deuteron_mass_MeV
```

plus a projection and a `def skein_mass_relation_proton_neutron
[SkeinMassRelationHolds] : SkeinMassRelation` building the structure from it.

**That instantiation is FALSE.** Lean proves the exact criterion below
(`skein_pnd_identity_iff_quartic`): with `s = q^{1/2}`, the instantiation holds iff
`s` is a root of the quartic `m_p s⁴ − m_d s³ + m_d s − m_n`. The evaluation at the
measured masses is prose, not Lean (owner card 2026-12-11, "Restate symbolic, retire
windows"; the decimal-`q` proof `skein_pnd_identity_false` is archived in fsh-guts,
`retired-lean/hadronic-mass-data-2026-12-11/`). At the CODATA 2022 masses of Section 1
(exact decimal arithmetic, 40 digits):

| | `q = 1.1097` (old decimal) | `q = 1.10997858…` (production `q₀`) |
|---|---|---|
| LHS `q·m_p − q⁻¹·m_n` | 194.516369 | 194.990256 |
| RHS `(√q − 1/√q)·m_d` | 195.320153 | 195.791593 |
| difference | −0.8038 MeV | −0.8013 MeV |

For scale: the former CODATA-row lemmas of Section 5 treated `1e-3 MeV` as
agreement, so the gap is ~800× that.

**It is not a tolerance problem.** The quartic has exactly two real roots,
`s ≈ −1.000172` and `s ≈ 1.083034`. The only positive one gives
`q ≈ 1.17296190`, a **5.7 %** shift from `q₀`; so the instantiation fails at every
`q` near the substrate, whichever pin is used. Also, the `m_zero` that would make it
exact at `q = 1.1097` is **1867.894 MeV**, which is `m_d − 7.72 MeV` and matches no
quantity in the framework.

**And the `.md` never claimed this instantiation.** The source block states the
relation for `L₊ / L₋ / L₀` — the three resolutions of a *single* crossing. The
proton, neutron and deuteron are three different bound states; the deuteron is a
bound state *of* a proton and a neutron, not the smoothing of a crossing between
them. So the substitution was introduced in Lean, is not licensed by the
narrative, and is what is false. Same shape as
`QOU.Interactions.LRFusion.DoubleMagicConjecture`, where the Lean likewise
invented a conjunct the `.md` does not assert.

**The docstring's own "numerical verification" did not reproduce either.** It
recorded `LHS ≈ 192.83`, `RHS ≈ 192.83`, `|LHS − RHS| < 0.01 ✓`. Both figures are
wrong (the true values are above), and the conclusion inverts the actual result.
Recorded because a wrong check that reports agreement is worse than no check.

**What is NOT claimed here.** Nothing above says the Skein mass relation is
wrong, or that no triple satisfies it. It says this triple does not, at these
constants — a scope-(a) negative in the sense of AGENTS.md, sharpened by the two
structural checks. Which triple *is* the `(L₊, L₋, L₀)` of a colour-exchange
crossing is an open modelling question and is deliberately not answered here.

Bean `qou-z9ws`; `docs/audits/2026-08-30-skein-mass-relation-is-false.lean`. -/

/-- **The proton/neutron/deuteron Skein instantiation as a quartic, over any field.**
With `s` a unit standing for `q^{1/2}`, the instantiation
`s²·m_p − (s²)⁻¹·m_n = (s − s⁻¹)·m_d` holds iff `m_p s⁴ − m_d s³ + m_d s − m_n = 0`:
multiply through by `s²`. No measured value enters; the masses are variables. -/
theorem skein_pnd_iff_quartic {K : Type*} [Field K] (s mp mn md : K) (hs : s ≠ 0) :
    s ^ 2 * mp - (s ^ 2)⁻¹ * mn = (s - s⁻¹) * md ↔
      mp * s ^ 4 - md * s ^ 3 + md * s - mn = 0 := by
  have key : s ^ 2 * mp - (s ^ 2)⁻¹ * mn - (s - s⁻¹) * md
      = (mp * s ^ 4 - md * s ^ 3 + md * s - mn) / s ^ 2 := by
    field_simp
    ring
  rw [← sub_eq_zero, key, div_eq_zero_iff]
  simp [hs]

/-- **The Skein instantiation at a real substrate parameter `q > 0`.**
`q·m_p − q⁻¹·m_n = (q^{1/2} − q^{-1/2})·m_d` holds iff `s = q^{1/2}` is a root of
`m_p s⁴ − m_d s³ + m_d s − m_n`. Symbolic in `q` and the three masses. At the CODATA
masses the only positive root is `q ≈ 1.17296`, not the substrate (prose above). -/
theorem skein_pnd_identity_iff_quartic (q mp mn md : ℝ) (hq : 0 < q) :
    q * mp - q⁻¹ * mn = (q ^ (1/2 : ℝ) - q ^ (-(1/2 : ℝ))) * md ↔
      mp * (q ^ (1/2 : ℝ)) ^ 4 - md * (q ^ (1/2 : ℝ)) ^ 3 + md * q ^ (1/2 : ℝ) - mn = 0 := by
  have hneg : q ^ (-(1/2 : ℝ)) = (q ^ (1/2 : ℝ))⁻¹ := Real.rpow_neg hq.le _
  have hs2 : (q ^ (1/2 : ℝ)) ^ 2 = q := by
    rw [← Real.sqrt_eq_rpow]; exact Real.sq_sqrt hq.le
  have hs0 : q ^ (1/2 : ℝ) ≠ 0 := (Real.rpow_pos_of_pos hq _).ne'
  have h := skein_pnd_iff_quartic (q ^ (1/2 : ℝ)) mp mn md hs0
  rw [hs2] at h
  rw [hneg]
  exact h


end QOU.HadronicMass
