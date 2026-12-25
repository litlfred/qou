import { proof } from "../../schema/builders";

// Was prf:calibration-cohomology-alignment. The block it argued for is now the
// conjecture conj:calibration-cohomology-alignment (owner choice 2026-11-20,
// bean qou-tm3c), so the argument is recorded as a sketch (AGENTS.md §3b).
export default proof({
  label: "prf:calibration-cohomology-alignment-sketch",
  renamedFrom: ["rem:calibration-cohomology-alignment-sketch"],
  sketch: true,
  of: "conj:calibration-cohomology-alignment",
  title: "Alignment of the three calibration inputs with cohomological invariants (sketch)",
  uses: ["conj:calibration-cohomology-alignment", "prop:meson-scale-independence"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"and is not formalised.\"" },
  ],
});
