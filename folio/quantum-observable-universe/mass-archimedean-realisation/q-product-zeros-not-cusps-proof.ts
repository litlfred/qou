import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-product-zeros-not-cusps",
  title: "Proof that the zeros of $(x; q)_n$ are not cusp conditions",
  uses: ["prop:q-product-zeros-not-cusps"],
});
