import { conjecture } from "../../schema/builders";

/**
 * Bridge A as one postulate (owner card 2026-12-14 "Add both, list them on the rows"): the
 * Hecke tower behind every Markov-trace row is the monodromy of a factorizable local system.
 * Axiomatised as a content-bearing Lean class with no instance for the aether.
 */
export default conjecture({
  label: "conj:bridge-a-factorizable-action",
  title: "Bridge A: the action's $n$-body sector is a factorizable local system on configuration space",
  lean: { ref: "qou:QOU.MassTheory.BridgeAAssembly.BridgeAFactorizableAction" },
  cites: ["kohno1987", "drinfeld1990", "deligne1970", "kassel1995", "jones1987"],
  uses: ["conj:hecke-monodromy-step-two"],
  tags: ["tier:keystone", "hecke-quadratic", "monodromy", "kz-connection", "axiom-class", "open-problem"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Tracked by bean qou-xp08: what proves, refutes or supersedes this conjecture. Audits docs/audits/2026-12-07-bridge-a-one-postulate.md, 2026-12-07-bridge-a-pair-local-residue.md, 2026-12-07-bridge-a-hecke-from-local-residue.md.",
    },
  ],
});
