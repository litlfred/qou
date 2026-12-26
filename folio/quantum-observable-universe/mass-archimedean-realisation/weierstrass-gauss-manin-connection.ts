import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weierstrass-gauss-manin-connection",
  lean: {
    ref: "qou:QOU.GaussManin.WeierstrassConnection.gm_omega",
    validation: "validated",
  },
  title: "The algebraic Gauss--Manin connection of a Weierstrass family is traceless",
  uses: ["prop:twisted-legendre-picard-fuchs"],
  proofs: ["prf:weierstrass-gauss-manin-connection"],
});
