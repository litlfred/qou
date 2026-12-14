import { definition } from "../../schema/builders";

export default definition({
  label: "def:crossing-energy",
  defines: ["crossing-energy"],
  title: "Crossing energy of a knot composite",
  tags: ["crossing", "energy", "skein", "r-matrix", "stability", "homfly"],
  cites: ["jones1987", "morton1986", "franks1987", "cromwell1989"],
  lean: { ref: "qou:QOU.Braiding.CrossingEnergy",
    validation: "not_checked",
  },
  // Owner ruling 2026-12-13 ("Adopt, citing MFW"): the sinh channel is the
  // trace degree d(β), a class function; the crossing sum below is its value
  // on homogeneous words (Lean: CrossingEnergyTraceDegree,
  // TwoStrandLadderTraceDegree). The pairwise reading still applies there.
  // The energy is DEFINED as a sum over the crossings of β — one term per
  // two-strand event, with no irreducible many-body remainder. That the sum
  // exhausts the interaction is prop:pairwise-interaction-decomposition;
  // without it, "sum over crossings" would be an assumption rather than a
  // consequence of the braiding being binary.
  uses: [
    "def:categorical-hamiltonian",
    "prop:nuclear-groebner-reduction",
    "prop:pairwise-interaction-decomposition",
    "rem:r-matrix-braiding",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): QOU.StandardModel.MFWBraidedTraceDegree; QOU.StandardModel.MFWHomogeneousColumns, homogeneous_top, homogeneous_sharp" },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): QOU.StandardModel.CrossingEnergyTraceDegree (listed words); QOU.StandardModel.TwoStrandLadderTraceDegree (sigma_0^m)" },
  ],
});
