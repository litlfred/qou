import { proof } from "../../schema/builders";

export default proof({
  label: "prf:block-rigidity",
  title: "Proof that derivations and automorphisms respect the blocks",
  lean: { ref: "qou:QOU.GoldmanIwahori.block_rigidity_every_item" },
  uses: ["prop:block-rigidity"],
});
