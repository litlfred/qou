import { proof } from "../../schema/builders";

export default proof({
  label: "prf:finite-volume-relative-simplicial-volume",
  of: "thm:finite-volume-relative-simplicial-volume",
  title: "Proof of the existence of cusps and of the formula for the relative simplicial volume",
  uses: [
    "thm:finite-volume-relative-simplicial-volume",
    "thm:cusped-ideal-simplicial-norm",
    "prf:cusped-ideal-simplicial-norm",
    "prop:straight-volume-fundamental-cycle",
  ],
  cites: ["gromov1982", "thurston1978"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.exists_relative_simplicialVolume_of_finite",
  },
});
