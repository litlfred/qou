import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nonarchimedean-spectral-normal-form",
  renamedFrom: ["prop:spectral-normal-form", "conj:spectral-normal-form"],
  title: "Archimedean-class exponents of polynomial roots and eigenvalues over an ordered field with infinitesimals",
  lean: { ref: "qou:QOU.AppendixSurreals.spectral_exponents", validation: "leanok" },
  proofs: ["prf:nonarchimedean-spectral-normal-form"],
  uses: [],
  cites: ["gonshor1986", "conway1976"],
  tags: ["surreal-numbers", "spectral-gap", "conway-normal-form", "leading-exponent"],
});
