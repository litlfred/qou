import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ihara-bass-formula",
  title: "The Ihara–Bass determinant formula over a commutative ring",
  lean: { ref: "qou:IharaBass.Graph.ihara_bass_statement" },
  cites: ["ihara1966", "bass1992"],
  tags: ["brings-surface", "ihara-zeta", "graph-spectrum", "non-backtracking", "determinant"],
  proofs: ["prf:ihara-bass-formula"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Follow-up to the Selberg/Ruelle infrastructure (PR 19401). Lean, sorry-free, no axiom beyond Lean's standard three: `MathlibExt/IharaBass/Basic.lean` (`ihara_bass`, `ihara_bass_polynomial`, `det_one_add_smul_flip`, `ihara_bass_free`, bundle `ihara_bass_statement`), all operators as `Module.End` on function spaces. The two determinant facts that need matrices (the Weinstein–Aronszajn identity, via Mathlib's `Matrix.charpoly_mul_comm'`, and the determinant of the edge-swap block map) are in the thin bridge `MathlibExt/IharaBass/SylvesterBridge.lean`.",
    },
  ],
});
