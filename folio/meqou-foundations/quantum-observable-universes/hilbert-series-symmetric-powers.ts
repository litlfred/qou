import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hilbert-series-symmetric-powers",
  title: "The graded Hilbert series of the symmetric powers of the doublet",
  lean: {
    ref: "qou:QOU.QuantumObservableUniverses.HilbertSeriesSymmetricPowers.hilbert_series_symmetric_powers",
  },
  proofs: ["prf:hilbert-series-symmetric-powers"],
  uses: ["def:quantum-su2"],
  tags: ["hilbert-series", "molien", "quantum-dimension", "symmetric-powers"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces `conj:hilbert-series-vertex-weight`, which said that the one-sided weak-vertex weight is this series. Item 4 excludes it for the vertex factor of `def:vertex-factor` (bean qou-a026, `docs/audits/2026-12-27-vertex-factor-hilbert-series.md`). The items are proved over every commutative ring, with the inverse of q as an element." },
  ],
});
