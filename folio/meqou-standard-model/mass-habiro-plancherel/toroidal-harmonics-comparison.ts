import { remark } from "../../schema/builders";

export default remark({
  label: "rem:toroidal-harmonics-comparison",
  title: "Toroidal harmonics compared with the measured shell-filling fraction",
  interprets: "meqou-foundations:prop:toroidal-legendre-markov-variable-change",
  uses: [
    "meqou-foundations:prop:toroidal-legendre-markov-variable-change",
    "meqou-foundations:prop:markov-loop-bar-product"
  ],
  cites: [
    "ame2020"
  ],
  computation: {
    "engine": "sympy",
    "script": "computations/qbeta/toroidal_harmonics.py",
    "status": "verified"
  },
  tags: [
    "toroidal-harmonics",
    "comparison",
    "delta-lambda"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Moved out of prop:toroidal-harmonics-delta-lambda under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d): the AME comparison values (0.943503, 0.804485, 0.989206, 14.7 %), the $z^2$ non-toroidal check, and the open $\\\\Delta_\\\\lambda$ / JSJ commentary."
    }
  ],
});
