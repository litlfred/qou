import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:transcription-fibre-rank-two",
  title: "The transcription functor has rank two on the fundamental object",
  lean: { ref: "qou:QOU.MTower.SuqStatesUpstream.TranscriptionFibreRankTwo", validation: "validated" },
  uses: ["def:quantum-observable-universe"],
  tags: ["fibre-functor", "named-premise", "open-problem"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Named open premise. Owner card answer 2026-12-01 (relayed by the M_tower lead): \"Named open premise (Rec.)\": recorded, no content change elsewhere. Owner rule #10648: \"conditojnallyiy should be linked to conjeture/stmat/rmk in paper so people can easily see on what.\" F12m (epic qou-mfx2, PR #10643; memo docs/audits/2026-12-01-mtower-f12m-upstream-states.md). Lean `QOU/MassTheory/MTower/SuqStatesUpstream.lean`: class `TranscriptionFibreRankTwo`; `classical_dim_of_fibreRankTwo` (conditional); `volume_summand_one` (the volume constraint holds at state level for every δ); `classical_exterior_pins_two`; `fibreRankTwo_not_forced` (the Chebyshev state at δ = 3 satisfies the multiplicative axioms with rank 3). lean-direct exit 0, standard axioms only, no sorry. Literature for other ranks: Bichon 2003, monoidal equivalences between Rep O(SL_q(2)) and comodules of quantum groups of non-degenerate bilinear forms of every dimension n ≥ 2 (classification: sibling F12n)." },
  ],
});
