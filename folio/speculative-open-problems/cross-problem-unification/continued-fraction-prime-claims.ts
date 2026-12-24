import { remark } from "../../schema/builders";

export default remark({
  label: "rem:continued-fraction-prime-claims",
  title: "What two-bridge volume and Hecke transfer matrices do not detect about primes",
  interprets: "conj:two-bridge-shell-volume",
  uses: ["conj:two-bridge-shell-volume", "quantum-observable-universe:prop:stern-brocot-lawvere-cuts"],
  cites: ["bailliewagstaff1980"],
  tags: ["tier:speculative", "continued-fractions", "primality", "negative-result"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Records negative results checked on 2026-12-02 by exact integer arithmetic (sympy; script not committed): the Frobenius survivors 5461, 8321, 88357, 104653 for the trace-7, determinant-8 block, and the SL_2(Z) traces 40 and 36.",
    },
  ],
});
