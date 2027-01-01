import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:hecke-satisfies-blitvic-hypothesis",
  label: "rem:hecke-satisfies-blitvic-commutation-and-odd-moments",
  title: "Blitvić's commutation hypothesis, and the odd moments",
  uses: ["prop:hecke-satisfies-blitvic-hypothesis", "prop:hecke-no-scalar-commutation"],
  cites: ["blitvic2012-clt"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Moved from the statement of prop:hecke-satisfies-blitvic-hypothesis (owner standing rule 2026-12-11, rule 3): the second reason (the scalar commutation relation (10) fails) and the remark that the non-zero third moment is not itself an obstruction. Neither is formalised: the bundled Lean `QOU.Observations.hecke_satisfies_blitvic_hypothesis` proves the moment formulas and the positivity behind Condition 2(1) only. Formalising that no scalar μ gives σ_iσ_{i+1} = μ σ_{i+1}σ_i in H_3(q): bean qou-dhn4.",
    },
    { kind: "note", date: "2026-12-11", body: "Bean qou-dhn4: the non-commutation of adjacent generators is now proved and moved to prop:hecke-no-scalar-commutation (Lean HeckeTemperleyLieb/HeckeNoScalarCommutation.lean, no_scalar_commutation, far_commute). Still argued only: the step from μ = 1 to q_B t⁻¹ = 1 in Blitvić's moment condition (11), and the odd-moment paragraph. The reviewer note that the reading of Condition 2(1) was not checked against the paper still stands." },
  ],
  tags: ["q-clt", "blitvic", "hecke-quadratic-relation", "negative-result"],
});
