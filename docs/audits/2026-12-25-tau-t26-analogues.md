# T(2,6) analogues of the five C0 results (#15838 list) — result, 2026-12-25

τ = σ₀⁶σ₁⁻¹ (T(2,6), writhe 5, lk 3); e = σ₀σ₁σ₀; μ = σ₀⁴σ₁⁻¹. Repo: origin/main as of 2026-12-25.
Preregistration: `PREREGISTRATION.md`, written before any τ computation. All computations exact
(sympy, symbolic q). Each script first reproduces the existing e/μ/C0 values from the Lean; all did.
No measured value used. Lean: 5 drafts, **all compile** (lean-direct, v4.24.0, `-DautoImplicit=false`),
0 sorry, `#print axioms` = standard three only (or none).

## Verdicts

| # | C0 result | Verdict for τ = σ₀⁶σ₁⁻¹ |
|---|---|---|
| 1 | LinkAnnulusGenerationIndex: e, μ, C0 ↦ 0, 1, 2 | **FAILS.** gen(τ) = 1 = gen(μ). Linking number (1, 2, 3) separates the ladder, and on T(2,2k) gen = min(1, lk−1), so gen is redundant (and loses information). |
| 2 | Koide §5: Q = 1/3 at q = 1; q¹² skein differences | **q = 1 part HOLDS** (m_τ(1) = 4, doublet part 0, Q = 1/3). **Skein part CHANGES FORM**: no relation of the C0 monomial shape. Instead there is a uniform ladder step (below). |
| 3 | LeptonMassAtI: the ladder doubles at q = i | **FAILS as stated; HOLDS in corrected form.** J(i) = −2, 4, −6 = (−1)^k·2k = ±(2 − tr ρ). The ladder is **arithmetic** (ratio −3/2, not −2). |
| 4 | FramedGNS ordering theorems (§3; also §2 GenDeg) | **FAILS as stated; a different order holds.** Framed norm: e < τ < μ for q ≥ 11/10 (τ < μ for all q > 1). Full twist: μ < e < τ for q ≥ 11/10. §2: GenDeg(τ) = 0, same as μ. |
| 5 | AdjointTorsion §4: Alexander "ordering inversion" | **FAILS (no inversion); HOLDS in a monotone form.** Δ_e < Δ_μ < Δ_τ on (q,q) for every q ≠ 0. On (q,q⁻¹) the values are 1, 2, 3 = lk. |

## 1. Generation index (counter-computation)
- Δ_τ = deltaTorus 3 = 1 + t₁t₂ + (t₁t₂)². Profile (parallel, antiparallel genus) = (2, 0), so genIndex = 1.
  This is already a theorem on main (`torus_genIndex`), so the ladder reads 0, 1, 1.
- Alternatives in the file, evaluated on τ: lk mod 3 = 1, 2, 0 and liftComponents = 1, 1, 3, exactly as with C0.
  PSL(2,5) orders: **2, 3, 5** (with C0 they were 2, 3, 2). This invariant belongs to the braid word,
  not to the link: σ₀²σ₁⁻¹, also a Hopf word, has order 3 and would collide with μ. Along σ₀^{2k}σ₁⁻¹ the
  orders are 3, 3, 5, 2, 5 for k = 1..5. Not proposed: it is post hoc and depends on the word.
- **Corpus-defined replacement.** `prop:three-generations-even-ladder`
  (knots-particles-confinement/three-generations-even-ladder.md) already indexes generations by k in T(2,2k),
  k ∈ {1, 2, 3}. Here k = lk = (parallel Seifert genus) + 1. The parallel genus, already in the file
  (`torus_profiles`: 0, 1, 2), separates e, μ, τ, but on this family it equals lk − 1.
  **So on the T(2,2k) ladder, linking number makes the annulus index redundant.** gen is a function of lk
  (0 if lk = 1, else 1), and it fails to separate μ from τ. Every corpus invariant checked that does separate
  the ladder (parallel genus, determinant 2k, J(i), Δ(q,q⁻¹)) is a function of lk.
- Lean `T26AnnulusIndexCheck.lean`: decide-checks components = 2, lk(τ) = 3, the gen values 0, 1, 1,
  the parallel genera 0, 1, 2, lk mod 3, the lift count and both PSL orders. It compiles against a private
  rebuild of the source module (the shared olean is stale after #15838).

## 2. Koide §5
- m_τ(q) = massWord q 5 (ρ(σ₀)⁶ρ(σ₁)⁻¹) = (q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸. Lean `massWord_tau6`,
  stated ring-first (2026-12-25 strangler fix) with the denominator-cleared
  `NeutrinoKnotWordRingMass.massWord` over [CommRing R], `q * qi = 1`, so 1/q¹⁸ reads qi¹⁸.
- m_e(1) = m_μ(1) = m_τ(1) = 4, so threeDoubletVec = 0 and Q(1) = 12/36 = 1/3. This holds for the same
  reason as with C0: every two-component closure has mass 2² at q = 1.
- Ladder steps, cleared: q¹²(m_e − m_μ) = (q⁶−1)(q⁶+1) and q¹⁸(m_μ − m_τ) = (q⁶−1)(q¹⁰+1).
  The family σ₀^{2k}σ₁⁻¹ (writhe 2k−1) gives **q^{6(k+1)}(m_k − m_{k+1}) = (q⁶−1)(q^{4k+2}+1)** for
  k = 1..5 by exact computation (stated, not proved in Lean for general k).
- C0 shape fails: (m_τ − m_e)/(m_e − m_μ) = (q⁴+1)(q⁶−q²+1)/(q⁶(q⁴−q²+1)) and
  (m_τ − m_μ)/(m_μ − m_e) = (q¹⁰+1)/(q⁶(q⁶+1)). Neither is a power of q.
- Lean `T26KoideSkein.lean`: `tau6_skein_steps_and_singlet_collapse` over [CommRing R] (both steps, the
  cross-relation q⁶(q⁶+1)(q⁶m_μ − m_τ) = (q¹⁰+1)·q⁶(m_e − m_μ) in cleared form, m_τ(1) = 4, doublet = 0),
  plus `massWord_tau6`.

## 3. Ladder at q = i
- J_τ = (q⁴+1)(q⁸−q²+1)/q¹⁸. J_τ(±i) = −6. tr ρ(τ) = 8 (ρ(τ) = [[7,6],[1,1]]), so J_τ(i) = 2 − tr.
  |J| = 2, 4, 6 are the determinants of T(2,2k), which equal 2·lk.
  Along the family, J_k(i) = (−1)^k·2k for k = 1..6 (exact).
- Counter-computation to "doubles": J_τ(i)/J_μ(i) = −6/4 = −3/2 ≠ −2.
- Lean `T26LeptonMassAtI.lean` (over [CommRing F], i·i = −1, Ring.inverse as in the source):
  `reduced_at_i_tau6` (−2, 4, −6), `reduced_eq_two_sub_trace_tau6`, and
  `ladder_at_i_arithmetic` (J_μ = −2J_e and 2J_τ = −3J_μ, division-free).

## 4. Framed GNS / full twist / generic degree (writhe 5 for τ)
- Framed norm: q²²(F_τ − F_μ) = −(q²−1)(q⁴+1)² **identically**, so F_τ < F_μ for every q > 1.
  q²²(F_τ − F_e) = (q²−1)(q²⁶ + 2q²² + 2q¹⁸ − 2q¹⁶ − 2q¹² − 2q⁸ − 2q⁴ − 1). Its only root in q > 1 is
  q ≈ 1.050797, so F_τ < F_e on (1, 1.0508) and F_e < F_τ beyond it.
  Hence on the source's interval (1, 6/5] **no single chain holds**: τ < e < μ near 1, then e < τ < μ.
  The C0 chain e < μ < C0 with τ in C0's slot fails for every q > 1.
- Full twist: q⁵(FT_τ − FT_μ) = (q²−1)(q¹⁸+q¹⁴−q¹²+q¹⁰−q⁸+q⁶−q⁴+q²−1) > 0 for q > 1;
  q⁵(FT_τ − FT_e) = (q²−1)(q⁴+1)(q¹⁴−q⁸−1) > 0 for q > 1.076360.
  With the source's μ < e (q ≥ 11/10): **μ < e < τ**. τ is on top, where C0 was at the bottom.
- GenDeg: tauGenDegScaled(τ) = 0, same as μ. By exact computation it is 0 for every σ₀^{2k}σ₁⁻¹, k = 1..5
  (all negative Markov stabilisations), while e = σ₀σ₁σ₀ gives q⁶ − q⁻⁶. So the §2 "μ vanishes, e does not"
  contrast comes from the choice of words, not from the link.
- Lean `T26FramedGNSOrder.lean` (imports the source module, [CommRing R], q : Rˣ; orders over
  [LinearOrder K] [IsStrictOrderedRing K]): exact traces, `tauGenDegScaled_tau6`, `framed_tau6_sub_mu`,
  `framed_tau6_sub_e`, `fullTwist_tau6_sub`, `framedGNSScaled_e_lt_tau6_lt_mu` (11 ≤ 10q),
  `fullTwistTraceScaled_mu_e_lt_tau6` (11 ≤ 10q). The bounds use only (10q)^n ≥ 11^n.

## 5. Two-variable Alexander
- Δ_τ(q,q) − Δ_μ(q,q) = q⁴ and Δ_μ − Δ_e = q². On (q,q⁻¹): 1, 2, 3. τ is never below e, so there is no
  inversion. The C0 statement needed 1 < q and q² − q − 1 < 0; the τ statement needs only q ≠ 0.
- Lean `T26AlexanderOrder.lean`: `alex_ladder_differences` ([CommRing]) and
  `lepton_two_var_alexander_order_tau6` (ordered ring, q ≠ 0, q·q⁻¹ = 1).

## Pattern across all five
On the ruled ladder every quantity examined is monotone in k = lk, or a function of it:
mass at 1 (constant), J(i) = (−1)^k·2k, Δ(q,q⁻¹) = k, parallel genus k − 1, and the full twist increasing.
The C0 results that singled out the third generation (gen = 2, the doubling, the inversions,
"C0 at the bottom") all fail. The framed norm is the only non-monotone exception: τ sits between e and μ.

## Files (all under t26-analogues/)
- `PREREGISTRATION.md`
- `compute/compute.py`, `compute2.py`, `compute3.py`, `compute4.py`, `output.txt`. The scripts were run from
  this folder; compute2 and compute4 load compute.py from their own folder.
- `lean/T26AnnulusIndexCheck.lean`, `lean/T26KoideSkein.lean`, `lean/T26LeptonMassAtI.lean`,
  `lean/T26FramedGNSOrder.lean`, `lean/T26AlexanderOrder.lean`. The namespace is `QOU.T26.*`, a draft name.
  Build: LEAN_PATH = restored .lake package libs + paper lib. T26AnnulusIndexCheck needs fresh oleans of
  EssentialSeparatingLinkCount and LinkAnnulusGenerationIndex, because the shared ones predate #15838
  (they still carry wTau names). They were compiled privately for this check. The other four import
  only unchanged declarations.

## Caveats / open
- Nothing was pushed or committed. Moving these into the paper is a math PR (owner card first).
- The general-k laws (ladder step, J_k(i) = (−1)^k·2k, GenDeg = 0 on σ₀^{2k}σ₁⁻¹) are checked only for
  k ≤ 5 or 6. A Lean proof by induction on k is possible future work.
- Stale shared oleans: LinkAnnulusGenerationIndex.olean is missing, and the KoideSingletDoubletEquipartition
  and LeptonWordsCatMap oleans carry pre-#15838 names. This is for the merge manager's cache lane.
