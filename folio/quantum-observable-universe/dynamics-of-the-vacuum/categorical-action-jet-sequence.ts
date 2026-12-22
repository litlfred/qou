import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-action-jet-sequence",
  title: "The truncated action changes by the trace on each new jet piece",
  lean: { ref: "qou:QOU.DynamicsOfTheVacuum.ActionJet.categorical_action_jet_sequence" },
  uses: ["def:truncated-action"],
  tags: ["action", "trace", "jet", "additivity"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (sibling `.lean`, no sorry): `categorical_action_jet_sequence` proves the statement in a preadditive braided monoidal category with biadditive ⊗: the new jet piece is dualizable in the Karoubi envelope, the truncated actions differ by its trace, and the sequence is constant from J₀ on iff those traces vanish. The envelope's monoidal structure is `MathlibExt/CategoryTheory/KaroubiMonoidal.lean`, the trace is `PairingTrace.lean`. `trace_blockTri` keeps the module model over a commutative ring." },
  ],
});
