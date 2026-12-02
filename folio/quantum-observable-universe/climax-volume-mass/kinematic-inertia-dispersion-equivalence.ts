import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kinematic-inertia-dispersion-equivalence",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.kinematic_inertia_dispersion_equivalence",
  },
  title:
    "Algebraic kinematic inertia from the second velocity jet and equivalence criteria for holonomy mass",
  uses: [
    "def:categorical-hamiltonian",
    "def:q-momentum",
    "def:q-energy",
  ],
  cites: [
    "connes1994",
  ],
  proofs: ["prf:kinematic-inertia-dispersion-equivalence"],
  tags: [
    "kinematic",
    "mass-energy",
    "q-deformed",
    "categorical-action",
    "momentum",
    "commutative-ring",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Bean qou-2k68 (parent qou-s028). Proved over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU/Core/KinematicInertiaDispersion.lean` and sibling `kinematic-inertia-dispersion-equivalence.lean`.",
    },
  ],
});
