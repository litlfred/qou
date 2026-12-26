import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hopf-electron-framing-needs-unit-range",
  of: "prop:hopf-electron-framing-needs-unit-range",
  title: "Proof of on the two-component Hopf closure of the electron word, total twist minus three forces twist minus one on every strand only under the unit range cap",
  lean: { ref: "qou:QOU.StandardModel.HopfFramingAndHirzebruchDefect.hopf_electron_unconstrained_without_range" },
  uses: ["prop:hopf-electron-framing-needs-unit-range"],
});
