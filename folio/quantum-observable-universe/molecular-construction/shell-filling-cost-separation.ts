import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:shell-filling-cost-separation",
  lean: { ref: "qou:QOU.Molecular.ShellFillingExchange.CostSeparation", validation: "not_checked" },
  title: "The $\\Phi_1$ site costs separate the inner shells from the valence shell",
  tracking: ["qou-vs2i"],
  uses: ["prop:shell-filling-rule", "def:electron-shell-braid-capacity"],
  tags: ["aufbau", "shell-filling", "electron-configuration"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Open conjecture, tracked by bean qou-vs2i. Stated in Lean as the Prop CostSeparation (no instance). With it, prop:shell-filling-exchange proves the aufbau clause that ShellFillingRuleContext had carried as the hypothesis field inner_shells_maximised.",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body: "Scope caution (not part of any proof): if the shell index is the principal level n with capacity 2n^2, the observed ground states of atoms from Z = 19 on (4s occupied while 3d is empty) are incompatible with separation, so the conjecture can hold at most with shells read in the fill (Madelung) order. Which indexing def:electron-shell-braid-capacity intends is for the owner to settle.",
    },
  ],
});
