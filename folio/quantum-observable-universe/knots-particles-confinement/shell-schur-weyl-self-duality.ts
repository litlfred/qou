import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-schur-weyl-self-duality",
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "Lean: shell_schur_weyl_self_duality constructs $\\#$ on the Hecke algebra from the generator identities (hash, via Hecke.lift), proves $\\# \\circ \\# = \\mathrm{id}$ (hash_hash) and the fixed-point criterion. That $\\#$ sends $e_\\lambda$ to $e_{\\lambda^*}$ is cited and is the explicit hypothesis hcited; it is not formalised. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  uses: [
    "def:stable-atom",
    "def:quantum-su2",
    "thm:jones-markov-trace",
  ],
  title:
    "Schur-Weyl justification of shell-operator self-duality",
  lean: { ref: "qou:QOU.BraidKnot.ShellSchurWeylSelfDuality.shell_schur_weyl_self_duality",
    validation: "not_checked",
  },
  cites: [
    "kassel1995",
    "mathas1999",
    "dipper-james1986",
  ],
  tags: [
    "schur-weyl",
    "representation-duality",
    "shell-closure",
    "conjugate-partition",
    "self-duality",
    "quantum-group",
    "sigma-shell",
  ],
});
