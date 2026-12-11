import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-basis-knot-delta-q",
  title: "Proof of the q-dimension decoration $\\delta^{\\mathrm{top}}_q(T_{2,k}) = h\\,[k]_q$",
  uses: ["prop:alpha-basis-knot-delta-q", "def:torus-knot-top-channel-decoration"],
});
