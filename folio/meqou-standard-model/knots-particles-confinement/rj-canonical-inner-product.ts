import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rj-canonical-inner-product",
  title:
    "Canonical bilinear form on $R(H_r(q))$ via Schur orthogonality",
  tags: [
    "rosso-jones",
    "representation-ring",
    "inner-product",
    "schur-orthogonality",
    "quantum-dimension",
    "markov-trace",
    "uniqueness",
  ],
  lean: {
    ref: "qou:QOU.SchurWeyl.RossoJonesForm.canonical_bilinear_form",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form", "meqou-geometry-and-mass:prop:cohomological-embedding",
  ],
  cites: [
    "rosso-jones1993",
    "wenzl1988",
    "jones1987",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "Proved instead of cited (`qou-q425`). `QOU.SchurWeyl.RossoJonesForm.canonical_bilinear_form` " +
        "(`BraidKnotOctonion/RossoJonesForm.lean`) states the three parts for every $r = n + 1$, except the topological identifications (the full twist, the closure of $\\gamma^s$, the Jones polynomial as a link invariant); the Adams-operation reading of the signs is QOU.SchurWeyl.PowerSumHooks.powerSum_eq_hooks, over every commutative ring. The three parts hold over a field of " +
        "characteristic zero with $q \\neq 0$ not a root of unity: existence and uniqueness of the Markov trace at " +
        "$z = q^3/(q^2+1) = q^2/[2]_q$; $[2]_q^r\\,\\mathrm{tr}_M = \\sum_\\lambda d_\\lambda \\chi_\\lambda$; the values " +
        "$d_\\lambda \\delta_{\\lambda\\mu}$ for any choice of minimal idempotents; the radical; that diagonality with the value " +
        "at $1$ leaves the form undetermined once there are two classes with at most two rows; the full twist scalar; and for " +
        "$\\gcd(r, s) = 1$ the signed hook sum, its closed form and the Jones polynomial of $\\tau(r, s)$ at $t = q^{-2}$ in " +
        "closed form. The statement is in the representation ring itself; the tensor-model theorem of the next note " +
        "stays as a second proof of (iii). Rosso--Jones, Wenzl and Jones stay in `cites` as the original sources.",
    },
    { kind: "status", date: "2026-12-22", body: "General $r$ now formalised in the tensor model $V^{\\otimes r}$ (work item qou-rxun): `rj_canonical_inner_product_general` (BraidKnotOctonion/RossoJonesTwoRow.lean) proves (i) that the quantum trace of every weight-preserving operator commuting with $E$ splits over the two-row standard modules $W_{r,j} = \\ker E \\cap V_{r-j}$, $2j \\le r$, with weight $q^r [r - 2j + 1]_q$, so only classes with at most two rows occur; and (iii) the Rosso--Jones formula for every coprime $(r, s)$ (`rossoJones_of_coprime`; its form for every Markov trace with $z = q^2/[2]_q$ is `markov_rossoJones`). The identification of $W_{r,j}$ with the Specht module of $(r - j, j)$ is proved in BraidKnotOctonion/RossoJonesSpecht.lean: the raising operator and strand braidings of the tensor model are those of the $\\mathfrak{gl}_2$ Jimbo model (`Em_eq_raiseOp`, `S_eq_strandBraid`), extension by zero maps $W_{r,j}$ onto the highest-weight space of weight $(j, r - j)$ (`wmodEquiv`), and `wmod_equiv_specht` gives $W_{r,j} \\cong S_{(r-j,j)}$ as $H_r(q)$-modules over a field of characteristic $0$ with $q$ not a root of unity, from `QuantumGL.exists_hwSpace_equiv_specht`. Axioms: propext, Classical.choice, Quot.sound only." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation regression guard (`qou-x60n`): `2026-08-29-rosso-jones-index-set-probe.lean` proves universally quantifying `partitions_of_r : Finset P` collapsed `jonesPoly` to zero at `∅` and verifies the data-carried repair.",
      see: "docs/audits/2026-08-29-rosso-jones-index-set-probe.lean",
    },
    {
      kind: "note",
      date: "2026-10-10",
      body:
        "Until 2026-10-10 this proposition used the excised convention-C parameter $z = (q^{1/2} + q^{-1/2})^{-1}$, with values in $\\mathbb{Q}(q^{1/2})$, half-integer $q$-integers and the quantum dimension $\\prod [h(\\Box)]_q/[h'(\\Box)]_q$; under that convention the form had no radical. The same revision corrected two statements. Part (iii) previously read $J(\\tau(r,s)) = \\sum_{\\lambda \\vdash r} d_\\lambda(q)\\, q^{c_\\lambda s}$: that sum runs over all partitions rather than the hooks, omits the Adams-operation signs, and uses the exponent $c_\\lambda s$ in place of $2 c_\\lambda s / r$. In exact arithmetic over $\\mathbb{Q}(q)$ it agrees with the directly computed trace only for $r = 2$ with $s$ even, that is, for two-component torus links, while the formula above agrees for every coprime pair tested ($r = 2, 3, 4$). Part (ii) previously asserted that every diagonal form compatible with $\\mathrm{tr}_M(1) = 1$ is a scalar multiple of $\\langle -, - \\rangle_{\\mathrm{RJ}}$, which is false as stated; the uniqueness is that of the Markov trace.",
    },
    {
      kind: "status",
      date: "2026-10-10",
      body:
        "**Lean status on 2026-10-10.** `QOU/MassTheory/rj_canonical_inner_product.lean` " +
        "no longer carries the self-assuming `HeckeRepRingContext` (its fields " +
        "`claim_unique_up_to_scalar`, false, and `jonesPoly_eq_eval`, the convention-C sum, were " +
        "projected out as theorems). Proved over a generic field: `z = q^2/[2] = z_D`; the " +
        "hook-content dimensions `d_(r) = [r+1]` and `d_(m,1) = [m]`; part (iii) at `r = 2` for " +
        "every `s`, computed in `H_2(q)` (`h2Trace_rossoJones`); and the refutation of the old " +
        "part (ii) at `r = 2` (`old_form_ii_false_r2`). Part (iii) at `r = 3` for every `s` is " +
        "computed in `H_3(q)` from the Hecke, braid and Markov relations (`h3Trace_rossoJones`, " +
        "`h3Trace_rossoJones_coprime`, `h3_markov_rossoJones`), and Markov uniqueness on `H_3` is " +
        "proved (`H3.markov3_unique_adjoin`). Part (iii) at `r = 4` for every `s` and every " +
        "Markov trace is in `QOU/MassTheory/RossoJonesH4.lean` (`h4_markov_rossoJones`): " +
        "`[2]^4 tr((s1 s2 s3)^s) = [5] q^(3s) + [3] q^s chi4(s) + chi2(s)`, `chi4 = 3` if `4 | s` " +
        "else `-1`, `chi2 = 2` if `2 | s` else `0`; for odd `s` this is `[5] q^(3s) - [3] q^s`. " +
        "Markov uniqueness holds for every `r` (`HeckeTemperleyLieb/JonesNormalForm.lean`), and " +
        "`HeckeTemperleyLieb/MarkovTransfer.lean` shows the torus-braid trace is the same in every " +
        "Hecke-family algebra, so a closed form at a given `r` needs one model with a Markov " +
        "trace. Part (iii) for general `r` is proved since 2026-12-22 (note above); it was also checked in " +
        "exact arithmetic for `r = 2, 3, 4` by `computations/probes/rj_inner_product_conventionD_torus_probe.py`. " +
        "Bean `qou-q425`.",
    },
  ],
});
