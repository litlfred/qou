import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bond-fall-off-along-a-line",
  title: "When the amplitude of a bond multiplies with distance",
  lean: { ref: "qou:QOU.PreTranscription.T2BondFallOff.bond_fall_off" },
  uses: ["conj:folded-yukawa-shell-term"],
  proofs: ["prf:bond-fall-off-along-a-line"],
  tags: ["nuclear-binding", "shell-structure", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 19:37:38Z, option \"Add proof and wording\" on \"Add the bond fall-off proof and update row F37?\". Issue #20978. Items 1 and 2 are the classical Schur complement identity and its cut-vertex case. Not proved: that a strand of a bond responds by a nearest-step operator, or that it runs along a line. The kernel of the shell term is read from computations/nuclear_shell_term.py. No number changes." },
  ],
});
