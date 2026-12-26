import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:u1-discrete-yang-mills",
  title: "The discrete abelian field strength satisfies the Bianchi identity, and the Yang–Mills functional is gauge invariant and nonnegative",
  lean: { ref: "qou:QOU.StandardModel.Sm36YangMillsU1.ymAction_gauge" },
  uses: ["def:photon"],
  tags: ["gauge-theory", "u1", "yang-mills", "cochains"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers Sm36YangMillsU1 (SM-36 row 1, ymU1Kinetic). Commutative ring; nonnegativity over an ordered ring. Rows 2–4 (SU(2), SU(3), theta) are not covered. Sorry-free." },
  ],
});
