import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pawlowski-leitner-inner-product",
  title: "Proof of the inner product on intertwiner spaces",
  uses: [
    "prop:pawlowski-leitner-inner-product",
    "prop:pawlowski-leitner-basis",
    "rem:spin-half-representation",
  ],
});
