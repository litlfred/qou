import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-generations-even-ladder",
  title: "Proof of three generations on the even lepton ladder",
  uses: ["prop:three-generations-even-ladder"],
  lean: { ref: "qou:QOU.BringsSurface.EvenLadderEssentialCurves.three_generations_even_ladder" },
  citedSteps: [{ cite: "epstein1966" }],
});
