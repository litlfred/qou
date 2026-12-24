# Is the 12 an average over an order-12 subgroup? Order-12 groups at a vertex, the ideals they cut out of H_3(q), and the duals of those ideals

Date 2026-12-06. Scope (a). Exact only (ints, sympy over Q(q), integer arithmetic mod p). No float, no measured value used as target or selector. Nothing wired, nothing Derived, no Conditional row, no Lean written, nothing committed (owner instruction). Preregistration: [`PREREGISTRATION.md`](../../computations/probes/order12_ideals/PREREGISTRATION.md) (sha256 prefix `c2c4825d0bc95ca6`, printed by every probe; not committed, so the timestamp is the file mtime only). Probes and raw outputs in `computations/probes/order12_ideals/`: `order12_probe_groups.py` / `order12_groups_out.txt` (parts A, B, D), `order12_probe_ideals.py` / `order12_ideals_out.txt` (part C), `order12_probe_groupalg.py` / `order12_groupalg_out.txt` (C7).

## 0. Verdict

**The 12 in `m_p = 2 m_mu F_Bor - 12 m_e` is not an average over an order-12 subgroup.** Three separate reasons, none of which uses data.
1. Arithmetic: for a per-element constant c, Avg_G = c and Sum_G = 12c. A coefficient 12 of m_e is a SUM over 12 elements (or the un-normalised trace of the identity in a regular representation, `tr_reg(1) = |G|`), never an average. Checked in all five groups of order 12: `S = sum g` satisfies `S*S = 12 S`, so 12 is the eigenvalue of the sum on the trivial block and the average is the idempotent `S/12` (C7). The corpus already has the same structure one level down: `F_Bor = tr_M(beta)[3]!/q^3` is a normalised trace times `|S_3|`-type factor, so `6 = |S_3|` is "average times order", and the 12 is `2 x 6`.
2. At a vertex no order-12 group acts on the 3 strands at the real aether point. `S_3` has no subgroup of order 12 (A1). The braid group acts through the 2-dim Hecke irrep with eigenvalue ratio `-q^2`; for real `q > 1` this is not a root of unity, so the image is infinite (B2). A finite image of A4 type occurs exactly where `-q^2` has order 3, i.e. `q` of order 12 (B1), which is not the pin.
3. Where order-12 groups DO act, they are different groups acting on different objects and nothing selects among them (section 3).

What survives: a clean list of where 12 = |G| is a genuine group order, the block-ideal and dual structure of H_3(q) at `z_D`, and four failed or corrected preregistered predictions (section 6).

## Literature first
Nothing new fetched. Standard facts used from memory, not re-read this session: `PSL(2,F_3) = A4`, `SL(2,F_3)` = binary tetrahedral; `B_3 / centre = PSL(2,Z)`; Jones/Burau finite images of B_3 at small roots of unity; `W(G2) = D6`; Bernstein-Kushnirenko. Corpus read: the three `2026-12-06` audits named in the task, `2026-12-06-decay-tetrahedron-fold-twelve`, `-rgb-colour-sector-twelve`, `-proton-twelve-term-derivation-search`, `2026-11-21-proton-two-twelve-count-survey`, `fgl_higherdim/findings.md`. Not searched: beans (mount not used), `library/` (no source on a nucleon mass subtraction found in the cited prior greps). Lean on A4/A5: `QOU/BringsSurface/{IcosahedralBringIndexTwo,BringConeA5Obstruction,...}.lean` exist and were not read; no Lean on A4 as quotient of B_3 or on the FCC regular action was found by file name.

## 1. Where `12` appears in the proton and neutron statements (corpus, read)
`m_p = 2 m_mu F_Bor - 12 m_e` (convention D, `computations/canonical_mass.py`); the 12 was selected against `m_p` (owner 2026-11-18). Recorded readings only: `2|S_3|`, `2 F_Bor(1)`, `4 F_e(1)`, 3 colours x 4 (0 of 25 trials), the 12 folds of `betaFinalFold` (6+6, lepton half absent from the proton identity). The neutron enters as `m_n = m_p + Q_beta + m_e`, no 12. Every q-deformed count of 12 moves it by O(h^2) in the wrong direction. This audit adds structure, not a number.

## 2. Part A: order-12 groups (exact)
| item | result |
|---|---|
| A1 order-12 subgroups of `S_3`, `S_4`, `S_5` (all pairs) | `S_3`: none. `S_4`: A4 x1. `S_5`: A4 x5, D6 (= S_3 x S_2, Young) x10; no Z12, Z2xZ6, Dic3 (they need 7 points). PASS |
| A2 `Hom(B_3, G)` surjective pairs (a,b with aba=bab) | Z12 4; Z2xZ6 **0** (abelian forces a=b); A4 24; Dic3 12; A5 120; SL(2,3) 48; **D6 0 (prediction FAILED, see section 6)** |
| A3 (ord s0, ord V, ord V^3, ord Delta^2), V = s0 s1^-1 the vertex word, V^3 the Borromean core, Delta^2 = (s0 s1)^3 central | Z12 (12,1,1,2); **A4 (3,2,2,1)**; Dic3 (4,3,1,2); A5 (5,5,5,1); SL(2,3) (6 or 3, 4, 4, 2) |
| A4 `B_3/<<V^n>>`, n = 2..6, sympy coset enumeration | `oo` for all n (enumeration does not terminate; **undecided, not a proof of infinite**). Rigorous fact only: Z12 is a quotient of the n=3 group (V^3 -> 1), so if it were finite its order would be divisible by 12. Prediction vacuous |
| A5 the 12 FCC nearest-neighbour vectors (+-1,+-1,0 perms) = roots of A3 = ordered pairs (i,j) of 4 points | Among the order-12 subgroups of O_h (orders from 48), the rotation group T = A4 (one subgroup, normal in O) acts **regularly** (orbit 12, stabiliser 1); the four conjugates of D3d = D6 have orbit 6 and stabiliser 2 (mirror planes), not regular. A4 is 2-transitive on 4 points, hence regular on the 12 ordered pairs. PASS |

Reading of A3, which is the only place the vertex word meets an order-12 group: under the canonical surjection `B_3 -> PSL(2,F_3) = A4` (mod 3 reduction of `SL(2,Z)`), the vertex word V has order 2 and `V^3 = V`, a non-trivial element of the Klein four-group. So the Borromean core `V^3` does not die in the A4 quotient. It dies in Z12 (writhe mod 12; V has writhe 0) and in Dic3. This is a statement about a finite quotient of the braid group, not an action at the real pin, and it is a reading: the same groups can be reached at `q = 1` by `Aut`-type actions (below).

## 3. Part A: where an order-12 group acts, summarised (all exact; none is selected)
| group | acts on | how | relation to the proton 12 |
|---|---|---|---|
| A4 (= T) | the 12 FCC nearest-neighbour vectors, regularly | rotations of the tetrahedron inside the cube; 2-transitive on 4 points | `12 = |orbit|` = the FCC coordination number z; a sum over neighbours, not an average, unless divided by 12 |
| A4 (= PSL(2,F_3)) | finite quotient of `B_3` | mod-3 reduction; V -> order 2 | only at roots of unity (B1: q of order 12); not at the pin |
| A4 inside A5 | Bring side | index-5 stabiliser of one of the five fold | not tested here, only contained |
| Z12 | writhe mod 12 | abelianisation of `B_3` is Z | V, V^3 trivial: the Borromean core has writhe 0 |
| D6 = S_3 x Z_2 = W(G2) = Aut(A2 roots) | NOT a quotient of `B_3` (abelianisation Z cyclic, D6 has Z2^2) | but acts on the algebra: `Inn(S_3) x <#>`, `#: sigma -> -sigma^-1` (section 4, C5) | the only reading in which `12 = |S_3| x 2` is a group order of automorphisms of H_3 |
| Z2xZ6 | nothing | not a quotient of `B_3` (A2) | no |
| Dic3 | quotient of `B_3` | a and b may differ by the Z3 part (A2) | not related to anything in the corpus |

D6 as `S_3 x <bar>` does not work: at `q = 1` bar is the identity (every bar-odd factor vanishes there, chirality audit), and for generic q bar is semilinear (`q -> 1/q`) and does not commute with the braid action. `#` does commute with the inner S_3 action and is linear in q.

## 4. Part C: ideals, trace form, duals, symmetries in `H_3(q)` (q symbolic; exact; all PASS)
Setup: `H_3(q) = M_1(triv) + M_4(V2 = (2,1)) + M_1(sign)`, six words 1, s1, s2, s1s2, s2s1, s1s2s1 independent (det of images `-(q^2+1)(q^2-q+1)^3(q^2+q+1)^3/q^7`, nonzero). Markov trace `tr_z` fixed by `tr 1 = 1, tr s1 = z, tr s1s2 = z^2`.

C1 ideals. `(s1 - q)` generates sign+V2 (dim 5); `(s1 + 1/q)` generates triv+V2 (5); `(s1s2)^3 - q^6` generates sign+V2 (5). Sum is H (6), intersection V2 (4). So "the ideal generated by what acts non-trivially under the parabolic subalgebra <s1>" is the kernel of a character, a sum of blocks.

C2 form rank (exact over Q(q)): generic z: 6. **`z_D`: 5, radical = the sign block** (`y_(1^3) = 0`). `z = q`: rank 1, radical = sign + V2 (dim 5). Decoys `z = 1`, `z = q/[2]`, and `z = h/2`: rank 6 (no radical). `H/rad` at `z_D` has dimension 5 = Catalan(3) = TL_3.

C3 orthogonal complements (dual ideals), `I^perp = {x : tr_z(xy) = 0 for all y in I}`:
| ideal I (dim) | `I^perp` at generic z | `I^perp` at `z_D` |
|---|---|---|
| triv (1) | sign+V2 (5) | sign+V2 (5) |
| V2 (4) | triv+sign (2) | triv+sign (2) |
| sign (1) | triv+V2 (5) | **everything (6)** (sign is the radical) |
| triv+V2 (5) | sign (1) | sign (1) |
| **sign+V2 = ideal generated by `s1 - q` (5)** | triv (1) | **triv+sign (2)** |
| triv+sign (2) | V2 (4) | sign+V2 (5) |
| all (6) | 0 | sign (1) |
At `z_D` every `I^perp` is again a two-sided ideal, a sum of blocks, always contains the sign block, and `dim I^perp = 6 - dim I + dim(I cap rad)` (checked on all seven). At generic z the dual swaps blocks one for one (triv <-> sign+V2 and so on); at `z_D` the dual of the "non-trivial" ideal picks up the radical.

C4 bar involution `psi` (`sigma -> sigma^-1`, `q -> 1/q`, multiplicative on all 36 basis products). It fixes all three central block idempotents, hence preserves every block ideal and every `I^perp` above **at every z**, because those are blocks. The FORM is bar-covariant, `tr_z(psi x) = bar tr_z(x)`, exactly for `z_D`, `z = q`, `z = h/2` and fails for the decoys `z = 1`, `z = q/[2]` (matches F2 of the earlier audit). So duality does not break bar at covariant z; at a non-covariant z the ideals are still bar-stable but the form pairing them is not.

C5 the symmetry `#: sigma -> -sigma^-1` (linear in q; braid and Hecke relations hold). It swaps triv and sign blocks and fixes V2 setwise, acting on V2 as `Ad(u)`, `u = [[-1, -[2]],[ [2], 1]]` up to a scalar, with `u^2 = -[3]_q` (times the scalar squared): an involution in PGL_2 whose square involves `[3] = q^2 + 1 + q^-2`. On the trace: `tr_z o # = tr_{h - z}`, and on bar-covariant z, `h - z = -bar(z)`. So `#` sends the Markov parameter `z_D` to `-bar(z_D) = -1/(q(q^2+1))`, whose weights are `(y_triv, y_V2, y_sign) = (0, q^2/(q^2+1)^2, (q^4+1)/(q^2+1)^2)`: **exactly the `z_D` weights with triv and sign exchanged.** Its radical is the trivial block (rank 5). The `#`-dual of convention D is the Markov trace that annihilates the symmetric block instead of the antisymmetric one. (Prereg wording "orbit of 4 under <#, bar>" was loose: the four values `z_D, z_D - h, h - z_D, 2h - z_D` are all produced, but the group generated is bigger, since `h` is added each time; weights at the four are printed in the output.)

C6 in `o = tanh(ln q)`: `y_triv(z_D) = (1+o^2)/2`, `y_V2(z_D) = (1-o^2)/4`, `y_sign = 0`; the dual weight `1/y_V2 = [2]^2 = 4/(1-o^2)` is bar-even; the handed pair satisfies `z_D / bar z_D = q^4` (a character) and `z_D bar z_D = y_V2`. So passing to the dual of the V2 block inverts the product of the two handed weights (even part inverted), while on the group-like part it acts like bar (`q^4 -> q^-4`). The hyperbolic coordinate `o` flips sign under bar, and `1 - o^2` and `1 + o^2` are bar-even and survive in the dual. Invariants inside the ideals: the V2 block has centre spanned by its idempotent (bar-fixed, `#`-fixed); the two 1-dim blocks are exchanged by `#` and fixed by bar.

C7 `q = 1` group algebras of the order-12 groups (exact): A4 blocks 1,1,1,3; D6 and Dic3 1,1,1,1,2,2; Z12 and Z2xZ6 twelve 1s. Augmentation ideal (the ideal generated by the non-trivial parts, i.e. by all `g - 1`) has dimension 11, its annihilator is `C S` with `S^2 = 12 S`. So in the group algebra the same dual statement reads: the ideal of everything non-trivial has a one-dimensional dual spanned by the SUM, and 12 is its eigenvalue.

## 5. Part D: the T6 fibre of size 12 (exact)
- Fibre size 12 (with multiplicity) re-confirmed at four rational points: 12, 12, 12, 12.
- The symmetry of the map `O = (Delta/chi_1, Delta/chi_2)` inside `S_3 x {inversion}` (12 elements, a D6 action on the torus): `O(gx) = O(x)` for exactly the three cyclic permutations; transpositions give `-O`; inversion gives `swap` or `-swap`. So the group preserving O is Z3, not D6, and Z3 acts freely on a generic fibre (fixed points are the three cube roots of unity points). Hence `12 = 3 x 4`: four free Z3-orbits. **The 12 here is a degree, not the order of a group acting on the fibre.**
- Bernstein-Kushnirenko mixed volume of the two Newton hexagons is 18, **not 12** (prediction FAILED); the generic count is 18 and the coefficients are special, 6 roots are lost to faces. The difference 18 - 12 = 6 equals |S_3| and is NOT used as a result; the cause (which face) was not analysed.

## 6. Preregistered predictions that failed or were corrected
1. A2/A3 `D6 is a surjective quotient of B_3`: false; abelianisation of B_3 is Z, D6 has Z2 x Z2.
2. B1 "finite image for every N": false. Finite only for q of order 2 (S3, 6), 8 (S4, 24), 12 (A4, 12), 20 (A5, 60) among N = 2..30; the rest give groups > 5000 elements mod two primes, taken as infinite complex image. Equivalently finite iff `-q^2` has order 2, 3, 4 or 5.
3. A5 coding error in the check (I expected four conjugates of T; T is normal in O so there is one). The preregistered claim "only T acts regularly" held.
4. D1 mixed volume 18, not 12.
5. A4 coset enumeration undecided.
6. C5 "orbit of 4" imprecise.
All six are logged in the probe outputs. None changes the verdict.

## 7. What the order-12 structure says about the gaps (no claim of derivation)
- **The 12 itself.** A Sum of 12 is `2|S_3|` (S_3 the Weyl group of the (2,1) weight plane) or `|A4|`/`|D6|`/`z_FCC`. Four of these have an independent geometric origin (A4 regular on the FCC vectors; A4 = PSL(2,F_3) quotient of B_3; D6 = W(G2) = Inn(S_3) x <#>; 2|S_3|) and no step of the corpus identifies which, so the integer 12 stays a selected integer. The coefficient being q-independent is consistent with any of them being counted at q = 1 (the tr_reg(1) reading) and is not evidence for one.
- **The `#`-dual of convention D.** Convention D kills the antisymmetric block; `#` gives the mirror convention that kills the symmetric block, with the same V2 weight. If the proton (3 quarks in a symmetric/colour channel) and the neutron-decay channel use mirror-related Markov points, the exact map between them is `z -> h - z`, i.e. `-bar` on covariant z. This is an algebraic fact; which channel uses which is bean `qou-99qc` and is not decided here.
- **Ideals of the gap type.** At `z_D` the trace sees only TL_3 = H/M_sign (dim 5 = Catalan). The ideal of the "non-trivial" part under `s1` (sign+V2) has dual triv+sign: so what remains invisible after quotienting the non-trivial part is the symmetric block plus the radical. Any quantity defined as a trace of an element of that ideal will therefore not see the sign block at all.

## 8. Preregistered tests for the gaps (NOT RUN; each has a decoy, a pass/fail, a stop rule)
1. **Standard model, hypercharge / colour weights.** Claim to test: the Z3 colour grading is the Z3 = A4/V4 quotient of the A4 above. Test: for each surjection `B_3 -> A4` (24 of them), compute the induced grading on the 3 irreps at q of order 12 (exact, mod p) and compare with the grading by the central character of the 3-strand vertex. Pass: grading equals the Z3 cube-root-of-unity grading of the centre. Decoy: Dic3 (Z3 normal, quotient Z4): must give a Z4, not Z3, grading. Stop: if the A4 image has trivial centre-grading, report negative. Not run; q of order 12 is not the pin, so even a pass is a statement at a root of unity.
2. **Eightfold way.** Claim: the 8 = dim sl_3 is the adjoint weight multiset reduced by the A2 Weyl group of order 6 plus 2 zero weights, and the T6 fibre degree 12 counts Z3-orbits of 4. Test: in `T6`, compute whether the four Z3-orbits of a generic fibre are permuted by the monodromy as the 4 = number of non-trivial classes of a group of order 12 / Z3 (exact monodromy by Galois group of the degree-9 factor over Q(parameters)). Pass: Galois group is a subgroup of S_4 acting on the 4 orbits and contains a V4. Decoy: sl_2 analogue (`tanh`, fibre 1): the same procedure must return a trivial group. Stop: if the Galois group is S_9, report negative.
3. **N table (neutron / n-p unit x2).** Claim: the constant 2 is `dim V2` or `|Z2| of <#>`. Test with no data: compute the orbit of a Markov trace under `#` and bar at `z_D` and check whether the weight ratio `y_triv(#z_D) : y_V2(#z_D)` is a bar-even element equal to an explicit multiple of `2`; the algebra already gave `(q^4+1)/q^2`, which is `[2]^2 - 2`, not 2. Pass: some bar-even ratio equals exactly 2 for all q. Decoy: `z = q`. Stop: report negative if no ratio is q-independent (the present data already say it is not).
4. **A4 regular on FCC and the neighbour sum.** Claim: a nearest-neighbour sum over the 12 vectors equals the A4 Sum, and the average is the A4-trivial projector; test: on a 12-site cluster compute the exact `Sum_g g` acting on a function and confirm it is 12 x projector (already exact in C7); next step: replace the abstract A4 by the cluster's Hecke trace with a coordination-dependent weight and check the q-dependence of each hand-picked weight is at least O(h^2). Pass/fail as in the preceding audits (q-dependence is the discriminator, not any number). Stop at the first q-dependent weight.

## 9. What was NOT done
No Lean (nothing cheap and sorry-free was needed: the group statements are finite computations). `H_n(q)` for n > 3, `B_3 -> A5` beyond order counts, the face analysis of the mixed volume 18 vs 12, the analytic status of the sympy `oo`, and the Galois monodromy of the T6 fibre were not done. The finite-image test uses reductions mod two primes (exact integer arithmetic); a complex-field certificate was not produced.
