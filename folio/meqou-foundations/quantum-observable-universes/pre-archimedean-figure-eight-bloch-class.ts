import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pre-archimedean-figure-eight-bloch-class",
  title:
    "The figure-eight Nahm equation gives a class in the Bloch group of $\\mathbb{Q}(\\sqrt{-3})$",
  lean: {
    ref: "qou:QOU.Archimedean.PreArchimedeanBloch.figure_eight_bloch_class_statement",
    validation: "not_checked",
  },
  uses: [
    "meqou-annexes:prop:bloch-group-quotient-construction",
    "rem:q-dilog-habiro-ring",
  ],
  cites: ["suslin1991", "zagier-dilogarithm", "garoufalidis-scholze-wheeler-zagier2024"],
  tags: ["bloch-group", "habiro-ring", "figure-eight-knot", "pre-archimedean", "dilogarithm"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "The two regular ideal tetrahedra of the figure-eight complement now link to thm:figure-eight-complement, which is proved." },
    { kind: "note", date: "2026-12-08", body: "The Lean reference figure_eight_bloch_class_statement conjoins habiro41_succ (item 1), nahm41_iff_phi6 (item 2), nahm41_mem_blochGroup with δ[X] = 0 from delta_gen_of_phi6 (item 3) and fig8Class_cyclotomic (item 4). It is stated over a nontrivial commutative ring with X a unit; over a field that is the statement with X ≠ 0." },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "Lean: `QOU/MassTheory/PreArchimedeanBloch.lean` (namespace `QOU.Archimedean.PreArchimedeanBloch`), sorry-free, lean-direct exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`. Statements used here: `habiro41_succ`, `nahm41_iff_phi6`, `nahm41_mem_blochGroup`, `delta_gen_of_phi6`, `fig8Class_mem_blochGroup`, `fig8Class_cyclotomic`. Owner chose this Stage A block on 2026-11-27 (audit `docs/audits/2026-11-27-dilog-bloch-pre-archimedean.md`).",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"That evaluation is the figure-eight case of [archimedean realisation compatibility](#conj:archimedean-realisation-volume-compatibility), not of this proposition.\" (forward link; the conjecture, next in reading order, links back to this proposition.)" },
  ],
});
