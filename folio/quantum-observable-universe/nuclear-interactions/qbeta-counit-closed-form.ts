import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-counit-closed-form",
  proofs: ["prf:qbeta-counit-closed-form"],
  lean: {
    ref: "qou:QOU.Nuclear.QbetaCounitClosedForm.qbeta_counit_closed_form",
    validation: "not_checked",
  },
  title:
    "Closed form of the counit $Q$-value $\\varepsilon(\\Delta)\\cdot\\mathfrak{E}_0$",
  uses: [
    "def:typed-crossing-operator",
    "rem:energy-scale-planck",
  ],
  tags: [
    "beta-decay",
    "q-value",
    "frobenius-counit",
    "markov-trace",
    "symbolic",
    "lean-verified",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "lean.ref repointed from Qbeta_closed (which took ε(Δ) as the closed-form value epsNPq) to Qbeta_closed_of_typed_crossings, which builds NF(p) = σ₀(σ₁ − h/2) and NF(n) = (σ₀ − h/2)(σ₁ − h) in the normal-form basis (linProd, nfProton, nfNeutron), computes Δ = NF(n) − NF(p) (nfDelta_eq), its coordinate sum h²/2 − h (coordSum_nfDelta) and its value in q (coordSum_nfDelta_eq_epsNPq), then multiplies by 𝔈₀ (Qbeta_closed). Lean docstrings no longer call ε a Frobenius counit. Open: the measured-Q percentages in the scope section of the statement block (owner call)." },
    { kind: "status", date: "2026-12-11", body: "lean.ref is main's QOU.Nuclear.QbetaCounitClosedForm.qbeta_counit_closed_form (qbeta-counit-closed-form.lean), which derives Delta from the typed-crossing products in any R-algebra (delta_eq), its coordinate sum h^2/2 - h (eps_delta), the Markov trace h^2/2 - h z (trace_delta) and the closed form (the old ref took epsilon(Delta) as a definition); the drain branch's coordinate-vector bundle was dropped in the merge with main, 2026-12-11. Invertibility of 2, q and q - 1 is stated (rule 2). The measured-Q-value percentages move to rem:qbeta-counit-descending-comparison (rule 3); the Lean docstring no longer calls epsilon a counit." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Formalized as `QOU.QBeta.CounitSigmaOne.h_eq_zero_of_image_one`." },
    {
      kind: "note",
      date: "2026-11-15",
      body: "Moved from prose: Scope-(a) throughout: none of this shows the $Q$-value wrong. It records which functional the construction evaluates, and that it is excluded by the canonical convention. See beans `qou-99qc` (the open decision), `qou-xzrj` (the residual), and `docs/audits/2026-08-26-qbeta-epsilon-is-inadmissible-under-convention-d.md`.",
    },
    {
      kind: "caveat",
      date: "2026-09-03",
      body:
        "**$\\Delta$ as written here does not name a unique element of " +
        "$H_3(q)$.** The statement opens *\"let $\\Delta = \\mathrm{NF}(n) " +
        "- \\mathrm{NF}(p)$ be the single-wrap normal-form difference of the " +
        "neutron and proton typed-crossing elements\"*, and the corpus " +
        "carries **six** constructions answering to that description, with " +
        "$\\mathrm{net}$ spread over $0.046$ — about a quarter of the " +
        "value $\\varepsilon(\\Delta) = h^2/2 - h$ that this block and the " +
        "whole $Q_\\beta$ ladder consume. Five are priced and one is struck: " +
        "the short model $\\Delta_S$ ($-0.187207194529$, the element whose " +
        "closed forms are the two asserted above); `build_nucleon_nf` at 9 " +
        "crossings ($-0.188290601471$); the `categorical-*-properties` " +
        "blocks *as stated* ($-0.2089$) — **not an element at all**, being " +
        "the difference of two quoted numbers at 5 and 4 significant " +
        "figures, so it has no word, no NF vector and no $\\mathrm{tr}_M$; " +
        "those blocks' own recipe *as constructed* ($-0.2137638$, excluded " +
        "scope-(b), exact Sturm count 0 on the octic); `build_atom_nf_exact` " +
        "at 11 interleaved crossings ($-0.227159711766$); and " +
        "`hecke_core`'s 11 gen-grouped crossings ($-0.233197711316$). The " +
        "last two carry the same multiset of typed crossings and differ only " +
        "in order, which is a genuine difference because $H_3(q)$ is not " +
        "commutative across generators. **Consumers must name which builder " +
        "they mean**; the two closed forms above hold for $\\Delta_S$ and " +
        "fail for the long models. Bean `qou-bg3w` (the open owner call on " +
        "which element the decay channel is about); measured in " +
        "`qbeta_delta_element_fork_pricing_probe.py`, " +
        "`qbeta_d1_categorical_candidates_probe.py` and " +
        "`qbeta_delta_net_four_values_probe.py`. Nothing above is a number " +
        "this changes — scope-(a), an identification caveat only.",
    },
    {
      kind: "note",
      date: "2026-09-03",
      body:
        "**Where the $\\Delta$ choice lands.** On $\\Delta_S$ the relation " +
        "$2\\alpha = \\varepsilon(\\Delta) - \\mathrm{tr}_M^z(\\Delta)$ " +
        "gives $\\alpha = (z-1)h/2$ identically, from the two closed forms " +
        "above — which is exactly the eigenphase axiomatised in " +
        "[`prop:q-beta-cos-resummation`](#prop:q-beta-cos-resummation), and " +
        "the functional form PR #6264 excluded exhaustively over the " +
        "admissible set $\\{q, z_D\\}$. On every long model the same " +
        "relation is quadratic in $z$ with $h = 0$ as its only real root, so " +
        "it is unavailable there. Either way $\\alpha$ is undetermined in " +
        "that form; what the choice decides is whether the corpus records " +
        "the axiom as derived-and-refuted or as unsupported. Recorded " +
        "because it is not stated in either bean.",
    },
  ],
});
