import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:peter-weyl-splitting-units",
  title: "A Peter–Weyl decomposition needs invertible quantum integers",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.FourierTransform.splitting_statement" },
  proofs: ["prf:peter-weyl-splitting-units"],
  uses: ["prop:oq-su2-hopf-bijective-antipode", "prop:oq-su2-haar-functional"],
  tags: ["peter-weyl", "haar", "obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New, with prop:categorical-fourier-peter-weyl (bean qou-1zh7). Audit: docs/audits/2026-12-27-fourier-peter-weyl.md." },
  ],
});
