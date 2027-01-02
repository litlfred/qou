import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-kostant-square-casimir",
  title: "Proof of the square of the q-Kostant operator under a third relation",
  uses: [
    "prop:q-kostant-square-casimir",
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
  ],
});
