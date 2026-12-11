import { definition } from "../../schema/builders";

export default definition({
  label: "def:hyperbolic-coordinate-o",
  title: "The hyperbolic coordinate $o$ of the aether deformation parameter",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.hyperbolicCoordinate" },
  uses: ["def:aether-parameter", "prop:aether-parameter-formal-group"],
  defines: ["hyperbolic-coordinate"],
  tags: ["deformation", "formal-group", "classical-limit", "bar-odd"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-06",
      body: "Owner consent 2026-12-06 for a docs-only definition block and notation row. Audit: `docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md` (gaps G1 to G3); exact check `computations/probes/fgl/fgl_coordinate_audit_probe.py`. Lean: `QOU.QuantumObservableUniverses.hyperbolicCoordinate_*` (sorry-free, lean-direct, axioms propext/Classical.choice/Quot.sound only). No value moves; nothing here is claimed Derived. The reading of the neutron weak-vertex factor as a Doppler factor is the content of PR 12509 and is cited, not proved, here.",
    },
  ],
});
