import { identification } from "../../schema/builders";

export default identification({
  label: "ident:lepton-mass-tower-canonical",
  lean: {
    ref: "qou:QOU.BraidKnot.LeptonMassTowerCanonical.lepton_mass_ratio",
    validation: "not_checked",
  },
  title:
    "Canonical operator-level lepton-mass-tower formula: there exists a categorical formula $\\mathfrak{m}(K_\\ell) = m_e \\cdot \\mathcal{F}_\\ell(q)$ for each lepton $\\ell \\in \\{\\mathfrak{e}, \\mu, \\tau\\}$ expressed as a per-braid Markov-trace-weighted sum over $K_\\ell$'s braid representative, without invoking the superseded scalar aether density $\\rho_q = 1/\\hbar_q^2$ as a dimensional factor.",
  uses: [
    "rem:rho-k-graded-expansion",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-geometry-and-mass:prop:categorical-mass-markov",
    "def:typed-crossing-operator",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Former wording: \"of the Higgs coupling knot $4_1$ (\"; \"requires the $4_1$ Higgs period coupling (for\". The older status notes calling 4_1 \"Higgs\" read as the Higgs mass mechanism. Wording only: no number, statement, label or Lean changed." },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. An 'exists a formula' claim with a free class and a def ... : True; superseded by def:mass-identity and the lepton-word ruling. Kept for the record; not to be reworked on its old basis.",
    },
    {
      kind: "status",
      date: "2026-06-30",
      body:
        "**Muon knot-ID resolved (owner-ruled): muon = T(2,5), $4_1$ = Higgs — NOT the muon.** " +
        "Per [`docs/audits/2026-06-30-muon-knot-id-phi-q-evidence.md`](../../../docs/audits/2026-06-30-muon-knot-id-phi-q-evidence.md) " +
        "(supersedes [`2026-05-24-muon-knot-id-conflict.md`](../../../docs/audits/2026-05-24-muon-knot-id-conflict.md)): " +
        "torus-knot leptons have Vol_q = 0, so a charged lepton has no intrinsic volume-mass; " +
        "the mass scale ~10² lives in the Higgs ($4_1$) coupling Vol(4_1)/ℏ_q². The open question " +
        "is reframed from 'find ξ_ℓ for the lepton's own tower' to 'derive the Higgs (4_1) coupling " +
        "and its generation modulation (T(2,3)/T(2,5)/T(2,7), framing q^n) so m_τ ≠ m_μ'. " +
        "The 2026-05-24 notes below predate this ruling — read their muon = figure-eight " +
        "identification as SUPERSEDED; the Phase 4–5 own-tower material is retained as a " +
        "scope-limited negative on the isolated-tower hypothesis (the .md body's two-constraint " +
        "obstruction + Φ_q probe record the negative; formerly also a .md resolution banner, " +
        "migrated here per §4d on 2026-07-12).",
    },
    {
      kind: "status",
      date: "2026-05-24",
      body:
        "**Open conjecture (PR #1127 Phase 3 finding).** Set up the formal framework " +
        "for the lepton variant of [`rem:rho-k-graded-expansion`](rho-k-graded-expansion.md). " +
        "The atomic graded expansion `ρ_K^LO + ρ_K^single-gen + ρ_K^pair-gen + ...` is " +
        "framed for nuclei (LO piece `Z·m_p + N·m_n + Z·m_e`); for leptons (`Z = N = 0`), " +
        "the LO piece is **zero**, and the canonical formula must take a different form. " +
        "The Phase 3 audit doc " +
        "[`docs/audits/2026-05-24-m-mu-over-m-e-operator-rederivation.md`](../../../docs/audits/2026-05-24-m-mu-over-m-e-operator-rederivation.md) " +
        "established that the direct `|tr_M(muon)|/|tr_M(electron)|` ratio at q_0 is " +
        "**0.27** (NOT the CODATA 206.77), confirming that the Skein formula " +
        "`m_μ/m_e = Vol(4_1)/ℏ_q²` uses **Kashaev hyperbolic volumes + SUPERSEDED " +
        "ρ_q dimensional factor**, NOT a direct operator-level ratio. " +
        "This conjecture asserts that a canonical (non-ρ_q) operator-level formula EXISTS; " +
        "concrete derivation is open work (multi-day analytical task). " +
        "Cross-link: [`2026-05-24-superseded-rho-q-purge.md`](../../../docs/audits/2026-05-24-superseded-rho-q-purge.md). " +
        "Once derived, this conjecture promotes to a theorem; until then, the Skein " +
        "formula in [`prop:skein-mass-relation`](../../observations/skein-mass-relation.md) " +
        "is the operative (Kashaev-LIMIT) substitute.",
    },
    {
      kind: "caveat",
      date: "2026-05-24",
      body:
        "**Im(q) does not affect leading-order ratio.** By the modulus-projection " +
        "argument in the Phase 3 audit (§Implications (c)): both numerator " +
        "`|tr_M(muon)|` and denominator `|tr_M(electron)|` have the same modulus-" +
        "projection structure; the ratio is real-valued and insensitive to Im(q) " +
        "at leading order. So the canonical operator-level formula `F_ℓ(q)` is " +
        "robust against complex-q deformation, unlike the SUPERSEDED `ρ_q` factor " +
        "which is NOT bar-covariant.",
    },
    {
      kind: "refined-framing",
      date: "2026-05-24",
      body:
        "**Conjectural form (sketch).** Expected shape: `F_ℓ(q) = ξ_ℓ(q) · Vol_q^tower(K_ℓ)` " +
        "where `ξ_ℓ(q)` is a lepton-sector dimensional factor (replacing the SUPERSEDED " +
        "`1/ℏ_q²`) and `Vol_q^tower(K_ℓ)` is the per-braid q-volume of the lepton's " +
        "braid representative (electron = trefoil $\\sigma_1^3$; muon = figure-eight " +
        "$(\\sigma_1 \\sigma_2^{-1})^2$ per the then-canonical identification of " +
        "[`docs/audits/2026-05-24-muon-knot-id-conflict.md`](../../../docs/audits/2026-05-24-muon-knot-id-conflict.md) — " +
        "**SUPERSEDED 2026-06-30: muon = T(2,5), $4_1$ = Higgs**; see the status note above). " +
        "The Kashaev `q → 1` limit should recover `Vol_q^tower(K_ℓ) → Vol_hyp(K_ℓ)`, " +
        "giving the Skein formula as the LO substrate-truncation. The OPEN question " +
        "is the explicit form of `ξ_ℓ(q)`.",
    },
  ],
  tags: [
    "tier:E",
    "lepton",
    "mass-formula",
    "operator-level",
    "non-superseded",
    "categorical",
    "open-conjecture",
    "phase-3",
  ],
  cites: [
    "kashaev1995",
    "wenzl1988",
    "jones1987",
    "codata2022",
  ],
});
