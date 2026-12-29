import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-observable-universe-exists",
  title: "Existence of a quantum observable universe",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.comodule_universe_full",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "def:quantum-universe",
    "thm:comodule-universe",
    "thm:aether-filtration",
    "prop:objects-with-duals",
    "prop:oq-su2-universal-frame",
    "prop:weight-model",
  ],
  proofs: ["prf:quantum-observable-universe-exists"],
  tags: [
    "existence",
    "quantum-observable-universe",
    "woronowicz",
  ],
  cites: [
    "woronowicz1988",
    "kassel1995",
    "chari1994guide",
    "majid1995",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Rests on thm:comodule-universe since axiom N1 speaks of each fundamental strand (owner card taps 18:17:00Z, \"Each fundamental strand\", and 18:18:45Z, \"Keep it\": the proof that a universe exists rests on quantum SU(2) and needs every q^n - 1 to be a unit). The finite model that stood here is prop:weight-model. In Lean the adjoint fields of the universe hold with the kernel of the volume form on V tensor V as adjoint object, which is Ad(V) of the new N1." },
  ],
});
