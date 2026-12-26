import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:thurston-volume-additivity",
  title:
    "Thurston additivity of hyperbolic volume over ideal tetrahedra",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: [
    "thurston",
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "bloch-wigner",
    "dilogarithm",
    "crossing",
  ],
  lean: { ref: "qou:QOU.Archimedean.ThurstonVolumeAdditivity.thurston_volume_additivity",
    validation: "not_checked",
  },
  uses: ["thm:wedderburn-mass-formula", "prop:torus-links-not-hyperbolic", "prop:torus-link-simplicial-volume-zero"],
  proofs: ["prf:thurston-volume-additivity"],
  cites: ["francaviglia2003", "thurston1978", "milnor1982", "neumann-zagier1985"],
  tracking: ["qou-9xlm", "qou-6cbt", "qou-730x", "qou-volg"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Owner card 2026-12-26 14:18Z (route A, bean qou-volg): the statement is the signed form, for tetrahedra that cover a fundamental domain with degree one, signs +1/−1/0 by orientation. Lean `quotientVolume_eq_signed_sum_D` proves Vol = Σ D(z_i) with D the Bloch–Wigner function, sorry-free, standard axioms, now a conjunct of `thurston_volume_additivity`. Degree one from the gluing equations (Neumann–Zagier, Francaviglia) and the Cao–Meyerhoff minimum are cited beside the statement, not part of it.",
    },
    {
      kind: "status",
      date: "2026-12-21",
      body: "Lean proves, for a discrete group with a given ideal tiling: volume $=\\sum D(z_i)$, equality of the sums of any two tilings, Kummer's formula for $D$, vanishing on real shapes, the strict maximum at $e^{i\\pi/3}$, and an ideal tiling of the figure-eight group by two regular tetrahedra, of volume $2D(e^{i\\pi/3})$. A gluing that satisfies the edge and cusp conditions gives such a tiling. Still cited (`provedIn`): that a hyperbolic knot complement has a geometric ideal triangulation, Francaviglia's independence for signed sums, the vanishing for torus knots, and the Cao–Meyerhoff minimum.",
    },
  ],
});
