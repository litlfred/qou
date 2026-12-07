import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-branching-rule",
  title: "Proof of Figure-eight character from Young's lattice branching multiplicities",
  uses: ["prop:figure-eight-branching-rule"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement restated with owner approval: the word was $\\sigma_0\\sigma_1^{-1}\\sigma_0^{-1}\\sigma_1$, which is conjugate to $\\sigma_0^{-1}\\sigma_1$ and closes to the unknot; the figure-eight braid is $(\\sigma_0\\sigma_1^{-1})^2$, with $\\chi(\\cdot,[2,1]) = h^4+2h^2-1$, so the correction becomes $+f^{\\lambda/[2,1]}(2h^2+h^4)$. Rechecked numerically against the seminormal matrices for all 191 partitions with $3 \\le k \\le 11$ (max deviation $3.4\\times10^{-13}$ at $q = 1.37$). The unlinked figure-eight-branching-rule.lean still states the old formula." },
    { kind: "note", date: "2026-12-07", body: "Moved out of the proof (not part of the argument): a reading of partition features as Bethe–Weizsäcker terms. (1) Content sum $c(\\lambda) = \\sum (j-i)$: positive A-dominated (volume/surface), negative Z/N-dominated (Coulomb/exchange), zero isospin-sensitive (Wigner/hook). (2) Self-conjugate partitions contribute isospin Casimir terms ($T(T+1)/A$, $T(T+1)(T+2)/A^2$). (3) Conjugate pairs $\\{\\lambda, \\lambda'\\}$ give charge-symmetric corrections (form factor, pn correlation). (4) Hook partitions $[k-r, 1^r]$: the $H_3 \\hookrightarrow H_k$ branching multiplicity determines shell effects via the magic numbers. None of this is derived." },
  ],
});
