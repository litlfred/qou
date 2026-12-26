import { proposition } from "../../schema/builders";

/**
 * The baryon octet: decomposition, weight table, and the one CONTENT-BEARING
 * result in the eightfold null-result family.
 *
 * Closes qou-wd07. Before this block the octet appeared only as a passing
 * paragraph inside borromean-decuplet-derivation ("Octet vs. decuplet"), with
 * no weight table and no p/n/Sigma/Lambda/Xi states anywhere in the chapter.
 *
 * THE POINT is not the table. The chapter's other three eightfold relations
 * are identities of their first-order ansatz and so discriminate among no
 * mechanisms:
 *
 *   - rem:meson-mass-splitting     GMO is an identity            -> content-FREE
 *   - rem:decuplet-equal-spacing   equal spacing is an identity  -> content-FREE
 *   - rem:u-spin-coleman-glashow   CG is an identity             -> content-FREE
 *   - rem:vector-meson-nonet       mixing is UNCONSTRAINED       -> content-BEARING
 *   - prop:baryon-octet-decomposition  weight map NON-INJECTIVE  -> content-BEARING
 *
 * The octet's weight diagram is degenerate (Lambda and Sigma^0 both at
 * (2I3, Y) = (0,0)) while the decuplet's is not. Hence NO function of the
 * weight alone separates them, so any weight-only mass formula predicts
 * m_Lambda = m_Sigma0 -- refuted by 77 MeV (~7%), two orders larger than the
 * 0.8% Coleman-Glashow residual. That is a scope-(b) structural exclusion
 * with the invariant PROVED (non-injectivity), not asserted.
 *
 * Machine-checked sorry-free in QOU/EightfoldWay/OctetWeightDegeneracy.lean;
 * #print axioms shows propext/Quot.sound only, no sorryAx.
 *
 * GUARDRAIL encoded in both .md and .lean: dim S^(2,1) = 2 (Hecke multiplicity
 * of the octet in V^x3) is NOT the Lambda/Sigma^0 degeneracy (two states over
 * one lattice point in ONE copy). Conflating them would make it look as though
 * the Hecke algebra already supplied the octet's missing label. It does not.
 *
 * ANTI-FITTING: nothing fitted, nothing wired. PDG masses are comparators.
 * Conditional on N=3 throughout, which the framework does not supply
 * (RowCapObstruction.lean proves the N=2 obstruction).
 *
 * PLACEMENT: last in sec:baryon-multiplets so every uses[] edge runs backward
 * (schur-weyl -> decuplet -> equal-spacing -> coleman-glashow -> here). Takes
 * the section 4 -> 5 blocks, inside the detangler 3-18 band.
 */
export default proposition({
  label: "prop:baryon-octet-decomposition",
  title: "The baryon octet and the degeneracy of its weight diagram",
  // The ref covers the whole statement: weights, collision, exclusion, projectors.
  lean: {
    ref: "qou:QOU.Eightfold.BaryonOctet.baryon_octet_decomposition",
  },
  // IMMEDIATE NEIGHBOURS ONLY (AGENTS.md: uses[] is not the transitive cone).
  // The first draft listed all five of schur-weyl / borromean-decuplet /
  // meson-mass-splitting / decuplet-equal-spacing / u-spin-coleman-glashow;
  // uses-editorial-hygiene scored that 5 edges / 4 redundant, because
  // rem:u-spin-coleman-glashow already reaches the other four:
  //   u-spin-coleman-glashow -> {borromean-decuplet, meson-mass-splitting,
  //                              decuplet-equal-spacing}
  //   borromean-decuplet     -> schur-weyl-eightfold
  // The .md still hyperlinks all five; a \hyperref is a cross-reference for
  // the reader, not a dependency edge, and the two are deliberately distinct.
  // rem:u-spin-coleman-glashow dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // cited only as a parallel example of another null result. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [],
  cites: ["gellmann1962"],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/sm8w_eightfold_clasp_diquark_gmo/sm8w_eightfold_clasp_diquark_gmo_probe.py",
    witness:
      "computations/probes/sm8w_eightfold_clasp_diquark_gmo/sm8w-eightfold-clasp-diquark-gmo.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s (strong hypercharge) throughout; values unchanged." },
    { kind: "status", date: "2026-12-23", body: "`QOU.Eightfold.BaryonOctet.baryon_octet_decomposition` has the whole statement: the weights of the $27$ words as the multiset $10 + 2 \\cdot 8 + 1$, the single collision, the exclusion, isospin, the relations of $H_3(q)$ for the two matrices, and the projector identities over any commutative ring in which $[2]_q$ is a unit. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): What is machine-checked about the weights starts from that table | machine-checked separately, on an explicit two-dimensional model of" },
    { kind: "note", date: "2026-12-07", body: "Statement fix (review ew.json, verdict disagree): the ref `weight_function_cannot_separate_lambda_sigma0` is immediate once the two weights are equal, and `octetWeights` is a literal list, so a Scope note now says the decomposition is cited Schur--Weyl duality at $N = 3$, the weight table comes from the narrative subtraction count, the Lean starts from that table, and the diquark identities are checked in `HyperbolicMesonClaspAndDiquarkSplit.lean` (now named in the proof). Proof: corrected the $(2,2)$ entry of $\\sigma_2$ from $q/(q^2+1)$ to $-1/(q(q^2+1))$ (the old matrix had trace $q$ and satisfied neither relation); the corrected matrix satisfies the braid relation with $\\sigma_1 = \\mathrm{diag}(-q^{-1}, q)$ and $(\\sigma - q)(\\sigma + q^{-1}) = 0$, and the stated traces ($q^{\\pm 2}$, ratio $q^6$, the $V^3$ difference) were rechecked in exact rationals at $q = 2, 3/2, 7/5$." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): and the difference is machine-checked\nin `QOU/EightfoldWay/OctetWeightDegeneracy.lean`:" },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Zero-parameter `H₃(q)` `S^{(2,1)}` diquark sub-projector split (`qou-8fw2`, `qou-pwz4`, `qou-8fl1`): `QOU/EightfoldWay/HyperbolicMesonClaspAndDiquarkSplit.lean` (`projDiquark_complete_orthogonal_idempotents`, `jm2_jm3_comm_and_diquark_split`, `trace_projDiquark_V_and_V3_split`) and `QOU/EightfoldWay/USpinColemanGlashowLambdaSigma.lean` (`eLambda_add_eSigma0`, `lambda_sigma0_trace_split_positive_of_gt_one`) prove that inside a single `S^{(2,1)}` module, the orthogonal rank-1 `ud`-diquark idempotents `P_Λ = [2]_q⁻¹ (q - σ₁)` (`I = 0`) and `P_{Σ⁰} = [2]_q⁻¹ (σ₁ + q⁻¹)` (`I = 1`) commute with `J₂ = σ₁²`, split `J₂` eigenvalues as `q⁻²` vs `q²`, satisfy `tr(P_{Σ⁰} V) = q⁶ tr(P_Λ V)`, and split the Borromean braid `V³` by `tr(P_Λ V³) - tr(P_{Σ⁰} V³) = (q - q⁻¹)³ (q² + q⁻²)[3]_q / [2]_q` (`+0.02826481` at `q₀`, implying `31.535 MeV` on `m_Λ`, `-59.0%` vs PDG-2024 `76.959 MeV`, while `q₀` gives `122.701 MeV`, `+59.4%`).",
    },
  ],
});
