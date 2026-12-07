import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pawlowski-leitner-basis",
  title: "Proof of the Pawlowski--Leitner basis",
  uses: [
    "prop:pawlowski-leitner-basis",
    "rem:spin-half-representation",
    "unital-groebner-bases:cor:pbw",
    "rem:pawlowski-leitner-basis-construction",
  ],
});
