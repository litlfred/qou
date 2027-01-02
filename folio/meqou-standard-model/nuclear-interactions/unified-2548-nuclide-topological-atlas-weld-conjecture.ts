import { definition } from "../../schema/builders";

export default definition({
  label: "def:unified-2548-nuclide-topological-atlas-weld",
  renamedFrom: ["conj:unified-2548-nuclide-topological-atlas-weld"],
  title:
    "The model's choice of the unified $A = 2\\dots 270$ simplicial atlas weld, single-tetrahedron $K_4$ flux-ring singlet, zero-hinge ${}^8\\mathrm{Be}$ touching-$2\\alpha$ Coulomb repulsion, and open-$K_3$ Watson--$\\Lambda_{\\mathrm{FCC}}$ ${}^3\\mathrm{He}$ splitting",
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
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`UnifiedTopologicalAtlasWeldClass` in `QOU/Nuclear/UnifiedTopologicalAtlasWeld.lean`, `0` global instances, constructive integer consistency witness `trivialModelUnifiedTopologicalAtlasWeld`) for bean `qou-w8a5`, separating the proved Stage-T2 simplicial trichotomy, `(0s)^4` Pauli uniqueness, cross-boundary `Q_alpha` dispatch, `8Be / A = 5` ordered-ring sign theorems, and isobaric `Q_{beta^-}` regime conservation of `thm:unified-2548-nuclide-topological-atlas-weld` from the physical CAL-1/2/3 scale identifications evaluated across all `2,548` measured `A >= 2` AME2020 nuclides in `rem:unified-2548-nuclide-topological-atlas-weld-comparison`.",
    },
  ],
});
