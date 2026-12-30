import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-not-multiple-of-q-minus-one",
  title: "Proof that the mass is not a multiple of q − 1",
  uses: [
    "prop:mass-not-multiple-of-q-minus-one",
    "prop:braid-trace-never-zero",
    "prop:log-mass-slope-not-volume",
  ],
});
