import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-laplace-obstruction",
  title: "No product on endomorphisms of finite rank makes the Laplace transform multiplicative",
  lean: { ref: "qou:QOU.Core.LaplaceProductObstruction.generator_eq_zero" },
  proofs: ["prf:categorical-laplace-obstruction"],
  uses: ["def:categorical-laplace", "prop:categorical-laplace-exists", "prop:categorical-laplace-dual", "def:frobenius-pairing"],
  tags: ["laplace", "convolution", "obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New (bean qou-w7qw). The obstruction is the reason why `conj:categorical-laplace-monoidal` was replaced. Audit: docs/audits/2026-12-27-laplace-product-obstruction.md." },
  ],
});
