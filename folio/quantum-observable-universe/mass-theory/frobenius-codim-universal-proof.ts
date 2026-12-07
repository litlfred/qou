import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-codim-universal",
  title: "Proof of Universal Frobenius co-dimension trace: $\\tau(C_{\\dim_q}) = \\sum_\\lambda 1/\\dim_q(\\lambda)$",
  uses: ["thm:frobenius-codim-universal"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean closures of the trace identity by partition count: `hecke_n6_frobenius_codim` ($n = 6$, $p(n) = 11$), `hecke_n7_frobenius_codim` ($n = 7$, $p(n) = 15$), `hecke_n8_frobenius_codim` ($n = 8$, $p(n) = 22$); each is a `Fin` sum decomposition, per-partition $\\dim_q$ simp lemmas, and `simp + ring` after conjugate-pair grouping. The per-partition $\\dim_q$ table is `phase5-n8-dim-q-table.json`." },
  ],
});
