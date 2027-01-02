import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-qbeta-complex-volume",
  renamedFrom: ["conj:binding-qbeta-complex-volume"],
  title:
    "Reading: Complex-volume unification: binding $\\mathfrak{E}_{\\mathrm{bind}}$ and $\\beta$-decay $\\mathfrak{Q}_\\beta$ are $\\operatorname{Re}$/$\\operatorname{Im}$ of one $\\mathfrak{V}=E_0\\,\\mathrm{tr}_M((\\Pi_{\\text{free}}-\\mathbf{1})\\circ\\mathcal{M})$",
  lean: {
    // Primary Lean ref (schema `LeanRefSchema.ref` is a single string).
    // The two secondary formalisation artifacts —
    // `QOU.Mass.ComplexVolumeZeta4Partner.SingleFrakVAssembly` and
    // `QOU.QBeta.StageC.StageCSigma3Lift` — are named in the authorNotes below.
    ref: "qou:QOU.MassEndomorphism.ComplexVolumeMatch",
    validation: "not_checked",
  },
  uses: [
    "prop:categorical-mass-markov",
  ],
  cites: [
    "neumann-cspaper",
    "baseilhac-benedetti2007",
    "neumann-zagier1985",
    "kashaev1997",
    "askey1989qhermite",
    "ismail-masson1994",
    "terwilliger2001",
    "zhedanov1991",
  ],
  computation: {
    engine: "python",
    script:
      "computations/qbeta/qbeta_ck_sseries_operator_match_probe.py",
    witness:
      "computations/qbeta/qbeta-ck-sseries-operator-match.witness.json",
    status: "failed",
    // STAYS "failed", and that is the correct terminal state — do not "fix"
    // this one. It was "verified" until 2026-08-23 while its witness's own
    // `allPassed` was false; nothing had compared the two until
    // scripts/check-computation-status.py.
    //
    // The red assertion is `c2_gate`, and it is red ON PURPOSE. It asks whether
    // a scalar s-series in s = q-1 reproduces c_2 = -1. It does not, and that
    // IS the finding: u = b*hbar_q^2 is quadratic in t = q-1 near q = 1, so the
    // u-reversion is singular, R(q) is not analytic in u, and the c_k are not
    // scalar-q Taylor coefficients at all. Blocker 2 of
    // docs/audits/2026-06-16-hoefsmit-stage-b-attempt-verdict.md, whose verdict
    // is that "exact operator-level c_4..c_8 as constants do not exist".
    // Relaxing the gate would delete a recorded refutation.
    //
    // A trap this block set for me, recorded so it does not catch the next
    // reader. The witness committed 2026-06-16 carried c_2 = -8.006410058709255,
    // which matches the registry's c_2^even = -1049/144 - 5*sqrt(3)/12 to
    // FIFTEEN digits — an identification I was one commit from writing down.
    // It does not survive a re-run: a byte-identical producer now yields
    // -7.45876032789888, because free-neutron-decay.witness.json was regenerated
    // in 52c68267f2. Import-cone drift, invisible to a file-local diff of the
    // producer. A 9.8e-8 relative change in the input moved the output by 6.8%,
    // ~7e5 amplification — which is the audit's own blocker 3
    // (sigma(c_k) = sigma_R/u^k) measured rather than argued. An extraction
    // that amplifies input error by five orders of magnitude cannot identify a
    // constant, and a 15-digit coincidence is exactly what its noise looks like.
    //
    // SEPARATE CONCERN, not resolved here: this is a conjecture about
    // complex-volume unification of binding and Q_beta, and the witness it
    // cites is a c_k-extraction refutation. Whatever that witness reports, it
    // does not bear on the conjecture's claim. The citation looks wrong, but
    // choosing the right one is an authoring call, not a status fix.,
  },
  tags: ["reading", 
    "tier:keystone",
    "complex-volume",
    "chern-simons",
    "binding-energy",
    "beta-decay",
    "mass-endomorphism",
    "bar-parity",
    "unification",
    "fibre-level",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled from conjecture to remark by the Jan 1 one-rule sort (owner card tap 2027-01-01 20:19:14Z, \"Yes, all four\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMS9zJpGnE5J4dB2HqDkxk2X): its Lean class sets a measured-volume field equal to the fibre defect, so the Re/Im unification is an identification of measured quantities, a reading. The Re/Im algebra and the channel rotation are proved elsewhere. No number changed. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-b9cj-cj04-cj06/." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; EMPIRICAL-IN-STATEMENT.** `ComplexVolumeMatch` has free fields E0, trDefect and `measured_volume`, satisfied by measured := fibreDefect. Π_free and 𝓜 on a general confined knot are class-axiomatised, so the single-𝔙 claim cannot be stated with existing definitions. Its computation witness is (correctly) `failed`. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3):  [Lean classes: `ComplexVolumeMatch` / `SingleFrakVAssembly` / `StageCSigma3Lift`]\n\n hypotheses ([Lean](#rem:binding-qbeta-complex-volume),\n  `QOU.MassEndomorphism.ComplexVolumeUnification`, 0 sorries).\n\nare carried by\nthe class `QOU.QBeta.PhiBSArgumentIdentification.SDeformedVolumeChannel`.\n\nthree statements are derived unconditionally from the two classes\n(`phase_eq_im_deformed_volume`, `phiB_eq_cs_phase`,\n`exists_cs_vanishing`): the\n\nThe measured values live in the probe witness, never in the\nLean, and the individual\n\n\n(witness `qbeta-ck-sseries-operator-match`). Two\n\nFormalised\nin [`QOU.MassEndomorphism`](binding-qbeta-complex-volume.lean):\n`invol_descent` (one ring identity $\\Rightarrow$ both parity identities)\nand `recurrence_invol_descent` (a three-term $\\mathfrak{V}$-recurrence with\na bar-even multiplier $c$, $\\sigma c = c$, yields the binding and\n$\\mathfrak{Q}_\\beta$ recurrences at once — the `c_k`-ladder mechanism). The\n\n`eigencolumn_eq_overlap` proves generically that any\n\nis carried as the conjecture\nclass `ChannelLeonardDuality`.\n\nis carried as the\nconjecture class `AWDeformationPath`, whose two-channel descent\n`channel_ladders` is derived from `recurrence_invol_descent`.\n\nwith `chM_eigencolumn_iff` identifying the eigencolumns of $L + R$ with the\n\nmeasured exactly (witness `qbeta-c3even-exact-sseries`), the decisive" },
    {
      kind: "refined-framing",
      date: "2026-07-06",
      body: "**Stage-C Casoratian kill-test.** The single-recurrence holomorphic tie hypothesis (that one Askey-Wilson recurrence carries both the even and odd ladders) forces a constant sign on the rung Casoratian. A categorical $\\sigma_3$-lift must provide genuine level-4 rungs that respect this sign constraint, as codified by `QOU.QBeta.StageC.StageCSigma3Lift` (which refutes any lift yielding an incompatible Casoratian $W_3$).",
    },
    {
      kind: "refined-framing",
      date: "2026-07-06",
      body: "**Open single-$\\mathfrak{V}$ assembly constraint.** The assembly of the observable binding/Q_β into a single complex fibre object `frakV` is constrained by the $\\zeta_4$-partner relation. A candidate assembly must be $\\zeta_4$-faithful (supported entirely on the $\\pm i$ characters); a nonzero orbit sum or sign isotype falsifies it. This constraint is carried by `QOU.Mass.ComplexVolumeZeta4Partner.SingleFrakVAssembly`, advancing the formalization of the physical match gap.",
    },
    {
      kind: "refined-framing",
      date: "2026-06-16",
      body: "**The unification is definitional + proved; only the physical match is conjectural.** Define `$\\mathfrak{V}$ = E₀·tr_M((Π_free−1)∘𝓜) ∈ ℂ` on any confined knot K — **categorically, no braid words**. `𝓜 ∈ End_𝐂(X_K)` is the mass endomorphism, `tr_M` the categorical Markov trace (per §7a, NOT the fibre functor τ), `Π_free` the idempotent projector onto the factorized sub-object (constituents un-linked; same R-matrix, inter-constituent confining crossings dropped). The 'free' value is `tr_M(Π_free∘𝓜)`, the 'confined' value `tr_M(𝓜)`; their difference = the projection defect (no overloaded Δ, no word notation, no new trace symbol). 'Knot' not 'atom' (nucleus is one instance). `$\\mathfrak{E}$_bind := Re $\\mathfrak{V}$`, `$\\mathfrak{Q}$_β := Im $\\mathfrak{V}$`; then `$\\mathfrak{E}$_bind + i·$\\mathfrak{Q}$_β = $\\mathfrak{V}$` is a **theorem** (`QOU.MassEndomorphism.complex_volume_unification`, via `Complex.re_add_im`, sorry-free). The open content (the `ComplexVolumeMatch` class) is that the *measured* binding and $\\mathfrak{Q}$_β equal these definitional Re/Im at one normalisation. **Fibre-level caveat:** `Im(q₀)=0` at the archimedean level — the complex structure is fibre-level; `$\\mathfrak{E}$_bind, $\\mathfrak{Q}$_β` are real observable shadows (real-q Vol channel vs root-of-unity CS channel), exactly as `Vol` and `CS` are separately real. **Compute corroboration (this PR):** the bar-even net-route gives precision-ladder `c₂≈−8`, the bar-odd tr_M brane-tower gives `c₂=−1` — two real components of one complex c₂ ([Stage B verdict](../../../docs/audits/2026-06-16-hoefsmit-stage-b-attempt-verdict.md)).",
    },
    {
      kind: "note",
      date: "2026-06-16",
      body: "**Story/structure follow-up (owner-flagged).** This collapses the mass-binding and β-decay chapters into one derivation (compute `$\\mathfrak{V}$(K)` once; Re = every binding, Im = every Q-value). A chapter/section reorg + one-voice pass is warranted so the paper tells the single complex-volume story rather than two disjoint ones — tracked as a follow-up, not done in this PR.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): See the\ncompanion remarks\n[The channel rotation in the Askey scheme: same eigenfunctions rotated, different measures](#rem:channel-rotation-askey-lit) and\n[Bound $\\leftrightarrow$ free as a character-variety path: the deformation reading of $\\mathfrak{V}$](#rem:complex-volume-character-variety-path)." },
  ],
});
