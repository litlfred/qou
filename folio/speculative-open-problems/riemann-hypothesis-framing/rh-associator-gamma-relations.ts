import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-associator-gamma-relations",
  title: "The two standard relations among values of $\\Gamma$ come from braid data",
  lean: {
    ref: "qou:AssociatorGamma.reflection_iff",
    validation: "leanok",
  },
  uses: ["conj:classical-riemann-hypothesis"],
  cites: ["drinfeld1991", "enriquez2006", "enriquez2007", "deligne-mostow1986"],
  tags: ["riemann-hypothesis", "associator", "gamma-function", "transcendental-strangulation"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean for 'Hexagon gives reflection' at every degree: `QOU.BraidsAndKnots.HAdicDrinfeld.DepthOneHexagon.depthOne_eq_bernoulli` (`QOU/BraidsAndKnots/HAdicDrinfeld/DepthOneHexagon.lean`). For Φ ∈ ℚ⟨A, B⟩ an associator modulo degree N (`FormalBridgeA.IsAssociatorMod`) and 2k + 1 < N, it proves 2·(2k)!·[A^{2k−1}B]Φ = B_{2k}, with μ = 1. `isDepthOneHexagon` gives, along a sequence of such associators, `AssociatorGamma.IsDepthOneHexagon 1 z` and `ReflectionIdentity 1 z`; the first is the hypothesis of the lean.ref `reflection_iff`. This goes past the degree-6 check. Its hypothesis uses the inversion relation and the commuting case of the pentagon as well as the hexagon, so it is not the 'without the pentagon' form of the text. Group-likeness is not assumed." },
  ],
});
