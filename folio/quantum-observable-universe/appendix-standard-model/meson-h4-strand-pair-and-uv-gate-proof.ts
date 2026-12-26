import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-h4-strand-pair-and-uv-gate",
  of: "prop:meson-h4-strand-pair-and-uv-gate",
  title: "Proof of the Stiefel and Schur exclusions, the minimal-degree channel and the endpoint gap",
  uses: ["prop:meson-h4-strand-pair-and-uv-gate", "prop:meson-twelve-dim-channels"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonH4StrandPairAndUvGate.schur3_v4_over_v3_classical_twelve_iff" },
});
