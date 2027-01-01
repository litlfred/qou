import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-n-dim-jones",
  of: "thm:borromean-n-dim-jones",
  title: "Proof of the $N$-dimensional Jones polynomial of the Borromean rings",
  uses: ["thm:borromean-n-dim-jones"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.FigureEightClosure.colouredJones_borromean" },
  cites: ["habiro2000"],
});
