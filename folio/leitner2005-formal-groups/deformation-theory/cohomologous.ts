import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cohomologous",
  title: "Proposition 2.2.5",
  lean: { ref: "leitner2005:Leitner2005.Thesis.prop_2_2_5", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (bean 1fyi): `prop_2_2_5` in `Leitner2005/Thesis/Transport.lean` is proved, for every order $n \\le \\infty$, with $2$ invertible in $k$ and an alternating bracket. `Transport.exists_deformation_iff` is the general form: over any commutative ring, cohomologous infinitesimals lift to the same orders. It was a conjecture from 2026-12-12 until the Lean proof was written." },
  ],
  proofs: ["prf:cohomologous"],
  tags: ["integration", "kks-bracket"],
  uses: ["lem:skewed-cohomologous", "def:deformation"],
  cites: ["leitner2005"],
});
