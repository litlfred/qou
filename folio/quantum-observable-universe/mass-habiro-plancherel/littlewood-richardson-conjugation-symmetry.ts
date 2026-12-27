import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:littlewood-richardson-conjugation-symmetry",
  title: "Conjugation symmetry of Littlewood–Richardson coefficients",
  lean: { ref: "qou:LittlewoodRichardson.lrCoeff_transpose",
    validation: "not_checked",
  },
  uses: ["prop:lr-coefficient-hecke"],
  cites: ["macdonald1995", "stembridge2002", "berele-regev1987"],
  proofs: ["prf:littlewood-richardson-conjugation-symmetry"],
  tags: ["littlewood-richardson", "young-diagram", "conjugate-partition", "super-tableau", "bijective-combinatorics"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/LRSymmetry/Conj.lean (with LRSymmetry/SuperDefs, SuperBranch, SuperSwap; coefficient lrCoeff in lean/MathlibExt/LittlewoodRichardson.lean), no sorry and no axiom. The statement is lrCoeff_transpose; the intermediate identity is lrCoeff_transpose_left; the block exchange is superSum_block (SuperSwap.lean), the branching superSum_branch_EO / superSum_branch_OE (SuperBranch.lean), Stembridge's identity stembridge (LRSymmetry/Stembridge.lean) and commutativity lrCoeff_comm (LRSymmetry/Comm.lean). The coefficient is the tableau count lrCoeff, the same count as in the second paragraph of prop:lr-coefficient-hecke; no symmetric functions enter." },
  ],
});
