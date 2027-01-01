import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-laplace-unique",
  renamedFrom: ["conj:categorical-laplace-unique"],
  title: "Uniqueness of the categorical Laplace transform",
  lean: { ref: "qou:QOU.Core.MomentTransformUnique.laplace_characterisation" },
  proofs: ["prf:categorical-laplace-unique"],
  uses: [
    "def:categorical-laplace",
    "prop:categorical-laplace-dual",
    "prop:categorical-laplace-obstruction",
    "prop:q-exponential-exists",
  ],
  tags: ["uniqueness", "laplace"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proves `conj:categorical-laplace-unique` (bean qou-gm4q). The condition that each coefficient depends on finitely many moments is not needed and is dropped. Audit: docs/audits/2026-12-27-moment-transform-unique.md." },
  ],
});
