import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gaussian-obstruction-at-q0",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean (bean 1eiy): `q_gaussian_obstruction` proves the whole statement for real $q > 1$, with the moments defined as sums over perfect matchings: no two-mode $q$-Fock vacuum, super-exponential growth, the Hankel determinants, a probability measure with these moments, and no exponential moment for any such measure. The combinatorics is over any commutative ring. No Hamburger or Favard theorem is used: the measure is explicit. The statement now says two or more modes, because with one mode the $q$-Fock form is positive for $q > 1$.",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Earlier Lean (`qou-i8u9`, `qou-pcit`): `QOU.EightfoldWay.q_gaussian_obstruction_and_touchard_hankel_positivity` (paired with `QOU.EightfoldWay.bozejko_speicher_two_particle_fock_positivity_iff`) formalises the cited result over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`: (i) 2-particle $q$-Fock positivity $(\\forall a\\, b,\\; 0 \\le a^2 + b^2 + 2 q a b) \\iff -1 \\le q \\le 1$ with explicit negative-norm antisymmetric witness $2(1 - q) < 0$ for $q > 1$; (ii) Touchard crossing even moments $T_n(q)$ from the three-term $q$-Hermite Jacobi recurrence with geometric $q$-integers $[k]_q^{\\mathrm{geom}} = 1 + q + \\cdots + q^{k-1}$, strict positivity of all Jacobi coefficients and Flajolet–Viennot Hankel products $\\prod_{k=1}^{n-1} ([k]_q^{\\mathrm{geom}})^{n-k} > 0$ for $q > 0$, constructive maximal-crossing lower bound $q^{n(n-1)/2} \\le \\prod_{k=1}^n [k]_q^{\\mathrm{geom}} \\le T_n(q)$ for $q \\ge 0$, and super-exponential domination $(q^M)^n \\le T_n(q)$ ($n \\ge 2M + 1$) for $q > 1$. That no representing measure has a finite moment-generating function follows on paper from the quadratic bound $q^{n(n-1)/2} \\le T_n(q)$ and the estimate $E\\,x^{2n} \\le (2n)!\\,t^{-2n} E\\,e^{t|x|}$; that step is not formalised. Axioms: propext, Classical.choice, Quot.sound.",
    },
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
    ref: "qou:BraidKnotOctonion.QGaussian.q_gaussian_obstruction",
    validation: "leanok",
  },
  cites: ["bozejko-speicher1991"],
});
