import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-laplace-dual",
  renamedFrom: ["conj:categorical-laplace-monoidal"],
  title: "The categorical Laplace transform is multiplicative on moment sequences",
  lean: { ref: "qou:QOU.Core.LaplaceProductObstruction.dualLaplace_ring_iso" },
  proofs: ["prf:categorical-laplace-dual"],
  uses: ["def:categorical-laplace", "prop:categorical-laplace-exists", "prop:q-exponential-exists"],
  tags: ["laplace", "convolution", "dual-coalgebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces `conj:categorical-laplace-monoidal` (bean qou-w7qw), which put the product on End(A). There it does not exist in finite rank: prop:categorical-laplace-obstruction. Audit: docs/audits/2026-12-27-laplace-product-obstruction.md." },
  ],
});
