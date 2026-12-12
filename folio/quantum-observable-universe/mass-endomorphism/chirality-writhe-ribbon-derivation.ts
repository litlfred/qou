import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-writhe-ribbon-derivation",
  title:
    "Ribbon-framed chirality factor $1 + w \\langle c\\rangle_\\beta \\cdot h$ from ribbon-twist framing (writhe $w$)",
  lean: {
    ref: "qou:QOU.BraidKnot.ChiralityWritheRibbon.chirality_writhe_ribbon",
    validation: "not_checked",
  },
  uses: [],
  cites: ["mathas1999", "kassel1995", "jones1987"],
  tracking: ["qou-lpa6"],
  provedIn: {
    cite: "mathas1999",
    locator:
      "Ch. 3, Cor. 3.29 (central full twist Δ_n² = J_2⋯J_n acts on V_λ by q^{2κ_λ}, giving ribbon-twist eigenvalue q^{2κ_λ/n}); ribbon-category framing twist under writhe w in kassel1995, Ch. XIV",
  },
  proofs: ["prf:chirality-writhe-ribbon-derivation"],
  computation: {
    engine: "mpmath",
    script: "computations/chirality_avg_content.py",
    witness: "computations/chirality-avg-content.witness.json",
    status: "experimental",
  },
  tags: [
    "chirality",
    "writhe",
    "ribbon",
    "kauffman-framing",
    "derivation",
    "term-5",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The central full-twist Jucys–Murphy eigenvalue $q^{2\\kappa_\\lambda}$ on $V_\\lambda$ and ribbon-framing twist under writhe $w$ are cited (`provedIn`) to Mathas Ch. 3, Cor. 3.29 and Kassel Ch. XIV; `ChiralityWritheRibbon.lean` derives the first-order $h$-expansion $1 + w\\langle c\\rangle_\\beta h + O(h^2)$ and discharges $n = 2, 3$ unconditionally.",
    },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:e-infinity-page-identifications` from uses: the first-order writhe expansion of the ribbon-twist factor does not use the E-infinity page identification (transitive step of the 2026-12-01 propagation pass)." },
    {
      kind: "note",
      date: "2026-08-08",
      body: `**Base ring (§7c) — \`ℝ\` is load-bearing.** \`RibbonTwistEigenvalue\` carries \`q_pos : 0 < q\` as a class field, and \`log_q_first_order\` takes \`0 < q\` and expands a logarithm to first order. An ordering hypothesis in the class signature and a \`log\` in the statement are archimedean by construction; the \`linarith\` / \`nlinarith\` in the proofs consume that order.`,
    },
  ],
});
