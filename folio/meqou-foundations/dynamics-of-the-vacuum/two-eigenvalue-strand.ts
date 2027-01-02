import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-eigenvalue-strand",
  title: "The antisymmetriser and the coform of a strand of degree k",
  tags: ["exterior-power", "degree", "hecke", "volume-form", "pre-transcription"],
  proofs: ["prf:two-eigenvalue-strand"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.exists_unique_coform", validation: "leanok" },
  uses: ["def:strand-degree", "def:hecke-strand"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "General theory of strands of degree k. Owner card tap 2026-12-29 17:26:30Z, option \"Plan and prove\"; owner message 17:34:33Z, \"go ahead and make the changes assume all lean works\". Lean: MathlibExt/StrandAntisymmetriser.lean, candidate_isAntisymmetriser and antisymmetriser_comp (item 1), exists_unique_coform (item 2), VolumePair.slide_value (item 3)." },
  ],
});
