import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-nf-structure-forcing-counterexamples",
  title: "Two braids in $B_3$ that show the confinement proposition is sharp",
  uses: ["prop:confinement-nf-structure-forcing"],
  lean: { ref: "qou:QOU.BraidKnot.ConfinementLocalisation.counterexample", validation: "not_checked" },
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New (owner card tap 2027-01-02 22:05Z, \"Yes, all ten, four PRs\"). Lean `QOU.BraidKnot.ConfinementLocalisation`: braid, quadratic and inverse relations of the integral (2,1) form, the zero trace of sigma2^-2 sigma1^-1 (`standard_char_zero`), and `trivial_is_largest`. Search: /mnt/project-files/ten-stalled-conjectures-2027-01-02/conf3.py (n = 3 words to length 6, n = 4 to length 4)." },
  ],
  tags: ["hecke-algebra", "counterexample", "confinement"],
});
