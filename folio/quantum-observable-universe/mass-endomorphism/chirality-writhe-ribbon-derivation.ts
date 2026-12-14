import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-writhe-ribbon-derivation",
  title:
    "Ribbon-framed chirality factor $1 + w \\langle c\\rangle_\\beta \\cdot h$ from ribbon-twist framing (writhe $w$)",
  lean: {
    ref: "qou:QOU.BraidKnot.RibbonTwistRemainder.chirality_writhe_ribbon_remainder",
  },
  uses: [],
  cites: ["mathas1999", "kassel1995", "jones1987"],
  provedIn: {
    cite: "mathas1999",
    locator:
      "Ch. 3, Cor. 3.29 (central full twist Δ_n² = J_2⋯J_n acts on V_λ by q^{2κ_λ}); ribbon-category framing twist under writhe w in kassel1995, Ch. XIV",
  },
  tracking: ["qou-lpa6"],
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
      date: "2026-12-14",
      body: "The full-twist eigenvalue $q^{2\\kappa_\\lambda}$ on $V_\\lambda$ is cited (`provedIn`, Mathas Ch. 3, Cor. 3.29). `RibbonTwistRemainder.lean` proves, ring-first, $(q+1)^2(q^{-1}+1)^2(q^{2m} - 1 - m h) = h^2 r_m$ with $r_m$ an explicit Laurent polynomial ($r_m(1) = 8m^2$), and sums it over the channels: $(q+q^{-1}+2)^2 (T - U - w h K) = h^2 \\sum y\\chi r_{w\\kappa}$. This is the $O(h^2)$ with a remainder regular at $q = 1$.",
    },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:e-infinity-page-identifications` from uses: the first-order writhe expansion of the ribbon-twist factor does not use the E-infinity page identification (transitive step of the 2026-12-01 propagation pass)." },
    {
      kind: "note",
      date: "2026-08-08",
      body: `[Superseded 2026-12-14: applies to the older \`ChiralityWritheRibbon.lean\`; the \`lean.ref\` now names the ring-first \`RibbonTwistRemainder.lean\`, which uses no order and no logarithm.] **Base ring (§7c) — \`ℝ\` is load-bearing.** \`RibbonTwistEigenvalue\` carries \`q_pos : 0 < q\` as a class field, and \`log_q_first_order\` takes \`0 < q\` and expands a logarithm to first order. An ordering hypothesis in the class signature and a \`log\` in the statement are archimedean by construction; the \`linarith\` / \`nlinarith\` in the proofs consume that order.`,
    },
  ],
});
