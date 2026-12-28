import { definition } from "../../schema/builders";

export default definition({
  label: "def:photon-chart",
  title: "The photon on its chart (four-term Hecke element with colour weights)",
  tags: ["photon", "hecke-algebra", "colored-photon", "gamma-gamma", "definition"],
  defines: ["photon-chart", "colour-weights"],
  uses: ["def:photon", "def:operator-chart"],
  lean: { ref: "qou:QOU.StandardModel.PhotonClass.photonClass", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body:
        "**Owner ruling 2026-12-15** (card taps, thread \"Reconcile the photon definition with conjugation\"): *\"Class under B3 conjugation\"*, then *\"Whole γ, vertex as a result\"*. The photon is the class of γ(φ) under conjugation by the image of B₃; γ(φ) is its standard representative; an n-photon configuration is a tuple up to simultaneous conjugation. Lean `QOU.StandardModel.PhotonClass` (`photonClass`, `photon_mem_photonClass`, `trace_photonClass`, `conj_mul_conj`). The element is still `QOU.Photon.photon`. Issue #14688.",
      see: "https://github.com/litlfred/qou/issues/14688",
    },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): 4. The Borromean braid is a product of two photons that carry only their vertex term: $(\\sigma_0\\sigma_1^{-1})^3 = \\gamma(0,0,qh)\\,\\gamma(0,0,-q^{-1}h)$ ([two-photon factorisation](#prop:borromean-two-photon-factorisation))." },
    {
      kind: "status",
      date: "2026-11-20",
      body:
        "**Owner ruling, dated 2026-11-18, confirmed 2026-11-20 15:47–15:48:** the fourth term is the chiral pair-production vertex σ₀σ₁⁻¹, not σ₀σ₁. The choice was made 2026-11-18 19:05Z and recorded in bean `qou-99qc` as \"OWNER WORKING ASSUMPTION: photon last term σ₀σ₁⁻¹ (switched)\", with the note that it was not a ruling to edit this block, so it was not applied: the block was authored 2026-11-17 with σ₀σ₁ (8fe7dbecf4), moved to the library still with σ₀σ₁ (e3c658a58b) and merged in #8367. The owner confirmed on 2026-11-20 that it is a decision (\"That was already decided. Why did it get changed back?\"). The two forms are the same family of elements in different coordinates: γ(φ₀, φ₁, φ₀₁) = γ_old(φ₀ − hφ₀₁, φ₁, φ₀₁). Applied in PR #8583.",
      see: "https://github.com/litlfred/qou/pull/8583",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): They first appear in the product $\\gamma(\\varphi)\\gamma(\\psi)$ of two photons ([$\\gamma\\gamma$ generation](#prop:gamma-gamma-generates-particles))." },
  ],
});
