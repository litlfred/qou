import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:aether-as-observer-colimit",
  title: "Basepoint-free aether coalgebra as a flat observer coend colimit",
  cites: [
    "manin1988",
    "vaksman-soibelman1988",
    "ulbrich1990",
    "levendorskii-soibelman1991",
    "lyubashenko1995",
    "wedhorn2004",
    "schappi2011",
    "duong-hai2018",
  ],
  tags: [
    "tannaka-duality",
    "coend",
    "coalgebra",
    "observer-colimit",
    "counting-ring",
  ],
  proofs: ["prf:aether-as-observer-colimit"],
  examples: ["ex:truncated-jet-observer-coend"],
  lean: {
    ref: "qou:QOU.Core.ObserverCoendColimit.aether_as_observer_colimit_every_item",
    validation: "leanok",
  },
  uses: [
    "prop:tannaka-krein-reconstruction",
    "thm:ontological-transcription-counting-ring",
    "prop:first-step-causal-glide-and-spiroid-opening",
    "def:observation",
    "prop:germ-commutator-q-curvature",
    "def:filtered-dynamical-slice",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.ObserverCoendColimit.aether_as_observer_colimit_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21176." },
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Constructively formalized over arbitrary `[CommRing R_N]` in `QOU/Core/ObserverCoendColimit.lean` (`0 sorry`, `0` custom axioms, `0` `classical`, `0` `ℝ` imports, `0` `[Field]`), including Mathlib `Coalgebra R_N` instances on both `MatrixCoeffCoend F` and `ObserverColimit Net`, `gradedCoendMul`, `coendTransportCoalgIso`, `colimitLegCoalgIso`, `coendTowerMap`, and the concrete `R_N[z]/(z^{J+1})` jet instantiation `TruncatedJetWorkedExample`. Non-abelian gluing across curved holonomy defects (`H_v ≠ 1`) is left explicitly open.",
    },
  ],
});
