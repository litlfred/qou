import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-power-fibonacci-normal-form-and-dressing-exponent",
  title: "Powers of a Hecke generator have Fibonacci coefficients in h, the folio and Plancherel traces are Fibonacci values, and no integer affine dressing count gives the tree exponent one",
  lean: { ref: "qou:QOU.StandardModel.WeinbergExponentStep.hecke_pow_normal_form" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["fibonacci", "hecke-algebra", "weinberg-angle", "dressing"],
  proofs: ["prf:hecke-power-fibonacci-normal-form-and-dressing-exponent"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeinbergExponentStep. Any commutative ring. Sorry-free, no measured value." },
  ],
});
