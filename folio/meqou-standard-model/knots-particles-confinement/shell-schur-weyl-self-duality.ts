import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-schur-weyl-self-duality",
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "`shell_schur_weyl_self_duality` proves the whole statement over any commutative ring in which q and 1 + q^2 + ... + q^(2(k-1)), 2 <= k <= n, are units: `hash_blockIdem` is $\\#(e_\\lambda) = e_{\\lambda^*}$, `linearIndependent_blockIdem` the linear independence. Its third part says that over a field, q not a root of unity, the hypothesis holds and the $e_\\lambda$ are the idempotents given by the explicit formula (`centralIdem`). Axioms propext, Classical.choice, Quot.sound." },
  ],
  uses: [
    "def:stable-atom",
    "meqou-foundations:def:quantum-su2",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks",
    "meqou-foundations:prop:hecke-semisimple-criterion",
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
