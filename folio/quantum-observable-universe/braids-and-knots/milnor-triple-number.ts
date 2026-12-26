import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-triple-number",
  defines: ["milnor-longitude", "milnor-triple-number"],
  title: "The triple linking number is defined exactly modulo the gcd of the linking numbers",
  lean: { ref: "qou:BraidKnotOctonion.MilnorTriple.milnor_triple_number" },
  uses: ["def:polygonal-link-type", "prop:alexander-theorem", "prop:markov-theorem"],
  proofs: ["prf:milnor-triple-number"],
  cites: ["milnor1954"],
  tags: ["milnor-invariant", "triple-linking", "longitude", "magnus-expansion", "markov-moves", "link-invariant"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Issue #18332. Lean: `milnor_triple_number` in `BraidKnotOctonion/MilnorTriple/Main.lean` for items 1–5; the parts are in `RackCocycle`, `TripleWeight`, `Potential`, `Components`, `Markov`, `Longitude` and `Borromean` of the same folder. The sentence after the items uses prop:alexander-theorem and prop:markov-theorem." },
  ],
});
