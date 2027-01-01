import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lattice-jacobi-window-identity",
  title: "A window identity for shifted solutions of a lattice equation",
  lean: { ref: "qou:QOU.Nuclear.QHankel.qhankel_window" },
  proofs: ["prf:lattice-jacobi-window-identity"],
  uses: [],
  tags: ["q-bessel", "difference-equation", "casoratian"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, q-Hankel cluster). Lean, sorry-free: `QHankel.qhankel_window`, a case of `green_window` with `dilate_eigen` for the shifted solutions. In the same file `hahnExton_qdifference` is the q-difference equation of the Hahn–Exton series as a formal power series, and `jacobi_form` turns the corresponding recurrence for lattice values into the equation of the statement. That the values of the series satisfy this recurrence is not proved in this file." },
  ],
});
