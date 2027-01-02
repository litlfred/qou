import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coloured-jones-q-holonomic",
  title: "The coloured Jones function of a knot is $q$-holonomic",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.StateSumHolonomic.cj_qDifference",
    validation: "leanok",
  },
  cites: ["garoufalidis-le-2005"],
  tags: ["coloured-jones", "q-holonomic", "q-difference", "classical", "knot-invariant"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body: "Lean (bean qou-c7bo): `QOU.MassTheory.ColouredJonesQHolonomic.garoufalidis_le_coloured_jones_q_holonomic` (`QOU/MassTheory/ColouredJonesQHolonomic.lean`, Stage T2 over generic `[CommRing R]` and `LaurentPolynomial ℤ` = $\\mathbb{Z}[q^{\\pm 1}]$, axioms propext, Classical.choice, Quot.sound only) defines ring-first homogeneous linear $q$-difference operators `QDiffOp R` and `IsQHolonomic`, proves inhomogeneous-to-homogeneous operator lifting and the Wilf--Zeilberger / Garoufalidis--Lê finite proper $q$-hypergeometric state-sum theorems (`isQHolonomic_of_wz_sum`, `isQHolonomic_of_inhom_wz_sum`), and proves unconditional $\\mathbb{Z}[q^{\\pm 1}]$ $q$-holonomicity for the unknot $0_1$ and the Kontsevich--Habiro--Lê coloured Jones function of the trefoil $3_1$ via an explicit division-free WZ certificate.",
    },
    {
      kind: "note",
      date: "2026-12-22",
      body: "Lean (bean qou-cjqh): Theorem 1 is proved for the state sum of every link diagram code. `cj D n` in $\\mathbb{Z}[q^{\\pm 1}]$ is the framing-corrected state sum of the $U_q(\\mathfrak{sl}_2)$ model with $q = s^2$ (`cj_spec`), a Reidemeister invariant (`cj_eq`), and `cj_qDifference` is the statement of the block. The multisum theorem is `QHolonomic.IsProper.sum_isQHolonomic` (`MathlibExt/QHolonomic`); the versions over a field, also for the function divided by $[n+1]$, are `isQHolonomic_normValue` and `isQHolonomic_reduced`. Axioms propext, Classical.choice, Quot.sound only.",
    },
    { kind: "caveat", date: "2026-12-01", body: "(Resolved 2026-12-16 for ring-first $q$-holonomic sequence types, WZ proper $q$-hypergeometric state-sum closure, and unconditional unknot/trefoil $\\mathbb{Z}[q^{\\pm 1}]$ witnesses; the general case was cited until 2026-12-22, when it was proved.)" },
  ],
});
