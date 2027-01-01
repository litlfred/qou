import { proof } from "../../schema/builders";

export default proof({
  label: "prf:traces-see-the-borromean-word-at-fourth-order",
  of: "prop:traces-see-the-borromean-word-at-fourth-order",
  title: "Proof: No trace sees the Borromean word before fourth order",
  uses: ["prop:traces-see-the-borromean-word-at-fourth-order", "prop:photon-vertex-cube-commutator"],
  lean: { ref: "qou:QOU.MassTheory.ProtonStrandRigidity.trace_borromean" },
});
