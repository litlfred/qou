import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hoefsmit-V21-cos-ansatz",
  title: "The cosine-symmetrisation ansatz for the $V_{(2,1)}$ character",
  interprets: "prop:hoefsmit-V21-cos-symmetrization",
  uses: ["prop:hoefsmit-V21-cos-symmetrization", "def:borromean-quark"],
  cites: ["codata2022"],
  tags: ["hoefsmit", "eigenphase-ansatz", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:hoefsmit-V21-cos-symmetrization by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 3). The Lean hoefsmit_V21_cos_symmetrization proves the matrix identities and the zeta <-> zeta^{-1} invariance; the eigenphase ansatz with alpha = (z-1)h/2, the boxed decomposition of tr_M under it, and the numerical values at q_0 are conditional and unproved, and moved here.",
    },
  ],
});
