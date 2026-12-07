# Vertex-average rule on strong and EM vertices, composition, q-ILP and consumers (scope a)

Thread "Test vertex averaging on strong and EM vertices". Probe and preregistration (written first):
`computations/probes/vertex_average_strong_em/`. Exact sympy plus mpmath at 60 dps. Nothing wired, no row changed,
no Derived claim, no new Lean class (no row is added, so none is required).

## Literature first
Corpus: `2026-12-06-weak-vertex-factor-on-neutron-q.md` (rule, Gibbs reading, Markov test),
`2026-12-05-chirality-audit-beta-binding-mass.md` (V^3 mirror-even, electron mirror-odd),
`2026-12-04-q-ilp-partition-function.md` (weights q^-cost). External: Gibbs/quantum-trace state on U_q(sl2) (Kassel,
*Quantum Groups*); Jones 1985; V-A (Feynman-Gell-Mann 1958; Sudarshan-Marshak 1958). Not re-fetched.

## Results (all preregistered predictions held; 'held' is about the prediction, not the rule)
| Test | Result |
|---|---|
| S1 strong vertex V = s0 s1^-1, Borromean V^3 (writhe 0) | factor exactly 1. The strong vertices in the nucleon word are unhanded by construction, so the rule adds nothing there and cannot move any binding row. |
| S2 chiral words: Hopf/trefoil/electron (writhe 2/3/3) | factor 1/(1+tanh(w ln q)): 0.8294 (w=2), 0.7674 (w=3) at q0. A handed factor exists only on words with nonzero writhe: electron, deuteron-type closures, single photon letters. |
| E1 EM vertex of alpha_EM | two handed photon vertices would move alpha^-1 by -17.95 %; the scored Form B/C sit below 1 ppb. **The rule cannot be applied to the alpha_EM vertex.** Either the photon vertex is exempt (vector coupling, both chiralities) or the scored form already contains the factor; this probe cannot say which. |
| M1 composition | n independent vertices multiply (f_1^2 = 0.8205); a fused vertex gives one factor with summed writhe (f_2 = 0.8294). They differ, so k is a vertex count, not a free constant. Writhe-0 vertices cancel to 1 in any number. |
| Q1 q-ILP weights | weight q^-cost with cost step 2 between adjacent levels is exactly the Gibbs ratio p-/p+ = q^-2, p+ = (1+o)/2 (exact). The ILP cost is already a Gibbs exponent; the 40-state ILP sums need no extra vertex factor, and p+ is not a new input. This is an identity, not evidence for the rule. |

## E2 follow-up (owner: "Explore the em vertex"): the tree prefactor is already the handed weight
Probe `em_tree_prefactor_probe.py`, preregistration `PREREGISTRATION_EM2.md` (written first). The Form B/C tree term is q[9]_q[10]_q
(`alpha-em-two-loop-bloch-schwinger.md`). Its prefactor q is exactly W_R. Replacing it by the symmetric average (q+1/q)/2 multiplies the tree by
f_1 = 0.905826877183 exactly (checked to 1e-50): 136.823209 becomes 123.938140 (tree alone is -0.155 % from 1/alpha_exp, with the average -9.56 %).
Reading (Conditional): the EM tree already carries ONE right-handed weight, not the symmetric average, so the rule's 'replace avg by W_R'
is what Form B/C does at its single tree factor. This answers the open question above: the photon vertex is not exempt, it already carries the handed
factor, once (k = 1 for a fused vertex, consistent with M1). Caveats: the corpus lists the prefactor q as chosen, not derived, so this is
a consistency reading, not independent support; and the weak vertex needs the factor *added* (neutron cell, 2 vertices) while the EM tree
already *has* it, which is an asymmetry the rule does not explain. No row changed.

## C1 consumer scan (scope a, comparison only)
48 candidate factors f_w^k (w = +-1..3, k = -4..4) against needed multipliers: Q_beta 0.824947 (two hits, the known (1+o)^-2
and a w=2 single factor 0.8294 at +0.54 %), n-p unit 2 (hit f_-2^3 = 1.9955), n-p unit 1/2 and spin-orbit 1/2 (hit f_-2^-3 = 0.5011),
sqrt5 family 2.2360116 (no hit). **Null hit probability per target is 0.37** (400 log-uniform decoys in [0.4, 2.5]); 4 of 5 targets hit
against about 1.8 expected, p about 0.2 for 4 or more. **No signal.** The two 'hits' at 2 and 1/2 use mirrored writhe -2 with k = 3 and
are one datum (inverse), and nothing derives w = -2 or k = 3 for the n-p unit or the shell term; reading them as support would be
selection against the target. Not wired.
Not testable: pairing scale 29.7 and asymmetry 31 are far outside the range any f_w^k can reach; the Pauli cap and shell
degeneracies have no recorded scalar multiplier, only integer counts, so a handed factor of order 1 cannot enter them.

## Standing
- Rule scope narrows: it can act only on words of nonzero writhe; strong V vertices are unhanded (1), EM vertex of alpha is
  excluded by the ppb match, so the live consumer remains the weak vertex of the neutron cell (PR 12419).
- Open: whether the photon vertex is exempt or already carries the factor in Forms B/C (needs the vertex word of Form B).
  Untested: multi-output processes with a derived outcome set (blocked on the gamma-gamma/SDP outcome set, qou-ales), R-matrix tilt.
Recommendation (judgement): keep the rule weak-only and Conditional; do not look for strong/EM consumers.

## D1 Mirrored writhe from the Dirac mixed-degree operator (owner request, scope a)
Probe `dirac_mirrored_writhe_probe.py`, preregistration `PREREGISTRATION_DIRAC.md` (written first). Reading fixed in advance: the equivariant Dirac
operator on SU_q(2) (Dabrowski et al. 2005; corpus `2026-12-05-n12-dirac-sector-grading.md`) has up and down sectors with opposite-sign eigenvalues
2j+3/2 and -(2j+1/2); read as writhes, up = +w, down = -w (mirrored). 64 candidates (j = 1/2..7/2, f(w_up)^a f(w_down)^b, and dimension-weighted sector averages).
Result: **no signal.** Null hit probability 0.38 per target. Q_beta: one hit (j = 5/2, a = 2, b = 1, 0.8206, -0.53 %), selected after the fact; n-p unit 2 and 1/2: no hits.
The dimension-weighted sector average is 0.894, 1.011, 1.232, 1.594 for j = 1/2, 3/2, 5/2, 7/2: a mixed pair (one up, one down) carries f_w f_-w = cosh^2(w ln q), about 1 % at w = 1, so mirroring cannot supply a factor 2 or 1/2.
The earlier f_-2^{+-3} near-hits at 2 and 1/2 therefore have no Dirac rule behind them. The Dirac reading (which tensor factor is the fibre spin, eigenvalue as writhe) is a reading, not derived.
Lean: `QOU/Nuclear/VertexAverageIdentities.lean` (q-ILP Gibbs identity, EM tree handed-weight identity; lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound only).

## B1/B2 Backups: Hecke R-matrix tilt and the Form B vertex word (preregistered `PREREGISTRATION_RMAT.md`, probe `rmatrix_formb_probe.py`)
- **B2 (exact):** the Form B/C tree is q[9][10] = p₊ · ([2][9][10]) with p₊ = q/[2] the Gibbs up weight (pivot K = q^H, PR 12536 Addendum 3), while the symmetric-average tree is ½ · [2][9][10]. So the EM tree is the symmetric dimension product weighted by p₊ where the average would use the uniform ½: precisely the rule's uniform-to-Gibbs swap, at one vertex (k = 1). Verified to 1e-50. Reading only: the corpus does not derive the prefactor q.
- **B1 (R-matrix tilt, scope a):** σ has eigenvalues q (weight [3]/[2]², spin 1) and −q⁻¹ (weight 1/[2]², spin 0). Exact (hand-checked, then probe): the Gibbs-weighted mean of σ over V⊗V is q³/(q²+1) = z_D = 0.6126880371, i.e. the convention-D Markov parameter is the quantum-trace mean of the R-matrix eigenvalue, so the Markov vertex is already the Gibbs-weighted (not uniform) average. 42 candidate tilts against the three targets: only hit is (spin-1 weight / symmetric mean)^−2 = (1+o)^−2 (Q_β 0.8205), the known one; n-p unit 2 and ½: none. Null 0.20 per target. No new signal; it ties the neutron vertex factor to the same p₊.
- **Comparison with PR 12536:** consistent with its Test 1 (K = q^H, p₊ = q/[2], z_D = q p₊) and Addendum 3; that PR's two readings of exponent 2 (d² of one line vs vertex count) are not separated by anything here, because the EM tree is a one-vertex case with exponent 1 (B2). A process with N one-sided vertices scored differently remains the discriminator.

## N1 Other vertex counts on scored weak rows (owner: "Try"; exact, scope a, run inline, no new probe file)
Needed multipliers on the free-neutron rows of ACCURACY.md (tau_n^{f_C} 929.82 s against 878.4 s: 0.9447; |V_ud| +0.55 %: tau factor 0.989; g_A^(0) -0.67 % / -1.64 %:
1.0068 / 1.0167) against f_1^N, N = 1..4, both handednesses, f_1 = 0.9058 at q0: nearest are 4.1 %, 8.4 %, 9.7 % and 8.6 % off. **No scored weak row other than Q_beta
sits within reach of a handed factor, so N = 1 or 4 cannot be discriminated: the corpus has no second process scored this way.** Side effect to flag: applying
(1+o)^-2 to Q lowers the neutron phase-space and moves tau_n by about +2.1 % (worse: +5.85 % to about +8 %), per the neutron audit. Nothing to wire.

## X1 Derivation attempt for the exponent 2 and the rule (owner: "Try to do the derivation"; reading, scope a, nothing wired)
Chain, with each link marked by its status:
1. **Proved (Lean `gibbs_up_prob`, `avg_over_right_mul`):** on a doublet line V = C^2 with pivot K = q^H the Gibbs up weight is p₊ = (1+o)/2 and uniform/Gibbs = 1/(1+o).
2. **Supported by sources, not proved for the amplitude (PR 12536 Addendum 3):** the Haar/quantum-trace weights are {q/[2], q^-1/[2]} (Carey-Rennie-Tong; Kaad-Senior k² = our K). That is the weight a vertex acting on the line carries *if* the amplitude is the quantum-trace functional.
3. **Owner ruling (per-state normalisation, v3oz):** the scored cell divides each state by dim W, i.e. the *uniform* weight 1/2 per doublet line; the handed Markov factors z_D/q = (1+o)/2 cancel against the per-state factor (test D, PR 12419), leaving a cell with no handed factor.
4. **External physics input, not derived here:** the charged current joins exactly two left-handed doublet currents, the hadronic (d,u) doublet and the leptonic (e,ν) doublet (V−A; Feynman–Gell-Mann, Sudarshan–Marshak). Each is a dimension-2 line.
Then the rule says: replace the uniform weight by the Gibbs weight on every doublet line the weak vertex touches, giving (1+o)^-1 per line and **k = 2 for any four-fermion charged-current vertex**, k = 4 for two of them (2νββ). So k is a count of doublet lines, not a free constant, once steps 2 and 4 hold. This also explains why Fermi-contact processes (neutron β, muon decay, pion decay) cannot discriminate the vertex-count and d² readings of PR 12536: all have two doublet lines.
**Not derived:** step 2 for the amplitude (that the weak amplitude is the quantum-trace functional; the corpus lists this reading as not yet a conjecture) and why the scored cell should be uniform on exactly these lines. The derivation is therefore a **reading with a stated structural exponent**, not a proof; the m_n column stays Conditional and unchanged. Also unexplained: the EM tree carries p₊ (B2) while the weak cell needs it added; if the EM line is a doublet line already weighted, the weak cell's scored normalisation is where the uniform weight entered.
Discriminators that would falsify: any scored process with an odd number of doublet lines (e.g. a neutral-current or purely leptonic neutrino-electron vertex with one doublet pair) would need (1+o)^-1.
