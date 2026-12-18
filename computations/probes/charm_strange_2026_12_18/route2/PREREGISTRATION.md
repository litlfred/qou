# Route 2 preregistration: separate up-type words (written 2026-12-18, before any evaluation)

Nothing below has been evaluated when this file is written. No PDG number has been looked at for this route
before the comparison block of §5 is fixed. Corpus: /home/user/qou @ 4794cec50 (branch claude/mk-mpi-round-2026-12-18), read-only.

## 1. Fixed ingredients (corpus data, no choice made here)

- Hecke algebra H_n(q), σ² = hσ + 1, h = q − q⁻¹ (lepton-ladder-relation.md:1).
- Word mass = the corpus Markov trace tr_M(β) = Tr(K^{⊗n} ρ(β)) / [2]^n, K = diag(q, q⁻¹), Hecke-normalised Ř,
  Markov parameter z = q³/(q²+1) (mass-theory/categorical-trace-is-the-markov-trace.md). Computed exactly in sympy
  on V^{⊗n}; the Markov rules tr(βσ_n) = z·tr(β), tr(βσ_n⁻¹) = z̄·tr(β), z̄ = z − h, are checked, not assumed.
  (QuarkWordMassDeterminant.lean leaves the word part m_k open; tr_M is the only word functional the corpus defines
  on H_n and is the one it uses for word traces. This is a reading, stated as such.)
- Charged-lepton (down-type, Pati–Salam d_k ↔ e_k, Table 4 descent) words, lepton.md:3:
  D_1 = e = σ0σ1σ0, D_2 = μ = σ0⁴σ1⁻¹, D_3 = τ = σ0⁶σ1⁻¹  (in B3).
  e is conjugate to σ0²σ1 (N5, intro-named-choices.md:7), so D_k ~ σ0^{2k}σ1^{ε_k}, ε = (+, −, −).
- Neutrino: closure of σ0 (σ1 in lepton.md's indexing) ∈ B2, framing +1, no generation index (lepton.md:4,6; N5/N8).
- Weight parts (primary convention): w₊ = q⁻¹ (up on the K = q⁻¹ line), w₋ = q (down on K = q)
  (up-quark.md:3, down-quark.md:3, owner tap PR #11686). The opposite convention (w₊ = q, w₋ = q⁻¹;
  up-quark-properties.md:2, down-quark-properties.md:2, QuarkTopRowFromWeightSymmetry.lean opK) is reported as a
  sensitivity line only; it does not decide pass/fail.
- Array: M(k,+) = tr_M(U_k)·w₊, M(k,−) = tr_M(D_k)·w₋. Holonomy h_jk = M(k,+)M(j,−)/(M(j,+)M(k,−)).
  Weights cancel in every h_jk.

## 2. Candidate rules (each must be fixed by a corpus datum; no free index, sign or exponent)

- C0 (control, current corpus): U_k = D_k. Expect h ≡ 1.
- C1 (Pati–Salam with the corpus neutrino): U_k = ν = σ0 (embedded in B3), all k. Datum: u ↔ ν pairing;
  up-quark.md:6 (𝔲 = ν|); lepton.md:6 (ν has no generation index).
- C2 (complementary stabilisation): U_k = σ0^{2k}σ1^{−ε_k}, the other sign slot of the corpus ladder
  β_g^± = σ0^{2g}σ1^{±1} (N5; lepton-seifert-cutoff…md:3) at the same g. Datum: N5 ladder + the corpus sign
  assignment ε = (+,−,−). The rule "up = the slot the charged lepton does not occupy" is the candidate itself.
- C3 (boson core / unstabilised word): U_k = σ0^{2k} ∈ B2 (T(2,2), W = T(2,4), Z = T(2,6)): the two-strand word
  of which the charged lepton is the Markov stabilisation (lepton-boson-strand-label.md:1, N5).

Killed before evaluation (needs a free choice or is excluded by the corpus):
- K1 neutrino generation ladders (framing k: σ1⋯σ_k ∈ B_{k+1}; T(2,2k−1); T(2,2k±1) two-strand backup tower):
  the corpus gives the neutrino no generation index, so the index map is free. (The backup tower gives U = D, h = 1.)
- K2 up = mirror of down; K3 the old u = σi, d = σi⁻¹ (QuarkBraidChargeObstruction.lean): the corpus states up and
  down are not mirrors (up-quark-properties.md:5, down-quark-properties.md:7) and the reading is superseded.
- K4 bar involution q ↦ q⁻¹ applied to the down word mass: the corpus reads the bar/mirror as parity/antiparticle,
  not flavour exchange (antiparticle.md:7). Choosing it for flavour is a free reinterpretation.
- K5 Bring S5/S4 strand stabilisers, Λ²K⁵ vs Λ⁴K⁵ placement of u_R, d_R: generation-blind; any generation-blind
  up/down factor rescales a column of M and leaves every h_jk = 1 (Lemma L, to be proved).

## 3. Structural tests (symbolic q, q > 1; qualitative only)
T1 u < d; T2 c > s; T3 t > b (primary convention). Report h_12, h_23 exactly and whether ≠ 1.
Secondary (reported, not a kill): S1 d < s < b, S2 u < c < t.
A candidate "survives structure" if h_12 ≠ 1 identically and T1–T3 hold for all q > 1 (or the exact q-range is reported).

## 4. Lean
Draft only: Lemma L (column rescaling ⇒ all minors vanish; converse of the charm lemma: U = D ⇒ minors vanish)
and, for any surviving candidate, the minor as an explicit polynomial ≠ 0 over a CommRing hypothesis.

## 5. Data comparison block (only after §2–§4 are computed; nothing tuned afterwards)
q = q0 = 1.10997858275 (corpus calibration value, used as given).
Observed: running MS-bar masses at μ = M_Z, Xing–Zhang–Zhou, arXiv:1112.3112 (single source, values to be copied
into the script with the citation): m_u, m_d, m_s, m_c, m_b, m_t. Quantities: h_12 = m_c m_d/(m_u m_s),
h_23 = m_t m_s/(m_c m_b) (QCD-RG-invariant at one loop up to thresholds), and u/d, c/s, t/b.
Tolerance: PASS iff |ln(pred/obs)| ≤ ln 1.25 for every one of the five quantities. Otherwise FAIL.
The verdict is reported as is; no candidate is added, dropped or modified after seeing it.
