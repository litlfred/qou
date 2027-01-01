import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-navier-stokes-viscosity",
  title: "q-Navier--Stokes: why the viscosity is hbar_q/2",
  interprets: "def:q-navier-stokes",
  uses: ["def:q-navier-stokes", "meqou-foundations:ex:q-connection", "meqou-foundations:rem:schrodinger-jet-coaction"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:q-navier-stokes (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
  ],
});
