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
