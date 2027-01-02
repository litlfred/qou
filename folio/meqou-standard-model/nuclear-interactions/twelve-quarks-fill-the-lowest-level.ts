import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twelve-quarks-fill-the-lowest-level",
  title: "Twelve quarks fill the lowest level, as four nucleons do",
  lean: { ref: "qou:QOU.Nuclear.TwelveQuarkWignerPauliBinding.su4WeylDim_light_nuclei_and_shell_closure" },
  proofs: ["prf:twelve-quarks-fill-the-lowest-level"],
  uses: ["prop:wigner-spin-isospin-singlet", "def:nuclear-isospin"],
  cites: ["macdonald1995"],
  tags: ["spin-isospin", "colour", "young-diagram", "alpha-particle", "shell-closure"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, nucleon sectors cluster). Lean, sorry-free, in `TwelveQuarkWignerPauliBinding`: `su4WeylDim_light_nuclei_and_shell_closure` (both rows of the table, with the vanishing for A at least 5), `conjugate_rectThree_eq_colThree` and `hookLength_colThree` (the transposed diagram and its hooks). The dimension is there defined by the hook-content formula; that it counts the states, and the symmetry argument, are on paper." },
  ],
});
