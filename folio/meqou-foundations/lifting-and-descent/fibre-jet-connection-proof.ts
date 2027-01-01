import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-jet-connection",
  title: "Proof of the connection on the first jets of a fibre bundle",
  uses: ["prop:fibre-jet-connection", "prf:jet-prolongation-C"],
});
