import { example } from "../../schema/builders";

export default example({
  label: "ex:threading-link-alexander",
  title: "Alexander and reduced Alexander polynomial of the threading link $T(2,N)$",
  interprets: "def:threading-link",
  tags: ["threading", "torus-link", "alexander-polynomial", "molecular"],
  uses: ["def:threading-link", "meqou-foundations:prop:one-variable-alexander-torus"],
  cites: ["lickorish1997"],
  lean: { ref: "qou:QOU.LinkCarrier.threading_link_alexander_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elyc. Lean: HeckeTemperleyLieb/ConwayLinking.lean. The skein relation, the first-order formula and the formula for T(2, 2m) are proved over every commutative ring and every unit t^{1/2}, the values at t = 1 in ℤ[t^{1/2}, t^{-1/2}]. Links are closed braids modulo the Markov moves." },
  ],
});
