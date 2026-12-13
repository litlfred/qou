# Quantum Peter–Weyl Haar values for O_q(SU(3)): exact ħ-jets (beans qou-gq26, qou-kdh5, qou-9obv)

Date 2026-12-12. Scope (a), Conditional; nothing wired. Preregistration: `computations/probes/qpw_haar/PREREG.md` (written before the first run). Probe and output: `computations/probes/qpw_haar/qpw_haar.py`, `out.txt`. Exact `Fraction` series in ħ, q = e^ħ, no float64.

**Literature first.** Corpus statements used, not re-derived: Haar integral on cosemisimple Hopf algebras (Sweedler 1969, Larson–Sweedler 1969), Woronowicz and Klimyk–Schmüdgen for O_q(G): the Haar state on the λ block is K_λ / dim_q(λ) with K_λ = q^{2ρ} acting on the block (see audit 2026-12-12-basis-free-confinement §16 and `quantum-universes/haar-integral-hypotheses.md`). The held-library INDEX grep for Haar, Woronowicz, Klimyk, Koornwinder returned no hits, so those sources are cited from the corpus blocks and not read here.

## Result
For all 28 irreps (a,b), a+b ≤ 6, jets 0..8:
- P1: Σ over GT weights of q^{2(μ₁−μ₃)} equals [a+1][b+1][a+b+2]/[2] exactly (an independent check of the weight set against the Weyl formula).
- P2, P3: dim_q(λ) and 1/dim_q(λ) have all odd jets exactly 0. Example jets of 1/dim_q: (1,0)… (5,0): 1/21 − (40/63)ħ² + (328/63)ħ⁴; (3,3): 1/64 − (15/64)ħ² + (69/32)ħ⁴.
- P4: each single diagonal weight q^{2(μ₁−μ₃)}/dim_q with μ₁≠μ₃ has nonzero odd jets. So bar-evenness belongs to the block trace and the Haar normalisation, not to the individual modular weights.
- P5: [2]=2+ħ², [3]=3+4ħ² (matches `qint_two_jet`, `qint_three_jet`).
So the §16 statement "Haar weights have only even jets, no free datum at order 2" extends from SU(2) to SU(3), with the precise qualifier of P4. This is a finite census, not a proof for all λ; for general λ evenness of dim_q follows from the product formula being a product of symmetric q-integers, which is a one-line argument (qint_symm) but is not formalised for SU(3).

## Not done (open rows, unchanged)
Haar invariance order by order, measurability (c₁=c₂=0) and the volume constraint are not tested here. Lean covers SU(2) only (`q_ns_peter_weyl_haar_complete.lean`); no SU(3) Lean. Roots of unity are outside the formal ħ-expansion.

## Options and recommendation (judgement)
1. Lean `qint` product evenness for SU(3) (small, ring-first, closes the P2 proof gap). 2. Probe SU(4) and a general-n GT census. 3. Test Haar invariance jet by jet via the SU(2) Cartan reduction. Recommendation: 1 then 3; default if nothing is said: the beans stay open with this census attached.

## Verification actually run, and what could not be
- Probe re-run: `python3 -I computations/probes/qpw_haar/qpw_haar.py` exits 0, ALL PASS. A grep for `float(`, numpy and mpmath in it is empty (`math.factorial` only, integer).
- `scripts/precision-gates.sh --changed`: skipped, `origin/main` unresolved in this container (fetch exceeds the timeout), so it examined nothing. Not a pass.
- `scripts/kg-update-check.sh --check`: FAIL exit 3, platform clone absent (`bash .github/mount-from-lock.sh && bun install` needed). This PR adds no content block, so no `.jsonld` node is affected, but the check was not run to green.
- Lean lemma for SU(3) evenness: not written, no Lean toolchain in this container; an unchecked Lean file would be worse than none.
- Beans qou-gq26, qou-kdh5, qou-9obv: mount unavailable; PR link to be appended: https://github.com/litlfred/qou/pull/13901

## Haar invariance: what is and is not reduced (owner of §16 rows: this thread)
Statements for a Lean thread (not proved here). Over a field with q not a root of unity, for each irrep λ of O_q(SU(n)): (H1) the normalised Haar state on the λ block is h(u^λ_ij (u^λ_kl)^*) = δ_ik (K_λ)_lj / dim_q(λ); (H2) Σ_i (K_λ)_ii = dim_q(λ), which is census P1 above (checked, SU(3), a+b ≤ 6); (H3) invariance (id⊗h)Δ(x) = h(x)1 holds on every block iff h vanishes on all nontrivial blocks and h(1)=1, so the order-by-order content sits in H1 and H2. H2 is exact at every jet by P1. H1 order by order needs the noncommutative algebra with explicit relations and was **not** run: no sympy or Lean here, and a hand-written q-relations normal form was judged too error-prone to commit unchecked. Measurability and the volume row are likewise not tested.

## Update 2026-12-13: Haar invariance on O_q(SU(2)) solved exactly (scope a)
`computations/probes/qpw_haar/invariance.py` (sympy Rationals, no floats; output `invariance_out.txt`). Algebra: O_q(SL_2) with ab=qba, ac=qca, bd=qdb, cd=qdc, bc=cb, ad=1+q·bc, da=1+q⁻¹·bc, standard matrix coproduct. For each of q = 2, 3/2, 5/3 the linear system (id⊗h)Δ(x)=h(x)·1 over all normal-form monomials of degree ≤ 4 (55 unknowns) has a **one-dimensional** solution space, i.e. invariance alone fixes h up to scalar at this degree (this is statement H3's uniqueness half, verified on the truncation, not for all degrees).
Normalised, the solution gives h(a S(a)) = 1/(1+q²) and h(d S(d)) = q²/(1+q²) (sum 1, as required), i.e. K = diag(q⁻¹, q)/[2]: this is H1 on the fundamental block, exact at three q values. In ħ-jets: h(aS(a)) = q⁻¹/[2] has nonzero odd jets while the block sum is even, the SU(2) instance of P4. Volume row: the determinant relation ad−q·bc=1 is built into the algebra, so it is a definition here, not a test. Measurability is not tested. Not shown: all degrees, all q (a symbolic-q or Lean statement), other groups; H1 for higher blocks is only implied by degree ≤ 4 monomials (blocks up to spin 2).

### Extension to degree 10 and spin 5/2 (2026-12-13)
`invariance_highN_out.txt`: invariant-functional space is one-dimensional at N = 8 (285 monomials) and N = 10 (506 monomials) for q = 2, 3/2, 7/5. `invariance_highblock_out.txt` (q = 3/2, N = 10): h(a^k S(a)^k) = h(a^k d^k) equals q^{-k}/[k+1] exactly for k = 1..5 (4/13, 16/133, 64/1261, 256/11605, 1024/105469), i.e. H1 for the top-weight coefficient of spin k/2 up to spin 5/2. Still not a proof for all degrees or symbolic q; all checks are exact rationals at fixed q.

### Recursion data for the Lean statement of h(a^k d^k) (2026-12-13)
Write e_k = h(a^k d^k), f_m = h(b a^m d^m c), q a unit. (R) is a pure normal-ordering identity: a^{k}d^{k} = a^{k-1}(ad)d^{k-1} = a^{k-1}d^{k-1} + q·a^{k-1}bc d^{k-1}, and a b = q b a, c d = q d c give a^{k-1} b c d^{k-1} = q^{2(k-1)} b a^{k-1} d^{k-1} c, so **e_k = e_{k-1} + q^{2k-1} f_{k-1}** (checked exactly at q=3/2, m=0..3). (M) is observed, not derived: **f_m = −q·e_m·e_{m+1}** (exact at q=3/2, m=0..3; the quadratic form is a measured pattern, and its origin, presumably the modular property of h, is not derived here). R + M give 1/e_{m+1} = 1/e_m + q^{2m+2}, hence 1/e_k = Σ_{j=0}^k q^{2j} = q^k [k+1] and e_k = q^{-k}/[k+1], consistent with the Lean thread's proposed recursion e_{k+1} = q^{-1}[k+1]/[k+2]·e_k. What is still needed: a derivation of M from invariance (right invariance on Δ(b a^m d^m c) or the KMS relation h(xy)=h(yσ(x))).

### Derivation of M, preregistered probe (2026-12-13; `M_derivation_PREREG.md`, `M_derivation_probe.py`)
Reduction (hand, before the run): with z = bc, a^m d^m = Π_{i=1..m}(1+q^{2i−1}z), so e_m = μ(P_m), f_m = μ(zP_m) for the moment functional μ(zⁿ)=h((bc)ⁿ). Then R is a tautology and **M is equivalent to the closed form e_m = q^{-m}/[m+1]**: it carries no content beyond it, so deriving M means deriving e_m. At m=1, the bc-coefficient of (id⊗h)Δ(ad) = h(ad)·1 gives μ(z) = −q·e_1, hence e_1 = 1/(1+q²).
Probe: using **only** the right-invariance equations for x = a^j d^j, j ≤ m (4, 13, 29, 54 equations in 4, 9, 16, 25 unknown second-leg values for m = 1..4) and h(1)=1, the linear system has a unique solution (0 free parameters), and it gives e_m = q^{-m}/[m+1] exactly at q = 3/2 and q = 2, m = 1..4. So the zero-weight family a^j d^j alone pins e_m: the Lean derivation needs only the generator-level expansion of (Δa)^j(Δd)^j, not uniqueness of h on the whole algebra. P6 (triangular pivot) was not tested in that form; the weaker statement above is what was measured. Exact rationals, fixed q; not a symbolic-q proof.

### Cross-check against PR 14010 and the volume row (2026-12-13)
PR 14010 (`CompactQuantumMetrics/OqSU2HaarDiagonal.lean`, Lean thread, no `sorry` in the file by grep; not built here) proves (1−q^{2k+4})·e_{k+1} = (1−q^{2k+2})·e_k and h(α^kδ^k) = 1/qSqNum k, with the ℚ, q=2 instance. Cross-check against the exact solves of `invariance.py` (N=10): the recursion holds for k=0..3 and e_k = 1/(1+q²+…+q^{2k}) for k=0..4 at q = 3/2, 2, 7/5 (equal to q^{-k}/[k+1]). Agreement, no discrepancy. Volume row (`volume_PREREG.md`, `volume_out.txt`): Δ respects all seven defining relations including ad − q·bc = 1 at q = 2 and 3/2 (14/14), a relation-compatibility statement only. Measurability (c₁=c₂=0) is topological and not testable by this algebraic probe; not attempted. SU(3) invariance (O_q(SL3), nine generators, 3×3 matrix coproduct) is not started.
