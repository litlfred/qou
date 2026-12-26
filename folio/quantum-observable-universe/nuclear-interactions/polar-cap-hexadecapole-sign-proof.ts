import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polar-cap-hexadecapole-sign",
  of: "prop:polar-cap-hexadecapole-sign",
  title: "Proof: The hexadecapole moment of a double polar cap changes sign at $\\cos^2\\theta = 3/7$",
  uses: ["prop:polar-cap-hexadecapole-sign"],
  lean: { ref: "qou:QOU.Nuclear.HexadecapoleAndHeavyMonopoleQAlpha.kramers_polar_cap_p4_sign_transition" },
});
