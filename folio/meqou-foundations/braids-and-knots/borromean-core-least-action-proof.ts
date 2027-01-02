import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-core-least-action",
  title: "Proof that the Borromean word has least action",
  uses: [
    "thm:borromean-core-least-action",
    "meqou-standard-model:thm:photon-vertex-least-action",
    "thm:borromean-character-fibre",
  ],
  cites: ["squier1984"],
});
