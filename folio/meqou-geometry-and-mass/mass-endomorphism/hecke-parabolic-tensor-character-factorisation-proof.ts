import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-parabolic-tensor-character-factorisation",
  title: "Proof of cor:hecke-parabolic-tensor-character-factorisation",
  proves: "cor:hecke-parabolic-tensor-character-factorisation",
  uses: ["cor:hecke-parabolic-tensor-character-factorisation"],
  tags: ["littlewood-richardson", "hecke-character", "parabolic-subalgebra"],
});
