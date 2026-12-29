import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-dimension-duality",
  title: "Dimension and volume duality of a strand of degree k",
  tags: ["exterior-power", "degree", "duality", "quantum-dimension", "pre-transcription"],
  proofs: ["prf:strand-dimension-duality"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.strand_dimension_duality", validation: "leanok" },
  uses: ["prop:two-eigenvalue-strand", "def:strand-degree", "def:exterior-states", "def:rigid-monoidal-category"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "General theory of strands of degree k. Owner card tap 2026-12-29 17:26:30Z, option \"Plan and prove\"; owner message 17:34:33Z, \"go ahead and make the changes assume all lean works\". Lean: MathlibExt/StrandDuality.lean, strand_dimension_duality, on StrandDimension.lean and StrandAntisymmetriser.lean, with a = r q and b = r/q and degree k + 1. The perfect pairing of level i with level k - i for 1 < i < k - 1 (first case k = 4) is not claimed: open work. The numbers were also checked by exact matrices of the standard crossing for k = 2, 3, 4." },
  ],
});
