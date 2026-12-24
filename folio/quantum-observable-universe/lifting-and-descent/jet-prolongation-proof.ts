import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-prolongation",
  title: "Proof of Jet Prolongation",
  uses: [
    "prop:jet-prolongation",
    "lem:jet-prolongation-categorical-jet",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added: right integrals reduce to left ones by the antipode (`MathlibExt.HopfIntegralAntipode.comul_antipode`, `antipode_antipode`, `leftIntegral_comp_antipode`, `rightIntegral_eq_zero`). The remark on linear reductivity is marked as not used, and it no longer says that $TG$ is not linearly reductive." },
    { kind: "status", date: "2026-12-22", body: "The truncation, the semidirect product and the step from $\\dim G \\ge 1$ to $\\mathrm{Lie}(G) \\ne 0$ are now proved here and in Lean (bean qou-jetg), not cited: `TangentAlgebra.truncEquivJet`, `TangentGroup.semidirectEquiv`, `HopfPoint.exists_ne_zero_of_one_le_dim`. The converse for finite $G$ is `HopfPoint.lie_eq_bot_of_isArtinianRing`. The previous text cited Demazure and Gabriel for the semidirect product of a smooth group and used $\\dim \\mathrm{Lie}(G) \\ge \\dim G$ without proof." },
    { kind: "status", date: "2026-12-22", body: "The Hopf structure and the no-integral clause are now proved, not cited (bean qou-nfn4). Module `MathlibExt.TangentHopfAlgebra`: `TangentAlgebra.instHopfAlgebra` (for any commutative Hopf algebra over any commutative ring), `retrHom_comp_inclHom` ($\\ell$ and $r$ are bialgebra maps with $r \\circ \\ell = \\mathrm{id}$), `hom_ext` and `lift` (the universal property). Module `MathlibExt.TangentHopfIntegral`: `TangentAlgebra.integral_eq_zero` (over a domain of characteristic zero, a nonzero $v \\in \\mathrm{Lie}(G)$ forces every left integral on $T(A)$ to vanish), with steps (1) to (3) as `integral_fibreDeriv`, `fibreDeriv_invForm`, `locally_nilpotent` and `exists_antideriv`. Not formalised: that $\\dim G \\ge 1$ gives $\\mathrm{Lie}(G) \\ne 0$, and the identification of the group with $G \\ltimes \\mathrm{Lie}(G)$. Supersedes the 2026-12-09 note where they differ. The earlier text cited Sullivan's existence theorem for integrals (1971) for the no-integral clause." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): *What Lean proves.* `QOU.LiftingDescent.tangentRetract_comp_tangentSection` proves $r \\circ \\ell = \\mathrm{id}_A$ for every commutative $R$-algebra, with $T(A)$ the symmetric algebra of $\\Omega^1_{A/R}$ and $r$ killing the generators (`tangentRetract_\u03b9`); this is the splitting. `QOU.LiftingDescent.additive_no_integral` proves the additive-group computation above. The identification $T(\\mathcal{O}(G)) = \\mathcal{O}(TG)$ with its Hopf maps, and the passage from the vector group to $TG$, rest on the cited results and are not formalised." },
  ],
});
