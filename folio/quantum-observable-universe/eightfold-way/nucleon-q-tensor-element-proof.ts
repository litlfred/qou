import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-q-tensor-element",
  title: "Proof that the nucleon $q$-tensor element is one number",
  uses: ["prop:nucleon-q-tensor-element", "prop:hecke-semisimple-criterion", "prop:quantum-schur-weyl-duality"],
  cites: ["kirillov-reshetikhin1989"],
});
