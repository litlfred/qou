import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-bridge-ribbon-trace",
  of: "prop:wenzl-bridge-ribbon-trace",
  title: "Proof that the ribbon trace of a Hecke-type braiding is the Markov trace",
  uses: ["prop:wenzl-bridge-ribbon-trace", "prop:wenzl-bridge-jimbo-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Lean (bean qou-11n7): the Hecke action is `heckeRep` (relations `gens_quadratic`, `gens_braid` via `cross_braid` and Mathlib's `yang_baxter'`, `gens_comm`); the tower argument is `tower_markov`; the ribbon inputs are `ptrR_whiskerRight_comp`, `trR_ptrR`, `trR_comp_comm` and `ptrR_braiding` from MathlibExt; uniqueness is `HeckeCoset.markovTrace_unique`. Assembled in `wenzl_bridge_ribbon_trace`. In Lean the tower is $((\\mathbf 1 \\otimes A) \\otimes A) \\cdots \\otimes A$, isomorphic to $A^{\\otimes(n+1)}$." },
  ],
});
