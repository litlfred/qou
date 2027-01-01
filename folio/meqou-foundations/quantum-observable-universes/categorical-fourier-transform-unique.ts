import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-fourier-unique",
  renamedFrom: ["conj:categorical-fourier-unique"],
  title: "Uniqueness of the categorical Fourier transform",
  lean: { ref: "qou:QOU.Core.MomentTransformUnique.fourier_characterisation" },
  proofs: ["prf:categorical-fourier-unique"],
  uses: [
    "def:categorical-fourier",
    "prop:categorical-fourier-exists",
    "prop:categorical-laplace-dual",
  ],
  tags: ["uniqueness", "fourier"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proves uniqueness (bean qou-wmcj) in place of `conj:categorical-fourier-unique`. That statement asked for two functors to be equivalent when they preserve Peter–Weyl projections, which it did not define; here the map itself is unique. Audit: docs/audits/2026-12-27-moment-transform-unique.md." },
  ],
});
