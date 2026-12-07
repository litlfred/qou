import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-scale-independence",
  of: "prop:meson-scale-independence",
  title: "Proof that the meson mass scale is not fixed by the volume normalisation or by character ratios",
  uses: ["prop:meson-scale-independence", "def:categorical-meson"],
  cites: ["thurston1978"],
  lean: { ref: "qou:QOU.ParticleInteractions.ratios_do_not_fix_scale" },
});
