import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-prolongation",
  title: "Proof of Jet Prolongation",
  uses: [
    "prop:jet-prolongation",
    "lem:jet-prolongation-categorical-jet",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): *What Lean proves.* `QOU.LiftingDescent.tangentRetract_comp_tangentSection` proves $r \\circ \\ell = \\mathrm{id}_A$ for every commutative $R$-algebra, with $T(A)$ the symmetric algebra of $\\Omega^1_{A/R}$ and $r$ killing the generators (`tangentRetract_\u03b9`); this is the splitting. `QOU.LiftingDescent.additive_no_integral` proves the additive-group computation above. The identification $T(\\mathcal{O}(G)) = \\mathcal{O}(TG)$ with its Hopf maps, and the passage from the vector group to $TG$, rest on the cited results and are not formalised." },
  ],
});
