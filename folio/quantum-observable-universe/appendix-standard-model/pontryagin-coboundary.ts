import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pontryagin-coboundary",
  title: "The abelian lattice theta density is a coboundary of the Chern–Simons cochain",
  lean: { ref: "qou:QOU.StandardModel.Sm36ThetaCup.pontryagin_eq_dCS" },
  uses: ["prose:sm-params-theta-qcd"],
  tags: ["theta-qcd", "lattice-gauge", "cochain", "topological-term"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers Sm36ThetaCup (SM-36 row 4). Commutative ring; abelian only. Sorry-free, no measured value." },
  ],
});
