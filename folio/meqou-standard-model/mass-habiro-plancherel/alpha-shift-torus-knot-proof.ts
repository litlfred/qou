import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-shift-torus-knot",
  title: "Proof of Pole order at $q=0$ of the torus-knot character: $\\alpha_{\\mathrm{shift}}(T_{p,k}) = k(p-1)$ on $V_{(1^p)}$",
  uses: ["prop:alpha-shift-torus-knot"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"; for the six test pairs of item 2 the exact characters in [the table of test pairs](#tbl:alpha-shift-torus-knot-table-data) agree with it\" (closing clause of the proof; the table caption states the agreement)." },
  ],
});
