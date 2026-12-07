import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-branching-rule",
  title: "Proof of Figure-eight character from Young's lattice branching multiplicities",
  uses: ["prop:figure-eight-branching-rule"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The word $\\sigma_0\\sigma_1^{-1}\\sigma_0^{-1}\\sigma_1$ in the statement is conjugate (by $\\sigma_1$) to $\\sigma_0^{-1}\\sigma_1$, whose closure is the unknot; the figure-eight braid is $(\\sigma_0\\sigma_1^{-1})^2$, with $\\chi(\\cdot, [2,1]) = h^4 + 2h^2 - 1$. The proof is correct for the word as written; the statement's name for it needs the owner's decision." },
    { kind: "note", date: "2026-12-07", body: "Moved out of the proof (not part of the argument): a reading of partition features as Bethe–Weizsäcker terms. (1) Content sum $c(\\lambda) = \\sum (j-i)$: positive A-dominated (volume/surface), negative Z/N-dominated (Coulomb/exchange), zero isospin-sensitive (Wigner/hook). (2) Self-conjugate partitions contribute isospin Casimir terms ($T(T+1)/A$, $T(T+1)(T+2)/A^2$). (3) Conjugate pairs $\\{\\lambda, \\lambda'\\}$ give charge-symmetric corrections (form factor, pn correlation). (4) Hook partitions $[k-r, 1^r]$: the $H_3 \\hookrightarrow H_k$ branching multiplicity determines shell effects via the magic numbers. None of this is derived." },
  ],
});
