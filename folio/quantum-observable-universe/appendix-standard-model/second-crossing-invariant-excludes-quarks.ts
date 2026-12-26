import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:second-crossing-invariant-excludes-quarks",
  title: "A second crossing invariant cannot give the quark charges",
  lean: { ref: "qou:QOU.StandardModel.HyperchargeClassInstances.not_of_up_quark" },
  uses: ["rem:flavor-charge-assignments", "prop:writhe-charge-leaves-no-hypercharge"],
  tags: ["appendix", "standard-model", "hypercharge", "no-go", "milnor-invariant"],
  proofs: ["prf:second-crossing-invariant-excludes-quarks"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers HyperchargeClassInstances (claims C1 to C3; C4 is recorded in prop:quark-hypercharge-from-determinant). SecondCrossingInvariant (integer B, integers a, b with b nonzero, Y = a w + b B, I3 = w/2) is a class with no instance; this block shows it has none on any state set containing a state of charge 2/3. Sorry-free." },
  ],
});
