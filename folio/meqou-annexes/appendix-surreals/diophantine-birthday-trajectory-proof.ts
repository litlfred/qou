import { proof } from "../../schema/builders";

export default proof({
  label: "prf:diophantine-birthday-trajectory",
  of: "thm:diophantine-birthday-trajectory",
  title: "Proof of the birthday-trajectory separation",
  uses: ["thm:diophantine-birthday-trajectory", "meqou-foundations:thm:surreal-conway-gonshor-expansion"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declarations prove the collapse of birthday predicates, the shift invariance, the separation by $\\mathrm{LiouvilleWith}\\ 2$, Liouville's direction, the run implication and the Roth-conditional separation, without `sorry`. $\\square$" },
  ],
});
