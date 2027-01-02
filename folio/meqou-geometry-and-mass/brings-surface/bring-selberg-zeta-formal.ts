import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-selberg-zeta-formal",
  title: "Bring's Selberg zeta before the archimedean place",
  lean: { ref: "qou:QOU.BringSelbergZetaFormal.bring_selberg_zeta_formal" },
  uses: ["prop:bring-length-spectrum-traces"],
  cites: ["sarnak1987"],
  tags: ["brings-surface", "selberg-zeta", "q-pochhammer", "divided-powers", "length-spectrum"],
  proofs: ["prf:bring-selberg-zeta-formal"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean: `QOU/BringsSurface/BringSelbergZetaFormal.lean`, sorry-free (`eulerFactor_shift`, `eulerFactor_succ`, `logTerm_spec`, `logTerm_mul`, `sum_logTerm_eulerFactor`, `systole_q`), over any commutative ring. The limit $K \\to \\infty$ of one Euler factor's log is the single archimedean step in `QOU/Transcendental/BringsSurface/BringSelbergEulerLimit.lean` (T2, `qInt_tendsto`). The product over all geodesics and the continuation of $Z$ are cited, not formalised.",
    },
  ],
});
