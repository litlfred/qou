import { remark } from "../../schema/builders";

export default remark({
  label: "rem:g-action-on-aether",
  renamedFrom: ["conj:g-action-on-aether", "conj:g-action-on-substrate"],
  title:
    "Categorical $G = \\mathrm{SU}(2)_L \\times \\mathrm{U}(1)_Y$ action on the Frobenius–Hopf aether",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.GActionOnSubstrate", validation: "stub" },
  uses: [
    "thm:ew-triplet-charge-spin-from-involution",
    "prop:weak-spectral-completeness",
    "meqou-foundations:def:frobenius-hopf-aether",
    "meqou-foundations:prop:knot-eigenbasis-complete",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
    "prop:higgs-vacuum-residual-idempotent",
    "ident:electroweak-higgs-torus-link-triplet",
    "meqou-foundations:thm:hoefsmit-ew-cell-content",
  ],
  tags: [
    "tier:S",
    "g-action",
    "electroweak",
    "frobenius-hopf-substrate",
    "g-equivariance",
    "categorical-higgs",
    "n-sym",
    "open-problem",
  ],
  // The witness below computes the N_sym(q_0) ≈ 213.11 target the body
  // compares against (back-solved from CODATA G_F, so a fit, not a
  // derivation). It does NOT verify this conjecture (tagged
  // `open-problem`); status reflects the conjecture's open status.
  // Previously pointed at q_pinning_50_digit.py, which never computes
  // N_sym; the body carries no :val[q_0] reference (checked 2026-11-20).
  computation: {
    engine: "mpmath",
    script: "computations/n_sym_numerical_anchor.py",
    witness: "computations/n-sym-numerical-anchor.witness.json",
    status: "not_run",
  },
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to remark (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBjvCYijFwVBJ5Dw7VYHYcJ): (G-2) is false on the strand-pair slots, (G-3) contains a measured value, and the Lean class is satisfied trivially, so the four constraints together are not a statement that can be proved. No content removed. Bean qou-jl7r.", see: "docs/audits/2027-01-02-particle-and-molecule-conjectures.md" },
    { kind: "status", date: "2026-12-15", body: "G-1 restated with the true SU(2)_L × U(1)_Y irreps (issue #14953, PR #14954). Owner card tap 17:42:34Z 2026-12-15, verbatim option \"Use true irreps\" on \"Fix the G-action on the aether, whose isotypic split is inconsistent?\". W⁺, W⁻, W³ are weight lines of the adjoint (1,0); B is (0,0); the Higgs is the doublet (1/2,1/2); γ and Z are mixtures of W³ and B, not G-isotypic. G-2…G-4 stay conjectural (audit P0 also flags the empirical v²/m_e² in G-3). Old wording in fsh-guts at retired-blocks/knots-particles-confinement/." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: INCONSISTENT + EMPIRICAL-IN-STATEMENT. (G-1) asks for G-isotypic components A^(γ), A^(W⁺), A^(W⁻), A^(Z), A^(H) for G = SU(2)_L × U(1)_Y. But W⁺, W⁻ (with W³) lie in one G-irrep, the adjoint (3)₀, and γ, Z are mixtures of W³ and B, so they are U(1)_em eigenstates, not G-isotypic pieces. (G-3) puts the measured v ≈ 246 GeV into the defining condition tr(ρ*ρ) = v²/m_e².", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner: fix issues): Section \"The anchor value is not a host trace\" read \"Since the electron [trefoil](#rem:building-block-knots) has three crossings\"; the link now points to the earlier proposition that states the electron is the trefoil T(2,3) with three crossings.",
    },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): and in [weak spectral completeness](#prop:weak-spectral-completeness)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The nearest corpus object is the disjoint-strand-pair realisation of [the Hoefsmit cell-content theorem](#thm:hoefsmit-ew-cell-content), where $W$, $Z$ and $H$ act on separate strand pairs of $V^{\\otimes 6}$. That object has a single $W$ slot rather than separate $W^+$ and $W^-$ hosts, and it assigns $H$ the link $T(2,8)$, not the $q$-dimension $[2]_q$ of (G-2). So it does not establish reading (a)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): , Lean `VacuumPairing.tr_proj_eq_one`) | that `computations/n_sym_numerical_anchor.py` obtains by dividing" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3):  for a unit-normalised cyclic trace (Lean: `VacuumPairing.tr_proj_eq_one`)." },
    {
      kind: "caveat",
      date: "2026-11-20",
      body: "**Two quantities are both called N_v (owner chose to record this, 2026-11-20).** `ident:electroweak-higgs-torus-link-triplet` and `ElectroweakBringSchwingerBridge.lean` define $N_v = v/m_p \\approx 262.418$ ($q\\,\\tfrac{[2]_q}{2}[4]_q[6]_q[8]_q + 1/\\pi$ minus the 1-loop term), with no $\\mathcal{N}_{\\rm sym}$ factor. `computations/n_sym_numerical_anchor.py` defines $N_v = v/(E_\\times \\mu_0) = 3v/m_e \\approx 1.4455 \\times 10^6$ and divides by $\\prod_{k=2,3,4} [2k]_q^2/[2]_q \\approx 6782.9$ to get the anchor $\\mathcal{N}_{\\rm sym}(q_0) \\approx 213.11$. Under the block's $N_v$ the same quotient is $\\approx 0.0387$. So 213.11 exists only under the script's definition; it is also back-solved from $G_F$, so it is a fit either way. No numbers are changed here.",
      see: "computations/n_sym_numerical_anchor.py",
    },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "**Derivation attempts after the 'left open' ruling.** (1) Settled: the product in $\\mathrm{tr}_F(e_{\\rm sym}\\cdot e_H)$ must be a tensor product for the value to be a $q$-dimension; read as a composite it is a vacuum matrix element, $0$ or $1$ (`QOU.QuantumObservableUniverses.NSymTraceAlgebra`). (2) Not settled by the trace: whether the electroweak host is a direct sum or a tensor product. (3) The corpus structure elsewhere (Hoefsmit strand pairs, one $W$ slot with $W^-$ the swap-image of $W^+$) matches neither (a) nor (b) and gives $[4]_q[6]_q \\approx 26.25$, conditional on the torus-link identification (`NSymHostStructure`). The ruling stands: no reading is adopted. Audits: `docs/audits/2026-11-20-nsym-host-trace-route.md`, `docs/audits/2026-11-20-nsym-host-corpus-route.md`.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body: "**Owner ruling (2026-11-20): the host of $\\mathcal{N}_{\\rm sym}$ is left open.** Both readings stay recorded: (a) tensor product, $[4]_q^2[6]_q \\approx 107.89$; (b) direct sum as (G-1) states, $2[4]_q + [6]_q \\approx 14.61$, under which the composite trace of idempotents on orthogonal summands is $0$. Neither is to be selected by closeness to the back-solved target $213.11$ (no-fitting rule). Choosing (a) needs a structural reason for the tensor reading.",
    },
    {
      kind: "status",
      body: "**Open at the closure level.** The four axioms are a\n**concrete framework extension** that takes the QOU substrate\nfrom \"$\\mathrm{Rep}(\\mathrm{SU}_q(2))$-equivariant\" to\n\"$G \\times \\mathrm{Rep}(\\mathrm{SU}_q(2))$-equivariant\". The closed form of\n$\\mathcal{N}_{\\rm sym}$ is an open identification (2026-11-20 QA): reading (a), a tensor\nproduct of hosts, gives $[4]_q^2[6]_q \\approx 107.89$ at $q_0$ ($-49.4\\%$ against the\nCODATA-derived anchor 213.11); reading (b), the direct sum that (G-1) states, gives\n$2[4]_q + [6]_q \\approx 14.607$ ($-93.1\\%$). Neither is selected, and no factor has been\nre-tuned to recover a match.\n\n**To promote to `proposition`:**\n1. Fix the composition rule for $\\mathrm{tr}_F(e_{\\rm sym}^{\\rm EW}\\cdot e_H)$ across the hosts (tensor vs direct sum), from structure, not from the anchor value\n2. Account for the gap to the anchor under that rule\n3. Provide the unique-existence argument for the four axioms\n4. Author the Lean formalization",
    },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "**Owner ruling (2026-11-20): (G-4) corrected to $\\mathrm{tr}_F(e_H) = 1$.** (G-4) previously assigned $e_H$ the trace $[2]_q$, which (G-2) gives to all of $A^{(H)}$. A rank-one idempotent $e_H = \\varrho_\\Phi\\varrho_\\Phi^*/t$ factors through $\\mathbf{1}$, so for a unit-normalised cyclic trace $\\mathrm{tr}\\,e_H = \\mathrm{tr}\\,\\mathrm{id}_{\\mathbf{1}} = 1$ (Lean `QOU.QuantumObservableUniverses.VacuumPairing.tr_proj_eq_one`). Consequence: the closed form loses its $[2]_q$ factor, $\\mathcal{N}_{\\rm sym}(q_0) = [4]_q^2[6]_q \\approx 107.89$ against the target 213.11 (was $\\approx 216.96$, within 1.81%). The target, computed by `computations/n_sym_numerical_anchor.py`, is unchanged; that producer does not evaluate this closed form, so no witness moves.",
    },
    {
      kind: "caveat",
      date: "2026-11-20",
      body: "**Product of per-host $q$-dimensions withdrawn as a derivation (QA finding, 2026-11-20).** The derivation section wrote $\\mathrm{tr}_F(e_{\\rm sym}^{\\rm EW}\\cdot e_H)$ as $\\dim_q$ of $e_{\\rm sym}^{\\rm EW}[A^{(W^+)}\\oplus A^{(W^-)}\\oplus A^{(Z)}]$ and then multiplied $[4]_q[4]_q[6]_q$. $\\dim_q$ is additive over $\\oplus$ and multiplicative over $\\otimes$; and idempotents supported on orthogonal summands of (G-1) compose to $0$. The corpus does not fix which object is meant: (G-1) states a direct sum, while the product needs a tensor structure that only the disjoint-strand-pair realisation of `thm:hoefsmit-ew-cell-content` resembles (one $W$ slot, $H = T(2,8)$, so it does not match (G-2)). Both readings are now recorded with their values; neither is chosen. The phrase \"grounds Anchor II\" is removed, and 'unique' vortex morphism is scoped to 'unique up to a non-zero scalar (phase after the norm condition)'. Values: symmetric $[n]_q$, $q_0 = 1.10997859564273904668$, mpmath at 50 dps.",
    },
  ],
});