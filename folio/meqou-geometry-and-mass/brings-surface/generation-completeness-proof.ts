import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generation-completeness",
  title: "Proof of Generation completeness: all embeddable knots are reachable",
  uses: ["thm:generation-completeness", "prop:torus-knot-generators", "thm:embeddability-closure", "meqou-foundations:prop:alexander-theorem", "meqou-foundations:prop:markov-theorem"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "The proof is now the one checked in Lean (bean qou-76q6). It replaces the citation of finite unknotting number, whose wording was: \"Every diagram of a knot becomes a diagram of the unknot after changing some of its crossings, so every knot $K$ has a finite unknotting number $u(K)$\" (lickorish1997, Ch. 1)." },
  ],
});
