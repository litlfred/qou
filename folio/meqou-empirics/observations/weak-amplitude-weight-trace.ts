import { definition } from "../../schema/builders";

/**
 * The reading behind the neutron rows of the accuracy scorecard (owner card 2026-12-14
 * "Add both, list them on the rows"). Axiomatised as a content-bearing Lean class with no
 * instance for the nucleon sectors.
 */
export default definition({
  label: "def:weak-amplitude-weight-trace",
  renamedFrom: ["conj:weak-amplitude-weight-trace"],
  title: "The weak amplitude is the weight-trace functional on the selected $V^3$ elements",
  lean: { ref: "qou:QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace" },
  tags: ["beta-decay"],
  uses: [
    "meqou-standard-model:def:decay-functional-weight-trace",
    "meqou-standard-model:def:nucleon-elements-gamma-gamma-base",
    "meqou-standard-model:def:sector-labelled-mass",
  ],
  cites: ["wick-wightman-wigner1952", "itoh2015-q-schur-weyl", "mathas-soriano2006", "bichon-derijdt-vaes2006"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 15:11:19Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3T2jVNiqLkqSkdyYFoirAp), option \"Cite the Lean, no number change\", on the card \"Yukawa locks and neutron weak amplitude are proved free; cite the Lean?\". The reading is proved free over a model of S0 to S2: QOU.StandardModel.QuarkLocksAndWeakAmplitudeOverSMModel.weighting_free_over_model (the Cartan weight in the density, conditioned on charge, reads 0 and meets no instance of WeakAmplitudeIsWeightTrace), selection_free_over_model (another selection reads another amplitude), with weighting_free_at_two over Q at s = 2. On End(W) with V^3 the hypothesis t != 0 is P(q) != 0. Audit docs/audits/2027-01-02-rows-51-52.md. The rows stay Selected; no number changes." },
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". Kind conjecture -> definition that records a choice of the model. The neutron rows were already Selected, so no accuracy label changes. Beans qou-8ont, qou-tcnr. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    { kind: "status", date: "2026-12-26", body: "Label moved with def:decay-functional-weight-trace to the ruled one (d on K = q, 2026-12-05): K^{⊗3} is q^{-1} on W_p and q on W_n. Only the sign of the amplitude changes; |eps| and Q_beta do not." },
    { kind: "note", date: "2026-12-18", body: "Owner card 2026-12-18 \"Draft PR: Lean, audit, refs\". Premise N as superselection: a definite-charge functional factors through one weight sector (QOU.Nuclear.NPPremiseNSuperselection.sector_support), the charge symmetry Θ = Δ·F·ρ swaps the nucleon sectors and inverts K (QOU.Nuclear.NPChargeSymmetryTheta), a tracial functional on End(W) is c·trace (QOU.Nuclear.NPSectorTracialState). Open owner choice: K⊗³ in the observable or in the density; with the Haar/KMS state (BDV eq. 1.1) conditioned on charge the split is 0. Audit docs/audits/2026-12-18-np-conditional-attacks.md." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Tracked by beans qou-8ont and qou-tcnr: what proves, refutes or supersedes this conjecture. Audit docs/audits/2026-12-07-weak-amplitude-reading-conjecture.md.",
    },
  ],
});
