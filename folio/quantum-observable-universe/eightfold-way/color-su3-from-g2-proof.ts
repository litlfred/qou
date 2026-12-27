import { proof } from "../../schema/builders";

export default proof({
  label: "prf:color-su3-from-g2",
  title: "Proof of colour $\\mathrm{SU}(3)$ from octonionic stabilization",
  uses: [
    "prop:color-su3-from-g2",
    "def:octonion-algebra",
    "prop:fano-symmetries-lift-to-octonions",
    "prop:octahedral-quartic-pencil",
  ],
  cites: ["gunaydin-gursey1973"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): cited; its Lean statement is pending." },
  ],
});
