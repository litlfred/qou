import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spectral-normal-form",
  renamedFrom: ["conj:spectral-normal-form"],
  title: "Exponents of eigenvalues over an ordered field with infinitesimals",
  lean: { ref: "qou:QOU.AppendixSurreals.spectral_exponents", validation: "leanok" },
  tags: ["tier:P", "surreal-numbers", "spectral-gap", "conway-normal-form", "leading-exponent"],
  uses: ["meqou-geometry-and-mass:prop:nonarchimedean-spectral-normal-form", "rem:conway-normal-form"],
  cites: ["gonshor1986", "conway1976"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Was a conjecture with transfinite exponents; those do not occur for eigenvalues (audit 2026-11-28, chunk S). Restated and proved on owner card 2026-12-27. The former text is in the Recycle Bin, fsh-guts/retired-blocks/six-conjecture-classes." },
  ],
});
