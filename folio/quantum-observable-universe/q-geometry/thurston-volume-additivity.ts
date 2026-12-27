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
  tracking: ["qou-9xlm", "qou-6cbt", "qou-730x"],
  provedIn: {
    cite: "thurston1978",
    locator:
      "Ch. 4 and Ch. 7 (Milnor's appendix: ideal-tetrahedron hyperbolic volume via the Lobachevsky/Bloch–Wigner function, unique maximum at regular shape e^{iπ/3}, and Vol(S³ \\ 4_1) = 2 v_3)",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "The volume of a representation is now defined as the signed sum, and its independence is proved in Lean for every cusped manifold, hyperbolic or not: `TopologicalGluing.mul_sum_iVol_eq` (equal sums for two triangulations with the orientation of the manifold) and `TopologicalGluing.exists_cusps_mul_sum_iVol_eq` (the same, with the cusps defined by the first triangulation). The homology statement `smul_sub_smul_mem_bd` holds over every commutative ring. Francaviglia's integral of a pulled-back volume form is no longer used.",
    },
    {
      kind: "status",
      date: "2026-12-27",
      body: "The signed sum over any ideal triangulation is proved in Lean for the holonomy: `CuspSystem.exists_idealVertices` (the ends of the lifted tetrahedra converge to cusps, and the signed volumes add up to the volume up to one sign for the orientation of the gluing) and `CuspSystem.sum_blochD_triangulation` (the same with $D$ of the shapes). The shapes are those of the lifted tetrahedra: solving the gluing and completeness equations is not enough. `CuspSystem.sum_iVol_eq_triangulations` gives the same signed sum for two ideal triangulations and every representation. Still cited: the Cao–Meyerhoff minimum.",
    },
    {
      kind: "status",
      date: "2026-12-21",
      body: "Lean proves, for a discrete group with a given ideal tiling: volume $=\\sum D(z_i)$, equality of the sums of any two tilings, Kummer's formula for $D$, vanishing on real shapes, the strict maximum at $e^{i\\pi/3}$, and an ideal tiling of the figure-eight group by two regular tetrahedra, of volume $2D(e^{i\\pi/3})$. A gluing that satisfies the edge and cusp conditions gives such a tiling. Still cited (`provedIn`): that a hyperbolic knot complement has a geometric ideal triangulation, Francaviglia's independence for signed sums, the vanishing for torus knots, and the Cao–Meyerhoff minimum.",
    },
  ],
});
