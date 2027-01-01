import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hoefsmit-scattering-pipeline",
  renamedFrom: ["conj:hoefsmit-scattering-pipeline"],
  title: "From a braid word to its mass in three steps",
  interprets: "meqou-geometry-and-mass:def:mass-identity",
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
    "meqou-foundations:prop:hecke-wedderburn-trace-normalisation",
    "meqou-foundations:thm:jones-markov-trace",
    "prop:transfer-matrix-level-independence",
  ],
  cites: ["hoefsmit1974", "wenzl1988"],
  tags: [
    "hoefsmit",
    "r-matrix",
    "scattering",
    "markov-trace",
    "jones-polynomial",
    "pipeline",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Was a conjecture with two further stages that multiplied the trace by a piecewise invariant Geom(K). That invariant is retired (fsh-guts retired-blocks/geom-invariant): it needed a trace that vanishes on torus knots, which prop:braid-trace-never-zero excludes. The steps that remain are results proved in other blocks, so the block is a remark and has no Lean of its own." },
  ],
});
