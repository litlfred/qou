import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-bidoublet-vacuum",
  title: "Higgs bidoublet vacuum $X_H = A^{(H)} \\otimes A^{(H)*}$",
  tags: ["categorical-higgs", "bidoublet", "custodial", "vacuum", "rigid-monoidal"],
  defines: ["higgs-bidoublet-vacuum"],
  lean: { ref: "qou:QOU.Gravity.HiggsBidoublet.bidoubletVacuum", validation: "not_checked" },
  cites: [
    "sikivie-susskind-voloshin-zakharov1980",
    "logan2014-tasi-higgs",
    "plantey-solberg2024-custodial",
    "etingof-gelaki-nikshych-ostrik2015-tensor-categories",
  ],
  uses: ["prop:higgs-vacuum-residual-idempotent", "conj:g-action-on-aether", "def:standard-model"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Added two sentences after fact 2: in the category of axiom S0, X_H is read by N12 as the restriction of scalars of the Higgs strand (complexified A + A*, the pair (H, H tilde)), not as the tensor product of that category; both readings restrict to the same custodial object, and on the tensor product every gauge mass vanishes. Owner card tap by Carl 2027-01-01 23:08:49Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMW9CZCxnBVdvfrDgNBsurm7), option \"Add a clause to N12\" on \"Where should the Higgs-object choice go, now that S0 gives the rest?\". Lean QOU.StandardModel.GaugeEmbeddingVsSAxioms (isTensor_eq_natural, tensor_massless, restriction_gaugeEmbedding, tensor_not_gaugeEmbedding, s0_data_gives_both_objects); audit docs/audits/2027-01-01-gauge-embedding-vs-s-axioms.md." },
    {
      kind: "note",
      date: "2026-12-31",
      body: "q-deformed custodial Schur & 4-strand chiral-probe closure (qou-huev / qou-x09d): QOU.StandardModel.HiggsGaugeVertexWordsQDeformedCustodialSchurBridge proves over arbitrary [CommRing R] and unit q (17 sorry-free constructive theorems, [propext, Quot.sound] only, 0 global instances) the Clebsch-Gordan split [2]_q^2 = 1 + [3]_q, quantum-trace singlet-triplet orthogonality, exact U_q(su(2))_V Schur uniqueness of the 1D triplet mass form at generic q != 1 (q_custodial_schur_uniqueness), global [2]_q factorization yielding q-invariant rho(q) = 1 and kappa_W(q) = kappa_Z(q) across all six vertex words (HWW, HZZ, HHWW, HHZZ, m_W^2, m_Z^2), an explicit 3D TL_4 cell-module witness W_{4,2} proving the 4-strand chiral-probe axial operator (U_0 - U_2) U_1 is non-scalar on U_1 whenever [2]_q != 0 (bypassing the 3-strand single-probe obstruction of HiggsCovariantShadowObstruction), and the SM Hecke-projector / exterior-quotient closure for qou-x09d. Right-probe Cartan restriction Y = T_3^R stays quarantined in QDeformedHiggsChiralProbeQuarantine (0 fake retirements).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-13 F18, F39, and F40 closure (#22051): added threefold N_H = 1 uniqueness lock (unification triangle B_unif = 115/218, custodial Diophantine n(n+2)=3y^2, Glashow-Weinberg NFC), chiral-anomaly Y_H = +-1/2 and custodial q_R = q excess ([2]_{q_0}^2 - 2[2]_{q_0} = 0.021912, F39 explicitly open), and Bring-Weyl S_5 = W(A_4) unique std_4 selection (F40 external identification open), plus top-level N-table 12 = 3 + 4 + 5 dependency audit. Certified by 13 Lean theorems and 128/120/85-dps dual-engine witness (max_rel_err 6.67e-119, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave13-d4-oklo-ghz-ftable-closures.md",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added immediate Plancherel-Koszul residual excess corollary [3]_q^2 - 9 = K_{W,W*}([2]_q + 2)([3]_q + 3) backed by QOU.GrobnerShirshov.GSConfinementKoszulUnification (higgs_plancherel_koszul_identity, #21842) and QOU.GrobnerShirshov.Vol23KoszulApplicationCorollaries (vol3_meson_and_higgs_from_koszul_pair).",
    },
    { kind: "status", date: "2026-12-25", body: "Fact 1 now names C as the custodial category (diagonal SU(2)_V); former wording: the vacuum point is a morphism of C, with C unspecified. Owner card tap 2026-12-25 17:28:51Z, option \"Reword both\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBDCdzfpzsJ2Sf2ZG2vnTrq). Basis: QOU.StandardModel.HiggsGaugeEmbeddingPremise / HiggsCovariantShadowObstruction (a vacuum invariant under SU(2)_L x U(1)_Y gives zero W and Z mass)." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: QOU.Gravity.HiggsBidoublet. Former wording: is forced by two facts, both checked in Lean. | (Schur's lemma, `no_vacuum_point_on_simple`) | (the zig-zag identity, `coevaluation_ne_zero`)" },
  ],
});
