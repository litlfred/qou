import { remark } from "../../schema/builders";

export default remark({
  label: "rem:surreal-blowup-examples",
  title:
    "Blow-up calculus: examples, cohomological aspect, and significance for QOU",
  interprets: "meqou-foundations:def:surreal-named-blowup-calculus",
  uses: ["meqou-foundations:def:surreal-named-blowup-calculus"],
  cites: ["conway1976"],
  tags: [
    "surreal-numbers",
    "renormalisation",
    "blow-up",
    "mobius-energy",
    "bphz",
    "classical-limit",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The remainder of $q^3/(q^2+1)$ after $1/2 + \\varepsilon$ is written out. Lean: `markovParameter_jet` in `QOU/Core/ExactJetRemainders.lean`, over a commutative ring and cleared of denominators." },
  ],
});
