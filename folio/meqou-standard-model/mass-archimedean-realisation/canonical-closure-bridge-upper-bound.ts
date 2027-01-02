import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:canonical-closure-bridge-upper-bound",
  title: "The canonical closure has bridge number at most $2A+1$",
  proofs: ["prf:canonical-closure-bridge-upper-bound"],
  uses: [
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:canonical-closure-nucleon-chain",
  ],
  cites: ["blair-kjuchukova-velazquez-villanueva2020"],
  lean: {
    ref: "qou:QOU.MassTheory.NuclearWordWirtinger.colourable",
    sorryFree: true,
    validation: "not_checked",
  },
  provedIn: { cite: "blair-kjuchukova-velazquez-villanueva2020", locator: "Thm. 1.3, for the step from part 1 to part 2" },
  tags: ["mass-theory", "knot-theory", "bridge-number", "lean-formalised"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Part 1 is new and is what the Lean proves (QOU/MassTheory/NuclearWordWirtinger.lean, `colourable`, any signs; axioms propext, Classical.choice, Quot.sound). It replaces the picture of stacked summands and the inequality for connected sums. Part 2 is part 1 and one published theorem (bean qou-gk72). The bound did not change." },
    { kind: "status", date: "2027-01-01", body: "Split out of conj:canonical-closure-torus-chain under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu). The upper bound was Step 2 of the old argument; it needs neither the identification of the nucleon links nor additivity of the bridge number. The lower bound $b \\ge 2A+1$ stays a conjecture. No Lean yet (bean qou-72du)." },
  ],
});
