import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hund-from-positive-repulsion",
  title: "Hund's filling rule for a positive repulsion, equal between all orbitals",
  lean: { ref: "qou:QOU.Molecular.HundFromPositiveRepulsion.hund_of_positive" },
  uses: ["prop:shell-filling-equivalent-orbitals"],
  proofs: ["prf:hund-from-positive-repulsion"],
  tracking: ["qou-vs2i"],
  tags: ["hund", "shell-filling", "electron-configuration"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, over an ordered commutative ring, `QOU/Observations/HundFromPositiveRepulsion.lean`: `positive_iff_cross_lt`, `energy_eq_paired`, `hund_of_positive`, `unequal_pairs`. Bean qou-vs2i stays open: the site cost is not defined as such an energy. Audit docs/audits/2027-01-02-eigenphase-angle-hund-port-budget.md." },
  ],
});
