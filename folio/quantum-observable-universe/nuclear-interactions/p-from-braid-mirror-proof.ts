import { proof } from "../../schema/builders";

export default proof({
  label: "prf:p-from-braid-mirror",
  of: "prop:p-from-braid-mirror",
  title: "Proof of the mirror law",
  uses: ["prop:p-from-braid-mirror"],
  cites: ["jones1987", "kassel1995"],
  lean: { ref: "qou:QOU.BraidsAndKnots.p_from_braid_mirror_package" },
});
