import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
  title:
    "Pre-fibre Woronowicz three-dimensional zero-drift q-Kostant spinor lift and Quillen--Bismut superconnection square",
  lean: {
    ref: "qou:QOU.QuantumGroup.Woronowicz3DKostantSpinor.woronowicz_3d_kostant_and_quillen_bismut_superconnection",
    validation: "trivial",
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
    { kind: "caveat", date: "2026-12-29", body: "The Lean `woronowicz_3d_kostant_and_quillen_bismut_superconnection` collects consequences of the structure fields of the Hopf–Haar and spinor data, ring identities on the Dirac squares and the classical characteristic-polynomial factorisation, the expansion of the superconnection square for Γ-odd `D` and `F`, and the vanishing of a cyclic supertrace on an odd anticommutator; `Λ_{2LC}` enters as a free symbol and the Kostant and Quillen–Bismut identifications are not derived. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Constructively formalized pre-fibre over arbitrary `[CommRing R]` and `[Category C] [MonoidalCategory C]` in `QOU/QuantumGroup/Woronowicz3DKostantSpinor.lean` (`0 sorry`, `0` custom axioms, `0` `classical`, `0` `field_simp`, `0` `[Field]`, `0` `Real` imports, `0` `Matrix`, `0` `ModuleCat`; bean qou-5p5s).",
    },
  ],
});
