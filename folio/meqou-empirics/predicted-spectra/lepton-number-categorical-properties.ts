import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-number-categorical-properties",
  interprets: "meqou-standard-model:def:lepton-number-categorical",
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
    "meqou-standard-model:def:lepton-number-categorical",
    "meqou-standard-model:prop:lepton-number-additive",
    "meqou-standard-model:def:beta-decay-skein",
    "meqou-geometry-and-mass:prop:torus-knot-generators",
    "meqou-annexes:prop:even-strand-generation",
    "meqou-standard-model:def:standard-model",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "def:lepton-number-categorical is now the sum of lepton charges over the particles present (owner card 2026-12-29, \"Sum over the particles\"). Old wording of the opening paragraph: \"It contains exactly one lepton–antilepton pair. Lepton number counts these smoothings.\"; clause 1 now links prop:lepton-number-additive." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap 16:38:23Z 2026-12-26 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMEdaMMjwaCHacJ7tDPxDaH8), verbatim \"Yes, limit it to braid moves\" on \"Fix the lepton-number remark so that it agrees with your Majorana ruling?\": the last section covers skein, Hecke and Markov moves only, and names the Majorana mass term as a term outside them. Old wording: **Structural origin of lepton-number conservation.**\nIn the Standard Model, lepton number conservation is an accidental symmetry. Here, it is a structural invariant. The Skein relation is the unique operation that changes crossing type. It always produces exactly one lepton pair. The Iwahori–Hecke algebra contains no mechanism to produce an odd number of leptons. The smoothing is a topological operation on a single crossing. Each smoothing is binary.\n\nLepton number violation requires a process that changes crossing type without passing through the Skein relation. Such a process must exist outside the Iwahori–Hecke algebra. In the $\\chi = -6$ universe, no such process exists." },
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
