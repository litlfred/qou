import { proof } from "../../schema/builders";

export default proof({
  label: "prf:a2-from-three-strands",
  title: "Proof of the $A_2$ root system from the Hecke algebra $H_3(q)$",
  uses: ["prop:a2-from-three-strands", "def:braid-group", "rem:hecke-algebra-from-braiding"],
});
