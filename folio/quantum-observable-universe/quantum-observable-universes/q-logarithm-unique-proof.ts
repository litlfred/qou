import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-logarithm-unique",
  renamedFrom: ["rem:q-logarithm-unique-argument"],
  title: "Proof of uniqueness of the $q$-logarithm primitive",
  uses: ["prop:q-logarithm-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The argument is the human version of the Lean in q-logarithm-unique.lean (issue #14544): pi_pow_congr (a power's degree-j part depends on degrees at most j), pi_zero_pow (powers keep a vanishing degree-0 part), pi_pow_eq_of_lt (the key step for n >= 2) and eq_of_series_eq (induction on the degree). The previous remark text, with its one-variable model argument, is in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
});
