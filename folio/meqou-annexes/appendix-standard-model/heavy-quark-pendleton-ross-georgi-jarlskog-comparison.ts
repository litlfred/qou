import { remark } from "../../schema/builders";

export default remark({
  label: "rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison",
  title:
    "Zero-fit heavy-quark and Georgi--Jarlskog comparison boundary across chiral unification thresholds",
  interprets: "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
  uses: [
    "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
    "prop:even-strand-generation",
    "prop:quark-word-mass-determinant",
    "prop:quark-top-row-from-weight-symmetry",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
    "def:bar-even-vertex-conjugate-mass",
    "prop:charm-lock-coefficient-from-bar-even-mass",
    "prop:strange-ratio-from-kaon-pion-core",
  ],
  cites: [
    "pendleton-ross1981",
    "hill1981",
    "georgi-jarlskog1979",
    "koide1983plb",
    "sirlin1980",
    "pdg2024",
    "zimmermann1985",
    "kubo-sibold-zimmermann1985",
    "kubo-mondragon-zoupanos1994-gyu",
    "heinemeyer-mondragon-tracas-zoupanos2019",
    "burdman-nomura2003",
    "gogoladze-mimura-nandi2003",
    "scrucca-serone-silvestrini2003",
    "hosotani-oda-ohnuma-sakamura2008",
    "hosotani-yamatsu2015",
    "lim-maru2009",
    "lanzagorta-ross1995",
    "chanowitz-ellis-gaillard1977",
    "buras-ellis-gaillard-nanopoulos1978",
    "antusch-spinrath2009",
    "antusch-king-spinrath2013",
    "ross-serna2008",
    "gavrilik1997",
    "novichkov-penedo-petcov2021",
    "buttazzo-etal2013",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/heavy_quark_unification_rg_probe.py",
    witness:
      "computations/standard_model/heavy-quark-unification-rg.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "quarks",
    "yukawa-couplings",
    "renormalization-group",
    "georgi-jarlskog",
    "comparison-boundary",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ), option \"Show the P2 arms, list every rung\", on the card \"The charm-bottom window was picked by its miss; what should the rows do?\" Ruling: a less accurate derived route outranks a fitted one. The window k in [6, 8] (F19) was a selection by miss among the five computed boundary rungs and is no longer used; it is free over a model of S0 to S2 (QOU.StandardModel.CharmBottomWindowOverSMModel.window_free_over_model). The rows read the rung P2 gives (b-tau, Clebsch and charm locks at M_U = Lambda_EWB) and list all five rungs (k = 6, 7, 8, M_R at k_R = 14, M_U); values move (m_c 1.2757 -> 1.3381 GeV at the P2 rung). Old text in fsh-guts/retired-blocks/charm-bottom-window-2027-01-02/ (7f9df749803). Audit docs/audits/2027-01-02-charm-bottom-window.md." },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 20:16:02Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMASqvFzCLsm4ku2cwZSozNV), verbatim \"Note only, keep it Selected\": item 2 now says why the quark-lepton window (F19) is a fit: its lower end is the measured SM crossing y_b = y_tau (hall-manzari-murgui2026), no premise selects k, P2 puts the boundary at M_U, and a gauge SU(4)_C stage in the window contradicts the Left-Right running. No number changed.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-pinned zero-fit empirical comparison witness (`computations/standard_model/heavy-quark-unification-rg.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `0` non-exact compute hits, `selected = 'none'`) for Wave-6B bean `qou-w6s4`: evaluates closed-form Bernoulli-Hill hypergeometric top focusing (`m_t^(pole)(q_0) = 172.5135 GeV`, `-0.033%`, `-0.19 sigma` vs PDG 2024 `172.57(29) GeV` at `y_t(M_R) = g_U(q_0)`) and simultaneous 3-loop Chetyrkin-RunDec downward running of `(m_b(m_b), m_c(m_c), m_s(2 GeV), m_d(2 GeV))` across the integer 3-hop (`k = 6`), geometric half-step (`k = 7`, `sqrt(M_Z M_R)`), and integer 4-hop (`k = 8`) Pati-Salam Sweedler thresholds alongside desert baselines (`M_R` `k = 14` and `Lambda_EWB`) with zero fitted parameters.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card 2026-12-18 (\"Fixes, citations and restatements\"): premises P1-P7 stated before the comparison; b-tau equality restated at the unification scale M_U = Lambda_EWB (no SU(4)_C stage below M_R); k_R a free named integer (F2) and the k in [6, 8] window (F19) shown as a bracket with `selected = none`; Georgi-Jarlskog Clebsch restated as the q-Clebsch g = -q^{+-4}[3]_q (premise, -3 at q = 1); the PDG-closeness checks no longer gate the witness's allPassed. Audit: docs/audits/2026-12-18-quark-mass-premise-attacks.md.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMYC4wdzs8kvnK8yzyuSXFK2 (15:43Z 2026-12-18), verbatim \"Adopt as named hypothesis\": P4 restated so that c10 = [3]_q^2 is derived from premise B (conj:bar-even-vertex-conjugate-mass; prop:charm-lock-coefficient-from-bar-even-mass; Lean QOU.StandardModel.BarEvenVertexConjugateMass.c10_eq_three_sq), not chosen; named factor F11 retired. The class HeavyQuarkYukawaBoundaryLocks of PR #15446 (field charm_lock: yb^2 yc = g^2 ys^2 yt) is not on this branch; under B its g^2 is replaced by the norm g * gbar = [3]_q^2. No number in the comparison changes.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG (15:43Z 2026-12-18), verbatim \"Replace with derived m_s\": the P7 postulate 2 m_s = 3[3]_q^2 (m_u + m_d) is retired; the strange ratio is now 2 m_s = (2[3]_q[4]_q - 1)(m_u + m_d), derived from leading-order GMOR and the N40 kaon-pion core (prop:strange-ratio-from-kaon-pion-core; Lean QOU.StandardModel.StrangeRatioFromKaonPionCore). With N40 and LO GMOR the old postulate would force B (m_u + m_d) = 0 (item 3 there). No number in this comparison changes; the ellipse arm of rem:weinberg-dim5-rg-and-chiral-ckm-alpha-comparison does.",
    },
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMPCxsVujNfwQGRFEqXqJqDu (17:30Z 2026-12-25), \"Producer PR, k_R free, no arm picked\": item 3 added. The producer computations/standard_model/heavy_quark_unification_rg_probe.py now has a Left-Right stage that implements PR #15476's restated P2: b-tau, GJ and the premise-B norm charm lock at M_U = Lambda_EWB(q_0); G_3221 running to M_R(k_R) with b = (7/5, -7/3, -7) and b_BL = 7; SM (N_H = 2) below. k_R is a free parameter: the bracket is {12..16} and the witness has the full table for 1..21, with k_R = 14 only as the F2 Fit/display row. There are four GJ arms and two named LR Yukawa conventions (Y_SM, Y_BD), and selected = none. The k in [6, 8] and Lambda_EWB rows of item 2 are now labelled legacy SM-only arms. The B-L slope of the legacy two-stage top arm is corrected from 7/5 to b_BL = 7, which moves its m_t^pole from 187.80 to 187.77 GeV; no other legacy number changes. The alpha_s seeds (3/4) m_tau and (12/5) m_tau and the 2L/4L midpoint are labelled as named, underived choices, with their values unchanged. Source: A3-rerun (quark-mass-conditionals 2026-12-25).",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner card decision cmsg_01CLiYvjTLE97k3bqmy2GDQMKkvGmvtkgLCsnoRqnCGQ27 (21:09Z 2026-12-26), verbatim \"Both fixes, one PR\": (1) the alpha_s heavy-flavour thresholds of every arm are that arm's own m_c(m_c), m_b(m_b), the fixed point of G(alpha) = alpha_up(m_c(alpha), m_b(alpha)) to residual <= 1e-12 with sampled |G'| < 0.13; the seeds (3/4, 12/5) m_tau(q_0) are retired as model thresholds and kept only as a labelled legacy display for items 1-2 and the downstream witnesses; (2) the Left-Right Yukawa conventions Y_SM and Y_BD are replaced by the content-derived bidoublet betas (complex bidoublet, chi doublets, s = 0, y_nu = 0: (5, 4, 2) plus the Phi-Phi~ strange term), matchings BD-1 and BD-III, gauge contents chi (1,1,0) and Delta (1,0,1) at f = 0; open choices labelled in the witness; selected = none. Item 3 rewritten. Sources: F2-as-seeds, F1-lr-betas (2026-12-26).",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner card decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA (21:41Z 2026-12-26), verbatim \"Exclude it, add scanned 3-stage arm\": BD-III (both bidoublet doublets light from M_R down to M_Z) is excluded by the N12 one-electroweak-doublet count (F18 audit, Lean no_fourth_carrier; PR #20158) and kept in the witness only as a display arm outside every bracket. New arm BD-3stage: LR stage above M_R(k_R), both doublets light on M_H2 -> M_R (BD-III running), one doublet below M_H2 = M_Z (q_0^2 - 1)^(-k_H) (BD-1 running); every rung 1 <= k_H <= k_R for k_R in 12..16, both gauge contents and four GJ arms, each at its own alpha_s fixed point (560 rows, all fixed points); k_H = 0 excluded with BD-III; k_H = k_R reproduces BD-1 exactly; no rung is picked. Item 3 ranges now cover BD-1 and BD-3stage only.",
    },
  ],
});
