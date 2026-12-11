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
  lean: { ref: "qou:QOU.Torsion.embeddability_closure",
    validation: "not_checked",
  },
  uses: ["prop:torus-knot-generators", "rem:embeddability-closure-spectral-filter"],
  cites: ["seifert1935"],
  provedIn: { cite: "seifert1935", locator: "Seifert genus of the torus knot T_{p,q} is (p-1)(q-1)/2; the remaining steps (linking moves fix components, twist knots have genus 1) are in prf:embeddability-closure" },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and citation): items 2 and 3, conditional on the genus-4 spectral filter and not proved, moved to rem:embeddability-closure-spectral-filter; the genus bound is kept, with the torus-knot genus formula cited (provedIn seifert1935). The Lean declaration embeddability_closure stores each genus as a data field and checks the bound on a fixed list; a Lean Seifert genus is tracked by bean qou-t0no." },
  ],
  proofs: ["prf:embeddability-closure"],
});
