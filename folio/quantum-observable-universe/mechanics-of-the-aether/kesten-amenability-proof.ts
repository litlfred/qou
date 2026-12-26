import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kesten-amenability",
  title: "Proof that amenability is equality of the norm and the dimension",
  uses: ["prop:kesten-amenability", "prop:quantum-peter-weyl"],
  cites: ["kesten1959", "banica1998-quantum-subfactors"],
});
