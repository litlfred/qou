# M_tower consistency audit (front F11), 2026-11-30

Owner, 2026-11-30, verbatim: *"look for inconsitatencies... sources of errors. derive and resolve."*
Milestone `qou-mfx1`, epic `qou-mfx2`, research PR #10489. Brief:
`computations/probes/mtower/briefs/f11_consistency_audit.md` (seed list I1–I11).

New artefacts on branch `claude/mtower-f11-consistency`:

- `computations/probes/mtower/f11_consistency_audit_probe.py`, with output in
  `f11_consistency_audit_probe.out.txt` (mpmath at dps 70, q₀ from `load_q_50dps`, no fitting).
- `computations/probes/mtower/f11_consistency_audit.lean`: six lemmas, sorry-free, axioms
  `propext, Classical.choice, Quot.sound`, built with `lean` against the cached Mathlib.

Everything below is probe-level. No paper, production or ruling file was edited. All numbers
use q₀ = 1.10997858275138…, h = q − q⁻¹, f = −Li₂^q(−·), g = f − f(1), Q_β(n) = 0.78233340931 MeV
(the CAL-2 proxy that `binding_3A_tower` uses under the constant name `E_0_CALIBRATION_MEV`; it is Q_β(n), not the energy scale E₀ = m_e/(q₀(q₀−1)), see `computations/binding_canonical.py` l.240–262; label corrected 2026-11-30, numbers unchanged). AME2020 values are diagnostic only.

## Summary table

| Item | Status | One line |
|---|---|---|
| I1 polylog readings | **resolved-Lean** (a = b), **resolved-derived** (c ≠ a) | Verma = symmetric Jackson exactly. Haar has coefficients q^j/(j[j+1]), not 1/(j[j]), and is 0.405 lower at x = 1. Plain Jackson = (1/q)·f(qx). |
| I2 coexisting forms | **open** (card 1 revoked by the owner; derive in F11b) | On the same nuclei, words and free convention, ²H runs from −0.20 to +1.17 MeV across the forms. The ribbon form does not see the bonds. |
| I3 cut normalisation | **resolved-derived (negative)** + **owner-ruled** (card 2: drop, revisit with F2d) | No convention is both side-free and convergent for single-crossing bonds. The side-free one diverges (unknot tower; nn twist q^{2k}). |
| I4 bond words | **inconsistency confirmed** + **owner-ruled** (card 4: label as diagnostic) | Q1, F1, F3c, F6b and F8 all use the single-crossing letters, which the 2026-11-21 row calls superseded. Only F2c uses V(s)³. The production word is not a braid word. |
| I5 principle compliance | **resolved-derived** (matrix) + **owner-ruled** (card 3: linear count) | No form passes every principle. The writhe-normalised column depends on how the averaged pn letter is counted. |
| I6 domain errors | **resolved-derived** | f is real on (−q, ∞) only. f(−1.161) is complex. Production silently uses \|x\|. The 1e7/A column is the clip, not a pole. |
| I7 numerics | **resolved-Lean** (f ≤ x) + **open** (engine) | The tail after K = 6 is ≤ 5.4e-4 (p) and ≤ 1.3e-4 (n), on observed growth. 1 ppQ needs K ≈ 29, beyond the 2^K cabling engine. The float64 fix is on #10489, not main. |
| I8 units | **resolved** (MeV table) | Normalised to MeV. The shortfall is not uniform: Q1/AME is 0.26 for ²H and 0.06–0.07 for ⁴He and ¹²C. |
| I9 free-nucleus convention | **resolved-derived** | Disjoint closure and separate towers agree exactly in the R-chart with g. They differ in every colour tower. `f6b_framed_mass_probe` still uses the superseded disjoint union. |
| I10 paper vs code | **list for F9** | Six statements of `prop:mass-endomorphism-tower` are false or underived (§I10). |
| I11 rulings | **8 findings** | Three supersessions are not marked, plus one dangling citation (§I11). |

---

## I1. Polylog readings — resolved-Lean / resolved-derived

Independently confirmed by F10 (`f10_suq2_haar.lean` + probe, merged into #10489 at `af76a2f0c`).
F10 reaches (a) = (b) in Lean, and (c) as a different Jackson antiderivative (area measure dζ vs
dilation measure dζ/ζ), not a Legendre dual. The derivation is conditional only on the symmetric
[n]_q. The lemmas here are a second, independent route to the same result.

Definitions (probe `section_I1`):

- (a) Verma: f(x) = Tr_{M(−1)} ln(1+xK)/qdim M(−1) = h Σ_{m≥0} ln(1 + x q^{−(2m+1)}), with qdim = 1/h (Lean `verma_weights_hasSum`).
- (b) symmetric Jackson: ∫₀ˣ ln(1+t) d^{sym}_q t / t := h Σ_m x q^{−(2m+1)} · g(x q^{−(2m+1)}), where g(t) = ln(1+t)/t.
- (c) Haar: (1−q⁻²) Σ_n q^{−2n} ln(1 + x q^{−2n}), the Woronowicz (Jackson base q⁻²) average.
- (d) plain Jackson: ∫₀ˣ ln(1+t)/t d_{q⁻²}t = (1−q⁻²) Σ_n ln(1 + x q^{−2n}).

**(a) = (b) exactly.** Both vanish at 0 and are continuous there. Both satisfy
D^{sym}_q F = ln(1+x)/x, where D^{sym}_q F(x) = (F(qx) − F(x/q))/(hx); the terms telescope, and the
residual is 1e-70 (out:9). A difference G then satisfies G(qx) = G(x/q) and G(0) = 0 and is
continuous at 0, so G ≡ 0 on x > 0 (Lean `symJackson_unique`). Numerically |(a) − (b)| = 0 and
|(a) − `tower_term_li2q`| = 8.8e-66 (out:8).

**(c) ≠ (a).** The coefficient of (−1)^{j+1}x^j in (c) is (1−q⁻²)/(j(1−q^{−2(j+1)})) = q^j/(j[j+1])
(Lean `haar_coeff`; series check 2e-72, out:11). The coefficient in (a) is 1/(j[j]). At j = 1 these
are q/[2] = 0.552 and 1. At x = 1, (a) − (c) = 0.40522 (out:14). The Haar functional is a different
object, as the lead's synthesis said.

**(d) = (1/q)·(a)(qx)** exactly (Lean `plainJackson_term`; dev 3e-71). The *plain* Jackson integral
is therefore the Verma trace at a rescaled argument, not a third object. Any write-up that says
"Jackson integral" must say *symmetric*: the plain one gives (1/q)f(qx) ≠ f(x).

## I2. Coexisting forms on the same nuclei — owner-call (card 1)

> **BOND-COUNT DIAGNOSTIC (owner card 4, 2026-11-30; ruling 2026-11-21).** Every column in this table
> is computed on the single-crossing bond letters, so none is a ruled binding until F2d settles the
> bond words. Card 1 (Q1 carried) was revoked: no form is carried.

Same nuclei, same production bond letters, same production chain order, free = separate towers,
in MeV (probe `section_I2_I8`, out tail; the S, Ursell and Q1 columns come from the F1 outputs ×A×Q_β(n)
and are cross-checked).

| nucleus | bonds | AME | S (production `binding_3A_tower` form) | F1 Ursell B_conn | Q1 Σg(1/R_k) | h ln Z (ref) | writhe-norm, e± weighted | writhe-norm, pn = 0 stab. | ribbon whole Σf(1/r), K=6 | ribbon pieces E, K=6 |
|---|---|---|---|---|---|---|---|---|---|---|
| ²H | pn | 2.2246 | 1.1680 | 0.7360 | 0.4555 | 0.2232 | −0.0009 | 0.4555 | 0.7550 | −0.1989 |
| ³H | pn,nn | 8.4818 | 2.9992 | 1.3098 | 0.9659 | 0.5055 | −0.0009 | 0.4555 | 1.3536 | −0.9101 |
| ³He | pp,pn | 7.7180 | 2.5610 | 1.2196 | 0.8579 | 0.4031 | −0.0009 | 0.4555 | 1.1873 | −0.2627 |
| ⁴He | pp,pn,nn | 28.296 | 4.9334 | 1.6838 | 1.3683 | 0.6855 | −0.0009 | 0.4555 | 1.7523 | −0.9739 |
| ¹²C | 5pp,pn,5nn | 92.162 | 43.700 | 3.1454 | 5.0197 | 2.5348 | −0.0009 | 0.4555 | 5.3222 | −4.0738 |

Sources: S = f1_qbase out:61–73 (B/A raw) and f3b_low_hadron out:6–12; Ursell = f1_qbase out:61–77;
Q1 = f1_orientation out:9–19 (reproduced exactly by this probe); ribbon whole reproduces the F6b K=6
B/A 0.48256 / 0.55996 / 0.56692 (out tail).

Inconsistencies found:

1. **Two different "Σg(1/R) chart" bindings are quoted.** For ²H, F1/F8 quote 0.4555 MeV, the pure
   slot sum. `f3c_pairing_log_probe.out.txt:17` quotes 1.3358 MeV, which is that slot sum *inside*
   `binding_3A_tower`, with the production |∏V̂| term (0.435) and the z²-pair cross term (0.445,
   f3b out:21) still added. The z² pair term is ruled out (rows 10, 12–14 of the 2026-11-30 block).
   The F3c column is therefore not the ruled object.
2. **The ribbon whole-nucleus form does not see the bonds.** Its atom term → 0 (¹²C ~1e-9), so
   B ≈ Z S_p + N S_n, the free nucleons' own tower mass. The ribbon column grows like A, whatever the
   bond word (row 46 of the block, reopened on orientation).
3. **The pieces form E is negative for every nucleus** (anti-binding), whereas Q1 is positive for
   every nucleus.
4. Of the derivation-respecting forms, only Q1 and h ln Z have B as a pure bond sum. They differ by
   the chart g(1/R) vs h ln R: 0 < h ln R < −g(1/R) < f(1) (f3c out:28–31).

Which object is carried is an owner call (card 1 below). The rulings currently carry five of them at
once (§I11).

## I3. Cut normalisation — resolved-derived (negative) + owner-call (card 2)

With single-crossing bonds the exact F6b bond lemma (Lean `f6b_ribbon_bond.lean`) gives
J^fr(atom) = ∏ J^fr(N_i) · ∏ β_k(l) / [k+1]^{A−1}, with β_k = aθ_k + bθ_k⁻¹ and θ_k = q^{k(k+1)}.
Piece-by-piece applies f to each piece's own ratio. Because f is nonlinear, the result depends on
which piece absorbs each 1/[k+1]. Four splits are computed in the probe (`section_I3_I7`), all with
the same product:

Bond-count diagnostic (single-crossing letters, card 4). Piece-by-piece with single-crossing bonds is
dropped (card 2).

| ²H B/A, 1/r f | K=1 | K=3 | K=6 | K-convergent |
|---|---|---|---|---|
| E: later piece takes the cut (bond on later nucleon) | −0.106 | −0.135 | −0.127 | yes |
| L: earlier piece takes the cut (bond on earlier nucleon) | −0.083 | −0.100 | −0.095 | yes |
| F2c P4 (bond letter as its own third piece) | −0.515 | −1.242 | — | — |
| R: every piece reduced (J/[k+1]), unknot counted once per closure | −0.181 | −0.211 | +0.317 | **no** |
| R0: R with the unknot tower removed | −0.404 | −1.040 | −1.548 | **no** with nn bonds (³H: −4.08 at K=6, still accelerating) |

**Derivation.**

1. The connected sum is commutative (A#B = B#A). A convention that is local (a piece's term depends
   only on that piece) and symmetric under re-ordering the pieces must use the unknot-normalised
   value J/[k+1] on every piece. This is because J'(A#B) = J'(A)J'(B) has no side. It must also give
   the single leftover [k+1] (one per closure in the atom, A of them in the free nucleons) a term of
   its own. That is convention R. Splitting [k+1] as [k+1]^{1/P} over the P pieces is symmetric but
   not local.
2. The unknot term of R is U_K = Σ_{k≤K} t([k]/[k+1]). The ratio [k]/[k+1] tends to 1/q, so U_K ~ K·t(1/q):
   0.753 per colour for f and −0.0697 for g (out:I3). This **diverges linearly**, and B = (A−1)U_K −
   Σ_bonds S(β) inherits that divergence.
3. Dropping the unknot term (R0, vacuum per closure) leaves −Σ_bonds S(β). For an nn bond β_k = θ_k⁻¹,
   so 1/r_k = θ_k/θ_{k−1} = q^{2k} (Lean `nn_twist_ratio`), and f(q^{2k}) ~ (h/4 ln q)(2k ln q)²
   grows like k². R0 **diverges** whenever an nn bond is present (pp in the r orientation).
4. E and L converge only because the nucleon's own ratio, which grows like q^{≈12k}, swamps the cut
   factor. They differ by 0.03/A on ²H (25 %). Neither is fixed by any lemma in the corpus: the
   F6b bond lemma fixes the product, not the split.

**Verdict.** The cut convention is not derivable for single-crossing bonds. The one convention the
symmetries force does not converge. This settles F2c's flagged sign flip: it is an artefact of a
choice, not of an error. The owner decides what to do with piece-by-piece (card 2). The γγ bond words
under review in F2d (β ≈ [k+1]) would remove the cut factor almost exactly, so the question may
dissolve there.

## I4. Bond words — inconsistency confirmed + owner-call (card 4)

- The production atom word (`computations/mass_at_3A_proper.py`, `atom_braid_word_3A`; its docstring
  says it is misnamed) has single-letter interfaces: pp = σ (d = 0), nn = σ⁻¹ (d = −h), and pn =
  σ − h(1/2 − δ/4) = (1/2 + δ/4)σ + (1/2 − δ/4)σ⁻¹ with δ = `flavor_split_leading`(q₀), so
  d/h = −0.4996561 (out:I3). Each nucleon also carries two averaged letters σ − h/2. The object lies
  in H_n(q), **not** in the image of B_n: it is a 2^{2A+1}-term sum of links, so "the link of the
  nucleus" does not exist (docstring, PR #5765).
- **Every M_tower binding except F2c's is computed on these letters**: Q1/F1 (R_pp = 3.0051,
  R_pn = 3.9141, R_nn = 5.6202 are exactly R(σ), R(averaged pn) and R(σ⁻¹); `f3c_stabilisation`
  out:1–14), F8 (same constants), F3b/F3c, the F6b ribbon (β from the same d), and production S.
  F2c is the only probe on the γγ bond V(s)³.
- The owner-rulings row of 2026-11-21 (`docs/coordination/owner-rulings.md:73`) says: *"Rows computed
  on the superseded single-crossing bond letters stay as a labelled bond-count diagnostic only."*
  None of the M_tower outputs carries that label.
- The "2026-11-15 γγ ruling" cited in the 2026-11-30 rows (owner-rulings.md:329, 350–352) has **no
  2026-11-15 row** in the ledger. The γγ rows are dated 2026-11-21 and 2026-11-25 (lines 60, 73, 222),
  plus `qou-model-rulings.md` §photon (V³ = γ(0,0,qh)·γ(0,0,−q⁻¹h)).
- Separately, the 2026-11-27 mass-table repair (owner-rulings.md:251) uses a T_z-even pp/nn letter
  z_D − h/2 in the β-decay binding. The tower uses σ / σ⁻¹. There are two pp/nn letter conventions
  in the codebase, with different scopes.

## I5. Principle compliance matrix — resolved-derived + owner-call (card 3)

✓ = holds (with the proof or check), ✗ = fails (with the evidence), — = not applicable.

| form | Markov wσₙ^±1 (row 8) | framed Markov | conjugation | piece-local bond sum ("piece by piece", row 47) | vacuum-blind | K-convergent | real domain |
|---|---|---|---|---|---|---|---|
| S (production) | ✗ F5 out | ✗ | ✗ F3 (per-generator V̂) | ✗ (z² cross pairs) | ✗ raw, ✓ B (F1 Lean `TowerUrsellConnected`) | — | via silent \|·\| |
| F1 Ursell B_conn | ✗ (inherits V̂) | ✗ | ✗ | ✓ cross = u_ij | ✓ Lean | — | via \|·\| |
| Q1 Σg(1/R_k) | ✗ (shift c± per move) | ✗ | ✗ (F6: spread 0.236 over 11 cuts) | ✓ (F1 derivation; F3e Lean links 1–2) | ✓ (g) | — | ✓ (1/R ∈ (0,1]) |
| F6 (c) Σ[D(R/[4]) − D(q³)] | ✓ (F6 Lean) | — | ✗ (spread 0.104) | ✓ | ✓ | — | ✓ |
| writhe-normalised Σg − e₊c₊ − e₋c₋ | ✓ (`f3c_stabilisation` out:14) | — | ✗ (conjugation leaves e± fixed, so it inherits Q1's spread) | ✓ | ✓ | — | ✓ |
| h ln Z (ref) | ✗ (ln R± per move) | — | ✓ expected: Z = \|τx\|²/τ(x†x) (F3c P1) is a trace ratio. **Not checked numerically under conjugation** | ✓ (F8 T3: exact rank-one chain) | ✓ | — | ✓ |
| ribbon whole Σf(1/r_k) | ✗ by design | ✓ (F6b) | ✓ (F6b, 1e-68) | ✗ (bond-blind, §I2) | ✗ | ✓ (tail ≤ 5e-4 at K=6) | ✓ |
| ribbon pieces | ✗ | ✓ per piece | ✓ per piece | convention-dependent (§I3) | ✗ | E, L yes; R, R0 no | ✓ |

**Writhe count of the averaged pn letter (new).** The Markov-invariance proof covers genuine
stabilisations σₙ^±1 only. The pn letter is (1/2+δ/4)σ + (1/2−δ/4)σ⁻¹, so its stabilisation count
is not fixed by the principle. Counted linearly, e± = (0.500344, 0.499656), the normalised pn
contribution is g(1/R_pn) − e₊c₊ − e₋c₋ = **+0.0011788**: pn also contributes ≈ 0, and the column
binds −0.0009 MeV per pn bond. Counted as zero stabilisations, it binds 0.4555 MeV per pn bond. The
2026-11-30 row "only the pn letter binds" (owner-rulings.md:324) silently assumes the second count.
Owner call (card 3).

**Consequence noted in row 34, not carried into row 8.** Row 34 reads the "Markov moves only"
principle as *framed* Markov moves for the ribbon chart. Row 8 (owner-rulings.md:310) still states
unframed invariance, and the ribbon chart fails it by design. Row 8 needs a cross-reference.

## I6. Domain errors — resolved-derived

- f(x) = h Σ ln(1 + x q^{−(2m+1)}) is real-analytic on (−q, ∞), with logarithmic branch points at
  −q^{2m+1}. The power series Σ(−1)^{j+1}x^j/(j[j]) has radius q; for x ≥ q the product form is its
  continuation. The "series diverges" entries for ⁴He (f1_qbase out:9–17) are therefore not errors:
  production uses the product route.
- **The proton std eigenvalue −1.161 < −q = −1.10998.** f(−1.161) = −2.0414 + 0.6568i, which is
  complex (out:I6). The functional-calculus column "f(λ)" of the F1/G3 split ("Both side by side",
  row 6) is undefined for ³H, ⁴He, ⁶Li and above. F1 prints ±inf there (f1_qbase out:28–37), and
  F6b reports Φ_f defined on 1 of 5 elements (f6b_spectral_slot out:20–22). These should read
  *undefined (spectrum meets the cut (−∞, −q])*, not ±inf.
- **Silent |·|.** `tower_term_li2q` returns −Li₂^q(−|x|) (`mass_at_3A_proper.py:1365`). Every probe that
  calls it on a possibly negative argument gets f(|x|) without warning. In the M_tower probes all
  arguments that reach it are positive: ratios R_k, r_k and β_k > 0, checked (out:I3, min β_nn = 0.0125
  at K=6). The |·| therefore never acts there. It does act on V̂ and on the std eigenvalues in S, where
  it is a modelling choice, not a derivation (§I10).
- **The 0.98 clip.** The ~1e7/A column of `exact_atom_trace.out.txt` is the historical Φ_q evaluated at
  the clip 0.98q (Φ_q(0.98q) = 2.66e7). It is (n_clip,atom − n_clip,free)·Φ(cap)/A to within 2–5 %, and
  it scales by 2.5 under cap 0.98 → 0.99 (f1_qbase out:79–95). It is a clip artefact, not the f-pole,
  and the Li₂^q route has no pole on x > −q.

## I7. Numerics — resolved-Lean (bound) + open (engine)

- **Tail bound.** f(x) ≤ x for x ≥ 0 (Lean `verma_le_self`: ln(1+y) ≤ y termwise, and
  h Σ q^{−(2m+1)} = 1). Hence Σ_{k>K} f(1/r_k) ≤ Σ_{k>K} 1/r_k. With the observed growth
  r_{k+1}/r_k ≥ ρ for k ≥ K, the tail is ≤ (1/r_K)·Σ_{j≥1} ρ^{−j}.
  - Proton: r_6 = 728.34 and ρ = 3.525, observed (ln ρ/ln q = 12.1, 12.3), so the tail is ≤ 5.4e-4.
  - Neutron: r_6 = 1414.76 and ρ = 6.52, so the tail is ≤ 1.3e-4.

  This matches the observed K5 → K6 shift of ~1e-3 in B/A. The bound is conditional on ρ_k staying
  ≥ ρ. That is observed for k ≤ 6, not proved; it needs the q-holonomic recurrence (bean `qou-mtrc`).
- **Reaching ≤ 1 ppQ** needs K ≈ 29 (proton) and K ≈ 21 (neutron) at that ρ. The F6b engine cables to
  dimension 2^K, which is infeasible. The fix is a recoupling engine (V_k^{⊗3} through q-6j symbols,
  blocks of size ≤ k+1, which F3c's closed colour form already has) or the recurrence. **Open.**
- **The r orientation has no K-limit.** f(r_k) ~ (h/4 ln q) ln² r_k grows like k². Any r-oriented
  colour column (f6b_tower_variants "orientation r") is truncation-defined. Its K5/K6 values are not
  approximations of anything, unless the growth division of row 26 is applied.
- **R0 / bond towers converge slowly**, like q^{−2K} (pn, pp in 1/r): ~166 colours for 1e-15.
- **float64.** The production M_tower path fix (`7ba29fbda`, branch `claude/mtower-precision-fix`) is in
  #10489 but **not on main**. Main's `binding_3A_tower` still has the 1.7e-15 float floor (row 7). In the
  probes, `scripts/probe-float64-guard.py --diff` flags 9 hits in 5 files. Seven are display or
  Spearman-only (f1_pair_options:86, f3c_pairing_log:103–104, f3d:189, f6b_link_id:50) and can be
  annotated `# float64-ok`. Two mattered: **f2_cumulant_h3:293, 298** recovered d/h exact rationals by
  `nsimplify(float(...), tolerance=1e-12)`. FIXED on this branch: d is now matched against the exact
  candidates r·h, r ∈ {0, −1, −½}, at 1e-40 (candidates are ≥ 0.1h apart; the producer's d carries
  its 50-dps q). The output is byte-identical, and the float guard is clean on that file.

## I8. Units — resolved

All columns above are in MeV with Q_β(n) = 0.78233340931 MeV stated. They are all bond-count diagnostics
(card 4). Per-nucleon Q1 is 0.23 (²H) to
0.42 (¹²C) MeV/A, against AME 1.11 to 7.68 MeV/A. The shortfall is **not uniform**:

| nucleus | Q1/AME | S/AME | ribbon/AME |
|---|---|---|---|
| ²H | 0.26 | 0.53 | 0.34 |
| ³H | 0.15 | 0.35 | 0.16 |
| ³He | 0.14 | 0.33 | 0.15 |
| ⁴He | 0.06 | 0.17 | 0.06 |
| ¹²C | 0.07 | 0.47 | 0.06 |

⁴He's extra binding (AME 28.3 MeV) is missed by every form. Every bond-sum form saturates at
≤ f(1)·Q_β(n) = 0.644 MeV per bond (f3c out:23). No chain or graph topology reaches ⁴He: F8's K₄ gives
1.73 MeV, refuted-(a) (row 45).

## I9. Free-nucleus convention — resolved-derived

- **R-chart with g.** A cut slot of the disjoint closure has R = 1 (f1_chiral out:39–54, "free 1.0"),
  and g(1) = 0. So the disjoint closure (`include_inter=False`, H_n) and separate towers give
  **identical** B, exactly, in Q1, F1, F3c and F8. With f instead of g they differ by f(1) per cut.
- **Colour towers.** f(ratio of a product) ≠ Σ f(ratios), so the conventions differ.
  - `f6b_tower_variants`, F2c P4 and this probe use separate towers, as the F2b correction requires.
  - **`f6b_framed_mass_probe.py:94–100` used the disjoint union** (free J = ∏J). FIXED on this branch:
    those rows are now labelled SUPERSEDED, and a "(sep −atom)/A" row with separate towers is added
    beside them (²H 0.448, 0.377, −1.99, −10.4; this reproduces f6b_tower_variants "ribbon, raw,
    orientation r").
  - F2c P2b prints both conventions ("gg" vs "gg,sep"), and they differ in sign.

## I10. Paper vs code vs derivation — list for F9 (session_01EucfRoSktpBNjJEdXaNnYH)

Sent to F9 on 2026-11-30. Cross-check against F9's `f9_claim_table.md` on #10489.

`folio/quantum-observable-universe/mass-theory/mass-endomorphism-tower.md` (status experimental):

1. **"The weight z² for pairs strictly follows from the Markov-trace factorization"** (l.18): **false.**
   The grouped Markov 2-slot cumulant is identically 0, and z² is the *disconnected* moment (F2, Lean
   `markovWeights_two_slot_factor`). The ruled pair term is Ursell-connected with derived coefficient 1
   (rows 10, 12–16).
2. **"The descended term \|∏V̂\|"**: underived. No construction gives the absolute value of the product
   (G2 open).
3. **f applied to \|V̂\|** (and the code's silent \|·\|, §I6): a choice, not a derivation. The
   functional-calculus alternative is undefined on the proton std spectrum.
4. **V̂ by per-generator grouping**: not conjugation-invariant (F3; row 18). The formula is stated for a
   vortex ϱ, a conjugacy class, so the left side is not well defined from the right.
5. **Not invariant under Markov moves** (F5; row 8).
6. **The proof inserts Li₂^q through a chosen flow integral** and does not derive it from hol(w) in
   def:mass-identity. The gap is recorded as open (row "F3c: record the def → polylog gap as open").
   The closest derivation is now the Verma-trace reading (I1, a = b), which is still a conjecture at the
   def level (F3f R2).

Also checked: `braids-and-knots/colour-tower-ladder.md`. Its algebra is correct: the Möbius step
r ↦ (s+2p) − p²/r, p = 1, s = [2] − 2 = (q−1)²/q, fixed point q. Nothing to fix.

## I11. Rulings consistency (2026-11-30 block, owner-rulings.md:303–369)

1. **"Use Σ f(R_k)" (l.306) is effectively superseded and not marked.** Later rows moved the working
   object: to Σg(1/R_k), oriented 1/R (l.322, 335), then to the colour tower (l.325), the ribbon chart
   (l.336) and piece by piece (l.349). `briefs/INTERACTION_CONTRACT.md` item 2 still tells children
   that "Use Σ f(R_k)" is the current ruling.
2. **"Divide out growth" (l.328) vs "Ribbon, raw … no stopping rule" (l.336)**: raw supersedes growth
   division for the ribbon chart. Not marked. Growth division still governs the link chart and the
   r orientation (§I7).
3. **"Markov moves only" (l.310) vs "framed Markov moves" (l.336)**: the reading is noted in l.336 but
   not cross-referenced from l.310.
4. **"Only the pn letter binds" (l.324)** depends on an unstated writhe count of the averaged letter
   (§I5, card 3).
5. **The pair-term rulings (l.312–318) govern S only.** In the working chart Σg(1/R_k), F1 derived that
   no cross-piece pair term exists (l.317). The "Combine" ruling has no object there. Not marked.
6. **"Σf(1/R_k)" (l.331) vs "Σg(1/R_k)" (l.322, 335)**: a notation drift. B is identical (equal slot
   counts), the mass is not.
7. **The "2026-11-15 γγ ruling" (l.329, 350–352) does not exist as a row** (§I4).
8. **The 2026-11-21 "superseded single-crossing letters" row (l.73) conflicts in practice** with every
   2026-11-30 binding table (§I4, card 4).

These are recording issues. The lead (who owns owner-rulings) can mark items 1, 2, 3, 5 and 6 as
superseded or scoped once the owner confirms. Items 4, 7 and 8 need the cards below.

## Owner cards — answered 2026-11-30

All four cards were answered with the recommended option. The owner-rulings rows are for the lead
to record.

1. **I2: which object is carried for binding? REVOKED BY THE OWNER.** The owner first chose *"Q1
   Σg(1/R_k) (Recommended)"*, then revoked it (relayed by the lead), verbatim: *"Q1 Σ g(1/R_k) ... It
   fails the Markov moves and conjugation. --> NO I DO NOT WANT"*. Any carried form must pass the
   (framed) Markov moves and conjugation. The carried form is open, and is now being derived from the
   ruled principles, not chosen (front F11b; owner: *"i only want derived"*).
2. **I3: piece-by-piece with single-crossing bonds?** Owner chose *"Drop; revisit w/ F2d
   (Recommended)"*. No piece-by-piece number is carried for single-crossing bonds. It is revisited
   with the F2d bond words.
3. **I5: writhe count of the averaged pn letter.** Owner chose *"Linear e± = ½±δ/4 (Recommended)"*.
   The writhe-normalised column binds ≈ 0 (−0.0009 MeV per pn bond). The 2026-11-30 row "only the pn
   letter binds" (l.324) is corrected accordingly.
4. **I4: single-crossing letters.** Owner chose *"Label as diagnostic (Recommended)"*. Every
   single-crossing binding result, Q1 included, is a bond-count diagnostic per 2026-11-21 until F2d
   settles the bond words. This is labelling only.

Cards 2–4 stand. Card 1 is revoked, so no form is carried until F11b's derivation reports.

---

# F11b. Deriving the carried form from the ruled principles (2026-11-30)

Owner, verbatim (relayed by the lead): *"i thought we had average dual to color character or other
avering..."*, *"i only want derived. i worried agent it fitting"*. Card 1 is revoked. No form is chosen
by card or by binding. Probe `computations/probes/mtower/f11b_derived_form_probe.py`, output
`f11b_derived_form_probe.out.txt` (K = 4). Lean: `orientation_tension_mono` and
`orientation_tension_anti` in `f11_consistency_audit.lean`, sorry-free, standard axioms.

| step | status | statement |
|---|---|---|
| (i) invariance | **derived** (standard theorem) | U_q(sl₂)–Hecke duality gives V_k^{⊗n} = ⊕_j V_j ⊗ M_j^{(k,n)}, with the braid acting on the multiplicity spaces M_j. So the coloured RT trace is **Tr_q ρ_k(x) = Σ_j [2j+1]·χ_{M_j}(x)**: the quantum-dimension (colour-character) average. At k = 1 the M_j are the two-row Hecke irreps, and this is the Markov trace with Ocneanu weights w_λ = qdim_λ/[2]^n (F8 out:3 lists them). The colour tower is the cabled version of the averaging the paper already does. Both the **link chart** (writhe-corrected J_k: invariant under every Markov move and conjugation) and the ribbon chart J^fr_k (framed Markov and conjugation) pass. **Correction to §I5:** the link chart passes too, and was missing from that matrix. |
| (ii) extensivity | **derived for the link chart; refuted-(b) for the ribbon chart** | Link chart: J_k(A#B) = [k+1]·J̃_k(A)·J̃_k(B) with J̃ = J/[k+1] (2H: dev 2.9e-70, out (ii); F2c P1.1). J̃ is multiplicative, so f on the pieces' J̃ is canonical and **the cut convention disappears**. Ribbon chart: a framing is one integer per *component*. A component through the cut belongs to both pieces, so J̃^fr(A)·J̃^fr(B) = (J̃^fr(A)θ_k)(J̃^fr(B)/θ_k) and the split is not canonical. This is exactly I3's E-vs-L ambiguity: a single-crossing bond *is* a framing curl, J̃^fr = θ_k^{±1} (out (ii)). **Invariance plus extensivity therefore select the unframed link chart.** Caveat: the pieces are the braid-word pieces. Primeness of bond·Y (each Hecke branch) is assumed, and is checkable by SnapPy (hyperbolic ⇒ prime). |
| consequence | **derived** | In the link chart a single-crossing bond is an unknot summand, J̃ ≡ 1, so g(1) = 0 and **B ≡ 0 exactly for every nucleus** with single-crossing words. Binding needs bonds that are not connected-sum trivial. The γγ bond V(s)³ is not: J(bond·Y)[k+1]/(J(Y)J(bond)) = 0.50, 0.34, 0.33 (F2c P1.2). |
| (iii) vacuum | **derived** | The unknot has J̃ = 1, so g = f − f(1) removes it per piece. The global [k+1] is the vacuum and is dropped. Free and atom have A pieces each, so B is the same for f and g; masses need g. |
| (iv) polylog | **derived** | f = Tr_{M(−ρ)} ln(1+xK)/qdim = symmetric Jackson (F10 Lean; F11 `symJackson_unique`). |
| (v) orientation | **not forced; choice** | g(r) + g(1/r) = (h/4 ln q) ln² r exactly up to O(e^{−π²/ln q}) (dev 6e-42). The orientations differ by that quadratic term, and nothing in (i)–(iv) fixes it. The relation M = h ln Z (F3c P3) has its argument Z = ∏ cos²θ_k, a probability, but the colour ratios r̃_k are not probabilities, so it does not transfer. **Sign tension (Lean):** if a bond raises every ratio, 1 ≤ r̃_k(Y) ≤ r̃_k(bond·Y), then no orientation gives both m > 0 and B > 0. This holds for cell P at every K ≤ 4 (p: 1.34, 1.03, 1.40, 3.72 vs 2.70, 1.58, 2.02, 5.85; n likewise). Orientation r gives m > 0 and B < 0. Orientation 1/r gives m < 0 and B > 0. In orientation r, g(r̃_k) grows like ln² r̃_k ~ k², so B is finite only with the ruled growth division (row l.328). |
| (vi) colour measure | **not forced** | The uniform telescoping Σ_k is *ruled* (colour-tower row l.325), not derived. Alternatives: [k+1]-weighted (diverges at real q > 1) and Verma/Jackson weights q^{−(2k+1)} (F3f R1 says the radial index is a framing level, not a colour, so there is no derivation for colours). Open. |
| other inputs | **ruled, not derived** | The bond word (V(s)³, cheapest-passing; under F2d review), the bond site (2026-11-22: it enters the newer nucleon), the nucleon word (cell P production vs cell G = V³) and the nucleon order. |

**Evaluation** (derived steps (i)–(iv); both orientations; uniform colour sum; γγ bonds;
B = Σ_{i≥2} b(Y_i) with b(Y) = S(J̃(Y)) − S(J̃(bond·Y)); MeV; K = 1..4; AME diagnostic only):

| nucleus | cell P, 1/r: B (MeV) K=1..4 | cell P, r | cell G, 1/r | cell G, r | AME |
|---|---|---|---|---|---|
| ²H | 0.203, 0.346, 0.406, 0.420 | −0.65, −0.99, −1.38, −2.19 | 0.089, 0.184, 0.201, −0.092 | −1.04, −1.43, −1.47, −1.37 | 2.22 |
| ³H | 0.406, 0.692, 0.812, 0.840 | −1.30 … −4.38 | 0.179 … −0.184 | −2.08 … −2.75 | 8.48 |
| ³He | 0.437, 0.775, 0.971, 1.054 | −1.24 … −3.96 | 0.179 … −0.184 | −2.08 … −2.75 | 7.72 |
| ⁴He | 0.640, 1.121, 1.377, 1.474 | −1.88 … −6.15 | 0.268 … −0.276 | −3.13 … −4.12 | 28.30 |
| ¹²C | 2.387, 4.219, 5.259, 5.690 | −6.83 … −21.99 | 0.982 … −1.013 | −11.46 … −15.10 | 92.16 |

Nucleon masses (cell P, g): orientation 1/r gives S(p) = −0.98 and S(n) = −1.80; orientation r gives
S(p) = +1.94 and S(n) = +6.50 (tower units, K = 4). Cell P in the 1/r orientation converges (²H
increments 0.143, 0.060, 0.014 MeV). Cell P in the r orientation diverges, as (v) predicts. Cell G is
not monotone: the Borromean J̃_4 < J̃_3 (r̃_4 = 0.53), so the sign-tension lemma's hypothesis fails at
k = 4 for G, and its 1/r binding changes sign there. AME is reached nowhere: the best case, cell P 1/r,
gives 0.19 (²H) and 0.06 (¹²C).

**Choices left for the owner** (sent to the lead as options, with no recommendation chosen by the
numbers): (v) orientation, and whether a mass-positivity principle exists that would force it; (vi) the
colour measure; and the ruled inputs above.

---

## I12. Citation errata relayed by F12 (literature ingest, PR #10514), 2026-11-30

| item | F12 finding | effect on M_tower |
|---|---|---|
| Fock–Goncharov, math/0311245v7 p. 34 | L₂(x;q) is printed without (−1)^{n+1}. The printed log Ψ_q = L₂(x;q) and the asymptotic (54) are false; the correct relation is **log Ψ_q(x) = −L₂(−x;q)** (F10 at 70 dps, F12 at 40 dps). | No M_tower probe or audit cites the printed form (grep). Our f = −Li₂^q(−x) already carries both minus signs (`tower_term_li2q` docstring). Any write-up citing FG must use the corrected relation. |
| Guttmann 2010, arXiv:1004.1435v1 p. 4 | Four printed Watson-integral closed forms (fcc, bcc, diamond, Glasser–Zucker sc) are wrong; the decimals are right. | Not used by any M_tower probe. Relevant to the lattice/network fronts (F8, F10) if they cite closed forms. |
| Lam–Pylyavskyy Thm 4.1(3) vs the KKS electric tetrahedron map | The same rational map; cite which statement is used. | F7/F8 network write-up. |
| Keller Thm 1.2 (quantum pentagon) | Cite faddeev_kashaev1994, not the survey. | Dilogarithm citations in F9. |
| Cox–Little–Schenck | The uploaded copy is the Jan 2010 draft; theorem numbers may differ from GSM 124. | Not used by M_tower. |
| `docs/external/2026-11-30-mtower-bibliography.md` | l.48: BMS is arXiv:0801.0129, not 0801.0149. l.57: Bloch–Kerr–Vanhove "sunset" is arXiv:1601.08181, not 1406.2664. l.56: `joyce1982` is the knot-quandle paper (**confirmed**: `folio/references/joyce1982.json` title "A classifying invariant of knots, the knot quandle"), not the fcc LGF. lam-pylyavskyy2015 and dorfler-bullo2013 exist as references (not on this checkout; F12 reports them on main/#10514). | **Fixed by the lead** in `docs/external/2026-11-30-mtower-bibliography.md` (2026-11-30): BMS → arXiv:0801.0129; Bloch–Kerr–Vanhove sunset → arXiv:1601.08181; `joyce1982` re-described as the knot-quandle paper; lam-pylyavskyy2015 and dorfler-bullo2013 un-flagged. **ids verified 2026-11-30 against export.arxiv.org:** 0801.0129 = Bazhanov–Mangazeev–Sergeev "Quantum geometry of 3-dimensional lattices" (0801.0149 is Banerjee–Sen, S-duality); 1601.08181 = Bloch–Kerr–Vanhove "Local mirror symmetry and the sunset Feynman integral" (1406.2664 is their "A Feynman integral via higher normal functions"). |

---

# F11c. Is the colour measure over k forced? (2026-11-30)

Owner, verbatim (relayed by the lead): *"research and try to derive and figure out"*. Orientation (v)
went to F10. Here the question is whether the weights w_k in M_w = Σ_k w_k·t(r̃_k) are forced, in the
F11b link chart (J̃ per piece, g = f − f(1)). Probe `f11c_colour_measure_probe.py` with its `.out.txt`
(K = 4, γγ cell P). Lean: `infinite_measure_diverges` and `finite_measure_converges` in
`f11_consistency_audit.lean`, sorry-free, standard axioms.

| check | result |
|---|---|
| **w-blind principles** | Invariance (each J̃_k is a link invariant), extensivity (the form is per piece for every w) and vacuum subtraction (J̃(unknot) = 1 ⇒ t = 0 for every w) all hold for **every** w ≥ 0. None of them can force the measure. |
| **finiteness (derived)** | With r̃_k → ∞, the 1/r term g(1/r̃_k) → g(0) = −f(1) = −0.823. In the r orientation, g(r̃_k) ~ (h/4 ln q)·ln² r̃_k. Lean: if Σ w_k = ∞, the vacuum-subtracted mass diverges; if Σ w_k < ∞ and the terms are bounded, it converges. **So finite vacuum-subtracted nucleon masses force a finite measure** (with Σ w_k ln² r̃_k < ∞ for the r orientation). This holds conditional on r̃_k → ∞, which is observed (p: 3.72, n: 15.96 at k = 4) and follows from q-degree growth, but is not proved here. |
| (1) [k+1] (Plancherel/Verlinde) | **excluded by finiteness**: Σ[k+1] = ∞ at real q > 1 (partial sum to 60 is 2.8e4). It is the Plancherel weight of SU(2)_q, normalisable only at roots of unity (the Verlinde finite sum). m(p) in 1/r: −0.37, −0.43, −1.27, −4.25 (diverging). |
| **uniform (ruled, l.325)** | **excluded by finiteness** as a measure: m(p) in 1/r runs −0.18, −0.20, −0.41, −0.98 (diverging like −f(1)·K). It stays consistent only together with the ruled growth division (l.328), which is a regularisation, not a measure. |
| (2) Verma / symmetric Jackson, w_k = h q^{−(2k−1)} | **allowed** (Σ = 1 exactly, `verma_weights_hasSum`; finite in both orientations). Not forced: the colour index k labels the finite V_k, while the Verma level m labels weight spaces of the infinite M(−1), and F3f R1 identified m with a framing level. There is an exact identity **q^{−(2k+1)} = q^{−1}·θ_{k−1}/θ_k** (dev 9e-72): the Verma weight equals the inverse colour-twist increment. That is a candidate mechanism, but it is not a derivation, since nothing yet produces this weight from the trace. |
| (3) telescoping | **not forced**. In the ln chart Σ_{k≤K} ln r̃_k = ln J̃_K, so a uniform measure just returns the top colour. By Abel summation, any w corresponds to weights (w_k − w_{k+1}) on the ln J̃_k, and extensivity holds for all of them. Telescoping fixes the *ratios* r̃_k as the slot variables (the ruled colour tower), not their weights. |
| (4) bar covariance (F10c: the trace and its coefficients are invariant under q ↦ q⁻¹) | Pointwise bar invariance of w_k keeps the uniform measure, [k+1] and 1/[k+1], and **excludes the Verma weights** (ratio −q^{2(2k−1)}). However, the symmetric Jackson integral is the inverse of D^{sym}_q, which is bar invariant, and it is the unique antiderivative (`symJackson_unique`). So **as a functional** the Verma/Jackson sum is bar invariant, even though its series weights are not. Read pointwise, bar covariance excludes (2); read on the functional, it allows (2). Which reading is meant is itself a choice. |
| finiteness ∧ pointwise bar | Leaves a family, e.g. w_k = 1/[k+1]^s with s > 0 (bar invariant and summable; s = 1 shown as R). **Not unique.** |

**Verdict: no candidate is forced.** The derived constraint is that **the measure must be finite**
(Lean). This rules out the uniform measure (as a measure) and [k+1]. It leaves the Verma/Jackson
measure, which F10's radial structure points to and which is bar invariant as a functional. It also
leaves the pointwise-bar-invariant summable family 1/[k+1]^s. The two remaining open questions:

- Does a colour variable x_k scale by q^{−2} per colour? That is what the Jackson reading needs.
- Which reading of bar covariance applies?

Numbers per measure (K = 4, cell P, diagnostic only) are in the `.out.txt`. ²H B in 1/r: U 0.420,
D 1.163, V 0.069, R 0.165 MeV. They were not used to select anything.

**F11c research note (default option 1: the Jackson reading), recorded, not adopted.** There are two
exact coincidences for the Verma weight q^{−(2m+1)}:

- It equals q^{−1}·θ_{m−1}/θ_m, the inverse colour-twist increment.
- It equals q^{−λ}, where λ = 2m+1 is the highest weight of the *odd* colour V_{2m+1} (half-integer
  spin m+½). So M(−1)'s weights are the inverse highest-weight characters of the odd colours.

The second reading would turn the Verma measure into a colour measure, w on the odd colours k = 2m+1
with weight h·q^{−k}. That would require the colour sum to run over half-integer spins only, which no
ruling or derivation supports. Both are leads for a derivation, not derivations, and neither is used.

## F11c explore (owner: *"explore"*, 2026-11-30): the Markov-trace colour measure

A candidate not tested before is the weight the def's own Markov trace gives the colour-k sector,
**τ(P_k) = [k+1]/[2]^k**. Here P_k is the colour-k Jones–Wenzl projector, and the per-strand factor [2]
is the def's own (F10c). It reproduces F8's Ocneanu weights exactly: w₂ = [3]/[2]² = 0.752702113252 and
w₃ = [4]/[2]³ = 0.505404226504 (probe out:12).

- **Finite** (Lean `trace_measure_hasSum`): Σ_{k≥0} [k+1]/[2]^k = [2]² exactly (dev 7e-71). The terms
  decay like (q²/(q²+1))^k, and the normalised measure is T_k = [k+1]/[2]^{k+2}.
- **Bar-invariant pointwise**, since [k+1] and [2] are symmetric under q ↔ q⁻¹.
- **Built from the trace itself**, the same quantum-dimension weighting as step (i), with no new
  ingredient.

It is the only candidate tested that meets all three derived or principled constraints: finiteness,
pointwise bar covariance, and coming from def:mass-identity's trace. U and D fail finiteness, V fails
pointwise bar covariance, and R is not built from the trace.

**It is still not forced.** τ(P_k) weights sectors at *different* tower levels k, and adding them over
k combines levels uniformly. That is the ruled uniform colour sum (l.325), with each level's term
weighted by its own sector's trace weight. A fair reading: **the ruled uniform Σ_k becomes finite once
each colour term carries its Markov-trace weight**, and no growth division is then needed. Whether the
level combination should be uniform is the remaining choice.

Diagnostic values (K = 4, cell P), not used to select anything:

- 1/r orientation: m(p) = −0.120, m(n) = −0.238; ²H B = 0.085 MeV.
- r orientation: m(p) = +0.206, m(n) = +0.666; ²H B = −0.337 MeV.

The orientation sign tension (Lean) is unchanged: it holds for every positive measure.
