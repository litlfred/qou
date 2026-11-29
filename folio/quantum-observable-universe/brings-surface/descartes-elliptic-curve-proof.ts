import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-elliptic-curve",
  title: "Proof of The Descartes elliptic curve $\\mathcal{E}_q$",
  uses: ["prop:descartes-elliptic-curve"],
});
