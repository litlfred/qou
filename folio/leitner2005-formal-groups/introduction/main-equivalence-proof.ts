import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:main-equivalence",
  title: "Proof of Theorem 1.0.1",
  of: "thm:main-equivalence",
  uses: ["thm:main-equivalence", "def:fgl1", "def:spl1", "prop:skew-poisson-from-group", "rem:strong-multiplicativity-descends", "prop:integration", "prop:spl1-to-fg1", "prop:morphism-to-skew-poisson"],
  cites: ["leitner2005"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Written for this edition; the thesis gives no proof (erratum E1.3). Same steps as the Lean proof: `skewPoisson_iff_exists` (step 1), the instances `Faithful`, `Full` and `EssSurj` of `toSPL1` (steps 2 to 4)." },
  ],
});
