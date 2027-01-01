import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:single-valued-polylog-sign",
  title: "Where the single-valued polylogarithm vanishes",
  lean: { ref: "qou:Polylog.polylog_sign", validation: "leanok" },
  proofs: ["prf:single-valued-polylog-sign"],
  cites: ["zagier1990"],
  uses: ["meqou-geometry-and-mass:prop:single-valued-polylog-zeros"],
  tags: ["polylogarithm", "bloch-wigner", "regulator", "soft-sharpness", "roots-of-unity"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Answers part (a) of bean qou-s3lw: `prop:b1-soft-sharpness-theorem` has the non-vanishing of the single-valued polylogarithm only in weight 2. Zagier 1990 defines the function and proves its functional equations; it states no sign result." },
    { kind: "caveat", date: "2026-12-27", body: "The Lean definition `Polylog.blochRamakrishnan` takes the inversion formula of Zagier's Proposition 1 as the definition outside the unit disc. The statement is about Zagier's function $D_m$, not about the variant with Bernoulli coefficients, which takes both signs on the upper half plane in weight 6." },
  ],
});
