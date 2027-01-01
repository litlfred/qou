import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:shell-filling-cost-separation",
  lean: { ref: "qou:QOU.Molecular.ShellFillingExchange.CostSeparation", validation: "not_checked" },
  title: "The $\\Phi_1$ site costs separate the inner shells from the valence shell",
  tracking: ["qou-vs2i"],
  uses: ["prop:shell-filling-rule", "def:electron-shell-braid-capacity", "prop:shell-schur-weyl-self-duality"],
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
      body: "Shells indexed by characters (owner, 2026-12-15: 'shell <--> characters'). Reason, not part of any proof: with the principal level n and capacity 2n^2 as the shell index, observed ground states from Z = 19 on (4s occupied while 3d is empty) contradict separation; indexed by characters (subshells, 2 dim chi sites each) 4s and 3d are different shells and the clash disappears. Lean: CostSeparation takes any preordered index set.",
    },
  ],
});
