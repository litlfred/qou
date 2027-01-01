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
    { kind: "status", date: "2026-12-28", body: "Kept as a sketch (bean qou-skf0, 2026-12-28). The claim identifies two measured inputs, m_e and q_0, with parameters of the Hodge data. Any positive scale and any period occur in the family (thm:equivariant-hodge-moduli-three-parameters), so the mathematics neither forces nor excludes the identification. A proof would need a statement about the inputs that does not use their measured values." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"and is not formalised.\"" },
  ],
});
