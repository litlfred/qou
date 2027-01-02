import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jucys-murphy-sum-is-casimir",
  title: "The sum of the Jucys–Murphy elements is the isospin Casimir",
  lean: { ref: "qou:QOU.Nuclear.JimboEveryN.jm_casimir_every_n" },
  proofs: ["prf:jucys-murphy-sum-is-casimir"],
  uses: ["prop:two-row-content-spin-casimir", "meqou-foundations:prop:uq-sl2-bialgebra", "meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts"],
  tags: ["jucys-murphy", "casimir", "schur-weyl", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, n-strand Casimir cluster). Lean, sorry-free: `JimboEveryN.jm_casimir_every_n`; Step 1 is `dbl_spec`, Step 2 `stepB`, Step 3 `jmL_eq`; the second formula is not a separate theorem, it is `dbl_spec` with `jmL_eq`. In Lean `n = 0` is included (empty sum), a strand is added by a doubling of an algebra (`QOU.Core.TwoBlock`), and `V^{⊗n}` is the tower `tower q n`. The special case of three strands is in `SpectralDualityTransferThree`." },
  ],
});
