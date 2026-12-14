import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:deuteron-binding-dressing-proton-net",
  lean: {
    ref: "qou:QOU.MassTheory.NucleonCharacterChannels.markov_trace_neutron_sub_proton",
    validation: "not_checked",
  },
  title:
    "The neutron–proton trace difference is the proton's trivial channel times $-h/q$",
  uses: [
    "def:borromean-quark",
    "prop:neutron-qvalue-symbolic",
    "def:bar-involution",
  ],
  proofs: ["prf:deuteron-binding-dressing-proton-net"],
  authorNotes: [
    { kind: "status", date: "2026-11-25", body: "**Magnitude match withdrawn (owner ruling 2026-11-25, bean `qou-xj4p`).** The +0.29 % agreement (earlier quoted as +0.12 %) held only for the superseded grouped confinement word under the excised Markov convention C; on the ruled inputs the dressed raw difference misses by −75.2 %. The raw trace difference carries the per-nucleon self-trace `tr_free`. The corpus binding law `E_0·log(tr_free/tr_atom)` (`computations/binding_log_free_energy.py`) places the deuteron +27.4 % above AME2020 when evaluated on the single-crossing interface letter of `atom_braid_word_3A`. That letter is superseded by the 2026-11-15 owner ruling (γγ rule covers bond letters; `docs/audits/2026-11-15-gg-rule-rescopes-old-letter-binding.md`), so the +27.4 % is a record on a superseded word, not a current prediction. The exact identities stand. Record: `docs/audits/2026-07-04-deuteron-dressing-is-proton-net.md`, section 2026-11-25." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The identities are exact and formalized in `QOU.Mass.DeuteronBindingDressing`." },
    {
      kind: "status",
      date: "2026-11-20",
      body:
        "**Magnitude comparison WITHDRAWN; the algebra is untouched.** The " +
        "$+0.12\\%$ agreement with AME2020 recorded in the 2026-07-04 note " +
        "below, and the $+11.99\\%$ undressed figure, were computed from a " +
        "$\\Delta\\mathrm{tr}$ built on the **pre-2026-09-05 atom word**. " +
        "That word buckets the $B_3$ confinement letters by generator, " +
        "realising $\\sigma_0^3\\sigma_1^{-3}$; since $\\sigma_0$ and " +
        "$\\sigma_1$ do not commute it is a different element of $H_3(q)$ " +
        "from the interleaved $\\beta_{\\mathrm{Bor}}$ the construction " +
        "names — 82% away at $q_0$, where the interleaved word matches the " +
        "Lean closed form to $5\\times 10^{-60}$ (owner ruling 2026-09-05, " +
        "commit `7db032fb48`, bean `qou-hu1f`). On the canonical word " +
        "$\\Delta\\mathrm{tr}$ for the deuteron is $4.047\\times$ " +
        "smaller ($0.59517 \\to 0.14705$), and the live chain no longer " +
        "supports a sub-percent agreement. The replacement figure is " +
        "deliberately NOT asserted: the producer witness is refreshed and " +
        "self-consistent (`tr_m_atom_via_transfer` cross-checks " +
        "$\\mathrm{tr}_M^{\\mathrm{atom}}(D)$ against the independent " +
        "Hoefsmit witness and passes; 16 witnesses carry the live value), " +
        "but whether the dressing has any magnitude content on the " +
        "canonical word is a re-derivation, not a renumbering. The " +
        "`grouped` intra-order path still reproduces the old word, so the " +
        "superseded number stays reachable. The exact identities and their " +
        "Lean are unaffected — they are stated for ANY " +
        "$\\Delta\\mathrm{tr}$.",
    },
    {
      kind: "status",
      date: "2026-07-04",
      body:
        "**Algebra Lean-formalized (conditional on `def:borromean-quark`); " +
        "magnitude observation-tier, NOT wired.** The identities " +
        "$\\Delta(\\mathrm{net}) = -h\\,\\mathrm{net}(p)$, " +
        "$\\mathfrak{Q}_\\beta = \\mathfrak{E}_0\\,h\\,\\mathrm{net}(p)$ and " +
        "$\\mathfrak{E}_0\\,\\mathrm{net}(p)\\,\\Delta\\mathrm{tr} = " +
        "\\mathfrak{Q}_\\beta\\,\\Delta\\mathrm{tr}/h$ are exact in the field " +
        "(`QOU.Mass.DeuteronBindingDressing`, three theorems, `ring`/" +
        "`field_simp`). The physical identification $B_D \\approx$ AME " +
        "($+0.12\\%$) is a near-match conditional on the same " +
        "`def:borromean-quark` the $Q$-value already assumes — recorded " +
        "tiered, not a wired binding law (the $\\Delta_\\lambda$ gate " +
        "stands). Lean not machine-verified locally (Mathlib cache " +
        "unavailable in sandbox); CI confirms.",
    },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "Lean sibling: archimedean specialisation over $\\mathbb{R}$ " +
        "(AGENTS.md §7c). The $\\mathbb{R}$ is inherited from the " +
        "`BorromeanQuark` class (`QOU.ParticleInteractions." +
        "neutron_qvalue_symbolic`) and is load-bearing **here**, not just " +
        "upstream: the $Q$-value ansatz is stated with an absolute value, " +
        "$\\mathfrak{Q}_\\beta = |\\Delta(\\mathrm{net})| \\cdot " +
        "\\mathfrak{E}_0$, and `qbeta_eq_E0_h_net_p` discharges it via " +
        "`abs_of_nonpos` using the class's substrate-regime *order* " +
        "hypotheses $0 < h$ and $h < 2$ (which give " +
        "$\\mathrm{net}(p) = 1 - h/2 > 0$). Strip the order and the " +
        "$|\\cdot|$ cannot be resolved, so the theorem does not survive to " +
        "a generic `CommRing`. Two further constructs need at least a " +
        "field: `binding_dressing_eq_qbeta_over_h` divides by $h$ " +
        "(`field_simp`, $h \\neq 0$), and $\\mathfrak{E}_0 = m_e/(q(q-1))$ " +
        "divides by $q(q-1)$. What *is* pre-archimedean is the first " +
        "identity, $\\Delta(\\mathrm{net}) = -h\\,\\mathrm{net}(p)$ " +
        "(`delta_net_eq_neg_h_net_p`), proved by `ring` alone with no " +
        "order and no division — it would restate verbatim over any " +
        "commutative ring carrying $h$, and it is the structural content " +
        "the block actually claims (dressing $\\leftrightarrow$ " +
        "$Q$-value separated by the single Hecke factor $h$).",
    },
  ],
  tags: [
    "binding",
    "deuteron",
    "bar-parity",
    "q-value",
    "conditional",
    "observation-tier",
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/probe_d_dressing_is_proton_net.py",
    witness: "computations/probes/probe-d-dressing-is-proton-net.witness.json",
    // "failed", not "verified": the witness's binding_candidate_subpercent
    // assertion does not hold on the canonical (interleaved Borromean) atom
    // word. The EXACT identities are unaffected and remain Lean-formalized —
    // this field reports the state of the cited computation, not of the
    // proposition. See the 2026-11-20 author note.
    status: "failed",
  },
});
