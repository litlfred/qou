import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coherent-strands",
  title: "Coherent strands stay coherent in every pullback",
  tags: ["hecke", "crossing", "pullback", "pre-transcription"],
  proofs: ["prf:coherent-strands"],
  lean: { ref: "qou:QOU.StandardModel.coherent_strands", validation: "leanok" },
  uses: ["def:coherent-strands", "def:hecke-strand"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 21:28:27Z, option \"Yes, call them coherent\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM4m34bF9gsMDS55xUrqL4U3). Lean: QOU/StandardModel/CoherentStrands.lean, any commutative ring, no sorry: CrossingRatio.map (item 1), universal_coherent (item 2), CrossingRatio.tensor_line (item 3), oneQ_of_sq and oneQ_iff_sq (item 4), CrossingRatio.mirror and mirror_ratio (item 5)." },
  ],
});
