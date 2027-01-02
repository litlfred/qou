import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rank-three-octonion-and-jimbo-three-strand-commutation",
  of: "prop:rank-three-octonion-and-jimbo-three-strand-commutation",
  title: "Proof of three-strand commutation for Jimbo $U_q(\\mathfrak{sl}_3)$ coproducts and the octonionic $\\mathfrak{su}(3)$ action",
  uses: ["prop:rank-three-octonion-and-jimbo-three-strand-commutation"],
  cites: ["jimbo1986", "furey2016"],
});
