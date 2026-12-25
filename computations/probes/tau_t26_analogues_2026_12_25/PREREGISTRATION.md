# PREREGISTRATION — T(2,6) analogues of the five C0 results (2026-12-25)

Written before any τ computation. τ := σ₀⁶σ₁⁻¹ (closure T(2,6), writhe 5, lk 3).
e := σ₀σ₁σ₀ (writhe 3), μ := σ₀⁴σ₁⁻¹ (writhe 3). C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹ (writhe 1) is the
excluded word the existing Lean is about. Repo head: origin/main fetched 2026-12-25.
No measured value is used anywhere; q is a symbol (sympy, exact). No PDG comparison is
part of this task. The verdict criterion is algebraic identity / exact sign, not a miss.

Encodings are taken verbatim from the Lean modules (copied into compute.py):
genZ (LeptonChargeClassTrace), r21a/r21b/r21bInv + massWord (WeightSpaceMarkov /
MassReadingForced), gen21/qGen21/strain21/framedGNSScaled/fullTwistTraceScaled/
tauGenDegScaled (LeptonFramedGNSAndStrainOrder), alexE/alexMu/alexC0 (AdjointTorsion §4),
genIndex/alexProfile/deltaTorus/img5/pslOrder (LinkAnnulusGenerationIndex).
Sanity gate: each script first reproduces the existing e, μ, C0 values in the Lean; if
any reproduction fails, the τ value is not reported.

## What will be computed

1. LinkAnnulusGenerationIndex.
   a. Alexander profile (parallel, antiparallel genus) and genIndex of Δ_τ = deltaTorus 3.
   b. Alternatives in the file evaluated on τ: lk mod 3, liftComponents, PSL(2,5) order.
   c. Candidate corpus replacements separating e, μ, τ: linking number lk; parallel
      Seifert genus h(L₊) (already in the file as orientedGenus 1); writhe; length.
      Decide whether gen (and the replacements) are functions of lk on T(2,2k).
   Verdict: holds iff gen(e,μ,τ) = (0,1,2).
2. Koide §5. m_τ(q) := massWord q 5 (r21a⁶ · r21bInv) (writhe w = 5, as the C0 file uses
   w = writhe). Compute q^N m_τ cleared, m_τ(1), the doublet part at q = 1, Koide
   Q(1) = Σm/(Σ√m)², and the skein differences q^N(m_τ − m_μ), q^N(m_τ − m_e) in factored
   form; test whether the C0 relation  m_X − m_e = q⁴(m_e − m_μ)  holds with X = τ, and
   whether any relation of the same shape m_τ − m_μ = q^a (m_μ − m_e) holds.
   Verdict: "q=1 part" holds iff m_τ(1) = 4; "skein part" holds iff an identity of the
   same shape exists (report the exact difference otherwise).
3. LeptonMassAtI. J_τ := m_τ/(q²+1), J_τ(i) with i² = −1; tr imgZ(τ); check
   |J_τ(i)| = |2 − tr imgZ(τ)|; ratio J_τ(i)/J_μ(i). Verdict: "doubles" holds iff ratio = −2.
4. LeptonFramedGNSAndStrainOrder. framedGNSScaled q 5 τ and fullTwistTraceScaled q 5 τ
   as Laurent polynomials; signs of the differences with μ (and e) on q ∈ (1, 6/5] and on
   q ≥ 11/10 respectively (exact: factor, real roots via sympy real_roots / Sturm).
   Also tauGenDegScaled q τ (§2 identity). Verdict per ordering: holds iff the same
   strict chain with τ in C0's slot holds on the same interval; otherwise report the
   ordering that does hold and where.
5. AdjointTorsion §4. Δ_τ(t₁,t₂) = 1 + t₁t₂ + (t₁t₂)² (sweep doc / deltaTorus 3).
   Evaluate at (q,q) and (q,q⁻¹); compare with Δ_e, Δ_μ under 1 < q, q²−q−1 < 0.
   Verdict: the "inversion" holds iff τ sits below e on either locus.

## Lean
For each item that holds or holds in a corrected form: one draft file per result under
t26-analogues/, over [CommRing R] (ordered results over [LinearOrder R]
[IsStrictOrderedRing R], as in the source module), each with a docstring in plain words.
Build single files with lean-direct against cached oleans if the v4.24.0 toolchain and
cache are usable within 15 minutes; otherwise ship unbuilt and say so.
