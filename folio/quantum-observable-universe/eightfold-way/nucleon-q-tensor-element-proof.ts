import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-q-tensor-element",
  title: "Proof that the nucleon $q$-tensor element is one number",
  uses: ["prop:nucleon-q-tensor-element"],
  cites: ["jimbo1986", "kirillov-reshetikhin1989"],
});
