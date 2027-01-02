import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bn-mtc-action",
  of: "prop:bn-mtc-action",
  title: "Proof of Braid group action on $\\mathbf{V}^{\\otimes n}$ does not factor through $S_n$",
  uses: ["prop:bn-mtc-action", "def:observable-mtc", "prop:observable-mtc-modular", "meqou-foundations:def:braid-group"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.braidAut_factors_iff_of_semisimple" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The proof now says why the outer tensor factors can be cancelled (tensoring with a simple object is faithful), which the earlier text assumed. `lean.ref` points at `braidAut_factors_iff`, which proves the statement for every $n$; the $n = 2$ scope in the note below is superseded." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): **Lean.** `QOU.bnAction` proves the non-factorisation step: The underlying group lemma `QOU.not_factorsThrough_of_sq_ne_one` holds for arbitrary groups. The Lean statement is the case $n = 2$, where $\\rho_2(\\sigma_1)$ is the bare braiding; for general $n$ the same lemma applies once $\\rho_n(\\sigma_i)^2 \\neq 1$ is supplied for the whiskered braiding, and that tensor-power step is not formalised." },
  ],
});
