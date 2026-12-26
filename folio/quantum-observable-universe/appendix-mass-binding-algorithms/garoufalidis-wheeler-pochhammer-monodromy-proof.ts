import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garoufalidis-wheeler-pochhammer-monodromy",
  title:
    "Proof: the monodromy of the $q$-Pochhammer difference equation is $1$",
  uses: [
    "prop:garoufalidis-wheeler-pochhammer-monodromy",
    "thm:mtower-jacobi-triple-product-rothe",
  ],
});
