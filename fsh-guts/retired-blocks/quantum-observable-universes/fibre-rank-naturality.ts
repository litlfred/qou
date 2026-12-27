import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:fibre-rank-naturality",
  tracking: ["qou-u8sr", "qou-ihvf"],
  title: "Rank-naturality of the fibre braiding (channel ranks of a symmetry)",
  lean: { ref: "qou:QOU.BraidsAndKnots.WeakDoubletRankNaturality" },
  uses: ["def:quantum-observable-universe"],
  tags: ["fibre-functor", "braiding", "weak-doublet", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Bean `qou-ihvf` audit & Stage-T2 closure (`QOU/BraidsAndKnots/FibreRankTwoAndE0Closure.lean`, `thm:aether-coend-growth-and-tl-trace`): separates the categorical trace layer (`dim_q V = [2]_q`, `z · [2]_q = q^2`, `y_{(1^3)} = 0`, which follow unconditionally from Axiom 5a `dim_q Λ^2 V = 1` without `RankNaturality` or N46) from the classical fibre-rank layer (`n = 2`, `C(n, 2) = 1`, `RankNaturality n 3 1`), which is proved equivalent to polynomial growth of the truncated matrix-coefficient aether coend `C_{a,≤J}` (Named Choice N46, `6 · coendRank d J = (J+1)(J+2)(2J+3)`, `GKdim = 3`).",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "No longer the carrier of rank two: named choice N46, polynomial growth of the fibre ranks (conj:fibre-polynomial-growth), carries it (owner card 2026-12-07, \"A: Growth (G) named choice, PR\"). This condition stays an equivalent reading at the classical point; it remains Conditional and is not itself adopted.",
    },
    {
      kind: "status",
      date: "2026-12-06",
      body: "**Conditional, never Derived; an open hypothesis on the fibre functor, not an axiom** (owner direction 2026-12-06: the axioms contain nothing fibre-level). Stated without the parameter q. The Lean class `RankNaturality` carries the two rank conditions; its conditional theorems (antisymmetric rank `C(n,2)`; rank 1 forces `n = 2`; symmetric rank 3 and `dim 𝔤 = 3`) and the exclusion of the explicit three-dimensional fibre model are proved sorry-free. No instance is asserted for the framework. Open question: whether it follows from how the aether category is built, see litlfred/qou#12554. Downstream counts that use `n = 2` are conditional on it.",
    },
  ],
});
