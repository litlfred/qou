import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twist-weight-full-twist-content",
  title: "The SU(3) twist exponent is the full-twist eigenvalue on a Hecke block, written through the content sum",
  lean: { ref: "qou:QOU.StandardModel.ColourTwistContentBridge.fullTwist_exponent" },
  uses: ["prop:wilson-loop-central-idempotent-area-law"],
  tags: ["confinement", "wilson-loop", "area-law", "full-twist", "content"],
  proofs: ["prf:twist-weight-full-twist-content"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourTwistContentBridge (epic qou-f2xg). Integer arithmetic. That the full twist acts on Hom(V^{⊗n}, V_λ) by θ_λ θ_V^{-n} is from QOU.PreTranscription.T0FullTwist (three strands) and the same balancing argument; the plaquette = inverse full twist reading is a named premise, not forced by the core. Sorry-free, no measured value." },
  ],
});
