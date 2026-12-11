import { proof } from "../../schema/builders";

export default proof({
  label: "prf:schur-weyl-eightfold",
  title: "Proof of the eightfold-way multiplets via quantum Schur--Weyl duality",
  uses: ["prop:schur-weyl-eightfold", "prop:quantum-schur-weyl-duality", "prop:a2-from-three-strands"],
  cites: ["jimbo1986"],
});
