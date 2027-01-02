import { definition } from "../../schema/builders";

export default definition({
  label: "def:four-term-pair-nucleon",
  renamedFrom: ["conj:four-term-pair-nucleon", "prop:four-term-pair-nucleon"],
  tracking: ["qou-0ho8"],
  title: "Proton and neutron words from three photon pairs",
  tags: [
    "pair-production",
    "nucleon",
    "proton",
    "neutron",
    "4-term-photon",
    "color-content",
    "borromean",
    "derivation",
  ],
  uses: [
    "prop:nucleon-word-characters",
    "prop:nucleon-word-two-dim-character",
    "def:quark-antiquark-production",
    "meqou-geometry-and-mass:prop:confinement-operator-selection",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to definition (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ). The flavours are input and the independence of the photon coefficients holds by construction, so the block names a construction. The selection of B_3 by minimum action is stated as not proved. chi_(2,1) does have a product form: prop:nucleon-word-two-dim-character. Bean qou-0ho8.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "The character values and the Lean reference moved to prop:nucleon-word-characters (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). This conjecture keeps the claim that three photon pair productions derive the proton and neutron words, with the flavours as input and chi_(2,1) open.",
    },
    {
      kind: "status",
      date: "2026-12-19",
      body:
        "**Restated in characters (owner card 2026-12-19 03:44Z, \"Restate it, bin only the table\"; card 2026-12-14, \"Full rework in characters\").** " +
        "The basis-dependent nets 0.999 / 0.811 are replaced by the characters of H_3(q): 4χ_(3)(p) = q(q+q⁻¹)², 4χ_(3)(n) = q⁻¹(q+q⁻¹)², χ_(1³)(n) = −χ_(3)(p), χ_(1³)(p) = −χ_(3)(n), " +
        "so the symmetric characters differ by exactly q⁻² (≈ 0.8116; the old ratio 0.811/0.999 ≈ 0.812 approximated this). Lean `QOU.Confinement.four_term_pair_nucleon` proves these over a commutative ring, sorry-free; the old self-assuming net context is in fsh-guts retired-lean/confinement. " +
        "Tables 2 and 3 now give χ_λ and y_λχ_λ at q₀ from computations/probes/n26_character_channels_probe.py (tr_M ≈ 0.544 / 0.415). The illustrative-weights table 1 and its producer are in fsh-guts retired-blocks/knots-particles-confinement. " +
        "Still a conjecture: χ_(2,1) has no product form, and the construction supplies the flavours by hand.",
      see: "https://github.com/litlfred/qou/pull/14243",
    },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: NOT-A-CONJECTURE + ROUNDED NUMERICS IN LEAN. The .md says the nucleon NF does not depend on the photon coefficients by construction, and the quark flavours are inputs. The Lean context is inhabited by a 1×1 matrix built from 3-decimal rounded literals (−0.100 + 0.036 + …), which is a float-style table, not a derivation.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits unparameterised `FourTermPairNucleonContext` via a 1-bit flavour lookup.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "status",
      date: "2026-11-21",
      body:
        "**Demoted from prop: to conj: (owner card, 2026-11-21, \"Demote both\").** " +
        "The Lean theorem `four_term_pair_nucleon` returns the two nets from fields of `FourTermPairNucleonContext`; nothing in Lean computes them. " +
        "A proof needs the Gröbner–Shirshov reduction and the Markov trace in Lean, which are not there. Issue #8911, PR #8912.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/ParticleInteractions/four_term_pair_nucleon.lean` " +
        "declares measured nucleon net targets as decimal literals (`protonNetTarget : ℝ := 0.999`, `neutronNetTarget := 0.811`). " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "**Photon last term changed by owner ruling (qou-99qc, 2026-11-18, confirmed 2026-11-20); data table 1 restated.** " +
        "`def:photon` has fourth term σ₀σ₁⁻¹ instead of σ₀σ₁; the narrative above follows it. " +
        "`tbl:four-term-pair-nucleon-table1-data` now has a producer (`computations/four_term_pair_nucleon_table.py`), which reproduces the old entries " +
        "with the old form and restates them with the ruled photon at the same reconstructed weights (σ₀: 0.099 → 0.090, the other entries move by at most 4e-4). " +
        "Those weights are labelled in the table: 0.0487 is a fit to 2m_e (Breit–Wheeler) and 0.02 is unsourced, so the table is a worked illustration, not a prediction. " +
        "The proton/neutron nets 0.999 / 0.811 do not depend on the photon (confinement universality: flavours supplied as input) and are unaffected; they are not recomputed by that producer. " +
        "Symbolic γγ NF for the ruled photon: `tbl:trivial-knot-photon-interpretation-table5-data`, Lean `QOU.QuarkState.pairNFChiral_eq`.",
      see: "https://github.com/litlfred/qou/pull/8583",
    },
    {
      kind: "caveat",
      date: "2026-11-21",
      body:
        "**Construction predates the 2026-11-21 γγ selection ruling.** The owner now rules that the γγ word is selected by whole-word U(1) neutrality, which picks V³ = (σ₀σ₁⁻¹)³ = β_Bor uniquely up to 10 crossings (`docs/coordination/owner-rulings.md`; `QOU/PhotonU1NeutralCut.lean`). " +
        "This block instead builds each nucleon as 𝓑₃ times three pair words whose flavours (u,u,d) / (u,d,d) are supplied by hand, so the p/n difference is an input, not a selection. " +
        "Its Lean theorem `four_term_pair_nucleon` returns the two net values from fields of `FourTermPairNucleonContext` (a self-assuming carrier); nothing in Lean computes 0.999 or 0.811.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict):  ([photon](#def:photon))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict):  ([confinement universality](#rem:confinement-universality))" },
  ],

});
