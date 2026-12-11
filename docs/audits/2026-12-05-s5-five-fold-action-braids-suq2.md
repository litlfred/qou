# Where does a five-fold S₅ action show on braids and on SU_q(2)? Does S₅ averaging close gaps? (2026-12-05)

Owner prompts (2026-12-05): a five-fold / S₅ action should be visible on braids and on SU(2); "see if this can
help close gaps"; "SU_q(2) too"; "that should permute/average over representations?".
Builds on `2026-12-05-bring-a5-kernel-action.md`, `2026-12-05-generation-label-on-su2-bring-pair.md`,
`2026-12-04-bring-su2-weyl-deformation-duality.md`. Probe `computations/probes/s5_averaging/`
(exact integers and Fractions; Q(√5) as pairs; no float64). Nothing is wired.

## Literature (read first; cited from memory, not re-read this session)
- Schur–Weyl–Jimbo: (ℂ²)^{⊗n} = ⊕ V_λ ⊗ S^λ over partitions with **at most two rows**; U_q(sl₂) and the Hecke
  algebra H_n(q) are mutual centralisers. At q = e^{iπ/5} the Temperley–Lieb quotient gives Fibonacci
  ([2] = φ, [5] = 0).
- S₅ → A₅: exactly one S₅ irrep splits, (3,1,1) → 3 ⊕ 3′ (characters (1±√5)/2 on 5-cycles); the rest stay irreducible.
- Brieskorn–Slodowy, McKay (2I ↔ affine E₈; ℤ/5 ↔ A₄): already cited in the Weyl-deformation audit.

## Preregistration (before the run)
- **P1.** Only (3,1,1) splits on restriction S₅ → A₅. Negative if any other shape splits.
- **P2.** Shapes with ≤ 2 rows (the only ones SU_q(2) Schur–Weyl sees on 5 strands: (5),(4,1),(3,2), spins 5/2, 3/2, 1/2)
  are all A₅-irreducible. Negative if the splitting shape has ≤ 2 rows.
- **P3.** S₅-character of (3,1,1) on 5-cycles is rational (= 1) while its A₅ pieces are in ℚ(√5): S₅ averaging removes √5 there.
- **P4.** Galois-averaging (φ ↦ 1−φ) the Fibonacci quantum integers gives rational values ([2] ↦ 1/2).
- **Gap test (stated before running).** S₅ averaging "helps" a gap only if the gap quantity lives on the (3,1,1) block or
  on an A₅-only datum. Otherwise it is a no-op.

## Results (all passed; `s5_averaging_out.txt`)
| Item | Result |
|---|---|
| P1 | only (3,1,1) (dim 6) has restriction norm 2 |
| P2 | (5),(4,1),(3,2) dims 1,4,5, spins 5/2,3/2,1/2, all norm 1 |
| P3 | χ_(3,1,1)(5-cycle) = 1 |
| P4 | [2],[3] = φ → average 1/2; [1],[4] → 1; [5] = 0 |

## Reading
1. **Braid side.** The S₅ action is the quotient B₅ → S₅ (and S₅ acting on pure braids by conjugation). Any Markov
   trace is conjugation-invariant, so averaging a trace over S₅ is a no-op. The only place S₅ averaging does work is the
   A₅-only 2 ↔ 2′ / 3 ↔ 3′ swap (odd permutations realise the outer automorphism, √5 ↦ −√5).
2. **SU_q(2) side.** Schur–Weyl for spin-½ on 5 strands sees only ≤ 2-row shapes, and every one of them is A₅-irreducible.
   The √5-splitting block (3,1,1) has three rows and does not occur in SU_q(2). So the binary icosahedral doublet 2 / 2′
   of the Dirac-kernel audit does **not** come from tensor powers of the SU_q(2) fundamental on 5 strands; it needs
   SU_q(3)-type shapes or the curve geometry itself.
3. **Convention D closes the loop.** Under convention D the Ocneanu weight vanishes on every shape with ≥ 3 rows
   (`QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows`, sorry-free, cited not re-proved). On 5 strands the
   Markov-trace sector is therefore exactly the two-row sector, dimension² sum 42 of 120, and on that sector S₅ and A₅
   agree. Consequence: **the S₅-vs-A₅ distinction (the G2 "lift A₅ from fibre to base" question) is invisible to every
   convention-D trace.** It can only be tested on the (3,1,1) block, which D kills, or on geometry (Bring kernels).
4. **Fibonacci / Galois.** The Galois swap φ ↦ 1−φ on the root-of-unity quantum dimensions is the same √5 swap as the
   odd-permutation outer automorphism. Averaging over it gives rational values, but averaging a positive weight family
   with its Galois conjugate mixes Fibonacci with Yang–Lee (non-unitary), so it is not an admissible replacement for a
   unitary weight (cf. `2026-12-04-bring-degree-five-forcing.md`).

## Verdict on "does it help close gaps?"
Scope (a): **no gap closes by S₅ averaging.** For the convention-D trace sector it is provably a no-op (item 3). It does
show *why* the A₅/S₅ question (G2) cannot be settled from traces, which narrows where to look: the Bring kernel
geometry. No numbers move; no dashboard row; no Lean class compiled, so nothing is wired.
Not claimed: that k ↦ −k of the generation label equals the S₅/A₅ bit (open step in the A₅ kernel audit).

## Untested leads (named, not run)
- Whether SU_q(3) / three-row shapes at q a 10th root carry the 3 ⊕ 3′ with Fibonacci-type fusion (would need convention D relaxed).
- Averaging over words (needs the γγ/SDP outcome set, bean qou-ales), as in the braided-averaging audit.

# Parts B–D: other coherence relations (relay from coordinator, 2026-12-05)
Probe `computations/probes/s5_averaging/coherence_probe.py`, output `coherence_out.txt` (exact, sympy algebraics). Nothing wired.

## Literature (first; cited from memory, not re-read)
Mac Lane 1963 (pentagon, K5 automatic); Stasheff 1963 / Loday 2004 (associahedra, sylvester map S_n → binary trees);
Kazhdan–Wenzl 1993, Ostrik 2003 (Fibonacci / Yang–Lee, rank-2 classification); Zamolodchikov 1980, Kapranov–Voevodsky 1994,
Baez–Neuchl 1996 (tetrahedron equation, braided monoidal 2-categories); Manin–Schechtman 1989 (higher Bruhat orders).

## Preregistration (before the run)
- **B1 (hexagon consequence).** On the Fibonacci fusion space with F² = 1, F = [[a,b],[b,−a]], a = φ⁻¹, b² = a, the Yang–Baxter
  relation for B₁ = diag(1,x), B₂ = F B₁ F has non-trivial solutions x = R_τ/R_1 that are primitive 10th roots, and the
  Yang–Lee data (φ ↦ 1−φ) gives the Galois-conjugate solutions. Negative if no non-trivial root, or if the roots are not 10th roots.
  This is necessary for the hexagons, not sufficient (full hexagons not run).
- **B2.** Mirror (complex conjugation, x ↦ 1/x) maps each solution pair to itself; the √5-swap maps Fib ↔ YL. Together Z/4 = (Z/10)^×
  acts on the four braided Fibonacci-type structures, as F₂₀/D₁₀ ⊂ S₅ does on the pentad.
- **C1.** The pentagon K4 (5 triangulations) has flip-graph symmetry D₅ of order 10 and D₅ ⊂ A₅ on its 5 vertices; the order-4 map
  i ↦ 2i is odd and exchanges sides with diagonals (pentagon ↔ pentagram, ratio φ ↦ 1−φ). Negative if any of rotation/reflection is odd.
- **C2.** K5 has 14 vertices, 21 edges, symmetry D₆ (order 12), and 14 = number of binary-tree shapes of S₄ (sylvester quotient 24 → 14).
- **D.** Permutohedra: S₄ f-vector (24,36,14,1) (Zamolodchikov polytope); S₅ (120,240,150,30,1).

## Results (all passed)
| Item | Result |
|---|---|
| B1 | cubic = (x−1)·(quadratic) over ℚ(√5). Fib: x = e^{±3πi/5}; Yang–Lee: x = e^{±πi/5}. All four are roots of Φ₁₀ |
| B2 | mirror = x ↔ x̄ within each pair; Galois φ ↦ 1−φ takes the Fib pair to the YL pair. Z/4 acts on {Fib, Fib̄, YL, ȲL} |
| C1 | D₅ even in A₅ (rotation, reflection); i ↦ 2i odd, order 4, sends sides to diagonals |
| C2 | K4: 5 vertices, 5 edges, D₅; K5: 14 vertices, 21 edges, D₆; S₄ → 14 tree shapes |
| D | S₄ (24,36,14,1); S₅ (120,240,150,30,1) |

## Reading
- **The five-fold symmetry is already the pentagon relation.** K4's flip graph is a 5-cycle with D₅ ⊂ A₅. The normaliser F₂₀ = Gal(ℚ(ζ₅)) ⋉ ℤ/5
  adds the odd element i ↦ 2i, which swaps pentagon and pentagram (φ ↦ 1−φ). So the S₅-parity bit, the √5 swap, and the
  Fibonacci ↔ Yang–Lee exchange are the same ℤ/2, now seen from the pentagon itself and from the Yang–Baxter solutions
  (B1/B2), not only from the Bring curve. This is a structural coincidence of the same Galois group, not a derivation that the
  Bring odd element acts as the Galois swap on braided data (the generation-label identification remains open).
- **Mirror and parity are different elements.** Mirror = complex conjugation = g = −1 = even; parity = g = ±3 (odd). Consistent with the earlier
  finding that conjugation is realised by even permutations only.
- **K5 vs S₅.** K5 is a quotient of the S₄ permutohedron (24 → 14), not of S₅; the 3-dimensional coherence data live on 4 objects/strands.
  S₅ appears one level up (4-dimensional permutohedron, 120 vertices), the polytope of the five-strand tetrahedron-type
  relations. K5 holds automatically (Mac Lane), so it gives no constraint.
- **Zamolodchikov / tetrahedron.** The S₄ polytope (24,36,14,1) has 6 squares and 8 hexagons; solving the tetrahedron equation needs a braided
  monoidal 2-category (Kapranov–Voevodsky). Nothing in the corpus supplies one, so no test was run. Lead only.

## Verdict
Scope (a). No gap closes and no number moves. Gain: the √5-swap / odd-permutation / Fib ↔ YL identification now has an exact
check on the braiding side (B1, B2) and a geometric one on the pentagon (C1). Not run: the full hexagon equations, SU(2)_3 Frobenius–Schur
indicators, any tetrahedron-equation solution. No Lean written: no new statement beyond the already-compiled `FibonacciAtRootOfUnity.lean`
was verified; a hypothesis-only class for B1 would only restate a computation done here with sympy, not a compiled proof.

# Parts E–F: Yang–Baxter, pursued (owner: "pursue Yang–Baxter heavily, I think this is where it is")
Probe `computations/probes/s5_averaging/yang_baxter_hecke_probe.py`, output `yang_baxter_hecke_out.txt` (exact sympy, symbolic in q). Nothing wired.

## Literature (first; from memory, not re-read)
Jones 1983/87 (Hecke representations, Markov trace), Wenzl 1988 (Hecke algebras of type A_n at roots of unity), Dipper–James 1986/87 and
Lascoux–Leclerc–Thibon (blocks of H_n(q) at e-th roots by e-cores; Brauer line for hooks, e = n), Fayers (weight-1 blocks), Kazhdan–Wenzl 1993,
Ostrik 2003. The S₅ mod-5 Brauer tree 1–4–6–4–1 (hooks) is classical.

## Preregistration (before the run)
- **E1.** On the 2-dimensional 3-strand fusion block with F = [[a,b],[b,−a]], F² = 1, a = 1/[2]_q, the Yang–Baxter relation for B₁ = diag(1,x),
  B₂ = F B₁ F has solutions exactly x ∈ {1, −q², −q⁻²}. I.e. YB with this F *is* the Hecke family (eigenvalue ratio −q^{±2}).
  Negative if another root appears or if −q^{±2} fails.
- **E2.** The pentagon-golden locus a² + a = 1 is [2]² = [2] + 1, equivalently Φ₁₀(q) = 0. Negative otherwise.
- **F1.** At q² a primitive 5th root, H₅(q) has blocks by 5-core: principal block = the five hook shapes with dims 1,4,6,4,1 (Brauer line), and
  (3,2), (2,2,1) are defect-zero blocks (dim 5 each, semisimple).
- **F2.** Sign twist (conjugate partition) reverses the line; its unique fixed node is (3,1,1), the A₅-split shape.
- **F3.** The SU(2)₃ (Fibonacci) quotient of TL₅ is the sum of the two-row survivors; dim End(V⊗5) = Σ m².

## Results (all passed)
| Item | Result |
|---|---|
| E1 | all four YB entries factor as (x−1)(x+q²)(q²x+1)·(units); the cubic has exactly roots 1, −q², −q⁻² |
| E2 | a² + a − 1 ∝ Φ₁₀(q), single irreducible factor |
| F1 | principal block {(5),(4,1),(3,1,1),(2,1,1,1),(1⁵)} dims 1,4,6,4,1; (3,2) and (2,2,1) alone, dim 5 |
| F2 | conjugation reverses the line; fixed node (3,1,1) |
| F3 | A₄-path count: m(spin 3/2) = 3, m(spin 1/2) = 5, Σ m² = 34 = 3² + 5² |

## Reading
1. **Yang–Baxter fixes the Hecke family, and the golden point is a single cyclotomic condition.** With F² = 1 and a = 1/[2]_q the nontrivial YB
   roots are exactly the Hecke eigenvalue ratios −q^{±2} (E1); the Fibonacci pentagon (a² + a = 1) sits at Φ₁₀(q) = 0 (E2).
   So the corpus's Hecke σ (eigenvalues q, −q⁻¹), the Fibonacci braiding and the Yang–Lee braiding are *one* family at four values of q² ∈ primitive
   5th roots. In particular the four structures {Fib, Fib̄, YL, ȲL} found in part B are H_n(q) at the four primitive 5th roots q².
2. **The two Z/2's are q ↦ q⁻¹ and the √5 swap.** Mirror = bar involution q ↦ q⁻¹ (ζ ↦ ζ⁻¹, even, already the corpus's bar parity). The odd S₅ element acts
   as the Galois element ζ ↦ ζ² (Fib ↔ YL). Together they give Gal(ℚ(ζ₅)/ℚ) = Z/4 acting on the specialisations q² of the corpus's own Hecke algebra.
   "Average over representations" is then a trace over this Z/4 orbit: for a Laurent polynomial P(t) = Σ c_n tⁿ in t = q²,
   Σ over primitive 5th roots of P = 5·(sum of c_n with 5 | n) − P(1). This is a concrete operation, not run on any corpus observable yet.
3. **At the mod-5 point the S₅/A₅ question is a Brauer-tree statement.** H₅ at e = 5 has principal block = the hook line 1–4–6–4–1 with simples 1, 3, 3, 1;
   sign twist reverses the line and fixes only (3,1,1) = S₂ + S₃ (two 3-dimensional simples), the Hecke-at-root-of-unity analogue of 3 ⊕ 3′. The SU(2)₃
   quotient keeps S₂ (spin 3/2, m = 3) and the defect-zero 5 (spin 1/2, m = 5), and not S₃. This repeats part A's conclusion at the root of unity: SU_q(2) sees
   only one of the two 3-dimensional halves. Parallel, not proved to be the same structure as the A₅ restriction 3 ⊕ 3′ (different groups; q = 1 versus q² = ζ₅).
4. **What this says about "where it is".** The five-fold structure and the corpus's Yang–Baxter are the same object: the Hecke family at q² ∈ μ₅. S₅ at q = 1 degenerates to the mod-5
   Brauer line at e = 5; the corpus's real q₀ > 1 is the same family away from the root of unity, with a = 1/[2]_{q₀} ≈ 0.497 against the golden a = 1/φ ≈ 0.618.

## Verdict
Scope (a), no number moves, nothing wired, no Lean class compiled (E1 is a polynomial identity proved here by sympy, not Lean; stating it as a Lean class would be a
restatement, so none written). Untried next steps, in order of value: (i) Galois/Ramanujan average of the Jones/Markov value of the corpus words
(photon, electron σ₀σ₁σ₀, β_Bor) over the four 5th roots; (ii) the full hexagon (not only YB) via R^{ττ}_1, R^{ττ}_τ twist data; (iii) SU(3)₂-type three-row shapes at q² ∈ μ₅ for the (3,1,1) block.

# Part G: Galois average of the convention-D Markov trace at q² ∈ μ₅* (preregistered before the run)
Probe `computations/probes/s5_averaging/galois_average_probe.py`. Literature as Parts E–F (Jones 1987; Lickorish–Millett and Jones 1989 on the Jones polynomial at fifth roots of unity; Ocneanu trace).

**Observables and rule (fixed before running).** On H₃(q) with the convention-D Ocneanu trace (weights y₍₃₎, y₍₂,₁₎, y₍₁³₎ = 0, z = q³/(q²+1)):
words σ₀σ₁σ₀ (electron), (σ₀σ₁⁻¹)³ (Borromean core β_Bor), σ₀σ₁⁻¹ (photon fourth term, so tr γ = 1 + (φ₀+φ₁)z + φ₀₁·tr(σ₀σ₁⁻¹)), σ₀³ (trefoil), σ₀² (Hopf).
Rule: for each word evaluate at the four q with q² a primitive 5th root. (i) the full Z/4 average; (ii) the even part under complex conjugation (value in ℚ(√5)); (iii) the odd part under ζ ↦ ζ², which lies in √5·ℚ.
- **P-G1.** The full average is rational (a trace ℚ(ζ₅) → ℚ divided by 4). Negative if irrational.
- **P-G2.** The decomposition re = r + s√5 has s ≠ 0 only through the odd part; a Galois average can *cancel* √5 (full average) but cannot *produce* it (only the odd component carries it). So an observable that needs a factor √5 cannot come from averaging; it can only come from a single non-averaged branch, which is a choice of branch.
- **Flag rule (coordinator lead).** The beta Q_n gap needs a factor 2.2360 within 2.5e-5 of √5 (flagged as selection against the target). Not testable on H₃ words here: the nucleon binding and beta quantities need the multi-strand engine, which was not run. Reported as: any exact r = 0 case (value = s√5) is flagged, not claimed.
- Not run in this part (stated now): nucleon binding and beta observables (need the 9-strand and larger engine); full hexagons; three-row shapes.

## Part G results (exact; `galois_average_out.txt`; q a primitive 10th root, arithmetic in ℚ(ζ₁₀) reduced mod Φ₁₀, no float64)
Convention-D weights on H₃: y₍₃₎ = (q⁴+1)/(q²+1)², y₍₂,₁₎ = q²/(q²+1)²; Markov property tr(σ₀σ₁) = z² holds with y₍₁³₎ = 0 (checked symbolically).

| Word | mirror-even value at q = ζ₁₀ | full Z/4 average | Galois-odd part (e₁−e₃)/2 |
|---|---|---|---|
| electron σ₀σ₁σ₀ | −7/4 + (3/4)√5 | −7/4 | (3/4)√5 |
| β_Bor (σ₀σ₁⁻¹)³ | 11 − 5√5 (= −2φ⁻⁵) | 11 | −5√5 |
| trefoil σ₀³ | −7/4 + (3/4)√5 | −7/4 | (3/4)√5 |
| Hopf σ₀² | −1/4 + (1/4)√5 | −1/4 | (1/4)√5 |
| photon term σ₀σ₁⁻¹ | 3/2 − (1/2)√5 (= φ⁻²) | 3/2 | −(1/2)√5 |

- **P-G1 holds.** Every full average is rational. **P-G2 holds.** √5 appears only in the Galois-odd part, with rational coefficient; no value has r = 0, so nothing is pure √5.
- Electron and trefoil agree at this root although they are different rational functions of q (they differ off Φ₁₀): a coincidence of the specialisation, not a relation of words.
- **Reading for the beta lead.** Averaging over the Z/4 orbit removes √5 and cannot produce it. √5 enters only as the odd component, and a given observable has it with an undetermined rational weight (3/4, −5, 1/4, −1/2 here), i.e. through a *branch choice* (Fibonacci versus Yang–Lee), which is the selection the flag rule warns about. No Q_n quantity was evaluated, so there is no hit or miss against 2.2360 to report; the multiplier is not shown to be √5 or to come from this. Scale caveat from the Q_β thread acknowledged: the root-of-unity √5 is exact and the real substrate q₀ ≈ 1.11 is not at the root, so a link needs a q-deformation of √5 (e.g. 2[2]_q − 1 or a q-analogue), which this part does not supply. Their candidate list (PR 12148 audit) was not read here.
- **Flag, not derivation:** nothing wired; scope (a). Next: hexagons, three-row shapes (not run).

# Part H: hexagon in the 2-dimensional fusion block (preregistered, run)
Probe `hexagon_probe.py`, output `hexagon_out.txt` (sympy at 40 digits, not float64; exact algebraic closure is the Part B/E result).
Literature: Kitaev 2006 (anyons, Fibonacci data R₁ = e^{−4πi/5}, R_τ = e^{3πi/5}, θ_τ = e^{4πi/5}), Bonderson thesis 2007, Rowell–Stong–Wang 2009. Not re-read.

**Preregistration.** With x = R_τ/R₁ from Part B/E, the ribbon relations R₁² = θ⁻², R_τ² = θ⁻¹ fix the scale R₁ = x⁻², R_τ = x⁻¹. Then (P-H1) Yang–Baxter holds, (P-H2) the monodromy
(F B₁)³ is a scalar (the 2-dimensional form of the two hexagons for τ⊗τ→τ), and (P-H3) the two ribbon relations give the same twist θ. Negative if any fails for any of Fib, Fib̄, YL, ȲL.
Limit: this checks the hexagon in the single block Hom(τ³, τ) only; the remaining hexagon components with the vacuum channel are not run, so it is a necessary-condition check.

**Results.** All four structures pass: YB residual < 1e-175, (F B₁)³ off-scalar < 1e-170, one twist θ from both ribbon relations.
| structure | θ | (F B₁)³ |
|---|---|---|
| Fibonacci | e^{4πi/5} | e^{−4πi/5} = θ⁻¹ |
| Fib mirror | e^{−4πi/5} | e^{4πi/5} |
| Yang–Lee | e^{2πi/5} | e^{−2πi/5} |
| YL mirror | e^{−2πi/5} | e^{2πi/5} |

Reading: mirror is complex conjugation of all data; Fibonacci ↔ Yang–Lee is ζ ↦ ζ² (θ: e^{4πi/5} ↦ e^{8πi/5} = e^{−2πi/5}, which is the YL-mirror entry). The Z/4 orbit of Parts B/E is reproduced at the level of θ.
**Not run:** three-row shapes at q² ∈ μ₅ (part of the (3,1,1) question); full-category hexagons; nucleon binding and beta observables.

# Part I: three-row shapes via SU(3)₂ (preregistered, run)
Probe `three_row_probe.py`, output `three_row_out.txt` (exact integer fusion-graph walk).
Literature: level-rank duality SU(N)_k ↔ SU(k)_N (Frenkel–Wang; Kac–Peterson), Wenzl on Hecke quotients at roots of unity. Not re-read.

**Preregistration.** At q² a primitive 5th root, the Hecke quotient on 5 strands that sees three-row shapes is the SU(3) level-2 category (level-rank dual of SU(2)₃). Prediction P-I1: its 5-strand image has dimension 34 = 3²+5², same as SU(2)₃. Negative if not.

**Results.** Walk on the SU(3)₂ fusion graph (6 simples) gives multiplicities {(0,1):5, (2,0):3}, Σm² = 34, against 103 for generic SU(3). P-I1 holds. Simples of H₅ at e=5 with dims 1,3,3,1,5,5: the subsets with Σ squares 34 are {S2 or S3} + {P32 or P221}. Labels (0,1)↔(2,2,1), (2,0)↔(3,1,1) (Schur–Weyl).
Reading (hypothesis, not shown): the level-rank dual selects the (3,1,1) side, i.e. the other 3-dimensional half and the other 5, which is where the A5-only splitting 3⊕3′ lives. The probe does not determine S2 versus S3 for the two-row side; not run.
Scope (a). Nothing wired.

# Part J: closed-form Q_n quantities versus √5 (preregistered, run; engine NOT run)
Probe `qn_closed_form_probe.py`, output `qn_closed_form_out.txt`.
Literature: PR 12148 audit candidate list was not read here.

**Preregistration.** At the root, for five closed-form quantities (Q_A/m_e, z_D, E₀ scale q(q−1), [2]_q, tr(σ₀σ₁⁻¹)), compute the mirror-even part and the ratio of Galois-conjugate real parts; flag any |ratio − √5| < 2.5e-5. Negative if none.

**Results.** Ratios: −0.1459, 0.1459, 1.0, −2.618, 0.1459; |ratio|−√5 = −2.090, −2.090, −1.236, +0.382, −2.090. No hit. (0.1459 = φ⁻⁵·... is a golden-power ratio, not √5.)
**Limit, stated plainly:** the multi-strand binding engine and the isospin-slope comparison (PR 12144) were NOT run. This is only the closed-form pre-screen; absence here says nothing about the full Q_n. Flag rule: a hit would be selection, not derivation.

# Part K: hyperbolic shape variables and the pentagon (preregistered, run)
Probe `shape_pentagon_probe.py`, output `shape_pentagon_out.txt`.
Literature: Thurston notes (shapes, edge equations), Neumann–Zagier 1985, Faddeev–Kashaev 1994 / Kashaev 1997 (quantum dilogarithm pentagon ⇒ Yang–Baxter). Not re-read. "Shape" read as ideal-tetrahedron shape z; if Young shapes were meant, Parts A and F apply.

**Preregistration.** (P-K1) the Lyness map x_{n+1}=(1+x_n)/x_{n−1} has period exactly 5 with golden fixed points; (P-K2) the shape triple z→1/(1−z)→1−1/z has order 3; (P-K3) the isosceles shape e^{2πi/5} satisfies the edge equation with five tetrahedra. Negative if any fails.

**Results.** All hold: period 5 exact (none shorter), fixed points φ and 1−φ (Galois pair), Z/3 true, dihedral angles (2/5, 3/10, 3/10)π, 5·(2/5)=2.
Connection: the pentagon relation is the 2–3 Pachner move on 5 points (S5 permutes the 5 vertices of the bipyramid); at the quantum level the Faddeev dilogarithm pentagon gives the Kashaev R-matrix and Yang–Baxter, which is the Hecke family of Parts E–F. The classical period-5 cycle and the quantum Φ₁₀ condition are the same Z/5, but no map between a corpus braid word and a shape was constructed. Scope (a). Nothing wired.

# Part M: library paper arXiv 2402.08782 (Kattan–Singerman, Hecke–Farey coordinates for Bring's surface), read in full
Read all sections in `library/arxiv-2402.08782v1/sections/` (sec-000 to sec-009; sec-005 to sec-006 are short, the 20-gon figure text is garbled in extraction).

**What it gives.** Bring's surface as H/H₄(5): Γ(2,5,4)→S₅ with kernel K (Conder–Dobcsányi unique {5,4} regular map, genus 4, Aut = S₅); H₄ = C₂*C₄ generated by T:z↦z+√2, S:z↦−1/z, even/odd matrices (index 2); principal congruence subgroup H₄(5) of index 120 (Parson); 24 Hecke–Farey fractions a/(c√2), b√2/d mod 5, adjacent iff ad−2bc ≡ ±1; T acts as a rotation of order 5 about the centre 1/0 (Lemma 9.1); explicit 20-gon with side pairings (Table 3); vertex count 3, edges 10, face 1, genus 4.

**Does it give the Hecke action?** No. "Hecke" there is the Hecke *group* H_q (Fuchsian, λ_q = 2cos(π/q)), not the Iwahori–Hecke algebra H_n(q). The name collision should not be read as a link. No Hecke algebra, R-matrix or braid relation appears.
**S₅ structure?** Yes, concretely: S₅ = H₄/H₄(5) acts on the 24 Hecke–Farey vertices and the 20-gon. My own inference, not in the paper and not checked: since 2 is a non-square mod 5, Z[√2]/(5) ≅ 𝔽₂₅ and the quotient looks like PGL₂(𝔽₅) ≅ S₅, with the odd matrices landing outside PSL₂(𝔽₅) ≅ A₅. That would put the A₅/S₅ split (even/odd, √5-type outer automorphism) in the arithmetic of √2 mod 5, matching Part A's picture. Needs verification.
**Yang–Baxter on the surface?** Not in the paper. The only braid-like datum is B₃ → modular group for q=3; H₄ = C₂*C₄ has no braid relation (free product), so YB is not visible here directly. A route would be through the 2–3 move / shape variables of Part K, not constructed.
**Gap relevance (G2).** It supplies an explicit S₅-equivariant combinatorial model of the base curve (vertices, 20-gon, side pairings), which is the kind of object G2 (lift A₅ from fibre to base) needs; it does not by itself prove the lift. Scope (a). Nothing wired.

# Part N: braidings on Fibonacci / A₄ fusion rules (Edie-Michell–Morrison 1710.07362) and Calegari–Morrison–Snyder 1004.0665
Read: 1710.07362 §1 (classification, braidings, Galois orbits, summary table) in full; 1004.0665 abstract, introduction, §2 and the places naming Galois conjugates/largest conjugate (not the long case analysis of §4–§5 or the appendices).

**Count and labels.** (EMM, "Braidings") Braided fusion categories with A_{k+1} fusion rules, k>1, are classified by ℓ ∈ Z/4(k+2) with gcd(ℓ,k+2)=1 (Fröhlich–Kerler 8.2.6). Underlying monoidal category C_{k,m} has m ≡ ℓ mod k+2, minimal field Q(q), q = e^{πi m/(k+2)}; q+q⁻¹ is a complete invariant of the monoidal category. The braiding is a skein with coefficient s = exp(2πi(ℓ+k+2)/(4(k+2))), s² = ±q, and **s is a complete invariant of the braided category**. Each monoidal category carries 4 distinct braidings (k>1). Monoidally equivalent iff ℓ₁ ≡ ±ℓ₂ mod 2(k+2).
**Fibonacci.** Fibonacci is the adjoint (even) part of A₄ (k=3, k+2=5). For k odd and ℓ odd the A₄ category is not modular but Ad is. The four braidings of the Fibonacci monoidal category are the four ℓ-classes related by s ↦ s^a, a ∈ (Z/20)^×; this is the Z/4 orbit of Parts B, E, G, H (Fib, Fib̄, YL, ȲL). Here the Galois-orbit statement is explicit: for k odd the monoidal categories fall into two Galois classes by parity of m, so Fibonacci and Yang–Lee are Galois conjugate **within the same class**.
**Does anything select one?** No rule in EMM selects among the four; the classification is by ℓ, the invariant is s, and all four are valid braided categories. The one distinguishing criterion is unitarity/positivity: with the dagger structure, the one with s giving the Frobenius–Perron dimension d = φ > 1 (Fibonacci, and its mirror) is unitary; Yang–Lee has d = −1/φ (the other Galois conjugate) and is non-unitary. CMS 1004.0665 treats Frobenius–Perron dimension as the **largest** Galois conjugate (their β convention), which is the same positivity selection, not a selection of q² by anything in the corpus. So the corpus's use of q real > 1 (a positive real dimension) corresponds to choosing the unitary conjugate, a choice, not a derivation.
**CMS relevance.** 1004.0665 is about which cyclotomic integers can be FP dimensions in (2, 76/33) and about principal-graph families. It does not classify braidings or choose roots. Its tools (largest conjugate, Cassels–Loxton) bear on whether a proposed dimension is realisable; not applied here.
**Not done:** 0907.0256 (braid group onto G₂ tensor space) and 0704.1503 (Morrison thesis, diagrammatic U_q(sl_n)) were not read; the thesis may bear on Hecke/skein conventions (U_q(sl_n) skein relation vs corpus σ_i convention) and should be checked before the YB table. Scope (a). Nothing wired.

# Part O: Q_β Markov factor, Galois-odd part versus 2.2360 and the isospin-slope error (preregistered, run; scope (a))
Probe `computations/probes/s5_averaging/qn_beta_odd_part_probe.py` (prereg in its docstring, written before the run), output `qn_beta_odd_part_out.txt`. mpmath at 50 digits, no float().
Literature/corpus first: `2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md` (M = 2.2360116, per-state functional); PR 12144 audit table (asymmetry cusp −11.4 vs −1.78 AME, i.e. S = 6.404 too big; quadratic −0.13 vs −1.52); Edie-Michell–Morrison for the Z/4 orbit (Part N). Not re-derived: the functional, taken from the flag audit.
**Engine caveat, plain:** the multi-strand binding engine was NOT run. The Q_β factor is the closed-form Markov value of V³, m(x) = (x−1)P(x)/((x+1)³q⁴), P = x³(x−1)³ − (4x³−3x²+3x−1), x = q². The isospin-slope error is the number from PR 12144/12127; no slope was recomputed.

**Preregistered tests and results.**
- P1 (sanity): |m(q₀)| = 0.0769805346 at the proton q₀, per-state 0.2086551 — reproduces the flag audit. ✓
- P2 (Z/4 orbit at q² = ζ₅ᵏ, q = x³): the values are V₁ = 0.0250235 i, V₂ = −89.3588 i, V₃ = +89.3588 i, V₄ = −0.0250235 i. **The bar-even characters (rational part and √5 part) vanish identically (~1e-48)**; only the two bar-odd characters survive, each of modulus 44.6794. So the Galois-odd (√5) part of the Markov factor is **exactly zero**, not a multiple of √5; the factor is bar-odd (it carries the h = q−q⁻¹ of Part G's remark). No ratio of orbit data (|s/r| = 1.0001, |V₁/V₂| = 2.8e-4, …) is within 2.5e-5 of M: nearest miss 1.236.
- P3 (slope S = 6.404): no orbit quantity within 1e-3 of S (best relative error 0.84).
- P4 (real-q₀ q-deformations of √5, family fixed in advance: 2[2]−1, √[5]_q, √(1+[2][3])): 3.0218, 2.2848, 2.6684 against M = 2.2360116. √[5]_q is nearest, 0.0488 away: no hit at 2.5e-5.
**Verdict: negative (scope (a)).** In the root-of-unity picture the Q_β Markov factor has no Galois-odd √5 component to compare with 2.2360; the M ≈ √5 coincidence of the flag audit is not seen on the orbit, and none of three pre-listed q-deformations reaches it. Neither M nor S is derived from this. The coincidence stays a flag. Unrun: the multi-strand engine, a per-nuclide isospin slope, the odd part of the full per-state functional with [2]³/3.
