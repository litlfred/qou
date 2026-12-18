import { identification } from "../../schema/builders";

export default identification({
  label: "ident:bsd-fibre-rank-identification",
  title: "Representation-fibre invariant rank versus arithmetic Mordell--Weil and Selmer rank",
  uses: [
    "rem:bsd-bring-h1-and-kummer-torsion-wall",
    "quantum-observable-universe:def:categorical-mordell-weil",
    "quantum-observable-universe:prop:descartes-elliptic-curve",
  ],
  cites: ["tate1974"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Explicit kind: 'identification' block (per 2026-12-15 ruling) isolating the dictionary reading between categorical Hom-rank r_q, monoidal localisation kernel Sha_q, and classical Mordell--Weil / Tate--Shafarevich arithmetic data.",
    },
  ],
  tags: ["birch-swinnerton-dyer", "identification", "mordell-weil", "selmer", "rung-2b"],
});
