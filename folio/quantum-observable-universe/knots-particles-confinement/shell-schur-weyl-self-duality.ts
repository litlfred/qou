import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-schur-weyl-self-duality",
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The second half is now over a commutative ring in which $[1]_q, \\dots, [n]_q$ are units, instead of a field with $q$ not a root of unity (bean qou-aq30): `hash_blockIdem`, from `hash_jm_mul` and `hash_unit`. The field case stays as part 3 of `shell_schur_weyl_self_duality`." },
    { kind: "status", date: "2026-12-23", body: "Nothing is cited any more. `shell_schur_weyl_self_duality` proves $\\#(e_\\lambda) = e_{\\lambda^*}$ (`hash_centralIdem`, from `QOU.BraidKnot.CentralIdempotentInvolution.IsHash.map_centralIdem`) and the linear independence of the $e_\\lambda$ over a field with $q \\neq 0$ not a root of unity; the hypothesis hcited is gone. Axioms propext, Classical.choice, Quot.sound. This supersedes the next note." },
    { kind: "caveat", date: "2026-12-08", body: "Lean: shell_schur_weyl_self_duality constructs $\\#$ on the Hecke algebra from the generator identities (hash, via Hecke.lift), proves $\\# \\circ \\# = \\mathrm{id}$ (hash_hash) and the fixed-point criterion. That $\\#$ sends $e_\\lambda$ to $e_{\\lambda^*}$ is cited and is the explicit hypothesis hcited; it is not formalised. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
  uses: [
    "def:stable-atom",
    "def:quantum-su2",
    "thm:jones-markov-trace",
    "thm:explicit-central-idempotent-cross-checks",
    "prop:hecke-separable-quantum-integers",
  ],
  title:
    "Schur-Weyl justification of shell-operator self-duality",
  lean: { ref: "qou:QOU.BraidKnot.ShellSchurWeylSelfDuality.shell_schur_weyl_self_duality",
    validation: "not_checked",
  },
  cites: [],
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
