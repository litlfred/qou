import { remark } from "../../schema/builders";

export default remark({
  label: "rem:e-infinity-page-identifications",
  renamedFrom: ["conj:e-infinity-page-identifications", "prop:e-infinity-page-identifications"],
  title: "The six mass-formula terms and the $E_\\infty$ pages (a reading)",
  uses: [
    "def:jet-prefix-block-idempotent",
    "meqou-geometry-and-mass:prop:chirality-self-pairing-values",
    "meqou-geometry-and-mass:prop:gb-spectral-sequence",
  ],
  tags: [
    "reading",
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
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 10:12Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-readings-2027-01-02): conjecture to remark, marked as a reading. Already approved on 2027-01-01 (option \"A Yes, one rule (Recommended)\", PR #22393); it waited for PR #22272, which has merged. The pages and their pairing with the trace are not defined; the Lean context is inhabited with no pages and is no longer cited." },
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
