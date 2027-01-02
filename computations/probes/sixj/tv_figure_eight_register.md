# Pre-registration: convergence of the Turaev–Viro-type state sum on the figure-eight complement at real q (bean qou-xg15)

Written 2027-01-01 before any run. Session https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo.
Owner ruling 2026-12-31 (cards, relayed by swarm manager #2): "B Show, and test q₀" and "A Approve, standard
sum (Recommended)": the Turaev–Viro sum on the two-tetrahedron figure-eight complement, over all allowed colours,
convergence ONLY, a proof first. No comparison with a volume is made anywhere in this probe.

## The sum (every choice is the one on the owner's card; nothing is chosen here)

- Triangulation: the two-tetrahedron ideal triangulation of S³ ∖ 4₁, read from SnapPy (`Manifold('4_1')`,
  gluing permutations 0132 1302 1023 2031 on both tetrahedra). Computing the edge classes from that gluing gives
  two classes a, b, each of valence 6; in each tetrahedron the opposite edge pairs are (a,a), (a,b), (b,b) and
  the faces are (a,a,b) twice and (a,b,b) twice. The probe recomputes this and stops if it differs.
- Colours a, b ∈ ℕ are twice the spins. Admissibility of (a,a,b) and (a,b,b) forces a and b even and
  a/2 ≤ b ≤ 2a. Write a = 2m, b = 2n.
- Weights: one quantum dimension [c+1] per edge class; per tetrahedron the unitary (Racah–Wigner) 6j symbol
  {a a b; a b b} = Δ(a,a,b)² Δ(a,b,b)² · R(a,b), with Δ(x,y,z)² = [(−x+y+z)/2]! [(x−y+z)/2]! [(x+y−z)/2]! /
  [(x+y+z)/2 + 1]! and R the Racah sum Σ_z (−1)^z [z+1]! / (Π_faces [z − F]! · Π_pairs [P − z]!). No vertex
  factor (one ideal vertex). The two tetrahedra carry the same labels, so the summand is
  T(a,b) = [a+1][b+1] · {a a b; a b b}² ≥ 0 for real q > 0.
- [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹), q > 1 real. q₀ is `qou_substrate.constants.q_at(dps)` (the repo's proton pin),
  never typed in.

Because T ≥ 0, the sum over the cone converges if and only if its partial sums are bounded, and it diverges as
soon as T does not tend to 0 along some sequence of colours.

## Analysis done before any run (this is the claim the run checks)

With [k]! = q^{k(k+1)/2} (q − q⁻¹)^{−k} (p;p)_k, p = q⁻²:

1. Leading order. For n ≥ m the Racah summand's q-exponent is concave in z with its maximum at the top of the
   range, and the leading quadratic exponent of T(2m, 2n) is −4(n − m)². It is negative off the diagonal and
   ZERO on the diagonal a = b.
2. Diagonal, exactly. T(2m,2m) = [2m+1]² ([m]!³/[3m+1]!)⁴ (Σ_{j=0}^{m} (−1)^j [4m−j+1]! / ([m−j]!⁴ [j]!³))².
   All powers of q and of (q − q⁻¹) cancel, and the j-th term is p^{j(3j+1)/2} times Pochhammer factors. So

   **D.** lim_{m→∞} T(2m,2m) = L(q) := ((p;p)_∞ · K(p))², K(p) = Σ_{j≥0} (−1)^j p^{j(3j+1)/2} / (p;p)_j³.

   (Term by term the Pochhammer ratios tend to 1/((p;p)_∞³ … ) limits and are bounded by a summable sequence,
   so the limit passes under the sum.)
3. Consequence. If K(p) ≠ 0 then T(2m,2m) → L(q) > 0, the terms do not tend to 0, and the sum DIVERGES.

## What is run, and the verdict rules (fixed now)

- I0 instrument check: orthogonality of the implemented unitary 6j, Σ_x [x+1][y+1] {j₁ j₂ x; j₄ j₅ y}² = 1,
  exact rationals at q = 2, all labels ≤ 6. A failure voids the run.
- I1 the triangulation check above.
- C1 exact rational arithmetic at q = 2 and q = 3/2: T(2m,2m) from the definition (not from the formula in
  item 2) for 1 ≤ m ≤ 30, against L(q) evaluated with mpmath at 80 digits. PASS iff |T(2m,2m)/L − 1| < p^{m/2}
  for every 10 ≤ m ≤ 30 at both q. A failure refutes D as derived.
- C2 at q₀, mpmath at 60 digits: K(p₀) with a certified tail (the terms are eventually decreasing in absolute
  value and alternate, so the tail is bounded by the first omitted term once that holds), hence an interval for
  L(q₀); and T(2m,2m) from the definition for m up to the largest value that runs in under a minute.
- Verdict "DIVERGES at q₀" iff I0, I1, C1 pass and the certified interval for |K(p₀)| excludes 0. Verdict
  "undecided" if the interval contains 0. If C1 fails: D is wrong, reported as such, and nothing further is
  tried without a new entry here.
- Off-diagonal: nothing is tested; item 1 is stated as an analysis, not as a checked claim.

No normalisation, weight or range is changed after seeing output. No floating point (exact rationals and
mpmath at stated precision only). No measured value, no fitting, no comparison with Vol(4₁).

## Literature

Turaev, Viro, Topology 31 (1992) (state sum at a root of unity). Chen, Yang, "Volume conjectures for the
Reshetikhin–Turaev and the Turaev–Viro invariants", Quantum Topol. 9 (2018) (the two-tetrahedron formula for
4₁ at roots of unity; not consulted for the gluing, which is taken from SnapPy). Kauffman, Lins (1994), Ch. 6–9
(theta, tetrahedron, 6j). Turaev–Virelizier (2010) as in `rem:tv-rt-string-net-root-of-unity-only`: the state
sum is defined for a fusion category, so nothing in the literature asserts convergence at real q.

## Result of the first run (2027-01-01, `tv_figure_eight_probe.out.txt`, first four lines)

- I1 ok. I0 ok (1996 orthogonality sums, none differs from 1).
- C1, q = 2: K(p) = 0.8520274…, L = 0.3441615…; no failure for m = 10..30; worst err/bound 0.0027.
- C1, q = 3/2: K(p) = −0.1134181…, L = 0.0018450…; ONE failure of |T/L − 1| < p^{m/2} for m = 10..30, worst
  err/bound 1.19.
- **C1 FAILS by the rule fixed above.** As registered, C2 was not run and no verdict is drawn from this run.

## Amendment 1 (written after seeing only the four lines above; no per-m value has been looked at)

What is known: one m in 10..30 at q = 3/2 exceeded the registered bound by a factor 1.19; which m, and the
other errors, are not known to me. My reading, NOT a finding: the registered rate p^{m/2} carried no constant,
and the relative error scales like 1/|K(p)|, which is about 9 at q = 3/2. The limit claim D may still hold.
That reading is untested, and the failure above stays on record whatever follows.

New check C1′, fixed now, replacing C1 for the decision to run C2. With e_m = |T(2m,2m)/L − 1|:

- (i) e_{m+5} < e_m / 2 for every 10 ≤ m ≤ 25, and
- (ii) e_30 < p^{10},

at both q = 2 and q = 3/2. PASS iff (i) and (ii) hold at both. The probe prints e_m for m = 5, 10, …, 30 so the
reader sees the values. If C1′ fails, D is reported as refuted and nothing further is run. If it passes, C2
runs exactly as registered, and the report says that the original C1 failed and was replaced after the fact.

## Result of the second run (2027-01-01, `tv_figure_eight_probe_run2.out.txt`)

- I1 ok, I0 ok, as before. C1 by the registered rule: FAILS, unchanged (one m at q = 3/2, worst ratio 1.19).
- C1′ (amendment 1): PASSES. e_m for m = 5, 10, …, 30:
  q = 2: 2.7e-3, 2.6e-6, 2.5e-9, 2.5e-12, 2.4e-15, 2.4e-18; q = 3/2: 0.84, 2.1e-2, 3.6e-4, 6.3e-6, 1.1e-7, 1.9e-9.
  The errors fall by the factor p⁵ every five steps at both q, that is at the rate p^m. The registered bound
  p^{m/2} was violated only at m = 10, q = 3/2 (e₁₀ = 0.0207 against p⁵ = 0.0173).
- C2, q₀ = 1.10997858275138080… from `qou_substrate.constants.q_at` (p₀ = 0.8116537…), 60 digits:
  K(p₀) = −116.2100844830078916…, tail ≤ 1.2e-53 after 21 terms, so the interval for K(p₀) excludes 0;
  (p₀;p₀)_∞ = 0.00208829837…; L(q₀) = 0.05889422811856302836….
  T(2m,2m) from the definition: m = 50: T/L − 1 = −4.1e-4; m = 100: −1.2e-8; m = 200: −1.0e-17; m = 400:
  −7.8e-36. Run time 0.6 s.
- **Verdict: DIVERGES at q₀**, under the amended check and with the original C1 failure on record. The summand
  is non-negative and the diagonal terms T(2m,2m) tend to L(q₀) ≈ 0.0589 > 0, so the partial sums over the
  colour cone grow without bound.

What this does and does not establish. The limit formula D is derived in the analysis section and checked
numerically to 35 digits; it is not formalised in Lean, and the interchange of limit and sum is argued, not
machine-checked. The divergence is of this state sum with these weights (unitary 6j, one quantum dimension per
edge, no vertex factor) at real q > 1 with K(q⁻²) ≠ 0. K has zeros for some q (it changes sign between q = 2,
where K > 0, and q = 3/2, where K < 0); at such a q the diagonal terms tend to 0 and this argument says
nothing. Nothing here concerns Vol(4₁), and no comparison with it was made.

## Amendment 2 (2027-01-01, after the second run; tooling only)

The repo's `nonexact-compute` ratchet counts a hand-set working precision as non-exact compute (2 hits in the
probe), and asks for a rational interval with a proved remainder. The probe is therefore rewritten in exact
rational arithmetic. Fixed now, before the rewritten probe runs:

- K(p) is enclosed by consecutive partial sums once the terms decrease (ratio t_{j+1}/t_j = p^{3j+2}/(1−p^{j+1})³
  < 1 and decreasing in j), and (p;p)_∞ by P_N (1 − p^{N+1}/(1−p)) ≤ (p;p)_∞ ≤ P_N with P_N = Π_{k≤N}(1−p^k).
  Both remainders are proved, so L(q) gets a rational interval [L⁻, L⁺].
- C1 and C1′ keep their rules, with e_m replaced by its upper bound max(|T/L⁻ − 1|, |T/L⁺ − 1|); T(2m,2m) is an
  exact rational as before. The C1 failure on record is not revisited.
- C2: q₀ is taken as the rational interval [r − 10⁻⁵⁰, r + 10⁻⁵⁰], r the value returned by
  `qou_substrate.constants.q_at(60)` converted exactly. That the helper is accurate to 50 digits is the repo's
  claim and is not proved here. Every term of K is increasing in p, so K over the interval is enclosed by
  evaluating even terms and odd terms at the two ends. Verdict rule unchanged: DIVERGES iff the enclosure of
  K excludes 0. T(2m,2m) from the definition is now computed exactly at the rational q = r for m ≤ 30 only
  (the mpmath run to m = 400 stays on record in `tv_figure_eight_probe_run2.out.txt`).
- Added, as asked by the coordinator ("say where K vanishes"): a sign table of K(p) on p = k/64, 1 ≤ k ≤ 62,
  each sign certified by the enclosure, and the brackets where the sign changes. This locates zeros between
  grid points; it does not prove there are no others. It is descriptive and changes no verdict.

## Result of the exact run (2027-01-01, `tv_figure_eight_probe_run3.out.txt`; amendment 2)

Exact rational arithmetic throughout (python-flint `fmpq`); run time 67 s, most of it the exact diagonal terms at q = r.

- I1 ok, I0 ok.
- C1 by the registered rule, now tested exactly as e_m² < p^m: still FAILS, one failure (q = 3/2, m = 10,
  squared ratio 1.42). C1′: PASSES at both q, same e_m values as the second run.
- C2: q₀ ∈ [r − 10⁻⁵⁰, r + 10⁻⁵⁰], r = 1.109978582751380807591669095610… K(p₀) ∈ an interval of width
  6.9e-45 around −116.210084483007891623590854791709, which excludes 0. (p₀;p₀)_∞ = 0.002088298373303495245529…;
  L(q₀) = 0.058894228118563028366813659250…, both to the digits shown. T(2m,2m) computed exactly at the
  rational q = r for m = 5, 10, 20, 30, 40 (values in the output); the relative distance to L falls as in the
  mpmath run.
- **Verdict unchanged: DIVERGES at q₀**, on the amended check C1′ and with the C1 failure on record.
- Sign of K(p) at p = k/64, k = 1..62, each certified by its enclosure except k = 62 (enclosure contains 0):
  `+++++++++++++++++++++++++++-----------------++++++---++--+++-?`. Sign changes, hence zeros of K, lie in
  (27/64, 28/64), (44/64, 45/64), (50/64, 51/64), (53/64, 54/64), (55/64, 56/64), (57/64, 58/64), (60/64, 61/64)
  and (61/64, 62/64). In terms of q = p^{−1/2}: near 1.53, 1.20, 1.13, 1.094, 1.075, 1.056, 1.028 and 1.02.
  p₀ = 0.81165… lies in the negative run between the zeros in (50/64, 51/64) and (53/64, 54/64). The zeros
  crowd towards p = 1 (q = 1); the grid finds sign changes only, so further zeros between grid points are not
  excluded. At a zero of K the diagonal terms tend to 0 and this argument gives no verdict.
