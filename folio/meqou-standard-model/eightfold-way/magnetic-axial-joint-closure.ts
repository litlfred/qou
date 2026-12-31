import { proposition } from "../../schema/builders";

/**
 * Algebraic criterion for one G to match both a magnetic-ratio target and an
 * axial target (issue #10950). Unconditional: targets are variables.
 */
export default proposition({
  label: "prop:magnetic-axial-joint-closure",
  title: "Joint closure of the magnetic ratio and the axial coupling",
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.both_close_iff" },
  uses: ["def:constituent-magnetic-moment"],
  tags: ["magnetic-moment", "axial-coupling"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Owner card 2026-12-31 (\"A Restate all three (Recommended)\"): stated over a commutative ring with 6 and r + 1 units, as the Lean `both_close_iff` proves it; the field case is the closing remark." },
  ],
});
