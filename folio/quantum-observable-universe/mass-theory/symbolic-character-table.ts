import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:symbolic-character-table",
  title: "Symbolic character table $\\chi_\\lambda(\\sigma)$ for all partitions $H_2$--$H_7$",
  lean: {
    ref: "qou:QOU.BraidKnot.SeminormalCharacterTable.symbolic_character_table_hecke",
  },
  proofs: ["prf:symbolic-character-table"],
  uses: ["prop:wedderburn-trace-identity"],
  cites: ["hoefsmit1974", "sagan2001"],
  tags: ["character", "seminormal", "symbolic", "partition", "self-conjugate"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Upgraded back from conj:symbolic-character-table (bean qou-d7kc): `QOU.BraidKnot.SeminormalCharacterTable.symbolic_character_table_hecke` proves the three parts as characters of Hoefsmit's seminormal representation `seminormalRepOf` of $H_{n+1}(q)$, over a commutative ring with $q$ a unit (inverse $q_i$, $q q_i = 1$) and $1 - q^m$ a unit for every integer $m \neq 0$ (`GenericParameter.GenericUnits`; over a field, $q$ not a root of unity). Part (i) is proved for every shape, so the bound $n \\le 7$ is no longer a restriction." },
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
        "$\\#\\mathrm{SYT} \\in \\{2,6,16,20\\}$.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/symbolic_character_table_probe.py",
    witness: "computations/probes/symbolic-character-table-probe.witness.json",
    status: "verified",
  },
});
