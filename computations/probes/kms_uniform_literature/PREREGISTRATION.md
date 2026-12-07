# KMS/Haar versus uniform state at the weak vertex (preregistered, scope a)

Issue #12597. Written and committed BEFORE probe.py exists or runs. Nothing here is Derived;
nothing is wired. q₀ is used only for numerical illustration; F_req = 0.824946708 (scored Q
against the CODATA comparison target) is a comparison target only and enters no identity.

Literature basis (docs/audits/2026-12-07-kms-versus-uniform-state-literature.md): Woronowicz 1987
(1.22) and App. A2; Bichon–De Rijdt–Vaes math/0502018 eq. (1.1); Hadfield–Krähmer math/0405249;
Habbestad–Neshveyev arXiv:2111.10911 Lemma 1.4.

Notation: [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹), o = (q − q⁻¹)/(q + q⁻¹), spin-j block of dimension n = 2j+1
with Q = diag(q^{n−1}, q^{n−3}, …, q^{1−n}), dim_q = Tr Q = [n].

## Tests and pre-stated outcomes

T1 (exact, sympy). Per-vertex density uniform/Haar on the top weight of the spin-½ block is
(dim_q/dim)·Q⁻¹_top = ([2]/2)·q⁻¹ = 1/(1+o); hence (1+o)⁻² = q⁻²·([2]/2)², and ([2]/2)² = 1/(1−o²).
Expected: all three identities hold exactly.

T2 (exact). Conjugation (top ↔ bottom weight, Q → Q⁻¹) sends the two-vertex factor to
q²·([2]/2)² = (1−o)⁻²; the ratio of the two directions is q⁴. Expected: exact.

T3 (bound, exact + 80 dps). The reversal-symmetric part of a k-vertex product of spin-j densities
(geometric mean of the two directions) is (dim_q/dim)^k = ([n]/n)^k. Claim: [n]/n ≥ 1 for real q > 0
(equality iff q = 1 or n = 1), so for k ≥ 1 the symmetric part is ≥ 1 and cannot equal F_req < 1.
Expected: [n]/n − 1 is a sum of nonnegative terms (check symbolically for n ≤ 8) and > 0 at q₀.

T4 (lead, scan with decoys). Allow k ∈ {−4..−1} (Haar over uniform) and n ∈ {2..10}. Count
(n,k) with |([n]/n)^k / F_req − 1| < 1 %. Decoy null: the same grid at 200 values of q drawn
uniformly in [1.05, 1.17] (seeded), mean hit count. Expected: hits, if any, only at n ≥ 6, with an
observed count not above the decoy mean by a margin; any hit is selection, not evidence, and is
not wired.

T5 (HN Lemma 1.4, exact). On C² take A antilinear with matrix [[0, −q^{1/2}],[q^{−1/2}, 0]]
(the SU_q(2) tensor ξ_A = q^{-1/2}·e₁⊗e₂ − q^{1/2}·e₂⊗e₁ up to normalisation). Check that e = [ξ_A]
satisfies (e⊗1)(1⊗e)(e⊗1) = λ⁻¹(e⊗1) on (C²)^{⊗3} with λ = (q+q⁻¹)² = [2]², and that λ = 4 iff
|A| is scalar iff q = 1. Expected: exact.

T6 (implied temperature, report only). Solve (1 + tanh(β ln q₀))⁻² = F_req for β at 80 dps.
Expected: β within a few % of 1 but not 1 (because (1+o)⁻² misses F_req by −0.54 %). This is a
post-hoc number; it is reported, not used, and not a candidate.

T7 (Kac obstruction, exact). [2]_q = m ∈ ℤ_{≥2} iff q = (m ± √(m²−4))/2; at q₀, [2] is not an
integer. Expected: [2]_{q₀} ∈ (2, 3).

What would refute the literature verdict: T1–T3 or T5 failing. T4 hits beyond the decoy mean
would be recorded as an open lead, not a result.
