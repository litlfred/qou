import { proof } from "../../schema/builders";

export default proof({
  label: "prf:z-coupling-generation-trace-identities",
  of: "prop:z-coupling-generation-trace-identities",
  title: "Proof of over one generation the vector, axial and chiral Z couplings sum to zero for every value of the mixing parameter, with explicit electromagnetic and width sum rules",
  lean: { ref: "qou:QOU.StandardModel.NeutralCurrentVertexRow34EulerAndMirrorExclusion.ffz_generation16_vector_axial_and_chiral_trace_neutrality" },
  uses: ["prop:z-coupling-generation-trace-identities"],
});
