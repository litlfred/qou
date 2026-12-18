# Route 2 result: separate up-type words (2026-12-18)

Files: `PREREGISTRATION.md` (written before any evaluation), `route2.py` (exact sympy; data only in the last block),
`route2.out.txt` (full output), `UpWordHolonomy.lean` (draft, not built: no Lean toolchain in this session).
Corpus read-only at /home/user/qou @ 4794cec50.

## Verdict

**Structure: one candidate separates charm from strange (C2), but it cannot separate top from bottom. Data: FAIL.**

- Only one rule is fixed by corpus data alone, has h₁₂ ≠ 1 identically, and gives u < d, c > s, t > b for every
  q > 1: C2, "the up word is the other sign slot of the lepton's Markov stabilisation". It gives h₁₂ = q⁸ and
  h₂₃ = 1.
- The whole same-core family (C2, C3) has a structural limit. The cores cancel, so the holonomies see only the
  stabilisation signs ε = (+, −, −) of (e, μ, τ). So h₁₂ ≠ 1 comes **entirely** from the electron's off-ladder
  sign, and **h₂₃ = 1 is forced** (t/b = c/s). This is a theorem (`minor_23_eq_zero_of_equal_signs`).
- With the corpus word functional tr_M, every candidate has its down-type word masses in the wrong generation order
  (d > s > b for all q > 1). This is a separate obstruction to any reading of tr_M(lepton word) as the quark
  word part.
- Preregistered data block (q₀, ±25 % in log, five quantities): **every candidate FAILS.** C2 predicts
  h₁₂ = q₀⁸ = 2.30 where the data give 22.9, and h₂₃ = 1 where they give 5.38. Its u/d = q₀⁻⁶ = 0.535 is within
  tolerance, against 0.489. This is a single coincidence and is not used.

## 1. Corpus survey (file:line, relative to folio/quantum-observable-universe/)

**Up/down words.**
- `knots-particles-confinement/quark.md:1-9`: a quark is a strand of 𝓑₃ = (σ0σ1⁻¹)³ carrying 2T₃ = ±1 and a
  generation g. Up and down share everything except the weight.
- `knots-particles-confinement/knot-particle-dictionary-table4-data.md:3-8`: every quark row has the same entry
  "σ_i". Rows: u, d ← T(2,2) with partner e⁻; s, c ← T(2,4) with μ⁻; b, t ← T(2,6) with τ⁻.
- `lean/QOU/StandardModel/QuarkWordMassDeterminant.lean:12-21, 51-57` gives massUp = diag(m k·w₊) and
  massDown = diag(m k·w₋). The word part m k is left open (`:41-42`).
- `CharmStrangeLabelCollapse.lean:75-78` proves m_c m_d = m_u m_s.
  `QuarkTopRowFromWeightSymmetry.lean` uses E v₋ = v₊ to force the top row.
- **Superseded reading** (`lean/QOU/StandardModel/QuarkBraidChargeObstruction.lean:16-22`): u = σᵢ, d = σᵢ⁻¹, with
  descents T(2,3) and T(2,3)^σ, and so on. Superseded per `QuarkWordMassDeterminant.lean:20-21`. Its theorem
  `antiUp_eq_down` shows that this reading makes the anti-up equal to the down.

**Neutrino.**
- `knots-particles-confinement/lepton.md:4,6`: the neutrino is the closure of σ1 ∈ B2, framing +1, N8. It
  "carries no generation index".
- `mass-theory/neutrino-knot.md:11`: Wr = +1, Tw = 0.
- `introduction/intro-named-choices.md:7` (N5, which absorbs N8): the neutrino is σ0^{±1}, the g = 0 rung. N8 is
  merged at `:58`. The generator name differs between files (σ0 vs σ1), but this is cosmetic.

**Lepton ladder.**
- `lepton.md:3`: e = σ0σ1σ0, μ = σ0⁴σ1⁻¹, τ = σ0⁶σ1⁻¹.
- `knots-particles-confinement/lepton-ladder-relation.md:1-11`: x_n = σ0ⁿσ1⁻¹ with μ = x₄ and τ = x₆. The electron
  is off the ladder (`:25`).
- `knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md:3`: the stabilised ladder
  β_g^± = σ0^{2g}σ1^{±1}.
- N5 (`intro-named-choices.md:7`): e is conjugate to σ0²σ1, the **positive** stabilisation. μ and τ are
  **negative** stabilisations.
- `observations/lepton-connector-monodromy.md:8`: the uniform ladder ℓ_g = σ0^{2g}σ1⁻¹.
- Inconsistency: `mass-theory/lepton-mass-tower-canonical.md:15` writes τ = σ0²σ1⁻¹σ0σ1⁻¹ → 5²₁. That disagrees with
  `lepton.md:3`, where τ = σ0⁶σ1⁻¹ → T(2,6).
- Bosons (`lepton-boson-strand-label.md:1`): W = σ1⁴ and Z = σ1⁶ close to the same links as μ and τ. The leptons are
  their 3-strand stabilisations.

**Pati–Salam.** It appears only as a BSM scale. Examples: M_4C with y_b = y_τ in
`observations/miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture.md:4`, and
`lean/QOU/StandardModel/ChargedCurrentVertexFermionRowsAndBsmScales.lean:60-75`. No (u,d) ↔ (ν,e) pairing is
defined at the word level. The generation content is Λ^even K⁵ (SU(5)-type, `qou-flat-d4-operator-exhaustion.md:3`).

**The requested inconsistency.**
- `knots-particles-confinement/up-quark.md:6` defines 𝔲 = ν|_{𝓑₃,+}^↑, so the up quark is a restriction of the
  **neutrino**, which has no generation and no charge. Table 4 (`knot-particle-dictionary-table4-data.md:3`) says
  the up quark descends from **T(2,2)**, partner **e⁻**.
- Both disagree with `quark.md:5`, where the generation is that "of the lepton it descends from". The neutrino has
  none.
- The down quark has the same problem: `down-quark.md:6` gives 𝔡 = ν|^↓, while Table 4 `:4` gives T(2,2)/e⁻.
  `predicted-spectra/fundamental-particles-intro.md:12` also says "a quark is a neutrino unknot trapped in a colour
  tube".
- So the corpus has two quark-word readings: neutrino restriction (no generation) and charged-lepton descent. Both
  make u and d share a word. Neither is a Pati–Salam split (u ↔ ν, d ↔ e).

**A second inconsistency, found here (the weight line).**
- `up-quark.md:3` and `down-quark.md:3` put the up quark on K = q⁻¹ and the down quark on K = q, i.e.
  K = q^{−2T₃}, owner tap PR #11686.
- `up-quark-properties.md:2` says the up quark carries "the weight q of K", and `down-quark-properties.md:2` says
  "the up strand carries q, the down strand q⁻¹". In `QuarkTopRowFromWeightSymmetry.lean`, opK v₊ = q v₊ with
  v₊ = up.
- `QuarkWordMassDeterminant.lean:16` writes "K = q^{2T₃}" next to "d on the K = q line", which contradicts itself.
  `appendix-standard-model/quark-word-mass-determinant.md:10` also writes K = q^{2T₃}.
- Holonomies do not depend on this choice. The u < d test does, and both conventions are reported below.

## 2. Mass functional
Word part = the corpus Markov trace tr_M(β) = Tr(K^{⊗n}ρ(β))/[2]ⁿ, built on V^{⊗n} from the Hecke-normalised Ř
(`mass-theory/categorical-trace-is-the-markov-trace.md`). The script checks z = tr(σ) = q³/(q²+1) and
z̄ = tr(σ⁻¹) = z − h = 1/(q(q²+1)). It also checks that tr_M is unchanged by B2 ⊂ B3 and that tr(e) = tr(σ0²σ1).

Cores, with A_k = tr_M(σ0^{2k}):
- A₁ = (q⁴+1)/(q²+1)
- A₂ = (q⁸+q⁴−q²+1)/(q²(q²+1))
- A₃ = (q⁴+1)(q⁸−q²+1)/(q⁴(q²+1))

Down words: tr(e) = zA₁, tr(μ) = z̄A₂, tr(τ) = z̄A₃. The array is M(k,+) = tr(U_k)·w₊ and M(k,−) = tr(D_k)·w₋.
The primary convention is w₊ = q⁻¹, w₋ = q.

## 3. Candidates and exact results (symbolic q; ratio "up/down" = M(k,+)/M(k,−))

| cand | rule (corpus datum) | h₁₂ | h₂₃ | u<d | c>s | t>b |
|---|---|---|---|---|---|---|
| C0 | U = D (current corpus) | 1 | 1 | all q>1 | never | never |
| C1 | U_k = ν = σ0 for all k (u↔ν; ν has no generation, lepton.md:6) | q⁶(q⁴+1)/(q⁸+q⁴−q²+1) | q²(q⁸+q⁴−q²+1)/((q⁴+1)(q⁸−q²+1)) | all q>1 | **never** | **never** |
| C2 | U_k = σ0^{2k}σ1^{−ε_k}, the unused sign slot of N5's β_g^± | **q⁸** | **1** | all q>1 | all q>1 | all q>1 |
| C3 | U_k = σ0^{2k} ∈ B2: the core of which ℓ_k is the stabilisation (Hopf, W, Z) | q⁴ | 1 | only q > 1.1939 (root of x⁵−x²−1) | all q>1 | all q>1 |

Per-flavour up/down ratios, primary convention:
- C2: q⁻⁶, q², q².
- C3: (q²+1)/q⁵, (q²+1)/q, (q²+1)/q.
- C1: (q²+1)/(q²(q⁴+1)), q⁴(q²+1)/(q⁸+q⁴−q²+1), q⁶(q²+1)/((q⁴+1)(q⁸−q²+1)).

Exact (1,2) minors:
- C2: (q²−1)(q⁴+1)²(q⁸+q⁴−q²+1)/(q⁴(q²+1)³). Nonzero for every q > 1.
- C1: (q⁶−1)(q⁴−q²+1)/(q²+1)³. Nonzero for every q > 1.

With the alternative weight convention (w₊ = q, w₋ = q⁻¹), the holonomies are unchanged:
- C2 still passes T1–T3 for all q > 1 (up/down = q⁻², q⁶, q⁶).
- C0 and C1 flip: u < d fails, while c > s and t > b hold.
- C3 fails u < d for all q > 1.

**Secondary tests.** S1 (d < s < b) fails for every candidate at every q > 1, because tr_M(ℓ_k) decreases with k.
S2 (u < c < t) holds for C2 and C3.

**Structural reading.** Write U_k = A_k·s_U(k) and D_k = A_k·s_D(k), with a shared core and stabilisation factors
s ∈ {z, z̄}. Then

h_jk = s_U(k)s_D(j)/(s_U(j)s_D(k))

with no cores in it. In C2 the factors are s_U = (z̄, z, z) and s_D = (z, z̄, z̄). This gives h₁₂ = (z/z̄)² = q⁸
and h₂₃ = 1.

Sensitivity check: if the electron were on the uniform ladder, x₂ = σ0²σ1⁻¹ (`lepton-connector-monodromy.md:8`),
then ε = (−,−,−) and C2 collapses to h ≡ 1. Route 2's only structural success therefore rests on the corpus's
electron-sign anomaly (N5: e ~ σ0²σ1). It cannot reach h₂₃ ≠ 1, because μ and τ share a sign.

## 4. Killed options (preregistered, not evaluated)

- **K1: neutrino generation ladders.** Candidates: framing k (σ1⋯σ_k ∈ B_{k+1}), T(2,2k−1), or the two-strand
  backup tower. The corpus gives ν no generation index, so the index map would be a free choice. The backup tower
  gives U = D and h = 1.
- **K2/K3: up = mirror of down, and the old u = σᵢ, d = σᵢ⁻¹.** Contradicted by `up-quark-properties.md:5` and
  `down-quark-properties.md:7` ("not mirrors"; mirror = parity/anti-up). Superseded in Lean.
- **K4: q ↦ q⁻¹ bar on the word mass.** The corpus reads bar/mirror as antiparticle (`antiparticle.md:7`), not as
  flavour.
- **K5: Bring S5/S4 stabilisers, and Λ²K⁵ (u_R) vs Λ⁴K⁵ (d_R).** No generation-resolved datum exists. Any
  generation-blind up/down factor gives `minor_eq_zero_of_generation_blind_factor`: all minors vanish.
- **Pati–Salam as such.** The corpus has no word-level (u,d) ↔ (ν,e). With the corpus ν it reduces to C1, which
  fails c > s structurally (the up row is generation-constant and the down row decreases).

## 5. Lean draft (`UpWordHolonomy.lean`, over CommRing, no sorry, not built)

- `minor_eq_zero_of_shared_words`: U = D ⇒ every minor = 0. This is the converse direction of the charm lemma.
- `minor_eq_zero_of_generation_blind_factor`: U = c·D ⇒ every minor = 0.
- `minor_stabilised`: minor_jk = A_j A_k w₊ w₋ (s_U(k)s_D(j) − s_U(j)s_D(k)).
- `minor_23_eq_zero_of_equal_signs`: the forced h₂₃ = 1.
- `minor_12_complementary`: minor = A₀A₁w₊w₋(z² − z̄²).
- `markov_square_difference`: q²(q²+1)²(z² − z̄²) = q⁸ − 1.
- `markov_hecke_step`: q(z − z̄) = q² − 1, assuming q²+1 is a unit.

Human-readable equivalents are in the module docstring. Proofs use `ring` and `linear_combination` only. They still
need a type-check: in `minor_12_complementary`, the `simp only` lemma names for `![…]` evaluation are the
likeliest thing to need adjusting.

## 6. Preregistered data comparison (separate block; `route2.py` end)

Inputs: q₀ = 1.10997858275 (corpus). Masses are MS-bar at M_Z from Xing–Zhang–Zhou, arXiv:1112.3112:
m_u = 1.38 MeV, m_d = 2.82, m_s = 57, m_c = 638, m_b = 2860, m_t = 172100 MeV. **These values were typed from
memory of that paper's table and not re-fetched in this session; verify them.** No verdict is near the
threshold, so a small correction cannot change any outcome. Observed: h₁₂ = 22.87, h₂₃ = 5.376, u/d = 0.489,
c/s = 11.19, t/b = 60.17. Tolerance: |ln(pred/obs)| ≤ ln 1.25 on all five quantities.

| cand | h₁₂ | h₂₃ | u/d | c/s | t/b | verdict |
|---|---|---|---|---|---|---|
| C0 | 1.000 | 1.000 | 0.812 | 0.812 | 0.812 | FAIL |
| C1 | 1.312 | 0.848 | 0.719 | 0.944 | 0.800 | FAIL |
| C2 | 2.304 (q₀⁸) | 1.000 | 0.535 (ok) | 1.232 | 1.232 | FAIL |
| C3 | 1.518 | 1.000 | 1.325 | 2.011 | 2.011 | FAIL |

The holonomy deficit is about an order of magnitude: the observed ln h₁₂ = 3.13, against C2's 8 ln q₀ = 0.835.
No integer exponent of the form "stabilisation sign" can supply it without a free choice.

## 7. Open questions
1. **Which electron word is right?** It is the only thing that separates generation 1. Off-ladder σ0σ1σ0 ~ σ0²σ1
   (N5) or on-ladder x₂? The corpus uses both (lepton.md vs lepton-connector-monodromy.md / lepton-ladder-relation).
2. **h₂₃ ≠ 1 needs μ and τ to differ in something other than the core.** Within route 2 the only options are a
   different stabilisation pattern (not in the corpus) or a non-shared core. In route 3 terms, that means mixing
   E/F between generations.
3. **tr_M of the lepton words decreases with generation** (d > s > b). The corpus already notes that bare Markov
   trace ratios are O(1) (`lepton-mass-tower-canonical.md:15`). Any route that reads quark word parts from tr_M
   inherits the wrong order. The corpus's period-dressed lepton functional would be needed instead, and it has no
   word-level definition for quarks.
4. **Corpus fixes the owner may want:**
   - up-quark.md:6 / down-quark.md:6 (ν-restriction) vs Table 4 (lepton descent);
   - the K = q^{±2T₃} sign (four files disagree);
   - τ word in lepton-mass-tower-canonical.md:15.

## 8. Prior art used
- Pati–Salam, PRD 10 (1974) 275: lepton as fourth colour, u ↔ ν. No arXiv.
- Minimal SO(10) with a single 10 Higgs gives Y_u ∝ Y_d and CKM = 1: Babu–Mohapatra, hep-ph/9209215 (the no-go this
  gap instantiates).
- Jones, Ann. Math. 126 (1987): Hecke algebra Markov trace, z and z̄ under ± stabilisation. No arXiv.
- Braided-preon models that give u and d distinct twist/braid data: Bilson-Thompson, hep-ph/0503213;
  Bilson-Thompson–Markopoulou–Smolin, hep-th/0603022. There the up/down distinction is generation-blind, which is
  the K5 situation.
- Running quark masses at M_Z: Xing–Zhang–Zhou, arXiv:1112.3112 (data block only).
