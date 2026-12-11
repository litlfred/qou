import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:e-infinity-page-identifications",
  renamedFrom: ["prop:e-infinity-page-identifications"],
  title:
    "$E_\\infty$-page identifications with the six mass-formula terms",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.e_infinity_identifications",
    validation: "not_checked",
  },
  uses: [
    "conj:jet-prefix-gb-filtration",
    "conj:chirality-from-frobenius-self-pairing",
    "prop:gb-spectral-sequence",
  ],
  tags: [
    "spectral-sequence",
    "hochschild",
    "page-identification",
    "mass-formula",
    "derivation",
  ],
  computation: {
    engine: "python",
    script: "computations/atom_level_wedderburn_tower.py",
    witness:
      "computations/atom-level-wedderburn-tower.witness.json",
    status: "verified",
    requires: ["mpmath", "numpy", "scipy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:jet-prefix-gb-filtration` (owner: propagation runs both ways). Flip back when `conj:jet-prefix-gb-filtration` is proved." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits `EInfinityIdentificationsContext` at `n_pages = 0`, `n_branes = 0`, and `m_total = 0`.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body: `**Base ring (§7c) — mixed; \`ℝ\` kept for the measured half.** \`m_total\` is a mass and \`trM_T_w_abs\` an absolute value, both \`ℝ\` by meaning; the remaining fields (\`page_pairing\`, \`brane_pairing\`, \`brane_pairwise\`, \`chirality_sign = ±1\`) are algebraic and would live over a generic ring. Splitting the class to separate them is a larger change than a base-ring pass.\\n\\n**Separately noted, not fixed:** \`e_infinity_identifications\` is a \`def\` whose body is \`⟨ctx.claim_mass_formula_unified, ctx.claim_descended, …⟩\` — every conjunct is a class field asserting that conjunct. That is the §3b-cond item-5 self-assuming projection, the same shape as \`confinement_categorical\` and \`nucleon_ordering_factorization\`. Bean \`qou-mtc9\`.`,
    },
  ],
});
