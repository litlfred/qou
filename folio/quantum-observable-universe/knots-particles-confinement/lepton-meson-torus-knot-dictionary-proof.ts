import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-meson-torus-knot-dictionary",
  of: "prop:lepton-meson-torus-knot-dictionary",
  title: "Proof of the generation dictionary: leptons vs mesons at $H_3$",
  uses: ["prop:lepton-meson-torus-knot-dictionary", "def:categorical-meson"],
  lean: { ref: "qou:QOU.ParticleInteractions.electron_label" },
});
