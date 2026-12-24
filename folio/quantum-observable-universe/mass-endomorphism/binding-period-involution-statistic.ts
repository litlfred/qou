import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-period-involution-statistic",
  lean: {
    ref: "qou:QOU.Mass.InvolutionStatisticGeneral.binding_period_involution_statistic_general",
  },
  cites: ["stanley1999", "sagan2001"],
  title:
    "The balanced dimension sum is the involution generating function for $2\\,\\mathrm{maj} + \\mathrm{content} \\circ \\mathrm{RSK}$",
  proofs: ["prf:binding-period-involution-statistic"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Proved in Lean for every $n$ (owner card 2026-12-22, \"Both PRs, mark block proved\"; bean qou-anpu). lean.ref QOU.Mass.InvolutionStatisticGeneral.binding_period_involution_statistic_general: over a commutative ring with $q$ a unit, if $d_\\lambda \\prod_c [h(c)] = [n]!$ with the hook product a unit, then $(\\sum_\\lambda d_\\lambda) q^{n(n-1)/2}$ is the involution statistic. Its inputs are proved too: RSK keeps descents (Schensted.qRow_lt_iff), $P(w) = Q(w^{-1})$ by Fomin's growth diagram (Schensted.mem_rowAt_insertWord_iff), $P = Q$ on involutions and the bijection with standard tableaux keeping maj (Schensted.involutionSYTEquiv, Schensted.majPerm_eq_maj), and the q-hook formula (QOU.Mathlib.MajFormula.fmaj_mul_qHook). Sorry-free; axioms propext, Classical.choice, Quot.sound. Supersedes the 2026-11-29 caveat and the case-(c) citation status of 2026-12-11." },
    { kind: "note", date: "2026-12-11", body: "Stanley locator verified (bean qou-gdvu): Cor. 7.21.5 is the q-hook-length formula for maj over SYT(λ) (also cited so in Billey–Konvalinka–Swanson, arXiv:2010.12701); §7.13 is the RSK symmetry P(w⁻¹) = Q(w) (Stanley cites it so in arXiv:math/0512035); Lemma 7.23.1 is Des(w) = Des(Q(w)) (cited so in arXiv:1609.07335). Replaces the chapter-level locator." },
    { kind: "note", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11). The statement for general $n$ is now case (c): provedIn stanley1999 (q-hook-length formula and RSK on involutions; Sagan 2001 for Schützenberger's descent preservation), with the balanced rewriting in the proof block; Lean formalisation of the general identity is bean qou-gdvu. The former lean.ref binding_period_involution_statistic_four covered only $n = 4$ and moved to the new block prop:binding-period-involution-statistic-small-n, whose lean.ref QOU.Mass.BindingInvolutionStatistic.binding_period_involution_statistic bundles $n = 3, 4, 5$ including the hook-length check of the balanced side (axioms propext, Classical.choice, Quot.sound). The degree $n^2 - H_{\\min}(n)$ and the closed form of $H_{\\min}$ (rule 3) moved to rem:binding-period-involution-statistic-degree. Bean qou-gdvu also covers formalising that remark." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration binding_period_involution_statistic_four proves the identity at $n = 4$, and the same file proves it at $n = 3$ and $n = 5$; the identity for general $n$ is not formalised." },
    {
      kind: "refined-framing",
      date: "2026-09-07",
      body: "**Correction (2026-09-07).** This paragraph previously asserted that the\nleft side \"is a polynomial in $q$ of degree $n(n-1)$\". That is false for\nevery $n \\ge 2$: it is the degree of the prefactor $q^{n(n-1)/2}$ times the\nnaive bound, not of the product, and it exceeds the truth by\n$H_{\\min}(n) - n = \\Theta(n^{3/2})$. At $n = 3$ the polynomial is\n$q^{4} + 2q^{3} + q^{2}$, of degree $4$, against the claimed $6$; the\ndegrees run $1, 4, 8, 14$ for $n = 2,3,4,5$ against $2, 6, 12, 20$.\nThe identity displayed above is unaffected — only the degree remark was\nwrong. The block's own Lean sibling already carried the counterexample:\n`statExponents_three : statExponents 3 = {2, 3, 3, 4}` is kernel-decided\nand has maximum exponent $4$, so the `.lean` and the `.md` disagreed with\neach other. Derivation and verification:\n[`zn_hook_length_closed_form_probe.py`](../../../computations/deltalambda/zn_hook_length_closed_form_probe.py)\n(6/6, exact integer arithmetic) and\n[`hmin_closed_form_and_rev_sublinearity_probe.py`](../../../computations/deltalambda/hmin_closed_form_and_rev_sublinearity_probe.py)\n(5/5).",
    },
  ],
});
