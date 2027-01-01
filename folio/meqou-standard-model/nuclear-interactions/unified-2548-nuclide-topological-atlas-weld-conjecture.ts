import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:unified-2548-nuclide-topological-atlas-weld",
  title:
    "Conditional scale realization of the unified $A = 2\\dots 270$ simplicial atlas weld, single-tetrahedron $K_4$ flux-ring singlet, zero-hinge ${}^8\\mathrm{Be}$ touching-$2\\alpha$ Coulomb repulsion, and open-$K_3$ Watson--$\\Lambda_{\\mathrm{FCC}}$ ${}^3\\mathrm{He}$ splitting",
  lean: {
    ref: "qou:QOU.Nuclear.UnifiedTopologicalAtlasWeld.UnifiedTopologicalAtlasWeldClass",
  },
  uses: [
    "thm:unified-2548-nuclide-topological-atlas-weld",
    "prop:simplicial-jm4-topological-regime-boundary",
    "prop:alpha-cluster-dumbbell-and-halo-geometry",
    "prop:cottingham-np-split",
  ],
  cites: [
    "wigner1937",
    "ikeda-takigawa-horiuchi1968",
    "saito1969",
    "cottingham1963",
    "walker-loud-carlson-miller2012",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py",
    witness:
      "computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "simplicial-homology",
    "nuclear-binding",
    "alpha-clustering",
    "beryllium-8",
    "tritium",
    "alpha-decay",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`UnifiedTopologicalAtlasWeldClass` in `QOU/Nuclear/UnifiedTopologicalAtlasWeld.lean`, `0` global instances, constructive integer consistency witness `trivialModelUnifiedTopologicalAtlasWeld`) for bean `qou-w8a5`, separating the proved Stage-T2 simplicial trichotomy, `(0s)^4` Pauli uniqueness, cross-boundary `Q_alpha` dispatch, `8Be / A = 5` ordered-ring sign theorems, and isobaric `Q_{beta^-}` regime conservation of `thm:unified-2548-nuclide-topological-atlas-weld` from the physical CAL-1/2/3 scale identifications evaluated across all `2,548` measured `A >= 2` AME2020 nuclides in `rem:unified-2548-nuclide-topological-atlas-weld-comparison`.",
    },
  ],
});
