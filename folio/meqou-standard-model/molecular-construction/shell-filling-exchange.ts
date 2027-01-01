import { proposition } from "../../schema/builders";

/**
 * Exchange lemma for the one-electron-per-site assignment: aufbau and Hund
 * follow from cost separation and a pairing gap.
 */
export default proposition({
  label: "prop:shell-filling-exchange",
  lean: { ref: "qou:QOU.Molecular.ShellFillingExchange.shell_filling_exchange", validation: "leanok" },
  title: "Aufbau and Hund follow from cost separation and a pairing gap",
  uses: [
    "prop:shell-filling-rule",
    "conj:shell-filling-cost-separation",
    "conj:shell-filling-pairing-gap",
  ],
  tags: ["aufbau", "hund", "shell-filling", "exchange-argument", "electron-configuration"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Proved in QOU/Observations/ShellFillingExchange.lean over an ordered commutative ring (ring-first, no division, no Matrix): shell_filling_exchange bundles full_of_cheaper (exchange lemma), inner_full (aufbau under CostSeparation), singles_before_pairs (Hund under PairingGap). 0 sorry; axioms propext, Classical.choice, Quot.sound. CostSeparation and PairingGap are Prop hypotheses, never instances; whether the Phi_1 costs satisfy them is conj:shell-filling-cost-separation and conj:shell-filling-pairing-gap (owner tap 2026-12-15, 'Shell filling as conjectures').",
    },
  ],
});
