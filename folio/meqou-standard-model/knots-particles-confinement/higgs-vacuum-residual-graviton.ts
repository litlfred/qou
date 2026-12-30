import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:higgs-vacuum-residual-idempotent",
  label: "rem:higgs-vacuum-residual-graviton",
  title: "Graviton candidate 3: the symmetric square of the Higgs-vacuum residual",
  uses: [
    "prop:higgs-vacuum-residual-idempotent",
    "meqou-geometry-and-mass:def:mass-identity",
    "conj:g-action-on-aether",
    "def:higgs-bidoublet-vacuum",
  ],
  tags: ["graviton", "categorical-higgs", "residual", "interpretation", "open-problem"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The present Lean development does not use one." },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "Item 4 previously recorded a mismatch: (G-4) assigned the trace $[2]_q$ to $e_H$. Resolved by owner ruling 2026-11-20, which corrected (G-4) to $\\mathrm{tr}_F(e_H) = 1$ (Lean `VacuumPairing.tr_proj_eq_one`). See the matching note on `conj:g-action-on-aether`.",
    },
    { kind: "note", date: "2026-12-14", body: "A text search of the corpus finds no custodial group; none is formalised (moved from prose)." },
  ],
});
