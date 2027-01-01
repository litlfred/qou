import { remark } from "../../schema/builders";

export default remark({
  label: "rem:jones-faithfulness-crossing-8",
  title:
    "Jones-faithfulness and the Conway--KT mutant pair at 11 crossings",
  interprets: "meqou-foundations:rem:knot-exhaustiveness",
  uses: ["rem:conway-kt-vol-injectivity-test"],
  cites: ["thurston1978"],
  tags: [
    "jones-faithfulness",
    "crossing-number",
    "hoste-thistlethwaite-weeks",
    "conway-knot",
    "mutant-pair",
    "tightening",
    "graded-mikusinski",
  ],
  authorNotes: [
    {
      kind: "status",
      body: "Non-injectivity of the ordinary Jones polynomial holds already at 10 crossings ($5_1$ and $10_{132}$, hyperbolic volumes $0$ and $4.05686\\ldots$); the Conway ($11n34$, genus $3$) and Kinoshita--Terasaka ($11n42$, genus $2$) knots form the smallest mutant pair sharing the Jones polynomial, with equal volume by Ruberman's theorem.",
    },
  ],
});
