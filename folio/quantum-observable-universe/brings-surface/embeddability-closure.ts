import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:embeddability-closure",
  title: "Embeddability closure under knot-particle generation",
  tags: [
    "embeddability",
    "genus",
    "torus-knot",
    "generation",
    "descent",
    "localized-knot",
    "spectral-filter",
  ],
  uses: ["prop:torus-knot-generators", "rem:embeddability-closure-spectral-filter"],
  cites: ["seifert1935"],
  provedIn: { cite: "seifert1935", locator: "Seifert genus of the torus knot T_{p,q} is (p-1)(q-1)/2; the remaining steps (linking moves fix components, twist knots have genus 1) are in prf:embeddability-closure" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner ruling 2026-12-11 (Formalise now). New Lean, sorry-free: `QOU.BringsSurface.EmbeddabilityClosure.embeddability_closure_block` in `QOU/BringsSurface/EmbeddabilityClosureBlock.lean`. The generator set is computed from the genus bound (`torus_generators_exact`: exactly six coprime pairs), produced links are an inductive closure under Hopf linking and colour-tube threading, and the genus bound on every component is proved by induction (`produced_components`); items 2 and 3 follow from the spectral-filter hypothesis for any localized-knot predicate. Cited and entering as definitions: the Seifert genera of torus knots and of the twist knots 4₁, 5₂, and that linking leaves each component's knot type unchanged. The older `QOU.Torsion.embeddability_closure` is kept.",
    },
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review (2026-12-11): the lean field (formerly `QOU.Torsion.embeddability_closure`) is dropped. That declaration does not formalise the cited result (see the caveat or status note), so it could not serve as the Lean proof of the statement; the block is case (c), proved by the citation in provedIn, and its Lean formalisation is tracked by bean qou-t0no. The sibling .lean file is kept as a partial model." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and citation): items 2 and 3, conditional on the genus-4 spectral filter and not proved, moved to rem:embeddability-closure-spectral-filter; the genus bound is kept, with the torus-knot genus formula cited (provedIn seifert1935). The Lean declaration embeddability_closure stores each genus as a data field and checks the bound on a fixed list; a Lean Seifert genus is tracked by bean qou-t0no." },
  ],
  proofs: ["prf:embeddability-closure"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner ruling 2026-12-11 (Formalise now). New Lean, sorry-free: `QOU.BringsSurface.EmbeddabilityClosure.embeddability_closure_block` in `QOU/BringsSurface/EmbeddabilityClosureBlock.lean`. The generator set is computed from the genus bound (`torus_generators_exact`: exactly six coprime pairs), produced links are an inductive closure under Hopf linking and colour-tube threading, and the genus bound on every component is proved by induction (`produced_components`); items 2 and 3 follow from the spectral-filter hypothesis for any localized-knot predicate. Cited and entering as definitions: the Seifert genera of torus knots and of the twist knots 4₁, 5₂, and that linking leaves each component's knot type unchanged. The older `QOU.Torsion.embeddability_closure` is kept.",
    },
  ],
});
