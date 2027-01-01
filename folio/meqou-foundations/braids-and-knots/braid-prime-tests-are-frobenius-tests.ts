import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-prime-tests-are-frobenius-tests",
  title: "Braid prime tests are Frobenius tests, with explicit pseudoprimes",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.BraidPrimeFrobenius.braid_prime_tests_are_frobenius_tests",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:stern-brocot-located-cuts",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Restated ring-first after the strangler check: a first version of the bundle used coordinate 2x2 matrices (pre-transcription stage T4, a new crossing), so the Cayley-Hamilton step is now stated for any root of x^2 - 7x + 8 in a Z/N-algebra (pow_eq_one_of_xPow), and the integer-matrix specialisation and the B3 non-conjugacy of the Stern-Brocot braids (Burau traces 40 and 36) moved to rem:braid-prime-tests-interpretation (rule 3; bean qou-rpjz). The matrix version of the Lean is kept at /mnt/project-files/drain-vol-i-ii-2026-12-11/BraidPrimeFrobenius-matrix-version.lean for that bean. Axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4). New lean.ref QOU.MassTheory.Backing.BraidPrimeFrobenius.braid_prime_tests_are_frobenius_tests (was frob_8321, which covered only the N = 8321 Frobenius computation). The bundled theorem first proved, besides the arithmetic, a matrix Cayley-Hamilton step, the Burau traces 40 and 36 and the B_3 non-conjugacy; the restatement noted above replaced these by the ring-level root transfer and moved the rest to the remark (bean qou-rpjz). Axioms: propext, Classical.choice, Quot.sound. The interpretation paragraph moved to rem:braid-prime-tests-interpretation; the proof was rewritten to explain the Lean argument.",
    },
    { kind: "note", date: "2026-12-14", body: "The formal proof evaluates Mathlib's Jacobi symbol directly (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "Both computations are run by the Lean kernel (moved from prose)." },
  ],
  tags: ["primality", "frobenius-test", "two-bridge-link", "stern-brocot", "negative-result"],
});
