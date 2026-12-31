import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:cosimplicial-crossed-groupoid",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CosimplicialCrossedGroupoidClass",
    validation: "leanok",
  },
  renamedFrom: ["prop:cosimplicial-crossed-groupoid"],
  tracking: ["qou-0xu7"],
  title: "Cosimplicial crossed groupoid",
  tags: ["cosimplicial", "crossed-groupoid", "gerbe", "yekutieli"],
  uses: ["def:yekutieli-triple", "def:ccg-cosimplicial-identities", "prop:tangent-cosimplicial-group"],
  proofs: ["prf:cosimplicial-crossed-groupoid"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CosimplicialCrossedGroupoidClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `crossed_peiffer_one`." },
    { kind: "status", date: "2026-12-27", body: "Lean reference removed (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). It named cosimplicial_crossed_groupoid_exists, which proves only that the structure is inhabited by trivial crossed modules (see the 2026-11-29 caveat), so it made the conjecture look formalised. The open content, lifting the cosimplicial maps to the gerbes, has no Lean statement: Mathlib has no gerbes. The declaration stays in QOU/LiftingDescent/CosimplicialCrossedGroupoid.lean." },
    { kind: "status", date: "2026-12-22", body: "Restated with structure maps that satisfy the identities (owner card 2026-12-22, \"Restate with the working maps\"; bean qou-0xu7). The previous statement took jet prolongation as coface and descent as codegeneracy; that is impossible when $\\Omega^1_{A/R} \\ne 0$, by part 3 of prop:tangent-cosimplicial-group. The group part, formerly conjectured here, is now that proposition. What stays conjectural is the lift of the maps to the gerbes $\\mathfrak{G}_n$, compatibly with the crossed structure. It fixes the triple at level $0$ and asks for a suitable choice above it, because for arbitrary triples it fails: a lift of both cofaces $TG \\to T^2 G$ to torsors forces the tangent part of the torsor to be trivial. Degree $n$ is level $n+1$ of the tower, and level $0$ is the coaugmentation. The previous items read: \"1. The coface maps $\\delta^i \\colon \\mathfrak{G}_{n} \\to \\mathfrak{G}_{n+1}$ are given by jet prolongation acting on objects (inserting the $i$-th face in the \u010cech nerve). 2. The codegeneracy maps $\\sigma^j \\colon \\mathfrak{G}_{n+1} \\to \\mathfrak{G}_{n}$ are given by the descent homomorphism $\\mathfrak{d}_{n+1}$ (collapsing the $j$-th degeneracy).\"" },
    { kind: "status", date: "2026-12-11", body: "Reclassified from a proposition to a conjecture (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1: no real proof, so conjecture with a tracking bean). The Lean witness is degenerate (see the caveat), and the argument does not establish the coface-coface and mixed cosimplicial identities, nor that the codegeneracies respect composition beyond the block-diagonal subalgebra. With the identities as a hypothesis, the remaining content was assembling the given data. The conjecture now asserts the identities and the compatibility with the crossed structure. Tracking bean qou-0xu7. The previous text read: \"[...] define coface and codegeneracy maps as in items 1 and 2 below. Assume that these maps satisfy the [cosimplicial identities](#def:ccg-cosimplicial-identities). Then the assignment [...]\"" },
    { kind: "refined-framing", date: "2026-12-07", body: "The cosimplicial identities for the jet-prolongation cofaces and descent codegeneracies are now a hypothesis (owner: \"Fix all as proposed\", 2026-12-07); they are not checked for these maps. The previous text read: \"Equipped with the Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$, the assignment $[n] \\mapsto \\mathfrak{G}_n$ from the simplex category $\\Delta$ to the $2$-category of gerbes on $M$ extends to a *cosimplicial crossed groupoid*. In this cosimplicial object: [...]\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration cosimplicial_crossed_groupoid_exists proves that the structure CosimplicialCrossedGroupoid is inhabited, by a degenerate witness with trivial crossed modules; the cosimplicial crossed groupoid built from the Yekutieli triples, with the lifted maps of items 1 and 2, is not formalised." },
  ],
});
