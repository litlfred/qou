import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner card tap 2027-01-01 19:27:13Z, \"Yes, seven; N46 one waits\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPyPu1Uriaj5NtVuDurG8f2), under the one-rule relabelling of the same day; old text in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-mass-loose/`. The block defines a family of crossing weights with free colour-pair weights (audit 2026-11-28: an ansatz, not a conjecture); production uses only its uniform-flavor projection, and the accuracy row that cites it is already Selected. The Bring / S5-SO(3) derivation, the diagnostics and the open questions moved to rem:inter-nucleon-channel-color-tube-reading. Beans qou-abke, qou-4hp0. No number changed." },
    { kind: "status", date: "2026-12-15", body: "Braid side proved as prop:colour-weighted-channel-collapse: any colour-weighted crossing with weights summing to 1 is σ − w·h, w = W₋ + W₀/2, and it is fixed by σ ↔ σ⁻¹ exactly when W₊ = W₋ (h not a zero divisor). Checked against the Casimir-connection definition of the colour-tube monodromy (PR #14962, open): that definition supplies a B₃ action on colour space, not the weights W_{c₁c₂}(F₁,F₂), and it is not yet known to commute with the strand braidings, so the weights stay undefined and the block stays a conjecture (tier T3). Braid-pullback series, brief I (owner \"work newly tractable\", 2026-12-15)." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to a later chapter; the clause already gives the plain meaning (the trace-averaged weight of the pn crossing); original wording: \"([trace average](#lem:pn-crossing-trace-average))\"." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: NOT-A-CONJECTURE (ansatz with free weights). Class = any probability weight on 9 colour pairs; satisfied by uniform 1/9 (file says so). With 9 free weights per flavour pair, choosing W against binding data would be a fit.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "note", date: "2026-12-03", body: "Moved from the prose by the old-language sweep (#11104): The empirical match between the (now-purged) $\\lambda_{\\mathrm{scale}}$ literal $2.4599527869$ and the color-tube Faddeev resummation $1/(1 - h_q \\cdot q_0^{10}) \\approx 2.450$ provides independent evidence that 10-fold color-tube averaging is the categorical structure behind the historical numerology." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, item 4a): ## Lean axiomatisation (sketch)\n\n```lean\n-- Conditional on the S₅↔SO(3) fiber-action class:\nclass InterNucleonChannelColorTube\n    (M : Type*) [BrCategory M] [ColorTube M] [S5SO3Fiber M] where\n  /-- Per-arc canonical Hecke generator for (color-pair, nucleon-pair). -/\n  hecke_of_color_pair :\n    NucleonColorPair → HeckeAlgebra M\n  /-- The flavor-only projection (current production rule) is the\n      categorical average of `hecke_of_color_pair` over the 9 color\n      pairs of the (nucleon₁, nucleon₂) flavor type. -/\n  flavor_projection_compatibility :\n    ∀ (C₁ C₂ : NucleonColorContent),\n      avg_over_color_pairs (hecke_of_color_pair (C₁, C₂))\n        = flavor_only_hecke (flavor_of C₁) (flavor_of C₂)\n```\n\nThe class becomes inhabited by the $S_{5}$/SO(3) fiber data once the $S_5 \\leftrightarrow \\mathrm{SO}(3)$ fiber-action conjecture is established." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Conjecture (conditional on `conj:s5-so3-fiber-action`).**\n\nin [`isotope_record_schema.py:65{-}70, 176{-}178`](../../../computations/isotope_record_schema.py)—\n\n(conjectural class supplied by `conj:s5-so3-fiber-action`)\n\ndiagnostic ([`low-isotope-sign-flip-diagnostic.witness.json`](../../../computations/low-isotope-sign-flip-diagnostic.witness.json)) fits\n\nSee [`arc_count_diagnostic_degeneracy_probe.py`](../../../computations/probes/arc_count_diagnostic_degeneracy_probe.py).\n\nProbe scripts [`probe_pn_flavor_asymmetry.py`](../../computations/probe_pn_flavor_asymmetry.py) and [`probe_per_sheet_flavor_nonin.py`](../../computations/probe_per_sheet_flavor_nonin.py) report\n\n([`charge-symmetry-bond-probe.witness.json`](../../../computations/probes/charge-symmetry-bond-probe.witness.json))\n\n([`gg-production-bond-probe.witness.json`](../../../computations/probes/gg-production-bond-probe.witness.json))\n\nThis conjecture remains conditional on `conj:s5-so3-fiber-action` being formalised as a Lean class. Once available, the weight matrix $W_{c_1 c_2}$ derives as a tensor in the SO(3)-fiber data over Bring, with no remaining degrees of freedom. The statement then becomes unconditional: it is a conjecture only for as long as that upstream class is uninhabited.\n\n## Consumers\n\n- [`probes/charge_symmetry_bond_probe.py`](../../../computations/probes/charge_symmetry_bond_probe.py)\n- [`probes/gg_production_bond_probe.py`](../../../computations/probes/gg_production_bond_probe.py)\n- [`isotope_record_schema.py`](../../../computations/isotope_record_schema.py)\n- [`mass_table_comprehensive.py`](../../../computations/mass_table_comprehensive.py)\n- [`closed_form_tau_M.py`](../../../computations/closed_form_tau_M.py)\n\nproducing the $A \\cdot 8G$ closure observed in [`isotope_record_schema.py:186`](../../../computations/isotope_record_schema.py)?\n\nformalised as `so3_adjoint_eq_chebyshev` in [`MassVolDensity.lean`](../../quantum-observable-universe/lean/QOU/Mass/MassVolDensity.lean) §6.\n\nstill requires the $S_5 \\leftrightarrow \\mathrm{SO}(3)$ fiber action of `conj:s5-so3-fiber-action`.\n\n[`../../meqou-geometry-and-mass/brings-surface/color-tube-coordinates.md`](../../meqou-geometry-and-mass/brings-surface/color-tube-coordinates.md), [`../../meqou-geometry-and-mass/brings-surface/color-tube-fibers.md`](../../meqou-geometry-and-mass/brings-surface/color-tube-fibers.md), [`../../meqou-geometry-and-mass/brings-surface/color-tube-cubic.md`](../../meqou-geometry-and-mass/brings-surface/color-tube-cubic.md)\n\n- Supplier class: `conj:s5-so3-fiber-action`\n\n- $\\mathrm{SO}(3)_q = \\mathrm{SU}(2)_q/\\mathbb{Z}_2$ level structure: [`MassVolDensity.lean`](../../quantum-observable-universe/lean/QOU/Mass/MassVolDensity.lean) §6\n\n- Empirical probe scripts: [`probe_pn_flavor_asymmetry.py`](../../computations/probe_pn_flavor_asymmetry.py), [`probe_per_sheet_flavor_nonin.py`](../../computations/probe_per_sheet_flavor_nonin.py)" },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "Working-channel pointers pulled out of the published prose: the " +
        "parent sign-flip analysis is `docs/audits/-sign-flip-interpretation.md`, " +
        "the ⁴He magic-shell colour-tube reading is " +
        "`docs/audits/-4he-magic-shell-color-tube-audit.md`, the λ_scale / " +
        "Faddeev-resummation match is worked out in " +
        "`docs/audits/-lambda-scale-canonical-unification.md`, and the " +
        "weighted-averaging entry sits in " +
        "`docs/canonical-derivation-cheat-sheet.md`. The supplier class " +
        "`conj:s5-so3-fiber-action` is PR #1081 Task 3.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Existence of the atom-word for any (Z, N)](#prop:atom-word-exists))" },
  ],
  label: "def:inter-nucleon-channel-color-tube",
  renamedFrom: ["conj:inter-nucleon-channel-color-tube"],
  title: "The colour-tube weighted inter-nucleon Hecke channel assignment",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.InterNucleonChannelColorTube",
    validation: "not_checked",
  },
  // Note: the s5-so3-fibre-action conjecture is cited in the narrative
  // only — it is not yet a content block, so it is omitted from uses[]
  // (an unresolved ref would fail validation). Add it here once the
  // block exists.
  uses: [
    "meqou-geometry-and-mass:prop:colour-weighted-channel-collapse",
    "meqou-geometry-and-mass:def:color-tube-fibers",
    "meqou-foundations:def:hecke-normal-form",
    "prop:atom-word-exists",
  ],
  cites: [
    "kashaev1997",
    "faddeev_kashaev1994",
    "ohtsuki2002",
    "khovanovlauda2009",
    "kashiwara1991",
    "ame2020",
  ],
  tags: [
    "tier:keystone",
    "color-tube",
    "channel-assignment",
    "inter-nucleon",
    "bring-surface",
    "s5-so3-fiber",
    "axiom-class",
    "open-problem",
    "conditional-on-class",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/low_isotope_sign_flip_diagnostic.py",
    witness: "computations/low-isotope-sign-flip-diagnostic.witness.json",
    status: "experimental",
  },
});
