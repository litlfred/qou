import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:hecke-length-limit-page-vanishing",
  title:
    "Vanishing above the diagonal of the length-filtered limit page, at every $n$",
  uses: [
    "prop:gb-spectral-sequence",
    "prop:spectral-sequence-collapse",
    "meqou-foundations:prop:hecke-separable-quantum-integers",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.hecke_length_limit_page_vanishing",
    validation: "leanok",
  },
  tags: ["spectral-sequence", "hochschild", "coxeter-length", "shell-condensation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "`provedIn` removed. `lean.ref` is `QOU.BraidKnot.hecke_length_limit_page_vanishing` (`lean/BraidKnotOctonion/GBSpectralSequenceSplit.lean`): over any commutative ring in which $q$ and $[1]_q, \\dots, [n]_q$ are units, the late pages are zero in every positive cochain degree. Roots of unity with $[k]_q \\neq 0$ for $k \\le n$ are covered, through `prop:hecke-separable-quantum-integers`. The hypothesis that $R$ has characteristic $0$ was not needed and is dropped. This supersedes the scope in the note below. Bean qou-md0e.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` points at `hecke_generic_limit_page` (`lean/BraidKnotOctonion/GBSpectralSequenceLimitPage.lean`): in cochain degree $k \\ge 1$ and for $p \\ge -n(n-1)/2$ the late pages of the length spectral sequence of $H_n(R, q)$ are zero, for every $n$. The Lean works over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units and the content power sums of different partitions differ by a unit. This covers every field of characteristic $0$ with $q \\neq 0$ not a root of unity, in particular every real $q > 1$. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Not covered by the Lean: $q$ a root of unity for which $[k]_q \\neq 0$ still holds for all $k \\le n$; that case rests on the cited theorem of Dipper and James. Bean qou-md0e.",
    },
    {
      kind: "note",
      date: "2026-12-09",
      body: "provedIn (result-completeness case c): vanishing of HH^k(H_n, H_n) for k >= 1 on a separable algebra (weibel1994, §9.2) combined with bounded-filtration spectral-sequence convergence E_infty^{p,q'} ~= gr^p HH^{p+q'} (weibel1994, §5.5) and semisimplicity of H_n(R, q) in characteristic 0 when [k]_q != 0 for 1 <= k <= n (dipper-james1986, Thm. 4.3).",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body: "Owner, 2026-11-20 (option 2 of the shell-condensation card): adopt the Hecke reading of `conj:homological-shell-condensation` and prove it for all $n$. This corollary is that reading. It holds at every $n$, so it does not single out the magic numbers; the conjecture stays open for the reading the owner names (option 1). Analysis: `docs/audits/2026-11-20-homological-shell-condensation-well-posedness.md`, bean `qou-6qbv`. No Lean sibling: Mathlib has no Hochschild cohomology, which the proof needs.",
    },
  ],
});
