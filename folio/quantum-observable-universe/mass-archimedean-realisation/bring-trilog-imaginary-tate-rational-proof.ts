import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-trilog-imaginary-tate-rational",
  title: "Proof of Trilogarithm imaginary part at $\\zeta_5$: Tate-rational closed form $4\\pi^3/125$ via Kummer reflection (50-dps verified)",
  uses: ["prop:bring-trilog-imaginary-tate-rational"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"This is the $n = 5$ case of the [closed form at every root of unity](#prop:cyclotomic-trilog-imaginary-closed-form), and it is the route the formal proof takes.\" The closed form now links back to this proposition." },
  ],
});
