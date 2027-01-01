import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-canonical-ring-serre-duality",
  title: "The canonical ring of Bring's curve and Serre duality",
  tags: ["bring-curve", "canonical-ring", "serre-duality", "differentials", "residue"],
  lean: {
    ref: "qou:QOU.BringCanonicalRing.bring_canonical_ring_serre_duality",
    validation: "not_checked",
  },
  uses: ["prop:aether-classical-limit-canonical-ring"],
  proofs: ["prf:bring-canonical-ring-serre-duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-evtw. lean.ref now names one theorem that states every item, in lean/CompactQuantumMetrics/BringCanonicalRing/Statement.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-24", body: "Issue #18654. Lean, CompactQuantumMetrics/BringCanonicalRing/. Part 1: ChartDifferentials.lean (minorDer, IsPoint.smooth, d_cx, gen_bijective). Part 2: CanonicalForms.lean (exists_canonicalEquiv, mem_piece_iff_sections, coord_cube_mem, ovForm_gen) and Gluing.lean (exists_of_pow_mul, existsUnique_glue). Part 3: SerreDuality.lean (serre_duality for every integer n and every commutative ring k; exists_power_generator links the two modules im₄, im₃ to the symmetric powers of the differentials when 10 is invertible) and OverlapBases.lean (residue_dual, span_xfam, span_yfam). General steps: MathlibExt/SymmetricDifferentials.lean, MathlibExt/CechDuality.lean. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
