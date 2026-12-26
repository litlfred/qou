import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-number-categorical-properties",
  interprets: "def:lepton-number-categorical",
  title:
    "Conservation, $\\mathbb{Z}$-grading, and the $\\chi = -6$ constraint on lepton number",
  tags: [
    "lepton-number",
    "skein-relation",
    "smoothing",
    "conservation-law",
    "categorical",
    "weak-force",
  ],
  uses: [
    "def:lepton-number-categorical",
    "def:beta-decay-skein",
    "prop:torus-knot-generators",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Neutrino word written σ₀ ∈ B₂ (the paper counts generators from 0), matching def:neutrino-knot; former wording σ₁^{±1}. Owner card tap 2026-12-26 07:40:29Z, option \"Use σ0 everywhere\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMN99XwE1DNH4YCX3F7EE5uU). B₂ has one generator, so the element is unchanged." },
    { kind: "status", date: "2026-12-25", body: "Owner card tap 2026-12-25 21:45:24Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM1GUKuAQiMkJV7GJ2hPFLz3), option \"Open a PR with the fixes\": the e+ row takes the mirror word, the neutrino rows take the ruled sigma_1 word (owner ruling 2026-12-07, def:neutrino-knot) instead of the unknot, and the lepton number in the contribution list matches the table. Old wording: contribution list, \"One neutrino or antineutrino ($K_{0_1}$ or $K_{0_1}^{\\sigma}$) with lepton number $-1$.\"; table row e+, \"$\\sigma_0\\sigma_1\\sigma_0$ with dual weights (closure: Hopf link)\"; table row e-, \"$\\sigma_0\\sigma_1\\sigma_0$ (closure: Hopf link)\"; table row nu_e, \"$K_{0_1}$ (unknot)\"; table row nu_e^sigma, \"$K_{0_1}^{\\sigma}$ (mirror unknot)\"; minimal-level paragraph, \"The table above assigns $\\nu_e = K_{0_1} = T_{2,1}$, the **unknot**, whose braid index is $1$\". The minimal-level refutation paragraph still reads the neutrino state through its unframed closure (braid index 1, empty minimal word); with framing +-1 ruled, whether minimal-level normal forms forget the framing is left for an owner card; the Markov II refutation of L = sign(w) does not depend on it." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21; owner chose 'rebuild on sigma_0 sigma_1 sigma_0'): the electron in the beta-decay products is the word e^- = sigma_0 sigma_1 sigma_0 (closure: Hopf link), the positron sigma_0^-1 sigma_1^-1 sigma_0^-1. The 3 + 0 + 7 crossing split is now a braid identity, (sigma_0 sigma_1)^5 = e^- (e^- (sigma_0 sigma_1)^2) in B_3, proved in QOU.BraidKnot.WeakVertexElectronFactor. Issue #8822. The chi = -6 selection paragraph no longer selects the electron (its closure has two components); recorded as a scope-(a) negative." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): This is `QOU/StandardModel/WritheLevelParity.lean`'s\n`leptonNumber_collapses_at_minimal_level`, and it is the same obstruction\n`LeptonNumberCarrierChirality.lean` proved for the unframed knot type," },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): `QOU/StandardModel/ChiralFermionBraidWords.lean` proves the writhes from the\nwords and shows the candidate" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): It is also what the corpus already does --\n`AntiparticleCrossingReversalContext` takes the mirror" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): This is forced:\n`QOU/StandardModel/LeptonNumberCarrierChirality.lean` proves $L$ cannot factor\nthrough" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): but the corpus's Vassiliev filtration\n(`QOU/KnotTheory/Vassiliev/`) grades" },
    {
      kind: "refined-framing",
      body: "An earlier version of this section asserted that the Skein module admits a natural ℤ-grading by the smoothing count.",
    },
  ],
});
