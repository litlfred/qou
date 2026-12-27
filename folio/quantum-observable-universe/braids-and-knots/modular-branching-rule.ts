import { proposition } from "../../schema/builders";

/** The socle of the i-restriction of a simple Hecke module is given by the good node. */
export default proposition({
  label: "prop:modular-branching-rule",
  title: "The modular branching rule for the simple Hecke modules",
  proofs: ["prf:modular-branching-rule"],
  lean: { ref: "qou:QOU.BraidKnot.MurphyContents.modular_branching_rule", validation: "leanok" },
  uses: ["prop:hecke-simple-modules-restricted", "prop:restricted-partitions-crystal", "prop:murphy-basis"],
  cites: ["grojnowski1999", "ariki2007finite"],
  tags: ["crystal-graph", "partitions", "root-of-unity", "hecke-algebra", "branching"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/BraidKnotOctonion/MurphyBranchingStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-24", body: "Issue #18576, bean qou-mbra. Lean, BraidKnotOctonion/MurphyBranching.lean: part 1 is branching (branching_simpleHead for the modules simpleHead), part 2 is branching_zero, the last sentence is branching_iff. The steps of the proof are IsGen.jm_smul, jm_cellBasis, chS_cellModule, cell_decomposition, ModularBranching.exists_top, mult_top, iso_of_top, le_of_simple, Family.independent, MisraMiwa.Rows.exists_leading and Family.isTopOf_of_leading. e = infinity is e = 0 in Lean. The affine Hecke theory and the characters of the cell modules are over any commutative ring, with lengths as multiplicities; the rule itself is about simple modules over a field." },
  ],
});
