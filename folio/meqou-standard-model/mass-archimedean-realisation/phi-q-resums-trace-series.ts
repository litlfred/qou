import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phi-q-resums-trace-series",
  interprets: "def:six-term-mass-expression",
  title:
    "The q-dilogarithm resums a series in one Markov trace",
  uses: [
    "def:six-term-mass-expression",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
    "conj:phi-q-aj-machinery-identification",
    "meqou-geometry-and-mass:prop:symmetric-dilogarithm-log-product",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The context-sorting of $\\Phi_q$ against $\\mathrm{Li}_2^q$ — which saddle regime this resummation lives in — is fixed once by the [$\\Phi_q$/AJ machinery identification](#conj:phi-q-aj-machinery-identification)." },
  ],
  tags: ["mass-tower", "markov-trace", "audit", "exposition"],
});
