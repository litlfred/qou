import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-loop-invariant-under-moves",
  of: "thm:one-loop-invariant-under-moves",
  title: "Proof: The 1-loop invariant of an ideal triangulation does not change under 2–3 and 0–2 moves",
  uses: ["thm:one-loop-invariant-under-moves"],
  lean: { ref: "qou:OneLoopTorsion.CuspedSolution.hasOneLoop_iff_of_eqvGen" },
  cites: ["neumann-zagier1985"],
});
