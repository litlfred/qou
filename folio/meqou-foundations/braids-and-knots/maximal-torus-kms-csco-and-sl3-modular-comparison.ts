import { remark } from "../../schema/builders";

export default remark({
  label: "rem:maximal-torus-kms-csco-and-sl3-modular-comparison",
  title:
    "Multi-patch Krylov--Vandermonde conditioning, Fibonacci multiplicity inflation at $n = 3$, and KMS thermal alignment at $q_0$",
  interprets: "thm:maximal-torus-kms-csco-and-sl3-modular",
  uses: [
    "thm:maximal-torus-kms-csco-and-sl3-modular",
    "thm:borromean-character-fibre",
  ],
  cites: [
    "woronowicz1987",
    "bichon2003",
    "bichon-derijdt-vaes2006",
  ],
  tags: [
    "temperley-lieb",
    "kms-modular-operator",
    "quantum-automorphism",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned multi-patch evaluation (`computations/standard_model/ntable-n46-torus-weight-sl3-modular.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
  ],
});
