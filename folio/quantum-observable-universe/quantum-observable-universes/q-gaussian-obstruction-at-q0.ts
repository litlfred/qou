import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gaussian-obstruction-at-q0",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-i8u9`, `qou-pcit`): `QOU.EightfoldWay.q_gaussian_obstruction_and_touchard_hankel_positivity` (paired with `QOU.EightfoldWay.bozejko_speicher_two_particle_fock_positivity_iff`) formalises the cited result over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`: (i) 2-particle $q$-Fock positivity $(\\forall a\\, b,\\; 0 \\le a^2 + b^2 + 2 q a b) \\iff -1 \\le q \\le 1$ with explicit negative-norm antisymmetric witness $2(1 - q) < 0$ for $q > 1$; (ii) Touchard crossing even moments $T_n(q)$ from the three-term $q$-Hermite Jacobi recurrence with geometric $q$-integers $[k]_q^{\\mathrm{geom}} = 1 + q + \\cdots + q^{k-1}$, strict positivity of all Jacobi coefficients and Flajolet–Viennot Hankel products $\\prod_{k=1}^{n-1} ([k]_q^{\\mathrm{geom}})^{n-k} > 0$ for $q > 0$, constructive maximal-crossing lower bound $q^{n(n-1)/2} \\le \\prod_{k=1}^n [k]_q^{\\mathrm{geom}} \\le T_n(q)$ for $q \\ge 0$, and super-exponential domination $(q^M)^n \\le T_n(q)$ ($n \\ge 2M + 1$) for $q > 1$. That no representing measure has a finite moment-generating function follows on paper from the quadratic bound $q^{n(n-1)/2} \\le T_n(q)$ and the estimate $E\\,x^{2n} \\le (2n)!\\,t^{-2n} E\\,e^{t|x|}$; that step is not formalised. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The $q$-Fock positivity obstruction outside $[-1,1]$, Touchard crossing-moment formula, and $q$-Hermite Jacobi coefficients $[k]_q$ are cited (`provedIn`) to Bożejko–Speicher Thm. 1–2 (with Hankel positivity in Simon 1998); the Lean declaration `qGaussianObstructionAtQ0` verified super-exponential divergence for $q > 1$ (superseded 2026-12-16 by the lean.ref declaration `QOU.EightfoldWay.q_gaussian_obstruction_and_touchard_hankel_positivity`).",
    },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-16 in `QOU.EightfoldWay.q_gaussian_obstruction_and_touchard_hankel_positivity`.) The Lean declaration qGaussianObstructionAtQ0 proves that for $q > 1$ a sequence bounded below by $q^{m(m-1)/2}$ is unbounded; the lower bound on the crossing moments, the positivity of the Hankel determinants and the non-existence of the $q$-Fock construction are not formalised." },
  ],
  title:
    "Bożejko–Speicher $q$-Gaussian obstruction for $q > 1$",
  tags: [
    "q-gaussian",
    "bozejko-speicher",
    "moment-problem",
    "touchard",
    "crossing-number",
    "substrate-q0",
    "obstruction",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.q_gaussian_obstruction_and_touchard_hankel_positivity",
    validation: "leanok",
  },
  cites: ["bozejko-speicher1991", "simon1998"],
  provedIn: {
    cite: "bozejko-speicher1991",
    locator:
      "Thm. 1–2 (Fock-space positivity of the q-commutation relations holds iff −1 ≤ q ≤ 1; Touchard crossing moments and q-Hermite three-term Jacobi coefficients [k]_q; Hamburger Hankel criterion in simon1998)",
  },
});
