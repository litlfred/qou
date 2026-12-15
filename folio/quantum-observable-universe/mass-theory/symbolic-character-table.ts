import { proposition } from "../../schema/builders";
export default proposition({
  label: "prop:symbolic-character-table",
  renamedFrom: ["conj:symbolic-character-table"],
  proofs: ["prf:symbolic-character-table"],
  lean: { ref: "qou:QOU.BraidsAndKnots.SeminormalCharacterTable" },
  title: "Symbolic character table $\\chi_\\lambda(\\sigma)$ for all partitions $H_2$--$H_7$",
  uses: ["prop:wedderburn-trace-identity"],
  tags: ["character", "seminormal", "symbolic", "partition", "self-conjugate"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (bean qou-d7kc). Owner card tap 16:24:35Z 2026-12-15, verbatim option \"Fully reducing conjectures\" on \"Which braid pullback should I turn into a math PR first?\" (thread \"Derive conjectures from braid relations\"). Lean: the trace of Hoefsmit's operator in the tableau basis (`QOU.BraidKnot.SeminormalCharacter.trace_gen_eq_counts`, every shape and generator), the self-conjugate column (`chi21`, `chi311`, `chi321`, `chi4111`, via the bijection with the hook-length tableaux in `SeminormalCharacterCount`), and the [3,1,1] products (`chi311_pair`, `chi311_far`, `chi311_triple`). The statement now gives the general count formula, of which c_λ ∈ Q(q²) is a consequence for every n." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-d7kc): the lean.ref named no declaration, and the Lean in the tree proves only the tableau counts $c_\\lambda = f^\\lambda/2$ (`QOU.BraidKnot.ClambdaColumn`), not that the Hecke character is $c_\\lambda h$. The argument (Hoefsmit's seminormal form, a tableau count, and an exact computation for the $[3,1,1]$ pair characters) is kept as `rem:symbolic-character-table-argument`." },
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
