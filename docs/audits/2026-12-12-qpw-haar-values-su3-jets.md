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

### SU(3) Haar invariance, exact (2026-12-13; `su3_PREREG.md`, `su3_invariance.py`, `su3_out.txt`, `su3_N5_out.txt`)
Algebra: FRT matrix algebra M_q(3) (nine u_ij, ordered-monomial rewriter, relations u_ij u_il = q u_il u_ij, u_ij u_kj = q u_kj u_ij, u_il u_kj = u_kj u_il, u_kl u_ij = u_ij u_kl − (q−q⁻¹) u_il u_kj), coproduct Δu_ij = Σ u_ik⊗u_kj. qdet D = Σ(−q)^{ℓ(σ)} u_{1σ1}u_{2σ2}u_{3σ3} is imposed as the ideal (D−1), with first legs reduced modulo it (pivots = ordered monomials containing u₁₁,u₂₂,u₃₃, 10 at degree ≤4, 55 at ≤5) and h(D·y)=h(y). **Why not D in the rewriter plus plain invariance:** in M_q(3) invariance at x = D forces h(D)=0, contradicting D=1; the first attempt was inconsistent for that reason and is superseded.
Results, exact rationals: P8 Δ(D)=D⊗D holds. For q = 2 and 3, degree ≤ 4 (715 monomials, 22761 equations, rank 715, consistent, **unique** h with h(1)=1) and q = 2 degree ≤ 5 (2002 monomials, 118458 equations, 66 s, unique): h(u_ii · minor_ii) = (1, 4, 16)/21 at q=2 and (1, 9, 81)/91 at q=3, i.e. q^{-2} : 1 : q² over q²[3] — exactly the K = q^{2(μ₁−μ₃)} weights of the census (P1/P10), summing to 1. The "minor" is the 2×2 q-minor on the complementary rows and columns, taken as S(u_ii) by the standard cofactor formula; I did not separately check it against the antipode axiom. Scaling: unknowns and equations grow ×2.8 and ×5.2 per degree (715→2002, 22761→118458); degree 6 (≈5005 unknowns) was not attempted. Not done: higher blocks (spin-(a,b) coefficients), jets in ħ (this is exact at fixed q), SL3 Lean.

### Antipode caveat closed (2026-12-13; `su3_antipode_check.py`, `su3_antipode_out.txt`)
Searching constants c_kj ∈ {±q^a, |a| ≤ 4} at q = 2, S(u_kj) = c_kj · (q-minor on rows ≠ j, columns ≠ k) satisfies Σ_k u_ik S(u_kj) = δ_ij·D (right axiom, found per column) and Σ_k S(u_ik) u_kj = δ_ij·D (left axiom, checked for all nine i,j) in M_q(3), exactly. Constants: column 0 = (1, −2, 4), column 1 = (−1/2, 1, −2), column 2 = (1/4, −1/2, 1), i.e. c_kj = (−q)^{j−k}... up to the orientation printed; in particular c_ii = 1, so S(u_ii) = the complementary 2×2 q-minor used above. The SU(3) diagonal weights therefore do not depend on an unchecked convention. Degree 6 (≈5005 unknowns, ≈6·10⁵ equations) is not attempted: the dense exact elimination used here would need ≈3·10⁹ rational entries, so it needs a sparse or modular solver; recorded as a measured limit, not a result.

### Sparse modular solver and SU(3) to degree 7 (2026-12-13; `modular_PREREG.md`, `su3_modular.py`, `su3_modular_out.txt`)
Same equations as the dense solver, coefficients reduced mod p = 2^61−1, sparse elimination mod p, rational reconstruction of the diagonal values. P11 holds (N=5 identical to the dense exact result, rank 2002; modular 0.6 s against 46 s dense). P12 holds and goes further: N=6 rank 5005 of 5005 (build 17 s, solve 3.9 s) and N=7 rank 11440 of 11440 (2 008 680 equations, build 108 s, solve 25 s); h(u_ii·minor_ii) = (1, 4, 16)/21 at q = 2 at every N = 4..7 and (1,9,81)/91 at q=3 (N=5, a second prime, see `su3_modular_prime2_out.txt`). Uniqueness of the invariant state through degree 7, mod p, is evidence, not a proof (a rank mod p can only be lower than the rational rank, never higher, so a full mod-p rank implies full rational rank; the reconstructed fractions were cross-checked at N=6 with a second modulus 2305843009213693921, whose primality I did not verify, and at q=3, N=5 with p = 10^9+7). Scaling per degree: unknowns ×2.2–2.9, equations ×4–5, solve time ×6, dominated by building the equations in Python (not by elimination). SU(2) higher degree: the dense solver already reaches degree 10 in under a second, so no modular run was needed.
Handoff file for the bean updates: `/mnt/project-files/handoff/section-peter-weyl-haar.md`.

### Higher SU(3) blocks, H1 on the (k,0) blocks (2026-12-13; `blocks_PREREG.md`, `su3_blocks.py`, `su3_blocks_out.txt`)
Predictions written before the run (hand arithmetic at q=2): h(u₁₁^k S(u₁₁)^k) = q^{-2k}/dim_q(k,0), dim_q(k,0) = [k+1][k+2]/[2], and q^{+2k}/dim_q for u₃₃. Modular solver, N=6 and N=7, q=2: k=1 → 1/21 and 16/21; k=2 → 1/357 and 256/357. All four equal the preregistered values after rational reconstruction, at both degrees (so the result does not depend on the truncation degree once 3k ≤ N). This is H1 for the highest- and lowest-weight coefficients of the blocks (1,0) and (2,0) (dimension 3 and 6). Not done: k=3 (needs N=9, ~10⁵ unknowns), non-extremal weights, mixed blocks (a,b) with a,b>0, symbolic q.

## Mixed block (1,1) and q=5 check (exact fixed-q, mod-p rank; not a symbolic-q proof)

Preregistered in `computations/probes/qpw_haar/mixed_PREREG.md` before running (`su3_mixed.py`, output `su3_mixed_out.txt`).

- S²(u_ii) − u_ii reduces to {} modulo (D−1) for i=1,2,3 (q=5 N=4 and q=2 N=6), so the S² assumption used for the mixed-block prediction holds.
- q=5, N=4, k=1: h(u_ii S(u_ii)) = 1/651, 25/651, 625/651, matching 1/(q⁴+q²+1), q²/(…), q⁴/(…).
- q=2, N=6 (rank 5005 of 5005): c = u_11 S(u_33), h(c S(c)) = 1/425 = q⁻⁴/dim_q(1,1) with dim_q(1,1)=[2][4]=425/16. Matches the preregistered prediction.

Not done: measurability, k=3 (N=9), non-extremal weights, other mixed blocks, symbolic q, ħ-jets of SL3 solves. Precision gates and KG check were not run in this container (origin/main unfetchable).

## Non-extremal (1,0) weights; (2,1) block not run (fixed q=2, exact, mod-p rank)

Preregistered in `nonextremal_PREREG.md`. All 81 pairs h(u_ij S(u_kl)) at q=2, N=4 (rank 715 of 715) equal δ_il δ_jk q^{2(j-1)}/(q⁴+q²+1); 0 mismatches (`su3_nonext.py`).
The (2,1) highest-weight coefficient u_11² S(u_33) has degree 4, S of it degree 5, so h(cS(c)) needs N=9, not N=7 (~1e5 unknowns); infeasible in this Python solver, not run. Hand prediction if run: 1/7161 at q=2. (2,0) non-extremal deferred.

## Candidate note (NOT a proof): symbolic-q shape of the k=1 weights

Assume the Haar state is unique and satisfies the modular property h(xy) = h(y·σ(x)) with σ(u_ij) = q^{2(i-j)}-type scaling (this is the S² relation S²(u_ij) = q^{2(i-j)} u_ij, checked mod (D-1) at q=2, 5 only). Orthogonality gives h(u_ij S(u_kl)) = δ_il δ_jk w_j, and Σ_j u_ij S(u_jl) = δ_il forces Σ_j w_j = 1. Comparing h(u_jj S(u_jj)) with h(S(u_jj) u_jj) via the modular property relates consecutive w_j by a factor q² (what the exact data show at q=2,3,5), so w_j = q^{2(j-1)}/(1+q²+q⁴). The step "consecutive ratio is q²" is the part not derived symbolically here; it is stated as the candidate, supported only by exact fixed-q data. Needs a Lean/symbolic check (SU(3) Lean in PR 14012).

## Weight-0 solver and the (2,1) block (fixed q=2, exact, mod-p rank)

`su3_w0.py`: grade by r−c ∈ Z³ (D has weight 0, so the ideal (D−1) is homogeneous). The Haar state is supported on weight 0, so only weight-0 monomials are unknowns and only weight-0 x give equations. Full rank is required (unique state). Sanity: (1,1) at q=2, N=6 now 325 unknowns, 1.6 s, gives 1/425 (was 5005 unknowns). (2,1) at q=2, N=9: 1760 unknowns, rank 1760, 100 s, h(cS(c)) = 1/7161 for c = u_11² S(u_33), equal to the prediction q⁻⁶/([3][5]) written before running (`nonextremal_PREREG.md` (A)). Output `su3_w0_21_out.txt`. Fixed-q data, not symbolic.

## Block (3,0), q=2, N=9
Preregistered in `k3_PREREG.md`: c = u_11³, h(cS(c)) = 1/5797 = q⁻⁶/dim_q(3,0). Weight-0 solver, rank 1760 of 1760: result 1/5797, match (`su3_w0_30_out.txt`). Fixed q only.

## Block (2,1) at q=3, N=9
Preregistered in `q3_PREREG.md`; result 1/671671 = q⁻⁶/([3][5]), match, rank 1760 of 1760 (`su3_w0_21_q3_out.txt`). Fixed q only.

## First ħ-jet of the SL3 fundamental weights, and (2,2)/(3,1) feasibility
Preregistered in `jets_PREREG.md`. Exact N=4 solves at q=101/100 and 1001/1000 (`su3_jets.py`, prime 2^127−1, rank full) give h(u_ii S(u_ii)) equal to q^{2(i-1)}/(1+q²+q⁴) exactly. Divided differences (w_j−1/3)/ln q = (−0.6644, −0.0044, 0.6688) and (−0.66644, −0.00044, 0.66689) tend to (−2/3, 0, 2/3): first jet w = (1/3−(2/3)ħ, 1/3, 1/3+(2/3)ħ)+O(ħ²). This is the expansion of the closed form that the exact data match, a candidate, not a symbolic proof. The ħ² coefficient is even-jet in the block sum, not tested here.
(2,2) and (3,1) need N=12 (c deg 6/5, S(c) deg 6/7); estimated ~400× the N=9 cost in the current Python builder, not run. SU(4) not started: the solver is hard-coded for 3×3 and needs a generalised relation builder.
