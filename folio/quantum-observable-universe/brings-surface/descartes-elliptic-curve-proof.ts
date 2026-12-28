import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-elliptic-curve",
  title: "Proof of The Descartes elliptic curve $\\mathcal{E}_q$",
  lean: { ref: "qou:QOU.Archimedean.descartes_elliptic_curve_every_item" },
  uses: ["prop:descartes-elliptic-curve"],
});
