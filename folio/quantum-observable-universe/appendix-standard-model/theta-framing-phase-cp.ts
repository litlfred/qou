import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:theta-framing-phase-cp",
  title: "A CP-even pure framing phase is ±1, so a CP-even colour sector puts θ in {0, π}",
  lean: { ref: "qou:QOU.StandardModel.ThetaQCDFraming.framingPhase_eq_pm_one" },
  uses: ["prose:sm-params-theta-qcd"],
  tags: ["strong-cp", "theta-qcd", "framing-phase", "bar-involution"],
  proofs: ["prf:theta-framing-phase-cp"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers ThetaQcdFramingCp (namespace ThetaQCDFraming). Commutative ring with a bar involution; the class ColorSectorCPEven has no instance here (its CP-even field is the open input). Sorry-free, no measured value." },
  ],
});
