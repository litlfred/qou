import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-prime-tests-are-frobenius-tests",
  title: "Braid prime tests are Frobenius tests, with explicit pseudoprimes",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.BraidPrimeFrobenius.braid_prime_tests_are_frobenius_tests",
    validation: "leanok",
  },
  uses: [
    "prop:stern-brocot-lawvere-cuts",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4). New lean.ref QOU.MassTheory.Backing.BraidPrimeFrobenius.braid_prime_tests_are_frobenius_tests (was frob_8321, which covered only the N = 8321 Frobenius computation). The bundled theorem proves every claim of the statement: the factorisations, coprimality to 2*17, Mathlib jacobiSym 17 N = 1 (norm_num), x^(N-1) = 1 for both N (frob_5461, frob_8321), base-2 Fermat, the Cayley-Hamilton step (every integer 2x2 matrix of trace 7 and det 8 has M^(N-1) = 1 in M_2(Z/N), via A^e = u_e + v_e A by induction), equal length 9, SL2(Z) traces 40 and 36 under burauNeg, and non-conjugacy in B_3 (trace is a conjugacy invariant). Axioms: propext, Classical.choice, Quot.sound. The braid words and the representation are now written out in the statement. The interpretation paragraph moved to rem:braid-prime-tests-interpretation; the proof was rewritten to explain the Lean argument.",
    },
  ],
  tags: ["primality", "frobenius-test", "two-bridge-link", "stern-brocot", "negative-result"],
});
