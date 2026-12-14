import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:qu-axioms-as-diagrams",
  title: "The axioms as string diagrams and commutative diagrams",
  tags: ["diagram", "braid", "rigidity", "hecke", "temperley-lieb", "schur-weyl"],
  uses: ["def:quantum-universe", "def:rigid-monoidal-category"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «This is Lean `QOU.PreTranscription.hecke_cupcap_sq`.» | «Lean: `kink_identity`, `opposite_kink` (conditional on the $\\mathrm{Sym}^2\\oplus\\mathrm{Alt}^2$ decomposition).» | «are Lean `trace_pieri` and `fusionRank_two` (conditional on the Wenzl partial-trace identity).» | «Lean: `trace_pieri` (Pieri step, conditional) and `fusionRank_two`, `fusionRank_ge_three` (rank recurrence). The antipode, Markov and Jones--Wenzl figures are layout-level and will be checked in the TeX build.»" },
  ],
});
