import { proof } from "../../schema/builders";

export default proof({
  label: "prf:smearing-simplicial-volume",
  of: "prop:smearing-simplicial-volume",
  title: "Proof that smearing bounds the simplicial seminorm of a top class from above",
  uses: ["prop:smearing-simplicial-volume"],
  cites: ["thurston1978"],
  lean: {
    ref: "qou:MathlibExt.Smearing.Straight.mul_gromovNorm_le",
  },
});
