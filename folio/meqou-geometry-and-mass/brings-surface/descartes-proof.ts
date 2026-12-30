import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes",
  title: "Proof of Descartes theorem",
  lean: { ref: "qou:QOU.BringsSurface.BringUniverseObject.descartes_every_item" },
  uses: ["thm:descartes", "rem:brings-is-qou-passage", "meqou-foundations:lem:riemann-hurwitz", "meqou-foundations:thm:riemann-surface-euler-characteristic", "meqou-foundations:prop:quantum-gauge-group-maximal-torus", "meqou-foundations:thm:comodule-universe"],
  cites: ["edge1978", "riera-rodriguez-1992", "neshveyev-tuset2010-autoequivalences"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Supersedes the 2026-12-22 note. The classification is now the narrative of RiemannRoch.card_le_of_genus_four (three branch points of orders 2, 4, 5; exists_fourPoint; IsFourPoint.exponents and midpoint; smul_fixed_of_hyperelliptic), the automorphism group is IsBring.autEquivPerm', degree one is RiemannRoch.bijective_of_genus_eq, and the equivariant isomorphism is existsUnique_equivariant. The previous paragraph, through the canonical model and a representation of $S_5$, used facts about curves without proof; its algebra stays in MathlibExt.BringCanonicalUniqueness." },
    { kind: "status", date: "2026-12-22", body: "Supersedes the 2026-12-09 note, which describes an earlier Lean declaration. The current one, `descartes_elementary_steps`, proves the elementary steps (genus $4$, degree one, trivial centre, non-commutativity, inner automorphisms). The computation in the paragraph on why the symmetry leaves only one curve is proved in module `MathlibExt.BringCanonicalUniqueness`; the facts about curves it starts from (canonical model in genus $4$, faithful action on holomorphic differentials, Riemann existence) are not formalised." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration takes the singleton property of each hom-set as a field of a context class and returns it; the sibling file derives $g=4$ from the Euler characteristic and records $\\lvert\\mathrm{Aut}(\\Sigma_4)\\rvert=120\\le252$. Neither formalises the classification of $S_5$-curves or the lift to QOU maps." },
  ],
});
