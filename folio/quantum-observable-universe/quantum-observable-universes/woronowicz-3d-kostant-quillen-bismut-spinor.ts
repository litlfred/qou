import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
  title:
    "Pre-fibre Woronowicz three-dimensional zero-drift q-Kostant spinor lift and Quillen--Bismut superconnection square",
  lean: {
    ref: "qou:QOU.QuantumGroup.Woronowicz3DKostantSpinor.woronowicz_3d_kostant_and_quillen_bismut_superconnection",
    validation: "leanok",
  },
  proofs: ["prf:woronowicz-3d-kostant-quillen-bismut-spinor"],
  examples: ["ex:woronowicz-3d-laurent-torus-spinor"],
  uses: [
    "def:categorical-dirac-operator",
    "def:categorical-connection",
    "def:aether-parameter",
    "def:categorical-lagrangian",
    "def:gauge-action-groupoid",
  ],
  cites: [
    "woronowicz1987-twisted-su2",
    "woronowicz1989",
    "podles1987",
    "vaksman-soibelman1988",
    "vaksman-soibelman1990",
    "levendorskii-soibelman1991",
    "kostant1999",
    "lichnerowicz1963",
    "dabrowski-sitarz2003",
    "dabrowski-landi-sitarz-vansuijlekom-varilly2005",
    "quillen1985",
    "bismut1986",
    "bismut-zhang1992",
  ],
  tags: [
    "appendix",
    "standard-model",
    "quantum-su2",
    "spinor",
    "kostant-dirac",
    "superconnection",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Constructively formalized pre-fibre over arbitrary `[CommRing R]` and `[Category C] [MonoidalCategory C]` in `QOU/QuantumGroup/Woronowicz3DKostantSpinor.lean` (`0 sorry`, `0` custom axioms, `0` `classical`, `0` `field_simp`, `0` `[Field]`, `0` `Real` imports, `0` `Matrix`, `0` `ModuleCat`; bean qou-5p5s).",
    },
  ],
});
