import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-radical-is-tl-kernel",
  title: "Proof that the Hecke trace radical is the Temperley--Lieb kernel up to $\\theta$",
  uses: [
    "thm:hecke-radical-is-tl-kernel",
    "rem:hecke-radical-is-temperley-lieb",
  ],
  cites: ["jimbo1986", "jones1987"],
});
