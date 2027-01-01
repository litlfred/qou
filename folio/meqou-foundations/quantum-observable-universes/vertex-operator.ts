import { definition } from "../../schema/builders";

export default definition({
  label: "def:vertex-operator",
  defines: ["vertex-operator"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorModes.mode" },
  title: "Vertex operator on the exceptional divisor",
  tags: [
    "vertex-operator", "exceptional-divisor", "reeb-bundle",
    "state-operator-correspondence", "R-matrix",
  ],
  uses: [
    "def:reeb-bundle",
    "def:reeb-time-loop",
    "def:contact-affine-chart",
    "ex:projective-line-su2",
    "rem:r-matrix-braiding",
    "thm:jones-markov-trace",
  ],
  examples: ["meqou-standard-model:rem:skein-decomposition"],
  cites: ["frenkel2004", "kassel1995"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Modes re-typed through the conditional expectation E_n : H_{n+1} -> H_n " +
        "(owner card 2026-12-10, \"Re-type via E_n (Recommended)\"). The old formula " +
        "a_m = tr_M(R_(a) z^m) was a scalar, not an element of End V. Lean: " +
        "`QOU/QuantumObservableUniverses/VertexOperatorModes.lean` (`mode`, `mode_add`, `mode_mul_right`, " +
        "`mode_recurrence`, `mode_eq_comb`, `mode_old_state`, `mode_one_old_state`, " +
        "`trace_mode_one`), over a commutative ring with E as a hypothesis-carrying input " +
        "(existence of E for the Hecke tower is not proved there; compare " +
        "`MathlibExt.Electrical.MarkovKron`). Lean covers m >= 0; negative modes use " +
        "sigma_n^{-1} = sigma_n - (q - q^{-1}). The previous record-only sibling " +
        "(`QOU.VertexOperator`, `OPE`, `ope_is_skein`) is in fsh-guts " +
        "retired-blocks/quantum-observable-universes/vertex-operator.lean.",
    },
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Graded space identified with the Hecke tower, V = (+)_n H_n (owner card 2026-12-10, " +
        "\"Yes, V := (+) H_n (Recommended)\"). Lean: `HeckeTower` (levels, inclusions, new-strand " +
        "generators, conditional expectations), `HeckeTower.V` (the direct sum), " +
        "`HeckeTower.levelMode` (modes of a state of V_{n+1} acting on V_n), " +
        "`HeckeTower.translation` (T = L_{-1} = iota), `levelMode_mul_right`, `levelMode_eq_comb`. " +
        "Lean covers m >= 0; negative modes reduce to these through sigma_n^{-1} = sigma_n - h.",
    },
  ],
});
