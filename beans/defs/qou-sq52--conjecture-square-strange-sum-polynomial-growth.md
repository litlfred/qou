---
# qou-sq52
$schema: bean/1.0.0
title: 'Conjecture: Σ_{n<N} (ζ;ζ)_n² grows polynomially (5₂ boundary value F(1))'
status: todo
type: task
priority: normal
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-27T10:13:34Z
parent: b9cj
---

Tracking bean for the last open input of the unconditional 5₂ Kashaev/Ohtsuki growth rate.
Thread: "5₂ Kashaev: algebraic route and horn split". Carl's card was "Do both", recorded
under the standing rule (card cmsg_01CLiYvjTLE97k3bqmy2GDQMHs3MZcfdrVRiNNyanqfcJH).

## Statement (conjecture, named `SquareStrangeGrowth`)

Let ζ = e^{2πi/N} and S_N = Σ_{n<N} (ζ;ζ)_n². Then |S_N| ≤ C·N^k for some fixed C and k.
Measured: |S_N| ≈ N².

## Why it matters

The inner sum is F(y) = Σ_j y^j/(ζ;ζ)_j².
- Reflection gives F(1) = N⁻²·conj(S_N) and F(ζ) = N⁻²·conj(Σ ζ^{n+1}(ζ;ζ)_n²).
- The horn law (PR 11482, `horn_law_const_loss` and `horn_law_mirror_const_loss`) bounds
  F on the whole circle in terms of F(1) and F(ζ).
- So this conjecture, together with Zagier's theorem for F(ζ), gives the conditional rate
  0.4588 for 5₂. The true rate is 0.4501.

## What is proved (PR 13451, merged)

`QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean` is ring-first and has no sorry.
- `bopr_root_of_unity`: Σ ζ^{n+1}(ζ;ζ)_n² = Σ (ζ⁻¹;ζ⁻¹)_n. So F(ζ) is the
  Kontsevich–Zagier strange function divided by N², and Zagier (Topology 40, 2001) gives
  O(N^{−1/2}).
- `fine_root_of_unity`: S_N = Σ_n Ψ_n (ζ⁻¹;ζ⁻¹)_n, where Ψ_n = Σ_{c≤n}(−1)^c ζ^{c(c+1)/2}
  is a partial false theta (a root-of-unity Fine identity).
- The cyclic recurrence at y = ζ⁻¹ gives S_N = (1 + conj K)/2 − (1−ζ⁻¹)·G(ζ⁻¹)/2, where
  K = Σ(ζ;ζ)_n and G(y) = Σ yⁿ(ζ;ζ)_n².

## Evidence (floating point, not a proof)

- S_N = K²/N + ½·conj(K) + O(√N), with K the Kontsevich–Zagier value. At N = 192 the
  remainder is ≈ 2.8·|K|/N.
- S_N/N² ≈ i·e^{−iπN/6}·(1 + O(N^{−1/2})).

## Routes ruled out

- Summation by parts on the ratio r = (1−ζ^k)². Although |1−r| ≥ 1, the complex saddle
  at ζ^k = 2 caps the gain at e^{−0.11N}, against term growth e^{0.32N}.
- Hadamard convolution through L(y) = Σ yⁿ(ζ;ζ)_n. The terms grow at rate 0.19.
- Propagating the cyclic recurrence from F(ζ) around the circle. The backward third
  amplifies by up to (5/3)^{N/3}.

## Next

Find a strange identity (Eichler integral of a unary or binary theta) for Σ(q)_n², the
analogue of Zagier's identity for Σ(q)_n. Such a finite closed form would give polynomial
growth by the triangle inequality. Literature checked, none found: Hikami math/0303250 and
math-ph/0305039; BOPR PNAS 2012; Bringmann–Folsom–Rhoades.

## Leads (Dec 11, later)

- Andrews–Jiménez-Urroz–Ono, Duke 108 (2001), eq. (6.7), quoted as eq. (1.9) in
  arXiv 2508.04365: Σ_{n≥0}(1/(q)_∞² − 1/(q)_n²) = (q)_∞⁻²(Σ_k q^k/(1−q^k) − Σ_{n≥1}(−1)^n q^{n(n+1)/2}/(1−q^n)).
- arXiv 2508.04365 eq. (1.13): Σ_{j≥1}(−1)^{j−1} j q^{j(j+1)/2}/(1−q^j) = (q)_∞² Σ_k (Σ_{n<k} 1/(q)_n²) q^k/(1−q^k).
- These are partial sums of 1/(q)_n². At ζ, the partial sum to N is exactly F(1) = N⁻²·conj S_N, so they are the
  closest known sums-of-tails identities. A radial-limit (q → ζ) analysis of (1.13) is the candidate route to
  a strange identity.
- Tested and failed: no direct finite match between N²F(1) and the truncated Lambert–false-theta sums
  Σ_{j<N or 2N, N∤j}(−1)^{j−1} j^p ζ^{j(j+1)/2}/(1−ζ^j), for p = 0, 1.
- Also: S_N = Σ_{c≤n<N} (ζ;ζ)_c ∏_{j=c+1}^{n}(1−ζ^{−j}) (Abel form of the Fine identity). Each term has modulus
  ∏_{j≤n} 2 sin(πj/N), so it gives no bound by itself.

## Radial-limit results (Dec 11, evening; numerical, not for proofs)

- The Lambert side of arXiv 2508.04365 eq. (1.13) is trivial radially: at q = ζ_N·e^{−t} it equals
  1/(2t) + O(e^{−c/(N²t)}) (checked for N = 1, 2, 3, 5, 7). So it carries no information on F(1).
- The sum of tails Σ_n((q)_n² − (q)_∞²) at q = ζ_N·e^{−t} tends to S_N as t → 0 (checked for N = 1..6).
- G(q) = Σ(q)_n² is a Habiro element. Its expansion at q = e^{−t} is
  1 + t² − t³ + (55/12)t⁴ − (49/4)t⁵ + (20071/360)t⁶ − …, with k!·coefficient an integer.
  It is not a linear combination of 1, F, F̄, F², F̄², FF̄, Ψ, ΨF, ΨF̄, Ψ² (F = Kontsevich,
  F̄ = F(q⁻¹), Ψ = false theta Σ(−1)ⁿq^{n(n+1)/2}); this was checked exactly to t¹⁵.
  There is also no low-degree polynomial relation with F, F², DF in Z[[1−q]].
- Sharper conjecture: N·S_N − K_N² = (N/2 + c_N)·conj K_N with c_N → c_∞,
  where c_∞ ≈ −2.7848i (fitted in N^{−1/2} from N = 384, 768, 1536), and the candidate is −iπ^{3/2}/2 = −2.78416i.
  Given Zagier's K_N = O(N^{3/2}), this implies S_N = O(N²), the form of this bean.
- Exact values of 2N·S − 2K² − N·conj K in Z[ζ_N]: N=2: −4; N=3: ζ−6; N=4: 4ζ−6; N=6: 24ζ;
  other N ≤ 9 show no pattern.
- Reading: the link N·S ≈ K² exchanges N and 1/N (a modular effect), so the likely route is
  analytic, through quantum modularity of the sum of tails, not a finite algebraic identity.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

## Dec 25: the kzs1 cycle method does not transfer directly

- qou-kzs1 (main, 83a17e22683, Dec 22) proves |K_N| ≤ 4N² in Lean (`MathlibExt/StrangeSumRootOfUnity.lean`):
  T(x) = Σ xⁿ(x;q)_{n+1} obeys a FIRST-order q-difference equation with unimodular coefficient −q²x³,
  and iterating it N times closes the cycle. The boundary lemma now rests on this bean alone.
- Analogue for S: T₂(x) = Σ xⁿ(x;q)_{n+1}(q;q)_n has −T₂′(1) = S_N and obeys the SECOND-order equation
  T₂(x) = 1 + x − 2qx² − x(1 + q − qx + q²x²)·T₂(qx) − q²x²(1 − qx)·T₂(q²x)  (formal; found by ansatz).
- Iterating the 2×2 transfer around μ_N: the monodromy at x = 1 stays small (max entry about 4, 6 and 12 at N = 20, 50, 100), but the partial
  products grow like e^{0.3N}, so the closed form has exponentially large terms and gives no bound term by term.
- No first-order variant: for weights x^{an} (a = 0..3) times (x;q)_{n+1}·{(q;q)_n, (qx;q)_n, xⁿ(q/x;q)_n} there is no
  relation D·T = A + B·T(qx) with polynomial A, B, D of degree ≤ 6 (q = 3/7 test). The operator above has no
  rational right factor with numerator degree ≤ 3 and denominator degree ≤ 2.
- Next: look for cancellation in the monodromy sum (the small monodromy suggests a conserved bilinear form),
  or the analytic route (quantum modularity of the sum of tails).



## 2026-12-27 10:08Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27: Galois-uniform size, the K²/N term explained, more first-order ansätze ruled out (floating point and mod-p tests; not proofs)

- **S is small at every primitive root, not only at e^{2πi/N}.** max over a coprime to N of |S_N(ζ^a)| is about 1.6–1.7·N² (N = 13, 29, 50, 61, 97, 128; e.g. 2.75e4 at N = 128, a = 81). The same holds for K (house about 1.1·N^{3/2}). So S_N is an algebraic integer of Z[ζ_N] whose house is O(N²). This points to a finite identity valid at every primitive root (as `two_mul_sum_prod` is for K), i.e. an algebraic, Lean-able route, rather than an analytic one tied to one embedding.
- **The relation N·S ≈ K² is Parseval.** Exactly, S = (1/N)·Σ_{m<N} W(m)·W(−m), where W(m) = Σ_{n<N} ζ^{mn}(ζ;ζ)_n, and W(0) = K. So N·S − K² = Σ_{m≠0} W(m)W(−m). W satisfies (1−x)H(x) = 1 − q x H(qx) for H(x) = Σ xⁿ(q;q)_n, so W(1) = q⁻¹ and W(m+1) = q^{−m−1}(1 − (1−q^m)W(m)). |W(m)| ≈ 1 for 1 ≤ m ≲ N/2, but it grows exponentially for m near 5N/6 (2e16 at N = 200), so the triangle inequality on the Parseval sum fails; the large terms cancel.
- **The bean's sharper relation holds only at a = 1**: R = 2NS − 2K² − N·K̄ is ≈ 3.5·N^{3/2} at a = 1 but its house grows like N^{3.3}. It is not an algebraic identity.
- **No first-order q-difference equation** D·U(x) = A + B·U(qx) with polynomial A, B, D of degree ≤ 10 for U = Σ c^n x^{an} times (x;q)_{n+1}², (x;q)_{n+1}(x;q)_n, (x;q)_{n+1}(qx;q)_n, (x;q)_{n+1}(qx;q)_{n+1}, (x;q)_{n+2}(x;q)_{n+1}, a = 1..4, c = ±1 (random q mod 2³¹−1).
- **No two-variable first-order equation** D·U(x,y) = A + B·U(q^α x, q^β y), (α,β) ∈ {(1,1),(1,0),(1,−1),(0,1)}, total degree ≤ 4, for U = Σ c^n x^{an} y^{bn} (x;q)_{n+ε}(y;q)_{n+δ}, (a,b) up to (3,3), ε,δ ∈ {0,1}, c = ±1.
- Scripts: /tmp/w/sq/{conj.py,w.py,r.py,a1.py,ans.py} in the session container (not kept).

## 2026-12-27 10:14Z claim released
Released by 'Prove so(N) and sp(N) braid relations': no proof of a bound C·N^k was found.

## Dec 25–28: loop invariants of the square-sum recurrence (paper proof)

Operator: T(x) = Σ xⁿ(x;q)_{n+1}(q;q)_n has −T′(1) = S_N and obeys
T(x) = 1 + x − 2qx² + b(x)T(qx) + c(x)T(q²x), with b(x) = −(1+q)x + qx² − q²x³ and c(x) = −q²x² + q³x³.
L(x) = ∏_{k<N} [[b(qᵏx), c(qᵏx)], [1, 0]] is the loop matrix around μ_N, and X = x^N.

- det L = X²(1 − X), for every N: it is the product of the step determinants, and ∏(1 − qᵏ⁺¹x) = 1 − X.
- tr L = −X(X² − X + 2), for every N:
  - tr L is invariant under x → qx and has degree between N and 3N, so it equals aX + bX² + cX³.
  - c = −1 (only one tiling reaches the top degree).
  - a = −2: the degree-N part is q^{N(N−1)/2}·[[−(1+q), −q], [1, 0]]^N, with eigenvalues −1 and −q, and this holds for N of either parity.
  - b is fixed by tr L(1) = −2, which is r_N ≡ −2 mod Φ_N. Here r_j = b(q^{−j})r_{j−1} + c(q^{−j})r_{j−2}, with r_0 = 1 and r_{−1} = 0.
- Closed form: r_j = (−1)^j p^{j(j−1)/2} U_j, with p = q⁻¹ and U_j = Σ_k p^{k²}[j, k]_p (finite Rogers–Ramanujan polynomials).
  - Proof: let V_j = Σ_k p^{k²+k}[j, k]_p. The two Pascal rules and (1 − p^k)[j, k] = (1 − p^j)[j−1, k−1] give
    U_j = U_{j−1} + p^j V_{j−1} and V_j = p^j U_j + (1 − p^j) V_{j−1}.
  - Eliminating V gives U_j = (1 + p − p^j + p^{2j−1})U_{j−1} − p(1 − p^{j−1})U_{j−2}, which is the r-recurrence.
  - At a primitive N-th root, [N, k] = 0 for 0 < k < N, so U_N = 2 and r_N = 2(−1)^N p^{N(N−1)/2} = −2.
  - Checked by computer: the U, V system for j ≤ 9; the trace and det exactly for N = 3, 4, 5, 7; numerically for N ≤ 200.
- What the invariants do NOT give: S = −(D₁₂·T(q) + D₁₃)/3, with D = L₃′(1) for the 3×3 affine loop, uses entries rather than invariants.
  Trace and det only give the eigenvalues (−2 and 0 at X = 1). A bound on S needs an explicit Floquet solution near X = 1.
- PR 20193 (m015 angle polytope, strict volume maximum) closes no step here. The 5₂ terms have phases, so the termwise modulus
  bound (0.4846) stays above Vol/2π = 0.4501. PR 20193 only supplies the target value of a contour-shift argument.

## Dec 28: Floquet step: reduction and precise obstruction

- At a root of unity q^N = 1, so the "loop" sends x back to x: a solution vector v(x) = (T(x), T(qx)) of the
  inhomogeneous equation must satisfy v = L(x)v + w(x), where w is the affine part of the loop.
  The homogeneous equation has no Floquet solutions, so T is unique: v = (I − L)⁻¹w.
- det(I − L) = 1 − tr L + det L = 1 + 2X, using the trace and determinant above (exact, all N). At X = 1 it equals 3.
  So S = −T′(1) is an explicit combination of the entries of L(1), L′(1), w(1) and w′(1), divided by 3 or 9.
  This explains the earlier formula S = −(D₁₂·T(q) + D₁₃)/3.
- L(1): its entries are r-type sequences at full length N, given in closed form by finite Rogers–Ramanujan sums.
  They collapse at roots of unity, so they are bounded.
- L′(1) (numerics only, not for proofs): d_N = ∂_x r_N(x)|_{x=1} = −4N + e_N, with |e_N| ≈ 0.7√N and a sign pattern of period 8 in N.
  This looks like a quadratic Gauss sum. The partial derivative sequences d_j for j < N reach 10²⁰ at N = 160.
- Obstruction: there is no closed form for the x-derivative sequences.
  - The ansätze Σ_k p^{k²+ek}[j+δ, k+ε]_p·{1, k, j} with e ∈ {0, ±1, 2} and shifts δ, ε ∈ {0, −1} fail.
  - Adding the weights k, j, k², jk, p^{±k}, p^j and the q-harmonic sums H(j), H(k), H(j−k) also fails (checked for j ≤ 9).
  - Without a closed form that collapses at roots of unity, a polynomial bound on L′(1), and hence on S, is not available,
    because termwise bounds are exponential.
- Next candidates: a q-holonomic (Zeilberger) certificate for d_j directly at roots, or a two-variable closed form for r_j(x).

## Dec 28 (later): the two-variable system, and both closed-form routes ruled out

- New, exact for every j and x: with U_j(x) = (−1)^j p^{−j(j−1)/2} x^{−j} r_j(x) and a_j = x p^j,
  U_j = (1 + p − a_j + a_j² p^{−1}) U_{j−1} − p(1 − a_j p^{−1}) U_{j−2}. This is the x = 1 recurrence with p^j replaced by a_j.
  In first-order form, U_j = U_{j−1} + a_j V_{j−1} and V_j = a_j U_j + (1 − a_j) V_{j−1}, with U_0 = 1 and V_0 = (1 − x + x²)/x.
  The step matrix factors: M(a) = [[1, 0], [a, 1]]·[[1, a], [0, 1 − a]], with det M(a) = 1 − a.
  The loop P(x) = ∏ M(x p^j) over a full orbit satisfies P(px) = M(px)P(x)M(px)⁻¹.
  So its x-coefficients obey (p^m − 1)P_m = (terms in P_{m−1}, P_{m−2}), and only P_N and P_{2N} are free.
  The divisions by 1 − ζ^m bring back the same exponential partial products.
- Route 1, a two-variable closed form for r_j(x), is ruled out in a broad family. Exact rational checks for j ≤ 6–7 found no single sum
  Σ_k p^{Ak²+Bk+Cjk} x^{Dk} (x^F p^E; p)_k^{±1} [j+δ, k]_p for U_j or for any loop entry P_ab. The grid was
  A ∈ {0, ½, 1}, B, D, E ∈ [−2, 2], C ∈ {0, ±1}, F ∈ {±1, ±2}, δ ∈ {0, ±1}.
- Route 2, a q-Zeilberger certificate for d_j, needs a hypergeometric sum representing d_j. The only sum available is S = Σ(ζ;ζ)_n² itself,
  and it has no free parameter: ζ is tied to N. So route 2 reduces to route 1, or is circular.
- Status: the bound on S reduces exactly to polynomial bounds on L′(1) and w′(1) at a root of unity.
  These hold numerically (d_N = −4N + O(√N)) but are unproved.

## Dec 28 (end): double-sum closed form, and the summary of what is proved and what is left

- Double sum (exact; checked mod a prime for j ≤ 8 at two random (p, x)). Let G(z) = Σ_j U_j z^j and G = F/(z; p)_∞.
  The x-recurrence then becomes a FIRST-order q-difference equation, F(z) = (p²z; p)_∞ − xpz F(pz) + x²pz F(p²z).
  Its coefficients obey f_n = e_n − x pⁿ(1 − x p^{n−1}) f_{n−1}. Solving gives
  U_j(x) = Σ_{m+l+r=j} (−1)^{m+l} x^l p^{m(m+3)/2 + l(l+1)/2 + ml} (x pᵐ; p)_l / ((p; p)_m (p; p)_r).
  At x = 1 this must reduce to the finite Rogers–Ramanujan sum Σ_k p^{k²}[j, k]. For that sum, Bressoud's and Schur's polynomial
  identities are the literature (see e.g. arXiv math/0701802, arXiv 1608.01294).
- Why it does not bound S: at a primitive N-th root the denominators (p; p)_m and (p; p)_r with m, r < N are exponentially small.
  The termwise maximum at x = 1 grows like e^{≈0.63N} (rate 0.600, 0.620, 0.631 at N = 100, 200, 400).
  The terms m = N and r = N are 0/0 and cancel in pairs. So this is a Kashaev-type double sum whose size again depends on cancellation.
  The double-sum route is ruled out as a direct bound.

### Proved (on paper; all N; every step is ring arithmetic in Z[ζ_N])
1. S = −T₂′(1), where T₂(x) = Σ xⁿ(x; q)_{n+1}(q; q)_n, and T₂ solves the second-order q-difference equation above.
2. Loop determinant X²(1 − X) and loop trace −X(X² − X + 2). The trace uses the finite Rogers–Ramanujan recurrence (q-Pascal).
3. det(I − L) = 1 + 2X. At a root of unity T₂ is the unique solution, v = (I − L)⁻¹w, so S is an explicit combination of
   the entries of L(1), L′(1), w(1) and w′(1), divided by 3. The entries of L(1) are bounded.
4. The two-variable recurrence U_j = (1 + p − a + a²/p)U_{j−1} − p(1 − a/p)U_{j−2} with a = x p^j, its LU factorisation, and the double sum above.

### Left open (exactly)
- Polynomial bounds, at a primitive N-th root, on the x-derivatives L′(1) and w′(1). Numerically d_N = −4N + O(√N)
  with a period-8 Gauss-sum-like oscillation, so these bounds are true in experiment.
- Ruled out as direct routes: single-sum q-binomial closed forms, q-Zeilberger (circular), the double sum (termwise e^{0.63N}),
  and termwise bounds on transfer products (e^{0.3N}).

## Dec 29: quantum-modularity route: literature check

- No published result gives polynomial growth of S_N = Σ(ζ;ζ)_n², or quantum modularity of G(q) = Σ(q)_n².
  Checked: Zagier (Topology 2001; Kontsevich F only); Hikami math/0303250, math-ph/0305039; BOPR 2012;
  Bringmann–Folsom–Rhoades; Hikami–Lovejoy U-series; Folsom–Pratt–Solomon–Tawfeek 2021; Li–Ngo–Rhoades 1311.3044;
  Gupta 2002.00447; Bettin–Drappeau 1905.02045 (quantum modularity of hyperbolic knots, mainly 4₁).
- Observation (exact): (ζ;ζ)_n = (−1)^n ζ^{n(n+1)/2} conj(ζ;ζ)_n, so S_N = Σ_n (−1)^n ζ^{n(n+1)/2} |(ζ;ζ)_n|².
  This is the 4₁ Kashaev sum Σ|(ζ;ζ)_n|² (exponential growth, rate Vol(4₁)/2π) twisted by a quadratic phase.
  The phase cuts the growth from exponential to polynomial (numerically S ≈ K²/N ≈ i N² along N ≡ 0 mod 24).
  The same mechanism is at work in the 5₂ sum itself. Bettin–Drappeau's 4₁ reciprocity concerns the untwisted sum, so it does not apply.
- Hence there is no cited analytic step to record. Using this route would require proving a new theorem: quantum modularity, or a reciprocity
  formula, for the twisted 4₁ sum. That is research, not a citation.

## Dec 29: the Bettin–Drappeau template breaks at the positivity step

- Their 4₁ argument: J_{4₁}(q) = Σ|(q;q)_r|² is a sum of POSITIVE terms, so J is the largest term up to polynomial factors.
  The reciprocity of the modulus |(e(h/k); e(h/k))_r| (their Thm 7, a cotangent-sum / Sudler-product estimate) then gives reciprocity for J.
- The twisted sum S = Σ(−1)^n ζ^{n(n+1)/2}|(ζ;ζ)_n|² has the SAME termwise moduli. So that step only yields |S| ≤ J_{4₁} ~ e^{N·Vol(4₁)/2π}.
  The true size, N², comes from cancellation between terms, and a modulus estimate cannot see it. The template breaks at
  "sum ≈ largest term": positivity fails. Stopped here as instructed.
- Candidate replacement, not checked: one-dimensional state integrals ∫Φ_b(x)^A e^{πiBx²} dx (Faddeev dilogarithm Φ_b).
  The quadratic twist is exactly the Gaussian factor, by the inversion Φ_b(x)Φ_b(−x) ∝ e^{πix²}.
  A state integral is analytic in b and symmetric under b ↔ 1/b, which is the N ↔ 1/N mechanism.
  Garoufalidis–Kashaev (evaluation of state integrals at rational points) express such integrals at rational b² through finite cyclic sums.
  If S is one of those sums, for a matching (A, B) whose potential has no hyperbolic critical point (volume 0, so polynomial size),
  the analytic step could be cited from them. To do: identify (A, B) and match S exactly.

## Dec 29: state-integral match: S matches (A,B) = (0,2), outside the theorem's hypotheses

Garoufalidis–Kashaev, "Evaluation of state integrals at rational points" (arXiv 1411.6062, CNTP 9 (2015)):
I_{A,B}(b) = ∫_{ℝ+iε} Φ_b(x)^B e^{−Aπix²} dx, with natural numbers **B > A > 0**. The state sum is
G⁺_N(x) = Σ_{k<N} (−x)^{Ak} q^{A k(k+1)/2}/(qx;q)_k^B, with q = ζ_N, and the critical set is g(z) = (−z)^A(1−z)^{−B} = 1.
Corollary 1.2 (b² = 1/N) evaluates I_{A,B} as Σ_{w∈𝒮}(…)·G⁺_N(θ₊), where θ₊ = z^{1/N} and z runs over the critical set.

- **Exact match.** Take A = 0 and B = 2. The reflection identity a_k·conj(a_{N−1−k}) = N (on main) gives
  G⁺_N(1) = Σ 1/(ζ;ζ)_k² = conj(S_N)/N², i.e. F(1). (Also checked numerically to 1e-13 for N = 3, 5, 7, 12, 24.)
  So A and B are fixed by the summand: there is no Gaussian, and the Pochhammer power is 2.
- **Critical points.** With A = 0, g(z) = 1 becomes (1−z)² = 1, so z ∈ {0, 2}. Both are real, so the Bloch–Wigner D vanishes:
  there is no hyperbolic critical point (volume 0), consistent with polynomial growth. Compare 4₁, (A,B) = (1,2): −z = (1−z)² gives z = e^{±iπ/3}, with volume 2.0299.
- **Why the cited theorem does not apply (two independent breaks):**
  1. Hypothesis A > 0 fails. With A = 0 there is no Gaussian factor, Φ_b(x) → 1 at one end of the contour,
     and I_{0,2} diverges. The paper does not treat or regularize A = 0.
  2. Even formally, Cor. 1.2 evaluates G⁺_N at θ₊ = z^{1/N} with z a critical point, i.e. at θ₊ = 2^{1/N} or 0,
     never at θ₊ = 1, which is where S sits. (Similarly, x = 1 for the 4₁ data is not a critical point.)
- **Conclusion.** No cited analytic step comes from this route either. What would be needed is a new statement:
  a regularized (A = 0) state integral, whose rational evaluation reaches the point x = 1. That is research, not a citation.
  qou-sq52 stays a named hypothesis. The exact facts worth keeping are: S ↔ (A,B) = (0,2), with real critical points {0, 2} and volume 0.

## Dec 29 (Carl: "can you derive?"): exact potential and a two-saddle asymptotic

**Exact rewrite.** 1−ζ^k = −2i sin(πk/N) e^{iπk/N}, so
S_N = Σ_n w_n e^{iπ n(n+N+1)/N}, with w_n = |(ζ;ζ)_n|² = ∏_{k≤n}(2 sin πk/N)² > 0.
That is, a positive 4₁ weight times a chirp.

**Exact potential.** Write t = n/N and z = e^{2πit}. Then log w_n ≈ −(N/π)Cl₂(2πt). Dilog inversion,
Li₂(z) + Li₂(1/z) = −π²/6 − ½log²(−z), gives for 0 < t < 1
  −(1/π)Cl₂(2πt) + iπ(t² + t) = (i/π)Li₂(z) − iπ/6 + 2πit.
The term 2πit is absorbed by Poisson summation. Then φ(t) = (i/π)Li₂(z) − iπ/6 − 2πimt has
φ′ = 2log(1−z) − 2πim, so the critical points are (1−z)² = 1, i.e. z ∈ {0, 2}.
- z = 0 (m = 0, Im t → +∞): critical value −iπ/6.
- z = 2: Li₂(2) = π²/4 ∓ iπ log 2, and the real part cancels against −2πimt, so the critical value is iπ/12.
  The Hessian is φ″ = −4πiz/(1−z) = 8πi. Both critical values are purely imaginary, so there is no exponential growth.

**Prediction vs. exact evaluation (verification only, mpmath at 150 digits).**
  S_N = i N² e^{−iπN/6} + ½ e^{−iπ/4} N^{3/2} e^{iπN/12} + O(N).
- The phases e^{−iπN/6} and e^{iπN/12} are exactly e^{N·(critical value)} for z = 0 and z = 2.
- The modulus ½ is derived: N·∫e^{Nφ″s²/2}ds = N·(2π/(−8πiN))^{1/2} = ½e^{iπ/4}N^{1/2}, times a summand prefactor of modulus N.
- Checked: (S − iN²e^{−iπN/6})/(N^{3/2}e^{iπN/12}) = 0.37 − 0.35i, 0.37 − 0.37i, 0.37 − 0.35i, 0.37 − 0.37i at N = 400, 401, 800, 801 → (1−i)/(2√2).
- Not yet derived: the prefactor i of the z = 0 term and the phase of the summand prefactor at z = 2. These need the O(1) part
  of the continuation of (ζ;ζ)_n (the ½log(1−z) and normalization terms).

**What a proof needs (the single analytic step).** Interpolate a_n² analytically via the Faddeev/Ohtsuki function, with uniform bounds
including near the endpoints t = 0 and t = 1. Then apply Poisson summation and shift the m = 0 contour up to Im t → +∞ (which gives z = 0)
and the m = ±1 contours through z = 2. Ohtsuki (Quantum Topology 7, 2016, the 5₂ paper) proves such bounds only away from the endpoints,
where his saddle dominates exponentially. Here both saddles have rate 0, so the endpoint estimates are part of what must be proved.
That step is the remaining gap; everything else above is exact algebra.

## Dec 29: PROOF (on paper) that |S_N| ≤ C·N², endpoints closed by the double sine

**Continuation.** For 0 < Re z < N+1 let
  L(z) = ∫_0^∞ [ sinh(ct)/(2 sinh t · sinh Nt) − c/(2Nt) ] dt/t, with c = N+1−2z
(the log of a Barnes double sine with periods 1 and N; the integral converges absolutely). Facts, each elementary from the integral:
 (D1) e^{L(z+1)−L(z)} = 2 sin(πz/N)  (shift law);
 (D2) L(N+1−z) = −L(z)  (the integrand is odd in c);
 (D3) L(z̄) = conj L(z)  (real integrand);
 (D4) |L(z)| = O(1+|Im z|²) on closed substrips (finite order, enough for Phragmén–Lindelöf).
Define a(s) = exp(−iπs/2 + iπs(s+1)/(2N) + L(s+1) − L(1)) and f = a², analytic on −1 < Re s < N.
- By D1 and 1−ζ^k = −2i sin(πk/N)e^{iπk/N}: a(n) = (ζ;ζ)_n for 0 ≤ n ≤ N−1, and a(s+1) = a(s)(1−ζ^{s+1}).
  Taking N steps: f(s+N) = f(s)(1−e^{2πis})².
- By D2, D3 and ∏_{k<N} 2 sin(πk/N) = N: reflection a(s)·conj a(N−1−s̄) = N. On Re s = −½ this gives N−1−s̄ = s+N, so EXACTLY
    |f(−½+iy)| = N/(1+e^{−2πy}).
  This closes the endpoint problem: n ≈ N is folded onto n ≈ 0 by the period-N law, and there the modulus is explicit.
- Numerical check (verification only, N = 7): a(n) = (ζ;ζ)_n, the reflection value, and |f(−½+iy)| all agree to 1e-15.

**Contour.** Let R be the rectangle [−½, N−½] × [−Y, Y′], with Y = N log 2/(2π) (so U := e^{2πY/N} = 2).
f is analytic on R, and (1/2i)∮ f·i ds = 0, so
  S_N = Σ_{n<N} f(n) = (1/2i) ∮_{∂R} f(s)(cot πs − i) ds.
(Checked numerically at N = 7: the contour value equals S to 1e-9.)
- **Vertical sides.** Pair them with f(s+N) = f(s)(1−e^{2πis})². On Re s = −½ we have cot πs = −i tanh πy. With v = e^{−2πy},
  the integrand modulus is exactly 2N·v(2+v)/(1+v)² ≤ 2N, decaying like 4Ne^{−2πy} for y > 0.
  So the sides contribute ≤ N·Y + O(N) = (log 2/2π)N² + O(N).
- **Bottom (Im s = −Y).** Phragmén–Lindelöf on the strip −½ ≤ Re s ≤ ½ (D4), with boundary data from the exact left line and the
  right line f(½+iy) = f(−½+iy)(1−ζ^{½+iy})², gives |f(x₀−iY)| ≤ C·N·e^{−2πY}. For x = x₀+k:
  f(x−iY) = f(x₀−iY)∏_{j≤k}(1−Uζ^{x₀+j})². Since U = 2, every factor has modulus ≥ U−1 = 1, so a partial product is at most the
  full-period product |1−U^N e^{2πix₀}|² ≤ (1+2^N)². Hence |f| ≤ C′N e^{2πY}, while |cot πs − i| ≤ 2e^{−2πY}/(1−e^{−2πY}).
  The integrand is O(N) and the side has length N: O(N²).
  This is the step where the saddle z = 2 enters: depth Y is exactly |z| = 2.
- **Top (Y′ → ∞).** PL gives |f(x₀+iY′)| ≤ CN. The factors |1−uζ^{x₀+j}|, with u = e^{−2πY′/N} → 0, tend to 1, and |cot − i| ≤ 3.
  So the top contributes O(N²). (At N = 7 the top piece is 49.0 = N², matching the leading term iN²e^{−iπN/6}.)

**Result.** |S_N| ≤ C·N², with C absolute. With qou-kzs1 (|K_N| ≤ 4N², in Lean), this gives polynomial bounds for |F(1)| = |S|/N² and
|F(ζ)| = |K|/N², i.e. the 5₂ boundary lemma, on paper.
Analytic inputs: D1–D4 (standard double-sine facts; reference Kurokawa–Koyama, Forum Math. 15 (2003)), the residue theorem, and
Phragmén–Lindelöf. There is no empirical input. Status: see the referee section below.

### Referee read (independent subagent, Dec 29): PASS WITH FIXES
It tried to break every step and could not. All constants are uniform in N. Numerical checks: D1/D2 to quadrature error;
a(n) = (ζ;ζ)_n; |f(−½+iy)| = N/(1+e^{−2πy}) to 12 digits for N = 2..8; contour = S at N = 6, 8 (even);
|S_N|/N² ∈ [0.81, 1.31] for N from 2 to 2000. Fixes, all applied here:
- F1. Bottom PL is applied to F(s) = f(s)e^{2πis}. Left data |F| = N/(1+e^{2πy}) ≤ N; right data ≤ N(1+e^{−2πy/N})².
  The e^{4π|y|/N} growth of the right data costs O(1) in the majorant, because the width-1 strip's Poisson kernel decays like e^{−π|t|}.
  Hence |f(x₀−iY)| ≤ C·N·e^{−2πY} with C absolute. (Measured C: 4.0 at N = 2, falling to 1.008 at N = 50.)
- F2. PL hypothesis: log|F| is harmonic (f = exp(…) has no zeros), and |F| ≤ exp(O(|y|²)), well inside e^{α|y|}-type growth (α < π).
  The D4 constant may depend on N; PL uses D4 only qualitatively.
- F3. Let Y′ → ∞. At finite Y′ ~ N, the factor (1+e^{−2πY′/N})^{2N} is exponential. The sides converge (integrand ≤ 4Ne^{−2πy}),
  and the top bound 3·4N·N holds uniformly for Y′ ≥ 0.2 (|cot − i| ≤ 3).
- F4. D4 is not "elementary from the integral". Cite the order-2 growth of the double sine (Kurokawa–Koyama, Forum Math. 15 (2003)).
  Only qualitative growth on ½ ≤ Re z ≤ 3/2 is needed.
- F5. A partial product has at most N−1 factors, each of modulus in [1, 3]. That is why it is bounded by the full-period product.
Status: **proved on paper, referee-checked.** Lean is Carl's call.

## Dec 29: transcendental strangulation of the proof (Carl: "should be an algebraic proof; strangle to see which class")
Algebraic, i.e. finite identities over ℤ[ζ]:
- shift a_{n+1} = a_n(1−ζ^{n+1});
- reflection a_j·conj(a_{N−1−j}) = N (on main);
- period ∏_{k=1}^N (1−wζ^k) = 1−w^N;
- ∏_{k<N} 2 sin(πk/N) = N (Φ_N(1) = N);
- the bottom-edge facts: each |1−2ζ^{j+x₀}| ≥ 1, and the full product equals 1 − 2^N e^{2πix₀}.
Analytic, i.e. the single archimedean step: there is an interpolation f(s) of a_n², analytic on the strip, carrying the three algebraic laws
(shift, reflection, period), and of finite order. Everything else (residues, Cauchy, PL) is generic complex analysis applied to it.
The interpolant is a Barnes double sine S₂(z | 1, N), i.e. a ratio of double gammas Γ₂. **Class: Gamma** (Barnes multiple gamma;
the governing conjecture of that sub-KG is Rohrlich–Lang). Only its existence and growth order are used, no special values,
so no transcendence input is needed. The step lives in QOU/Transcendental/Gamma/ as one step.

### Algebraic proof: which step resists
- What has finite counterparts: the shift, the reflection and the period law are exact in ℤ[ζ]. So is the modulus identity at the one
  algebraic point on the line Re s = −½ reachable by symmetry: s = (N−1)/2 gives |a|² = N.
- What resists: the bound needs a's values at NON-integer s. The exact modulus N/(1+e^{−2πy}) holds on a line that contains no integer,
  and PL interpolates across the strip. A finite version would need an algebraic replacement for "harmonic majorant in a strip",
  i.e. a positivity or contraction statement for the transfer operator. That is exactly the earlier blocker: polynomial bounds on L′(1), w′(1).
- Lead (untested): the contour's bottom edge evaluates partial products ∏(1 − 2ζ^j), i.e. the loop data at x = 2 (|X| = 2^N).
  The algebraic route might be to bound T₂ at x = 2ζ^{x₀}, where every factor has modulus ≥ 1 (monotonicity), and to transport back to x = 1
  through the first-order system. Not attempted yet.

## Dec 29: the x = 2 algebraic lead fails, and why
- **Dictionary.** Put x = ζ^s. The s-rectangle becomes an annulus in the x-plane: the top edge (Im s → +∞) goes to x → 0, the bottom edge
  goes to |x| = 2, and the two vertical sides become one slit, glued by the period law (factor (1−x^N)²). The kernel is
  cot πs − i = 2i/(x^N − 1), whose poles are the N-th roots of unity, i.e. the integers n. Shifting x is the algebraic shadow of
  moving n off the integers: a(s+k)/a(s) = (xζ;ζ)_k.
- **Bottom edge in x.** f(x₀+k−iY) = f(x₀−iY)·(xζ;ζ)_k² with x = 2ζ^{x₀}. The polynomial part Σ_k (xζ;ζ)_k² is algebraic,
  and every factor has modulus ≥ 1 there. But the prefactor f(x₀−iY), of size ≈ N·2^{−N}, is a double-sine value. It has no algebraic
  counterpart, and it is what cancels the 4^N size of the polynomial part.
- **Without the prefactor, Cauchy-type bounds fail.** Measured max over |x| = 1 of |T₂(x)| (T₂ = Σ xⁿ(x;q)_{n+1}(q;q)_n):
  17, 42, 169, 618, 7.0e3, 7.2e4, 6.5e6, 5.3e8 for N = 5, 8, 12, 16, 24, 32, 48, 64. That is exponential, rate ≈ 0.27,
  so Bernstein/Cauchy on circles around x = 1 give nothing. (By the same dictionary, a polynomial interpolant of aₙ² on μ_N
  is single-valued only at the price of losing the period law.)
- **Conclusion.** The resisting step is exactly the Gamma-class one: a weight on the circle |x| = 2 (the double-sine prefactor) that
  makes Σ(xζ;ζ)_k² polynomially small. Any algebraic proof would need an algebraic substitute for that weight.
  The referee-checked analytic proof stands, with one Gamma-class step.
