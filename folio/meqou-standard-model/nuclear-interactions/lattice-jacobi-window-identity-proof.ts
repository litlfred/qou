import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lattice-jacobi-window-identity",
  of: "prop:lattice-jacobi-window-identity",
  title: "Proof: A window identity for shifted solutions of a lattice equation",
  uses: ["prop:lattice-jacobi-window-identity"],
  lean: { ref: "qou:QOU.Nuclear.QHankel.qhankel_window" },
});
