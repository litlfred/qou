import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-ladder-massive-kenyon-chain",
  of: "prop:colour-ladder-massive-kenyon-chain",
  title: "Proof that the colour ladder is a massive Kenyon chain",
  uses: ["prop:colour-ladder-massive-kenyon-chain", "rem:colour-tower-ladder"],
  lean: { ref: "qou:QOU.MassTheory.MTower.KenyonChainKron.colour_ladder_massive_kenyon_chain" },
});
