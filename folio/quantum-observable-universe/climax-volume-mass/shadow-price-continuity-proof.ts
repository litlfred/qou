import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shadow-price-continuity",
  title: "Proof of continuity of shadow prices on the generic locus",
  uses: ["prop:shadow-price-continuity", "def:local-shadow-ordering", "def:knot-operator-energy"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The statement's lean.ref `QOU.BraidKnot.ShadowPriceContinuity` resolves to no declaration in the Lean tree, so no lean ref is attached here. The second paragraph of the statement is read for q in the generic locus of both partitions, where the shadow prices are defined; the proof says so. In the F_p realisation the Zariski topology on F_p-points is discrete, so the neighbourhood is {q}." },
    { kind: "note", date: "2026-12-11", body: "Rewritten to explain the new Lean proof QOU.Transcendental.MassTheory.ShadowPriceContinuity.shadow_price_continuity: common denominator and uniqueness over a commutative ring, continuity and local ordering over a normed field. The rationality, smoothness and F_p discussion moved to rem:shadow-price-rationality." },
  ],
});
