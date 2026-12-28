import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uq-sl2-noetherian",
  title: "Proof that $\\mathcal{U}_q(\\mathfrak{su}(2))$ is Noetherian",
  lean: { ref: "qou:QOU.UqSl2.noetherian_every_item" },
  uses: ["prop:uq-sl2-noetherian"],
});
