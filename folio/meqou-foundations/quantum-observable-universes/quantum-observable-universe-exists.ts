import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-observable-universe-exists",
  title: "Existence of a quantum observable universe",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.Transmutation.comodule_universe_noether",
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
    "def:universal-frame",
    "def:fundamental-object",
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
    { kind: "status", date: "2026-12-29", body: "The Lean theorem is about the structure NoetherUniverse, whose strand has N0, N1 and N2 as fields, after the owner card tap 18:37:41Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMWV9ZfUDJHbxMfV2XuX3VNX), \"Finish the Lean first\"." },
    { kind: "status", date: "2026-12-29", body: "Rests on thm:comodule-universe since axiom N1 speaks of each fundamental strand (owner card taps 18:17:00Z, \"Each fundamental strand\", and 18:18:45Z, \"Keep it\": the proof that a universe exists rests on quantum SU(2) and needs every q^n - 1 to be a unit). The finite model that stood here is prop:weight-model." },
  ],
});
