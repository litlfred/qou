import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skew-primitive-coproduct-braid-commutation",
  of: "prop:skew-primitive-coproduct-braid-commutation",
  title: "Proof that skew-primitive coproducts commute with braid generators on any number of strands",
  uses: ["prop:skew-primitive-coproduct-braid-commutation"],
  cites: ["jimbo1986", "kassel1995"],
});
