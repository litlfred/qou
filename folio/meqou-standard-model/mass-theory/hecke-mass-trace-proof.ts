import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-mass-trace",
  of: "prop:hecke-mass-trace",
  renamedFrom: ["prf:hecke-mass-trace-sketch", "rem:hecke-mass-trace-sketch"],
  title: "Proof that the mass of a braid cycle is the Markov trace of its Hecke mass element",
  uses: ["meqou-geometry-and-mass:def:mass-identity", "meqou-foundations:thm:markov-trace-ring-level"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Full proof (bean qou-skf0). The step the sketch was missing, that the fibre functor preserves the norm, is not needed: the mass is valued in the ground ring, so both sides are elements of R." },
  ],
});
