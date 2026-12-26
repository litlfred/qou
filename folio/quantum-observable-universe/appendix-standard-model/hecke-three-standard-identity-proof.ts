import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-three-standard-identity",
  of: "prop:hecke-three-standard-identity",
  title: "Proof of the Amitsur–Levitzki standard polynomial in four variables vanishes on the three-strand Hecke algebra over every commutative ring",
  lean: { ref: "qou:QOU.HeckeH3StandardPolynomial.S4_T_strictMono" },
  uses: ["prop:hecke-three-standard-identity"],
});
