import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:symbolic-character-table",
  proofs: ["prf:symbolic-character-table"],
  renamedFrom: ["conj:symbolic-character-table"],
  lean: { ref: "qou:QOU.SchurWeyl.SigmaOneTrace.trace_sigmaOne_mul", validation: "not_checked" },
  title: "Symbolic single-generator character table $\\chi_\\lambda(\\sigma)$",
  uses: ["meqou-foundations:prop:hecke-wedderburn-trace-normalisation"],
  tags: ["character", "seminormal", "symbolic", "partition", "self-conjugate"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Promoted to a proposition, with the [3,1,1] pair and triple characters split off as conj:symbolic-character-table-pairs (owner card \"Split: promote \u03c31 part, keep pairs\", 2026-12-18, bean qou-skf0). The new Lean `QOU.SchurWeyl.SigmaOneTrace` (over any commutative ring, no Matrix) proves that the trace of Hoefsmit's operator for \u03c31 is the tableau count r q \u2212 k q^{-1} (`trace_sigmaOne`), closing the gap of the 2026-12-11 note. `trace_sigmaOne_mul` gives the division-free factorisation tr \u00b7 (q^2 \u2212 1) = (r q^2 \u2212 k)(q \u2212 q^{-1}) for every shape, and `trace_sigmaOne_selfConj` gives c_\u03bb = #SYT/2 for self-conjugate shapes." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-d7kc): the lean.ref named no declaration, and the Lean in the tree proves only the tableau counts $c_\\lambda = f^\\lambda/2$ (`QOU.BraidKnot.ClambdaColumn`), not that the Hecke character is $c_\\lambda h$. The argument (Hoefsmit's seminormal form, a tableau count, and an exact computation for the $[3,1,1]$ pair characters) is kept as `prf:symbolic-character-table-sketch`." },
    {
      kind: "note",
      date: "2026-07-19",
      body:
        "The self-conjugate column $c_\\lambda \\in \\{1,3,8,10\\}$ " +
        "($\\lambda \\in \\{[2,1],[3,1,1],[3,2,1],[4,1,1,1]\\}$) is Lean-proved " +
        "sorry-free in `QOU.BraidKnot.ClambdaColumn` " +
        "(`clambda_21` / `clambda_311` / `clambda_321` / `clambda_4111`), as " +
        "$c_\\lambda = \\#\\mathrm{SYT}(\\lambda)/2$: the single-generator count " +
        "$2c_\\lambda = \\#\\mathrm{SYT}$ (`two_mul_card_rowClass_eq_card`) together " +
        "with the machine-checked Frame–Robinson–Thrall hook-length formula " +
        "(`QOU.Mathlib.numStandardYoungTableaux_mul_hookLengthProduct`), which pins " +
        "$\\#\\mathrm{SYT} \\in \\{2,6,16,20\\}$. The general $n\\le 7$ table and the " +
        "pair characters remain compute-verified (probe), not yet Lean-proved.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/symbolic_character_table_probe.py",
    witness: "computations/probes/symbolic-character-table-probe.witness.json",
    status: "verified",
  },
});
