import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-identities",
  lean: { ref: "qou:QOU.Confinement.RingFirst.transfer_matrix_identities", validation: "not_checked" },
  title: "Transfer matrix identities: $T_{pp}T_{nn} = I$ and $T_{pn}^2 = [2]_q^2/4 \\cdot I$",
  uses: [
    "prop:beta-decay-transfer-matrix",
    "def:typed-crossing-operator",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated (owner card 2026-12-11, \"Apply all\"): (ii) is now the cleared form (2T_pn)^2 = [2]_q^2 I over any commutative ring with q a unit, matching twoT_pnR_sq; T_pn^2 = [2]_q^2/4 I is stated only when 2 is a unit (Z[1/2][q^{+-1}]), matching T_pnR_sq.",
    },
    {
      kind: "caveat",
      date: "2026-12-11",
      body: "Lean ref repointed to the ring-first `QOU.Confinement.transfer_matrix_identities_ring` (`lean/QOU/Confinement/transfer_matrix_identities.lean`, sorry-free, any commutative ring with $q$ a unit): (i) `T_ppR_mul_T_nnR`; (ii) cleared, `twoT_pnR_sq`: $(2T_{pn})^2 = [2]_q^2 I$, via `heckeParamR_sq_add_four` ($h^2 + 4 = [2]_q^2$); (ii) as displayed, `T_pnR_sq`: $4\\,T_{pn}^2 = [2]_q^2 I$ when $2$ has an inverse. The field version `transfer_matrix_identities` is kept. Open point for the owner: $T_{pn}$ has entries $\\pm h/2$, so identity (ii) as displayed lives in $\\mathrm{M}_2(\\mathbb{Z}[\\tfrac12][q^{\\pm 1}])$, not in $\\mathrm{M}_2(\\mathbb{Z}[q^{\\pm 1}])$ as the statement's first sentence says; over $\\mathbb{Z}[q^{\\pm 1}]$ its content is the cleared form. The statement was left unchanged.",
    },
    { kind: "status", date: "2026-12-11", body: "Lean: `QOU.Confinement.RingFirst.transfer_matrix_identities` (sibling `.lean`) proves (i) and the cleared form of (ii) over any commutative ring with $q$ a unit, and the $T_{pn}^2$ form wherever $2$ has an inverse. The field version is `QOU.Confinement.transfer_matrix_identities`." },
  ],
  tags: [
    "transfer-matrix",
    "identity",
    "hecke-algebra",
    "inverse",
    "binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated (owner card 2026-12-11, \"Apply all\"): (ii) is now the cleared form (2T_pn)^2 = [2]_q^2 I over any commutative ring with q a unit, matching twoT_pnR_sq; T_pn^2 = [2]_q^2/4 I is stated only when 2 is a unit (Z[1/2][q^{+-1}]), matching T_pnR_sq.",
    },
    {
      kind: "caveat",
      date: "2026-12-11",
      body: "Lean ref repointed to the ring-first `QOU.Confinement.transfer_matrix_identities_ring` (`lean/QOU/Confinement/transfer_matrix_identities.lean`, sorry-free, any commutative ring with $q$ a unit): (i) `T_ppR_mul_T_nnR`; (ii) cleared, `twoT_pnR_sq`: $(2T_{pn})^2 = [2]_q^2 I$, via `heckeParamR_sq_add_four` ($h^2 + 4 = [2]_q^2$); (ii) as displayed, `T_pnR_sq`: $4\\,T_{pn}^2 = [2]_q^2 I$ when $2$ has an inverse. The field version `transfer_matrix_identities` is kept. Open point for the owner: $T_{pn}$ has entries $\\pm h/2$, so identity (ii) as displayed lives in $\\mathrm{M}_2(\\mathbb{Z}[\\tfrac12][q^{\\pm 1}])$, not in $\\mathrm{M}_2(\\mathbb{Z}[q^{\\pm 1}])$ as the statement's first sentence says; over $\\mathbb{Z}[q^{\\pm 1}]$ its content is the cleared form. The statement was left unchanged.",
    },
  ],
});
