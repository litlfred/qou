import { proof } from "../../schema/builders";

export default proof({
  of: "prop:removable-curls-force-a-disc",
  label: "prf:removable-curls-force-a-disc",
  lean: {
    ref: "qou:QOU.BraidClosurePlacement.removable_curls_iff_disc",
    validation: "leanok",
  },
  uses: ["prop:removable-curls-force-a-disc", "def:braid-closure"],
  cites: ["przytycki1999"],
  citedSteps: [{ cite: "przytycki1999" }],
});
