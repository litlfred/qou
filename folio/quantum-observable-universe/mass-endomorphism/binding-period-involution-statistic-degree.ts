import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:binding-period-involution-statistic",
  label: "rem:binding-period-involution-statistic-degree",
  title: "Degree of the involution statistic polynomial and the minimal total hook length",
  uses: [
    "prop:binding-period-involution-statistic",
    "prop:binding-period-involution-statistic-hook-minimum",
  ],
  cites: ["stanley1999"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The $n^{3/2}$ asymptotic is replaced by the exact square and a two-sided bound, proved over the natural numbers: `six_hMin`, `nine_hMin_sq`, `hMin_sq_bounds` in `QOU/MassTheory/HookMinimumExact.lean`. The error is of order $\\sqrt n$, not $n$." },
    { kind: "status", date: "2026-12-11", body: "Moved from the statement and proof (Steps 4 and 5) of prop:binding-period-involution-statistic (owner standing rule 2026-12-11, rule 3): the degree $n^2 - H_{\\min}(n)$, the closed form of $H_{\\min}(n)$, the staircase value and the $n^{3/2}$ asymptotic are argued here but not formalised in Lean; formalisation is part of bean qou-gdvu. The values for $n = 3, 4, 5$ (degrees $4, 8, 14$) can be read off the kernel-decided exponent multisets statExponents_three/_four/_five." },
    { kind: "note", date: "2026-12-11", body: "The closed form of $H_{\\min}(n)$, the minimiser, the staircase value and the values $n^2 - H_{\\min}(n) = 1, 4, 8, 14$ are now proved in prop:binding-period-involution-statistic-hook-minimum (Lean over the natural numbers; bean qou-gdvu). Still argued here, not in Lean: that $n^2 - H_{\\min}(n)$ is the degree for general $n$ (it uses the cited $q$-hook-length formula) and the $n^{3/2}$ asymptotic." },
  ],
  tags: ["involution-statistic", "hook-length", "degree", "staircase-partition"],
});
