import { conjecture } from "../../schema/builders";
export default conjecture({
  label: "conj:symbolic-character-table",
  renamedFrom: ["prop:symbolic-character-table"],
  tracking: ["qou-d7kc"],
  title: "Symbolic character table $\\chi_\\lambda(\\sigma)$ for all partitions $H_2$--$H_7$",
  uses: ["prop:wedderburn-trace-identity"],
  tags: ["character", "seminormal", "symbolic", "partition", "self-conjugate"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-d7kc): the lean.ref named no declaration, and the Lean in the tree proves only the tableau counts $c_\\lambda = f^\\lambda/2$ (`QOU.BraidKnot.ClambdaColumn`), not that the Hecke character is $c_\\lambda h$. The argument (Hoefsmit's seminormal form, a tableau count, and an exact computation for the $[3,1,1]$ pair characters) is kept as `rem:symbolic-character-table-argument`." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Narrowed (owner card 2026-12-11, \"Apply all\"): the statement is now chi_lambda(sigma_1) = c_lambda h for the four self-conjugate shapes, which is what symbolic_character_table proves. The rational form for every lambda of n <= 7 and the [3,1,1] pair/triple characters moved to a computation remark in the block body (probe-computed; class-constancy cited to geckpfeiffer2000).",
    },
    {
      kind: "caveat",
      date: "2026-12-11",
      body: "Lean ref repointed from the unresolvable `BraidKnotOctonion.symbolic_character_table` to the declaration `QOU.BraidKnot.symbolic_character_table` (`lean/BraidKnotOctonion/symbolic_character_table.lean`, sorry-free): $\\chi_\\lambda(\\sigma_1) = c_\\lambda h$ for the four self-conjugate shapes, with $\\chi$ the diagonal seminormal $\\sigma_1$-character. Still not in Lean: that the seminormal form is an $H_n$-representation, the first sentence for every $\\lambda \\vdash n \\le 7$, and the three $[3,1,1]$ pair/triple characters (recorded only as definitions). Those parts are compute-verified by the probe.",
    },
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
