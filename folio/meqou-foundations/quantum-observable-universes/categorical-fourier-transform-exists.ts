import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-fourier-exists",
  renamedFrom: ["conj:categorical-fourier-exists"],
  title: "Existence of the categorical Fourier transform",
  lean: { ref: "qou:QOU.Core.LaplaceProductObstruction.fourier_every_item" },
  proofs: ["prf:categorical-fourier-exists"],
  uses: [
    "def:categorical-fourier",
    "prop:categorical-laplace-exists",
    "prop:categorical-laplace-dual",
    "prop:categorical-laplace-obstruction",
  ],
  tags: ["existence", "fourier"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.LaplaceProductObstruction.fourier_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
    { kind: "status", date: "2026-12-27", body: "Proves `conj:categorical-fourier-exists` (bean qou-kdos), with the spectral variable formal. Audit: docs/audits/2026-12-27-moment-transform-unique.md." },
  ],
});
