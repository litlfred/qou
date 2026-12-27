import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-theta-characteristic-orbits",
  of: "prop:bring-theta-characteristic-orbits",
  title: "Proof: The odd and even theta characteristics of Bring's curve under S5",
  uses: ["prop:bring-theta-characteristic-orbits"],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.bring_even_spin_orbits_bdh" },
});
