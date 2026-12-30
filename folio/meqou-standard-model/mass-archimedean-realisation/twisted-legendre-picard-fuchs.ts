import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-legendre-picard-fuchs",
  lean: {
    ref: "qou:QOU.GaussManin.TwistedLegendrePicardFuchs.picardFuchs_twisted",
    validation: "validated",
  },
  title: "The twisted Legendre period satisfies Gauss's hypergeometric equation with parameters $(\\alpha, 3\\alpha - 1, 2\\alpha)$",
  uses: ["prop:hecke-burau-cusp-elliptic-monodromy"],
  proofs: ["prf:twisted-legendre-picard-fuchs"],
});
