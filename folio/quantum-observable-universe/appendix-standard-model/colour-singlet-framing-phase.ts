import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-framing-phase",
  title: "On three colour strands the singlet framing phase is exactly 1, while the octet and decuplet phases are not CP-even",
  lean: { ref: "qou:QOU.StandardModel.ColourSingletFraming.singlet_theta_zero" },
  uses: ["prop:theta-framing-phase-cp"],
  tags: ["strong-cp", "theta-qcd", "full-twist", "colour-singlet"],
  proofs: ["prf:colour-singlet-framing-phase"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers ColourSingletFramingPhase (namespace ColourSingletFraming; beans tqcp, qou-tcpx). Over a field. The singlet equation (twist 1 on the summand Λ³W ≅ 𝟙) is a hypothesis of the theorems, not an instance. Sorry-free, no measured value." },
  ],
});
