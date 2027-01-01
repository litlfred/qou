import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lie-series-and-shuffles",
  title: "Lie series are the series that vanish on shuffles",
  lean: {
    ref: "qou:MathlibExt.FreeLie.ree_theorem",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:lie-series-and-shuffles"],
  cites: ["ree1958"],
  tags: ["shuffle-algebra", "lie-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-7rq3. Ree proved this in characteristic zero. Lean: `lean/MathlibExt/FreeLie/` (LyndonWord, Coproduct, ReeTheorem, LieSeries), over any commutative ring without additive torsion, with the converse." },
  ],
});
