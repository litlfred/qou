import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:qu-axioms-as-diagrams",
  title: "The axioms as string diagrams and commutative diagrams",
  tags: ["diagram", "braid", "rigidity", "hecke", "temperley-lieb", "schur-weyl"],
  uses: ["def:quantum-universe", "def:quantum-universe-model", "def:rigid-monoidal-category"],
  foreshadows: ["prop:frobenius-relation"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «This is Lean `QOU.PreTranscription.hecke_cupcap_sq`.» | «Lean: `kink_identity`, `opposite_kink` (conditional on the $\\mathrm{Sym}^2\\oplus\\mathrm{Alt}^2$ decomposition).» | «are Lean `trace_pieri` and `fusionRank_two` (conditional on the Wenzl partial-trace identity).» | «Lean: `trace_pieri` (Pieri step, conditional) and `fusionRank_two`, `fusionRank_ge_three` (rank recurrence). The antipode, Markov and Jones--Wenzl figures are layout-level and will be checked in the TeX build.»" },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-0.svg", blockIndex: 0, hash: "f9d1218cbc1d" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-1.svg", blockIndex: 1, hash: "ca20e7fe495a" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-2.svg", blockIndex: 2, hash: "9ddc217d2105" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-3.svg", blockIndex: 3, hash: "33158d173f5b" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-4.svg", blockIndex: 4, hash: "d09727ff4f06" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-5.svg", blockIndex: 5, hash: "e983907cdbe6" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-6.svg", blockIndex: 6, hash: "58fdf5534cb2" },
    { mime: "image/svg+xml", url: "rendered/qu-axioms-as-diagrams-7.svg", blockIndex: 7, hash: "2855b5b4c9da" },
  ],

});
