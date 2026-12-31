import { remark } from "../../schema/builders";

/**
 * The Hodge decomposition of Sigma_4 and the knot pairing of Table 2: a
 * reading, not a theorem.
 */
export default remark({
  label: "rem:cohomological-embedding-hodge",
  title: "The cohomology of $\\Sigma_4$ and the knot table",
  interprets: "prop:cohomological-embedding",
  uses: ["prop:cohomological-embedding"],
  cites: ["farkas-kra1992"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-13 generic-dimension pullback (#22040): added particle-free A_d* equiangular simplex isotropy ((7 - d) S_1 + S_2 = 6 |u|^4, positive-weight obstruction for d >= 8) and fivefold d = 4 spacetime uniqueness lock (Hodge 2-form self-duality, C(d-1,1) = C(d-1,2), Yang-Mills marginality 4 - d = 0, nonzero Weyl curvature d >= 4, Ehrenfest orbital stability (d-3)(5-d) > 0). Certified by 120/115/85-dps dual-engine witness generic-dim-adstar-isotropy-d4-uniqueness.witness.json (maxRelDiff 2.89e-115, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave13-d4-oklo-ghz-ftable-closures.md",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body: "General QOU calibration-count theorem (Direct Owner Request #79): added particle-free Equivariant Hodge-block moduli count (1 + m_irr = 2 + (m_irr - 1) with real structure fixed; m_irr = 1 on Bring's curve) backed by QOU.StandardModel.GeneralQouCalibrationCountBridge.",
      see: "docs/audits/2026-12-30-general-qou-calibration-count-theorem.md",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:cohomological-embedding` by the result-completeness drain (owner standing rule 2026-12-11, rule 3): the claim that the cohomology of $\\Sigma_4$ admits a knot basis is not proved anywhere; the Hodge decomposition itself is cited.",
    },
  ],
  tags: ["cohomological-embedding", "hodge", "torus-knot"],
});
