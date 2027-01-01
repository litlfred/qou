---
# qou-pc7n
$schema: bean/1.0.0
title: 'Constructive: per-N positivity certificates for the volume conjecture in Q(zeta_N)+'
status: todo
type: task
priority: normal
tags:
    - constructive
    - volume-conjecture
created_at: 2026-11-27T17:40:00Z
updated_at: 2026-12-27T16:28:54Z
parent: qou-dk7p
---

Owner choice 2026-11-27 ("Both, quantale cut + certificates").

Goal: for each N, a lower bound on the Kashaev / colored-Jones value at
zeta = e^{2 pi i/N} from a Hermitian-square (sum-of-squares) certificate in
Q(zeta_N)+ on H_n(q) modulo the trace radical. Each certificate is finite
algebra; no analysis per N. Only the N -> infinity limit (the volume
conjecture proper) is a coev claim, stated on [Coev E] from
QOU/Core/LawvereCut.lean (PR #9487).

Caveats to carry:
- Jones unitarity holds only at zeta = e^{+-2 pi i/N}, not at Galois
  conjugates, so a certificate must be stated at that embedding (it is not
  Galois-invariant).
- 3_1 and 4_1 are both alternating (Khovanov-thin) and two-bridge
  (HOMFLY-thin), so thinness cannot separate them. A categorical
  (cone-tower / Isbell) cut stage must use something finer.

Later stage: the categorical Dedekind cut (Isbell/Lawvere profunctors,
Cone towers in D^b) once Mathlib support allows. Handed to the knot-volume
thread.

This bean tracks an open conjecture and must not be closed until the
mathematics closes.

## 2026-11-27 stage 1 (knot-volume thread, PR #9547)
4_1 done for every N: QOU/Core/KashaevHermitianCertificate.lean writes
<4_1>_N = sum_k star((q;q)_k)(q;q)_k (sum of norms Q(zeta_N) -> Q(zeta_N)^+),
gives each term as a nonnegative certificate in any star-ordered field, and
<4_1>_N >= 1 + N^2 at every primitive N-th root in C (total positivity).
No unitarity is used, so the embedding caveat does not bite for 4_1.
Open: sharper per-N bounds from the middle terms k ~ 5N/6; knots whose
state sum is not a sum of norms (8_18: c_1 < 0 at the Kashaev point, PR #9456);
the N -> infinity limit on [Coev E]. Bean stays open.

## 2026-11-27 stage 2 (knot-volume thread, PR #9568)

Reflection identity (q;q)_k * star((q;q)_{N-1-k}) = N at every primitive N-th
root with star q = q^-1 (algebraic form of sum_log_two_sin_reflect). Each pair of
Hermitian-square terms is 2N + a further Hermitian square, giving
<4_1>_N >= N^2 + (N-1)^2 in any star-ordered field of char 0 and at every
primitive root in C (QOU/Core/KashaevReflection.lean, sorry-free). Still
polynomial; exponential growth and the N -> infinity limit stay open, the latter
on [Coev E]. Non-norm knots (8_18) also open. Bean stays open.

## 2026-11-27 stage 3 (knot-volume thread)

Probe galois_total_positivity_probe.py: <8_18>_N and <10_123>_N are positive
at every Galois conjugate for N <= 14 (mpmath 60 digits, exact Habiro c_k).
So their negative Habiro terms are not an embedding obstruction; per-N
Hermitian-square certificates exist for those N (Siegel). Open: a uniform-in-N
certificate for 8_18, total positivity for N > 14 (needs c_k, k > 13), and the
N -> infinity limit on [Coev E]. Exponential growth at e^{2 pi i/N} for 4_1 is
already proved analytically (KashaevAsymptoticBounds). Bean stays open.

2026-11-27 stage 3b (PR #9749): Kashaev values of 4_1, 8_18 and 10_123 are positive at every Galois conjugate for N <= 20 (state-sum probe galois_conjugate_state_sum_probe.py; controls agree). The Habiro c_k route was abandoned past k = 15 as too slow. Uniform-in-N certificate still open.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-11-29 — gap drain
4_1 all-N positivity at every Galois conjugate is already proved on main (kashaev_complex_ge, KashaevHermitianCertificate.lean; kashaev_complex_ge_sq_add_sq, KashaevReflection.lean), re-verified lean-direct exit 0, standard axioms only. 8_18 / 10_123 uniform-in-N still open. New, numeric only (branch claude/gap-pc7n-positivity-2026-11-29, 802de572372): eigenvalue-only transfer-matrix certificate fails (N=6 gives −3.86 vs true 89; matrix not diagonalisable, Jordan blocks). Next: exact Jordan structure over Q(ζ_N) for N=3..7, or pair 8_18 Habiro terms as the 4_1 reflection identity does. Report: /mnt/project-files/gap-drain-2026-11-29/qou-pc7n/report.md.


## 2026-11-29 round 2
Jordan route is a scope-(a) negative (branch @ dca422b13e6; report /mnt/project-files/gap-drain-2026-11-29/qou-pc7n/report-round2.md): unit part sign varies across conjugates and non-unit spectrum has unit-modulus eigenvalues. N=3 is exact: λ^m+λ^{-m}−2−2m² with λ+1/λ=5. Next: dominance bound; small Lean target = positivity of that N=3 formula for all m.


2026-11-29 round 3: N=3 unit-part reduction PROVED sorry-free (QOU.BraidsAndKnots.two_add_two_sq_le_lucas5, strict for m>=1, bridge over generic Field). Merged #10354 (22c9561a97). Full 8_18/10_123 positivity still OPEN; next: lift beyond N=3 (dominance bound) or Habiro regrouping.



## 2026-12-27 12:16Z claimed
Claimed by 'Build knot-theory Lean layer': lift beyond N = 3, and full positivity for 8₁₈ and 10₁₂₃.



## 2026-12-27 12:17Z scope of the claim
'Build knot-theory Lean layer' takes only the exact small-N certificates (8₁₈ and 10₁₂₃ at N = 4 and 5), pending its owner card. The uniform-in-N positivity (a dominance bound or a Habiro regrouping) stays free.



## 2026-12-27 12:20Z uniform half claimed
'Prove Bloch group and Borel regulator results' claims the uniform-in-N positivity. The small-N certificates stay with 'Build knot-theory Lean layer'.

## 2026-12-27 — uniform-in-N half: looked at, no proof found, claim released (thread "Prove Bloch group and Borel regulator results", https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD)
- Literature (two web searches, not exhaustive): nothing found that proves positivity or the volume conjecture for the closures of (s1 s2^-1)^m with m >= 4. arXiv 2611.26790 (alternating braids) compares two determinants only.
- Numerics (mpmath, not a proof): <W(3,m)>_N > 0 at every Galois conjugate for N = 2..5 with m <= 9 and N = 6, 7 with m <= 7.
- N = 2 is the square (L^{m/2} - L^{-m/2})^2 with L + 1/L = 3, but N = 3 carries the extra term -2m^2, so the values are not |det(1 - A^m)| in general and that square does not extend.
- The dominance route needs bounds on the transfer spectrum uniform in N, which is as hard as the leading asymptotics (the volume conjecture) for 8_18. The Habiro route needs a closed form of c_k for all k; none is known here. Neither was attempted further.



## 2026-12-27 12:22Z uniform half released
Released by 'Prove Bloch group and Borel regulator results': no proof and no counterexample found. The dominance bound needs estimates of the transfer spectrum uniform in N, which look as hard as the volume conjecture for 8₁₈. The Habiro route needs a closed form of the coefficients, and none is known here. Numerically (not evidence for a proof) the values stay positive at every conjugate for N ≤ 5 with m ≤ 9, and for N = 6, 7 with m ≤ 7.

## 2026-12-27: N = 4, 5 certificates for 8_18 and 10_123 (thread "Build knot-theory Lean layer")
Branch claude/project-thread-c0sy35-pc7n (pushed; PR waits for the owner's card). QOU/BraidsAndKnots/Weaving: the state sum of W(3,m) from arxiv-2209.06973v1 §5, in Z[C_4N], checked with decide +kernel (generated by scripts/gen-weaving-state-sum.lean). N = 4: 4_1 = 27, 8_18 = 3987, 10_123 = 36089 at every primitive 16th root. N = 5: 8_18 = 24699 + 10596c and 10_123 = 411445 + 207643c with c^2 + c = 1, totally positive (norm certificate, ordered comm ring). The 4_1 values equal kashaevFigureEight at N = 4, 5. Not proved here: that the state sum is the Kashaev invariant in general (cited model). The uniform-in-N claim stays open; the bean stays open.



## 2026-12-27 13:54Z
The small-N certificates (8₁₈ and 10₁₂₃ at N = 4, 5) are in litlfred/qou#20759, with the merge manager. The uniform-in-N claim stays open and free.

2026-12-27: the N = 4, 5 certificates for 8_18 and 10_123 merged as #20759. The bean stays open for the uniform-in-N claim.



## 2026-12-27 16:02Z
litlfred/qou#20759 (the small-N certificates) is merged. The uniform-in-N part is still open and free.



## 2026-12-27 16:25Z claimed: the uniform-in-N part
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

## 2026-12-27 uniform half: third look, no proof (thread "Clear stalled milestone items, part 1")
Nothing new is proved. Two observations for the next attempt.
(1) Three crossings pairs, W(3,3) = Borromean rings, HAS a positive formula for every N if Habiro's cyclotomic formula is granted (cited, not in Lean): the value is the sum over l with (N-1)/2 <= l <= N-1 of |{l}!|^8 / |{2l+1}!'|^2, where {j} = 2 sin(pi j/N) in absolute value and ' leaves out the zero factor {N}. Every sign cancels. It gives 16 at N = 2 and 90 at N = 3, the values of L^m + L^-m - 2 (L + 1/L = 3) and L^m + L^-m - 2 - 2m^2 (L + 1/L = 5) at m = 3. So m = 1, 2, 3 have sums of positive terms, and m >= 4 is the first open case.
(2) Reflecting the closed word (s1 s2^-1)^m writes the trace on each multiplicity space as tr(S Z S Z*), with S the 6j involution and Z half of the word. S is an involution with both signs, so this is not a sum of squares by itself. The term -2m^2 at N = 3 also shows that the value is not the trace of the m-th power of a single matrix: it carries a negative polynomial part. A proof needs an inequality between the two sign parts of S, uniform in N. This is a heuristic remark, not checked in Lean.
Claim released.
