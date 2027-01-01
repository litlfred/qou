import { remark } from "../../schema/builders";

export default remark({
  label: "rem:e-infinity-page-identifications",
  renamedFrom: ["prop:e-infinity-page-identifications", "conj:e-infinity-page-identifications"],
  title:
    "$E_\\infty$-page identifications with the six mass-formula terms",
  lean: {
    ref: "qou:QOU.BraidKnot.e_infinity_identifications",
    validation: "leanok",
  },
  uses: [
    "def:jet-prefix-block-idempotent",
    "meqou-geometry-and-mass:prop:chirality-self-pairing-values",
    "meqou-geometry-and-mass:prop:gb-spectral-sequence",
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
    script: "computations/tr_m_atom_via_transfer.py",
    witness: "computations/tr-m-atom-via-transfer.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Now a remark (owner card 2027-01-01, \"A Yes, one rule (Recommended)\"; conjecture backlog, epic qou-cj90): the classes $E_\\infty^{p,*}(T_w)$ and their pairing with the trace are not defined in the corpus, so the correspondence of terms and pages is a reading. The Lean context it cites is inhabited trivially (caveat below) and proves nothing about it. The note of 2026-12-01 named `conj:jet-prefix-gb-filtration`, which is now the definition `def:jet-prefix-block-idempotent`; it is in the Recycle Bin, retired-blocks/conjecture-lot-2027-01-01." },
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
