import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exponential-of-lie-series",
  title: "The exponential of a Lie series",
  lean: {
    ref: "qou:QOU.LiftingDescent.LieSeriesExponential.exponential_of_lie_series",
    validation: "leanok",
  },
  uses: ["prop:lie-series-and-shuffles", "prop:integral-shuffle-character-trivial"],
  proofs: ["prf:exponential-of-lie-series"],
  tags: ["shuffle-algebra", "lie-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-7rq3. Proves the claim of rem:integral-shuffle-lie-denominators, which cited Ree's theorem as an input. Lean: `lean/QOU/LiftingDescent/LieSeriesExponential.lean`." },
  ],
});
