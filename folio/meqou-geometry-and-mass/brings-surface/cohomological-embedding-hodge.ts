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
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:cohomological-embedding` by the result-completeness drain (owner standing rule 2026-12-11, rule 3): the claim that the cohomology of $\\Sigma_4$ admits a knot basis is not proved anywhere; the Hodge decomposition itself is cited.",
    },
  ],
  tags: ["cohomological-embedding", "hodge", "torus-knot"],
});
