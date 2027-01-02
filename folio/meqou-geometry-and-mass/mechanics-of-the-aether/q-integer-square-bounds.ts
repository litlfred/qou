import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-integer-square-bounds",
  proofs: ["prf:q-integer-square-bounds"],
  title: "Two-sided bounds on the square of a $q$-integer",
  lean: { ref: "qou:QOU.FluidDynamics.QIntSquareBounds.qInt_square_bounds" },
  uses: ["meqou-foundations:def:q-step"],
  tags: ["q-integer", "spectral-theory", "eigenvalue-growth", "ordered-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Part (b) of conj:q-spectral-sobolev, the bounds on $[k]_q^2$ only, proved over any ordered commutative ring (owner card tap 17:52:07Z 2026-12-22, option \"Proofs and their statements\"; bean qou-9li9)." },
  ],
});
