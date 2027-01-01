import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-delta-q-writhe",
  title: "Proof of the writhe form of the torus-knot $\\delta_q$ decoration",
  uses: [
    "prop:torus-knot-delta-q-writhe",
    "def:torus-knot-top-channel-decoration",
  ],
});
