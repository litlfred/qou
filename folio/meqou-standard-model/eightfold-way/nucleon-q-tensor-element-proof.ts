import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-q-tensor-element",
  title: "Proof that the nucleon $q$-tensor element is one number",
  uses: ["prop:nucleon-q-tensor-element", "meqou-foundations:prop:hecke-semisimple-criterion", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  cites: ["kirillov-reshetikhin1989"],
  lean: { ref: "qou:QOU.StandardModel.NucleonQTensorElement.nucleon_q_tensor_element" },
});
