import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gb-spectral-sequence",
  title:
    "Length-filtration spectral sequence of the Hochschild complex of $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.BraidKnot.gb_spectral_sequence_full",
    validation: "leanok",
  },
  uses: ["def:hecke-normal-form", "prop:hecke-separable-quantum-integers"],
  cites: ["geckpfeiffer2000", "weibel1994", "humphreys1990", "lux-szoke2003", "lux-pahlings2010"],
  tags: [
    "spectral-sequence",
    "cohomology",
    "hochschild",
    "coxeter-length",
    "nil-coxeter",
    "e-infinity",
    "convergence",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The split case is stated over a commutative ring, as it was already proved in Lean (`hecke_split_abutment`); the text assumed a field. Bean qou-aq30." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` is `QOU.BraidKnot.gb_spectral_sequence_full` (`lean/BraidKnotOctonion/GBSpectralSequenceSplit.lean`): `gb_spectral_sequence_converges` together with the last sentence of part (3). For any commutative ring $R$ and unit $q$, if $H_n(R, q)$ is a product of endomorphism algebras of free modules of finite rank, every Hochschild cocycle of positive degree is a coboundary, the late pages are zero there, and $HH^0$ is the centre, free of rank the number of partitions of $n$. The rank of the centre needs only that $q$ is a unit (`HeckeSpecialization.centreEquiv`). `provedIn` and `tracking` removed. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only.",
    },
    {
      kind: "status",
      date: "2026-12-21",
      body: "lean.ref is QOU.BraidKnot.gb_spectral_sequence_converges (GBSpectralSequenceConvergence.lean): the former gb_spectral_sequence_length, plus the pages E_{r+1} = Z_{r+1}/(B_r + Z_r) of any filtered cochain complex with E_{r+2} = H(E_{r+1}), d o d = 0 for H_{n+1}(R, q), convergence E_{r+1}^{p,k} = F^p HH^k / F^{p+1} HH^k for r >= (k+2)N, and HH^0 = centre. Quotient-free, like the first page. Only the vanishing of HH^k (k >= 1) for a separable algebra stays cited. Bean qou-qek8.",
    },
    {
      kind: "status",
      date: "2026-12-20",
      body: "Owner card 2026-12-20 (cmsg_01H9cBvdoT3vcjHkS7QAyTqgAyAm2tS1knoN5csJWGWa6T, \"Promote the first-page remark back into the proposition?\"), option verbatim \"Promote it, cite Weibel\"; owner verbatim \"Formalize\". Part (2) is the first page, E_1^{p,k} = HH^k(gr_L H_n)_p with gr_L H_n the nil-Coxeter algebra; former part (2) is now part (3). lean.ref is QOU.BraidKnot.gb_spectral_sequence_length (GBSpectralSequenceDSquared.lean), the conjunction of gb_spectral_sequence_filtration (part (1) and part (3)'s window and page bound) and FirstPage.PermLength.perm_hecke_e1_eq_hh_nilCoxeter_full (part (2), every n; Lean indexes H_{n+1} with S_{n+1}). Supporting files: GBSpectralSequenceFirstPage (proj_coordDiff, d_0 = d_NC), GBSpectralSequenceHecke (top-length part of the Hecke table is nil-Coxeter), GBSpectralSequenceHeckeExists (Hecke constants exist and are unique), GBSpectralSequencePerm (S_{n+1} via inversions), GBSpectralSequenceE1 (E_1 = H(E_0), Weibel 5.4), GBSpectralSequenceDSquared (d o d = 0, associativity). The superseded remark rem:gb-spectral-sequence-first-page and this block's previous wording are in fsh-guts. Bean qou-6ks0.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner card 2026-12-11 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1Kv2dogmNFURo64rUKqsQa), verbatim: \"Formalise part 1, cite Weibel\" / \"Prove the filtration part in Lean for any filtered algebra and cite Weibel §5.5 for existence and convergence; dependents stay proved.\" lean.ref is now QOU.BraidKnot.gb_spectral_sequence_filtration (QOU/BraidsAndKnots/GBSpectralSequenceFiltration.lean): multiplicativity of a filtration generated in degree one, preservation of F^p by the Hochschild coboundary over any multiplicatively filtered R-algebra, and the part (2) weight window and page bound (from NonKoszulLengthFiltrationStabilization). Existence and convergence of the spectral sequence, d o d = 0 and the separable vanishing are provedIn weibel1994 (Lean bean qou-qek8). The former part (2), E_1 = HH of the nil-Coxeter algebra, is neither formalised nor proved by the citation and moved to rem:gb-spectral-sequence-first-page (bean qou-6ks0). The dependents cor:hecke-length-limit-page-vanishing and prop:spectral-sequence-collapse use only the existence and convergence of the sequence, so they are unaffected. The legacy class GBSpectralSequence and its projection gb_spectral_sequence remain in GBSpectralSequence.lean and are no longer the lean.ref. Bean qou-liep.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "Superseded 2026-12-11 (see the status note above). The Lean declaration gb_spectral_sequence returns $d \\circ d = 0$ as a field of the structure it assumes; the length filtration on Hochschild cochains, its compatibility with $d$ and the page statements are not formalised.",
    },
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the n = 3 example is computed by `computations/probes/gb_spectral_sequence_h3_probe.py`." },
    { kind: "note", date: "2026-12-04", body: "The n = 2, 3, 4 example is computed exactly over Q(q) by `computations/probes/gb_spectral_sequence_generic_exact_probe.py` (python-flint; result in `gb-spectral-sequence-generic-exact.result.json`). At n = 4 in cochain degree 2 the rational rank is pinned by the forcing argument; a direct rational rank was not computed. Audit: docs/audits/2026-12-04-gg-gap-gb-ss-and-bounds.md." },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "**Rewritten on the Coxeter length filtration (owner, 2026-11-20, bean `qou-6qbv`).** The previous statement used the confinement filtration $J^\\bullet$ and a rewriting map $d_H + d_F + d_{YB}$, and claimed $E_\\infty \\Rightarrow \\mathrm{gr}\\,H_n$. Three defects, all measured: the rewriting map is not a differential (`QOU.BraidKnot.GBRewriteDifferential`, sorry-free); the confinement filtration is not preserved by the Hochschild differential ($J^1 J^1 = J^1 \\neq 0 = J^2$ at $n = 3$, 1020 violating entries); and the abutment of the Hochschild complex is $HH^*(H_n, H_n)$, of rank 3 at $n = 3$, not $\\mathrm{gr}\\,H_n$ of rank 6 (`computations/probes/gb_spectral_sequence_h3_probe.py`). Also dropped, not replaced: the claim that $\\mathrm{tr}_M$ is a $d$-closed $0$-cochain of $C^\\bullet(H_n, H_n)$ (it lies in $\\mathrm{Hom}_R(H_n, R)$, a $0$-cocycle with coefficients in the dual bimodule) and the pairing with the six-term mass, which this proposition does not establish. Downstream readings that need $E_2$ collapse are contradicted at $n = 3$ ($d_4 \\neq 0$). The Lean carrier `GBSpectralSequence` is an abstract class and does not formalise this statement.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): n = 2 = QOU.BraidKnot.LengthSpectralSequence.hecke2_lengthDerivation_no_lift; n = 3 degree-one row = ...H3.h3_degree_one_row; every n = lengthClass_dies_any_n" },
    { kind: "note", date: "2026-12-27", body: "Formal counterpart for n = 4 and for the degree-two row at n = 3 (the Example still calls these 'an exact computation'). Namespace `QOU.BraidKnot.LengthSpectralSequence`. `H4.h4_degree_one_row_pages` (`LengthSpectralSequenceH4Survival.lean`): over a domain with 2 invertible, h ≠ 0 and (h² + 2)(h² + 3)(h² + 4) ≠ 0, in cochain degree 1 the length class and the pair δ₁, δ₂ survive to E₂ and not to E₃, and ε survives to E₆ and not to E₇. That is the degree-one part of 'd₂ has rank 3, d₆ has rank 1'. `H4.h4_degree_one_row_dies_by_E7` (`LengthSpectralSequenceH4.lean`) is the half that says they die. `H4.h4_eps_survives_forever_iff` (`LengthSpectralSequenceH4SpecialQ.lean`): ε survives to E₇, equivalently to every page, iff (h² + 2)(h² + 3)(h² + 4) = 0. `H3.h3_degree_two_row` (`LengthSpectralSequenceH3Degree2.lean`): every degree-two cocycle of H₃ is α·tgtL + β·tgtD plus a coboundary, with tgtL and tgtD independent modulo coboundaries. Non-lifting lemmas: `H3H4.h3_length_obstruction_0`, `H3H4.h4_length_obstruction_0` and their siblings (`LengthSpectralSequenceH3H4Obstruction.lean`). Cochain degree 2 at n = 4 is not covered." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/gb-spectral-sequence-0.svg", blockIndex: 0, hash: "b5be1802e092" },
    { mime: "image/svg+xml", url: "rendered/gb-spectral-sequence-1.svg", blockIndex: 1, hash: "c1785a6bc12f" },
  ],

});
