import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-fourier-model-spectral-sobolev",
  proofs: ["prf:q-fourier-model-spectral-sobolev"],
  title: "Discrete spectrum and Sobolev embedding in the $q$-Fourier model",
  lean: { ref: "qou:MathlibExt.DiagonalOperator.QFourier.q_fourier_model_every_item" },
  uses: ["def:q-fourier-model"],
  tags: ["spectral-theory", "sobolev", "compact-resolvent", "q-laplacian"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.DiagonalOperator.QFourier.q_fourier_model_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21262." },
    { kind: "status", date: "2026-12-15", body: "Parts (a) and (c) of conj:q-spectral-sobolev, proved in the model of def:q-fourier-model (owner card tap 17:27:47Z 2026-12-15, issue #14939)." },
  ],
});
