import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Formalised under the owner ruling of 2026-12-11 (\"Formalise now\"). New module `QOU/BraidsAndKnots/QCasimirExistsRing.lean`, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound`. Over any commutative ring with $q$ a unit and $q - q^{-1}$ invertible (no field), `Uq.casimir_central` proves that $C_q$, constant shift included, is central in the presented $\\mathcal{U}_q(\\mathfrak{sl}_2)$; `Vrep` builds the spin-$j$ module $V_j$ ($j = n/2$, rank $n+1$) by checking the relations on explicit operators; `Vrep_casimir` and `q_casimir_exists` show $C_q$ acts on $V_j$ as $[j]_q[j+1]_q$ (for half-integral $j$ through any square root of $q$; `casimirEigen_even` for integral $j$). Remaining gap: that $V_j$ is simple for generic $q$ and that every finite-rank simple module of type 1 is some $V_j$ are cited (Kassel VI.3–VI.4), not formalised; bean `qou-puex`. The field-level `QOU.UqSl2.Uq.casimir_central` in the block-local Lean is kept.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration Uq.casimir_central proves that FE + (qK + q⁻¹K⁻¹)/(q − q⁻¹)² is central in U_q(sl₂) over a field with q ≠ 0 and q − q⁻¹ ≠ 0; the action by [j]_q[j+1]_q on V_j and the case of a general ground ring are not formalised." },
    {
      kind: "caveat",
      date: "2026-11-15",
      body:
        "The Lean link previously pointed at `QCasimir.exists`, a wrapper around an axiom that was false: `QuantumSu2` " +
        "allows q = 0, where `QCasimirData` (which needs q⁻¹) cannot exist. The axiom and wrapper were removed; the link " +
        "now points at the refutation. The prose claim (C_q is central in a genuine U_q(su(2)) at generic q) is open in Lean, bean qou-n2un.",
    },
  ],
  label: "prop:q-casimir-exists",
  title: "Existence of the $q$-Casimir element",
  lean: { ref: "qou:QOU.BraidsAndKnots.QCasimirRing.q_casimir_exists",
    validation: "not_checked",
  },
  uses: ["def:q-casimir"],
  proofs: ["prf:q-casimir-exists"],
  tags: ["existence", "casimir", "quantum-group", "central-element"],
});
