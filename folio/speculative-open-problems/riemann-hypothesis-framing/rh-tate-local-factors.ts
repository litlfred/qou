import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-tate-local-factors",
  title: "The finite-place factors of the functional equation are finite Fourier identities",
  interprets: "conj:classical-riemann-hypothesis",
  lean: {
    ref: "qou:MathlibExt.TateLocalFiniteFourier.local_functional_equation_sum",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body: "Proved in MathlibExt.TateLocalFiniteFourier (local_functional_equation_sum, fourier_ind_lattice, card_lattice_mul_card_lattice, ramified_epsilon_sq), sorry-free over a commutative ring where p, T, 1-T, and 1-pT are units.",
    },
  ],
  uses: [
    "conj:classical-riemann-hypothesis",
    "quantum-observable-universe:def:classical-riemann-zeta",
  ],
  cites: ["tate1967"],
  tags: ["riemann-hypothesis", "functional-equation", "tate-thesis", "algebraic"],
});
