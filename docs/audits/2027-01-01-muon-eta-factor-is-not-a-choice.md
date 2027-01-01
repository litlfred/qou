# The muon's eta factor is not a separate choice

1 January 2027. Follows [the audit of the correction](2027-01-01-muon-eta-correction-is-assumed.md). Lean: `QOU/MassTheory/MuonEtaFactorForced.lean`. No measured value is used.

**Question.** One scorecard row divides the muon law ħ²·m = m_R by 1 + E, with E = √(2ħ/(π√3))·η(p), ħ = 1 − p, p = 1/q. Is that factor derived, free, or part of another choice?

**Answer.** It is not derived, and it is not a choice of its own.

| Statement | Lean | Needs |
|---|---|---|
| If the mass is additive on the resolution of the vacuum ring and a letter multiplies it by p, then E·m_R = 0. So E = 0 when m_R is a unit. | `factor_mul_eq_zero`, `factor_eq_zero` | The premises that give 1/ħ² |
| If the undressed mass may change, the law with the factor is the law without it, with m_R divided by 1 + E. | `factored_iff_undressed` | 1 + E a unit |
| Every undressed mass occurs in a model with the same letter weight and the same resolution. So at one value of q the premises do not fix it. | `exists_model` | (1 − p) a unit |
| If masses are power series in p, which is what counting words gives, no such change exists: (1 + E)·N = F has no solution with N ≠ 0. | `no_series_with_eta_factor` | R a domain |

The last line holds because η²⁴ starts with p to the first power, and 24 does not divide 1. It holds for every factor with such a root (`no_series_with_root_factor`).

**What follows.** The factor belongs to the choice of the undressed muon mass. The list of selected choices loses one entry. The gap of the plain law stays open.

**What is not shown.** That the muon is the free module over the vacuum ring, and that masses are additive, are premises of the law. A rule that gives up additivity is not excluded, but then 1/ħ² has to be derived again.

**Literature.** η(τ)²⁴ = p∏(1 − pⁿ)²⁴ is classical (T. M. Apostol, *Modular Functions and Dirichlet Series in Number Theory*, 2nd ed., Springer 1990, chapter 3). The argument is a comparison of orders and needed no other source.
