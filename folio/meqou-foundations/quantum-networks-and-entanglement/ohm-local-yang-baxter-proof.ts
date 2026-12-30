import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ohm-local-yang-baxter",
  of: "prop:ohm-local-yang-baxter",
  title: "Proof that Ohm's law solves the local Yang–Baxter equation",
  uses: ["prop:ohm-local-yang-baxter"],
  lean: { ref: "qou:MathlibExt.Electrical.BraidFamily.ohm_local_yang_baxter" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, sorry-free: `ohm_local_yang_baxter` (both sides as linear maps on triples; each of the three coordinates is a polynomial identity modulo x₂'·x₂'⁻¹ = 1, closed by `grind`)." },
  ],
});
