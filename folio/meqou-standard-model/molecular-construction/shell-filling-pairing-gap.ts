import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:shell-filling-pairing-gap",
  lean: { ref: "qou:QOU.Molecular.ShellFillingExchange.PairingGap", validation: "not_checked" },
  title: "Pairing two electrons in one valence orbital costs more than any unpaired valence site",
  tracking: ["qou-vs2i"],
  uses: ["prop:shell-filling-rule", "def:electron-shell-braid-capacity"],
  tags: ["hund", "shell-filling", "electron-configuration"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Sentence added: Hund's rule follows from a positive repulsion between equivalent orbitals when every two different ones repel alike (prop:hund-from-positive-repulsion). The conjecture itself is unchanged and stays open, because the site costs are not defined as such an energy. Audit docs/audits/2027-01-02-eigenphase-angle-hund-port-budget.md." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Open conjecture, tracked by bean qou-vs2i. Stated in Lean as the Prop PairingGap (no instance). With it, prop:shell-filling-exchange proves the Hund clause that ShellFillingRuleContext had carried as the hypothesis fields ground_singly_eq_max and singly_le_max. Expected mechanism, not derived: the repulsive ee crossing is paid only when two electron trefoils share an orbital.",
    },
  ],
});
