import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exterior-square-borromean",
  title: "Proof of $45 = \\dim \\Lambda^2(V_{\\mathrm{nat}}^{10})$ — Borromean strand-pair representation",
  uses: ["prop:exterior-square-borromean"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Step 5 (the partition labels) is formalised in `HeckeTemperleyLieb.ExteriorSquareSpechtHooks` (hook1_specht_equiv, hook2_specht_equiv), over the polytabloid Specht modules of `HeckeTemperleyLieb.Specht` and their simplicity `specht_isSimple`." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"Steps 1–4 are formalised in `QOU.MassTheory.ExteriorSquarePerm`. The general statements hold over any commutative domain of characteristic 0, with the one division step needing nonzero scalars to be invertible. They are assembled for $n = 10$ over $\\mathbb{C}$ in `exterior_square_nat_decomposition_S10`.\"" },
  ],
  citedSteps: [{ cite: "james1984representation" }],
});
