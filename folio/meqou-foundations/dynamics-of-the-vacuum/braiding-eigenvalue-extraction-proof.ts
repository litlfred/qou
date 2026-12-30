import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braiding-eigenvalue-extraction",
  title: "Proof of the extraction of $q$ from the braiding eigenvalues",
  uses: [
    "prop:braiding-eigenvalue-extraction",
    "def:aether-parameter",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Moved to Dynamics of the Vacuum with its proposition. The argument is pure algebra in a two-dimensional algebra; the former uses edges to thm:su2-emergence, def:quantum-observable-universe, conj:fibre-rank-naturality, conj:fibre-polynomial-growth and the braiding Hecke conjecture were not used by the proof text and are dropped." },
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Rank two of the fundamental object, taken from thm:su2-emergence, is derived given named choice N46 (conj:fibre-polynomial-growth). Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix C3." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Whether the qou braiding has a two-dimensional endomorphism algebra in the Hecke normalisation is the [braiding Hecke conjecture](#conj:braiding-eigenvalue-extraction-conjecture).\" (forward link; the conjecture, next in reading order, already links back.)" },
  ],
});
