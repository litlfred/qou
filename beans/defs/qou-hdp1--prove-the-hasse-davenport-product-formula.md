---
# qou-hdp1
$schema: bean/1.0.0
title: 'Prove the Hasse-Davenport product formula (HasseDavenportProduct), via Stickelberger'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-proof
    - mathlib-gap
created_at: 2026-12-22T22:40:00Z
updated_at: 2026-12-22T22:40:00Z
parent: qou-vwtg
---

`QOU.Transcendental.Zeta.GammaGaussSpectralDual.HasseDavenportProduct` (QOU/Core/HasseDavenportProduct.lean) is a cited `Prop`; orders 1 and 2 are proved, and `hasseDavenportProduct_of_three_le` reduces it to orders n >= 3. Consumers: GammaGaussSpectralDual and four of its submodules.

## Route (checked 2026-12-22)
No elementary proof is known to me or found in the literature search: Berndt-Evans-Williams 11.3 and Fuselier-Long (arXiv 1510.02575, Remark after Thm 2.7) prove it from Stickelberger's congruence; Cohen (arXiv 1809.10904, Thm 4.19) calls it "considerably more difficult" than the other Gauss-sum relations; the other proof is Gross-Koblitz. Mathlib has neither Stickelberger nor Gross-Koblitz. The repo cites Stickelberger as the class StickelbergerTateType.

Plan: the ratio R of the two sides lies in Z[zeta_p, zeta_(q-1)][1/p]. (1) every conjugate of R has absolute value 1 (from g(chi) g(chi^-1) = chi(-1) q); (2) Stickelberger's valuation theorem makes R an algebraic integer, so R is a root of unity (Mathlib: NumberField.Embeddings.pow_eq_one_of_norm_eq_one); (3) Stickelberger's congruence modulo the next power of the prime above p makes R = 1.

## Slices, smallest useful first
A. Stickelberger's congruence over a prime field, ring-first: in a commutative ring with a p-th root of unity zeta, lambda = zeta - 1, p in (lambda^(p-1)), and a multiplicative omega with omega(x) = x mod (lambda^(p-1)): a! g(omega^-a) = -lambda^a mod lambda^(a+1), 0 <= a <= p-2. Medium (one module). Useful alone: it is the core lemma of every Stickelberger proof, and it gives the p-adic valuation of Gauss sums over F_p.
B. The same over F_q, q = p^f, with the digit sum s(a): Gauss sum = Teichmueller character twisted by Frobenius; product over the f digits. Large.
C. R is a root of unity: absolute values of conjugates, integrality from A/B, Kronecker. Medium.
D. R = 1 from the congruence. Medium.
E. Transfer from the cyclotomic field to MulChar F C (any embedding) and state it over any field of characteristic not p containing the roots of unity. Medium.
Over prime fields, A + C + D + E prove the formula; B is needed for general F.

## Claimed
2026-12-22 22:40Z by thread "Complete the surreals appendix results" (session https://claude.ai/code/session_01Qmmkt6phGnFTJXWX45QCxS). Starting slice A. Owner card before any PR.

## Progress 2026-12-22 23:05Z
- Slice A done on branch `claude/hasse-davenport-stickelberger` (head below): `MathlibExt/StickelbergerCongruence.lean`, namespace `Stickelberger`. `gaussSum_congr`: for an ideal I with p ∈ I, λ^(a+1) ∈ I and ω(x) ≡ x mod I, a!·Σ_{x<p} ω(x)^(p-1-a)(1+λ)^x + λ^a ∈ I (0 ≤ a ≤ p-2). Ring-first, any CommRing, no division, no `classical`; axioms propext/Classical.choice/Quot.sound only. Strangler diff clean vs e279a1d3e1; KG PASS.
- Next: owner card for a PR; independent agreement review; then slice C.

## Progress 2026-12-22 23:55Z
- Slice A: PR 17763 (owner approved merge 23:21Z; handed to steward at 6a8354e9f9).
- Slice C done on branch `claude/project-thread-dj3ne9` (head fb560ff5ae): `MathlibExt/HasseDavenportNorm.lean`. |g(χ)|²=q; both sides have |·|²=q^n; `norm_map_lhs_eq_norm_map_rhs` for characters valued in any domain K with injective σ : K → ℂ; `exists_pow_eq_one_of_lhs_eq_mul_rhs` (K a number field, R integral ⇒ R root of unity, Kronecker). `pow_ne_one_of_mul_pow_ne_one` derives χ^n ≠ 1 from the HD hypotheses. Independent review AGREE-WITH-NITS, nits applied. Strangler clean vs dff1746b24 with a base-ring exception entry (finite field F, number field K).
- Open for E (found by review): HasseDavenportProduct is over ℂ; the transfer needs ℂ-valued χ, ρ, ψ to factor through a number field (ℚ(ζ_{p(q-1)})).
- Next: slice D (integrality of R and R = 1 via the Stickelberger congruence).

## Progress 2026-12-23 01:25Z
- Slice A merged: PR 17763. Slice C: draft PR 17878 (owner card "Open the draft" 00:23Z).
- Literature (literature-first): Jakubec, "An elementary proof of the Davenport–Hasse relation", Math. Slovaca 51 (2001) 175–178 (https://dml.cz/handle/10338.dmlcz/136803) proves the PRODUCT relation over Z/pZ with no Stickelberger valuation theory and no integrality of the ratio: (i) the congruence τ(χ^i) ≡ π^i/i! mod 𝔭^S (= slice A), (ii) a factorial identity mod p, (iii) every Galois conjugate of α−β lies in 𝔭^{M_j}, (iv) archimedean bound |σ(α−β)| ≤ 2p^{l/2} (= slice C bound), (v) the norm of α−β is an integer divisible by more powers of p than its size allows, so α = β. Valid for p ≥ 5.
- Revised plan: route D' = Jakubec for F = F_p: D'1 abstract norm lemma (integral x, all |σx| ≤ B, p^m | N(x), B^d < p^m ⇒ x = 0); D'2 cyclotomic setup (prime 𝔓 of ℤ[ζ_{p(p-1)}] over p, Teichmüller ω with ω(x) ≡ x mod 𝔓) to instantiate slice A; D'3 factorial identity mod p; D'4 assemble. General F_q still needs Stickelberger with digit sums (slice B) or a reduction; p = 2, 3 need separate handling.

## Progress 2026-12-23 01:55Z
- On draft PR 17878 (branch claude/project-thread-dj3ne9, head below): `MathlibExt/NormBound.lean` (Jakubec step: small conjugates + norm divisible by a larger integer ⇒ 0) and `MathlibExt/FactorialMultiplication.lean` (in any CommRing with kl+1=0: l^{rl}∏(r+mk)! = (rl)!∏(mk)!). Strangler clean, KG PASS.
- Remaining for F_p (Jakubec D'2+D'4), the hard part: cyclotomic setting in A = 𝓞 of ℚ(ζ_{p-1}, ζ_p).
  * Slice A's hypotheses can be met without prime-ideal theory: φ : ℤ[ζ_{p-1}] → ZMod p, ζ_{p-1} ↦ a generator g; 𝔭 = ker φ; Teichmüller ω(x) = ζ_{p-1}^{log_g x}, so ω(x) − x ∈ 𝔭; I = λ^{a+1}A + 𝔭A with λ = ζ_p − 1 (p ∈ λ^{p-1}A).
  * The obstacle is the norm step: needs 𝔐 = ker(A → ZMod p), with absNorm 𝔐 = p (easy, by surjectivity), and 𝔭A ⊆ 𝔐^{p-1} (ramification e = p−1, f = 1). That is the piece that needs real cyclotomic ramification theory in Mathlib.
  * Plus Galois conjugates σ_j ∈ Gal(K/ℚ(ζ_p)) acting on the Gauss sums (map_gaussSum from slice C), and p ≥ 5 (p = 2, 3 separately).
- Size estimate: D'2 large (cyclotomic ramification, several hundred lines); D'4 medium.

## Progress 2026-12-23 02:40Z — refined plan for the cyclotomic step (no ramification theory)
- Work modulo p^N instead of in 𝓞_K: A_N = (ℤ/p^N)[λ]/(Φ_p(1+λ)), with the Teichmüller character ω : 𝔽_p → ℤ/p^N (done: `MathlibExt/TeichmullerLift.lean`, ω(x) = x̃^(p^(N-1))). In A_N, p ∈ λ^{p-1}A_N (Φ_p(1+λ) is Eisenstein) and ω(x) − x ∈ pA_N, so slice A applies with I = λ^M A_N: g(ω^{-a}) ≡ −λ^a/a!.
- Norm step: x = α − β ∈ ℤ[ζ_{p-1}, ζ_p]. Each embedding φ_c of ℤ[ζ_{p-1}] → ℤ/p^N (ζ_{p-1} ↦ a Teichmüller root, one per conjugate) sends N_{K/L}(x) into p^{M_c}; the product over c is N_{K/ℚ}(x) mod p^N, so p^{ΣM_c} | N(x). Norm compatibility with base change plus N(λ) = ±p.
- Then `NormBound.eq_zero_of_norm_lt` with the bound from slice C.

## Progress 2026-12-23 03:25Z
- Draft PR 17878 (head pushed 03:2xZ) also has `MathlibExt/CyclotomicUniformizer.lean`: p = λ^(p-1)·unit when Φ_p(1+λ)=0 and p nilpotent; `gaussSum_congr_pow` (Stickelberger mod λ^(a+1) in e.g. (ℤ/p^N)[ζ_p]).
- Coordination: the open-conjectures thread (issues 17932, 17914) has, pending an owner card, `MathlibExt/Stickelberger/{DigitSum,Teichmuller,Exponents,GaussMonomial}.lean` (patch /mnt/project-files/open-conjectures-lane/koblitz-ogus-stickelberger.patch). `gauss_monomial_iff` should give HD up to a root of unity over every F_q (exponents match by Σ_{j<n}<x+j/n> = <nx>+(n-1)/2). `exists_mulChar_lift`/`gaussSum_map` do the transfer. That thread is also doing Gross–Koblitz over F_p: leave it to them. I import their files rather than copy; whoever lands second drops the duplicates (gaussSum_map, norm_gaussSum_sq).
- Plan for R = 1: (i) R is independent of ψ (gaussSum_mulShift: both sides pick up the same factor (χ^n ρ^{n(n-1)/2})⁻¹(c)), hence fixed by ζ_p ↦ ζ_p^c, so R is a root of unity of order prime to p (up to ±); (ii) the leading Stickelberger terms (slice A plus GaussFactorial over F_p; Gross–Koblitz or digit-sum leading coefficients over F_q) give R ≡ 1 mod 𝔓; (iii) roots of unity of order prime to p are distinct mod 𝔓, so R = 1.

## Progress 2026-12-23 (stacked branch, local, on the open-conjectures Koblitz–Ogus patch)
- HasseDavenport.exists_pow_eq_pow_hasseDavenport: HD up to a common power over any F_q (via Stickelberger.gauss_monomial_iff + Hermite with unit step).
- StickelbergerLeadingTerm: g(τ^n) = g(τ)^{s(n)} w, red w · ∏ n_i! = (-1)^{s(n)+1}, w in the field of Teichmüller values (Frobenius-invariant ψ).
- HasseDavenportFactorial: Anton's congruence; mod-p multiplication identity for digit factorials.
- HasseDavenportResidue.exists_red_eq_one: HD ratio ≡ 1 mod p.
- CyclotomicDegree + HasseDavenportRootOfUnity: ratio = 1 for p odd.
- Open: the sign for p = 2 (needs second-order information); assembly over ℂ; Frobenius-invariant primitive ψ; reindexing c mod K, ρ = τ^{Ke}.
- Gross–Koblitz thread confirmed (04:24Z) HD is this thread's; GK there is prime-field and analytic.

- 2026-12-23 05:05Z: odd characteristic PROVED in Lean, standard axioms only. `HasseDavenport.hasse_Davenport_local` (local ring), `hasseDavenport_of_frob` (any char-0 domain), `hasseDavenport_complex` (ℂ, ringChar F ≠ 2), and `QOU…GammaGaussSpectralDual.hasseDavenportProduct_of_ringChar_ne_two`. Local branch `claude/hasse-davenport-stickelberger` (head b7676c4b7a), bundle at /mnt/project-files/hasse-davenport-lane/hasse-davenport-stickelberger.bundle (range b7b8dc177b..HEAD). Remaining: characteristic 2 sign (needs a mod-4 congruence), base-ring exceptions, gates, review, owner card. Waiting on the open-conjectures patch to land before any PR.

## 2026-12-23: characteristic two proved; the formula now holds for every finite field

`QOU.Transcendental.Zeta.GammaGaussSpectralDual.hasseDavenportProduct : HasseDavenportProduct F`
holds with no hypothesis on F (standard axioms only). Characteristic two: Gauss sums mod 4
(`MathlibExt/GaussSumModFour.lean`), the parity identity for the cyclic-run count
(`MathlibExt/HasseDavenportSign.lean`), the exact formula in a local ring with maximal ideal 2O
(`MathlibExt/HasseDavenportExactTwo.lean`), Witt vectors of F_q and the transfer to ℂ
(`MathlibExt/HasseDavenportCharTwo.lean`). Strangler ratchets clean; one base-ring exception for
`MathlibExt/CyclotomicDegree.lean` (field degree) needs review. Local branch
`claude/hasse-davenport-stickelberger`, bundle in project files `hasse-davenport-lane/`. Waiting on:
independent review, the open-conjectures Stickelberger PR landing, the owner card for a PR, and
the owner's word on the content block that still calls this a cited theorem.

- 2026-12-23: per owner rule "If a proof is over a field, reprove COMMRING r", the lane is restated over commutative rings: CyclotomicDegree over any char-0 domain (fraction field), HasseDavenportTwo/Norm/Product over a finite integral domain (field derived). Four base-ring exceptions removed. Strangler clean (14 ratchets), KG PASS, axioms standard. Branch head 856c5dda3c (local; bundle in project files /hasse-davenport-lane/).
- 2026-12-23: PR 18100 (Stickelberger files) merged; HD branch merged with main at fe7ec0a6bb, cone compiles, KG PASS; strangler running, then the owner card.
- 2026-12-23: owner tapped "Add it to the open draft"; full proof pushed to PR 17878 at b70f14c40d (draft). Next: agreement review, then owner merge card.
- 2026-12-23: PR 17878 merged at 11:36Z; the product formula is proved on main.
