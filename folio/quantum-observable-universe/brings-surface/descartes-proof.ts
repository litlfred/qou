import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes",
  title: "Proof of Descartes theorem",
  uses: ["thm:descartes", "rem:brings-is-qou-passage"],
  cites: ["edge1978", "riera-rodriguez-1992"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration takes the singleton property of each hom-set as a field of a context class and returns it; the sibling file derives $g=4$ from the Euler characteristic and records $\\lvert\\mathrm{Aut}(\\Sigma_4)\\rvert=120\\le252$. Neither formalises the classification of $S_5$-curves or the lift to QOU maps." },
  ],
});
