import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ordered-ring-farkas",
  title: "Farkas' lemma and Motzkin's transposition over an ordered commutative ring",
  lean: { ref: "qou:ToricConicOpt.OrderedRing.farkas",
    validation: "not_checked",
  },
  cites: ["farkas1902", "bartl2012", "schrijver1986theory"],
  proofs: ["prf:ordered-ring-farkas"],
  tags: ["farkas-lemma", "theorem-of-the-alternative", "ordered-ring", "lp-dual"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/OrderedRingFarkas.lean, no sorry and no axiom. Part 1 is farkas (with farkas_fintype for any finite index type); part 2 is exists_pos_of_no_certificate." },
  ],
});
