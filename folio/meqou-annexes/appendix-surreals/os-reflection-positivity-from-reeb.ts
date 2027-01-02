import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:os-reflection-positivity-from-reeb",
  renamedFrom: ["conj:os-reflection-positivity-from-reeb"],
  title: "A reflection-positive field on the thermal circle and a set of sites",
  lean: { ref: "qou:CompactQuantumMetrics.OqSU2ThermalField.thermal_field" },
  proofs: ["prf:os-reflection-positivity-from-reeb"],
  uses: [
    "meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity",
    "meqou-geometry-and-mass:def:reeb-reflection-positivity",
    "meqou-foundations:def:reeb-thermal-circle",
  ],
  cites: [
    "chen-junge2023",
  ],
  tags: [
    "osterwalder-schrader",
    "reflection-positivity",
    "reeb",
    "thermal-circle",
    "ordered-ring",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was conj:os-reflection-positivity-from-reeb (bean qou-64kc). Condition 4 made precise: the connected functions of the field are the thermal functions of the quantum group. This reading was chosen here; the former conjecture left it open. Under it the formula defines the field, and what is proved is its properties, above all reflection positivity. Lean: CompactQuantumMetrics/OqSU2ThermalField.lean (any set of weighted sites; the formula for S appears there as the equivalent recursion over splittings of the word). Three-dimensional space is rem:thermal-field-on-space, by hand. Audit: docs/audits/2027-01-02-thermal-field-with-space.md." },
    { kind: "status", date: "2027-01-02", body: "Conditions 1 to 3 are met by a Gaussian field that uses only the weights of the Reeb flow (by hand, docs/audits/2027-01-02-foundations-and-bring-conjectures.md; bean qou-64kc). Condition 4 added, so that the statement is about the quantum group." },
    { kind: "status", date: "2026-12-27", body: "Restated (bean qou-64kc). The old statement used the half turn Z ↦ −Z as time reflection, and with it the inequality fails at α (Lean `haar_rotation_form_alpha`); its Lean class took the statement as a free proposition. The part on the circle is now prop:thermal-reflection-positivity-haar, and only the step to a theory with space is a conjecture. Audits: docs/audits/2026-12-27-thermal-reflection-positivity.md, 2026-12-27-aether-form-is-haar-average.md." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): 3. **Mathlib infrastructure.** A complete proof requires a Frobenius structure on the categorical $C^*$-completion and the Wightman reconstruction theorem—neither in Mathlib today. The conjecture is packaged as the typeclass `QOU.AppendixSurreals.OSReflectionPositivity`, with one field stating the positivity inequality. Granting the class instance, the surreal bound completes OS reconstruction." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This follow-up programme is stated as [Wenzl positivity at $q_0$ implies substrate $C^*$-Frobenius positivity](#conj:wenzl-positivity-implies-aether-positivity). Closing that bridge conjecture makes the substrate axiom derived from Wenzl's classical result, discharging the OS-reflection-positivity-as-axiom assumption." },
  ],
});
