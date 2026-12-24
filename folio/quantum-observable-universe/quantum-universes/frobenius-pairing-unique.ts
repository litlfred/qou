import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-pairing-unique",
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `frobenius_pairing_unique` proves both claims; its core, `frobeniusForm_unique_central_symmetric`, proves the first claim for $B = \\tau(A)$: over a commutative ring $R$, if the structure map $R \\to B$ is injective with image the centre and $\\lambda_1, \\lambda_2 \\colon B \\to R$ are symmetric with $a \\mapsto \\lambda_i(a\\,\\cdot\\,)$ bijective, then $\\lambda_2 = c\\,\\lambda_1$ for a unit $c$. The lift to $\\mathbf{C}$ uses faithfulness of $\\tau$ on $\\mathrm{Hom}(A, \\mathbf{1})$ (an injective $R$-linear map in the Lean), which a quantum universe does not assume, so the statement now names it as a hypothesis. The Schur case `FrobeniusHopfData.frobeniusForm_unique_of_schur` stays in the file and is no longer the linked declaration." },
  ],
  title: "Uniqueness of the Frobenius pairing",
  lean: { ref: "qou:QOU.frobenius_pairing_unique",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe-model", "prop:frobenius-pairing-exists"],
  proofs: ["prf:frobenius-pairing-unique"],
  tags: ["uniqueness", "frobenius-pairing", "quantum-universe"],
});
