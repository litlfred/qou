import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-weierstrass-point-orbits",
  of: "prop:bring-weierstrass-point-orbits",
  title: "Proof: The sixty points of Bring's curve fixed by a transposition, and their orbits",
  uses: ["prop:bring-weierstrass-point-orbits"],
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.bring_transposition_fixed_point_weierstrass_cubic" },
});
