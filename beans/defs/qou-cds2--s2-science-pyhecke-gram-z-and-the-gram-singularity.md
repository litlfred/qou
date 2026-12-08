---
# qou-cds2
$schema: bean/1.0.0
title: 'S2 (SCIENCE): pyhecke.gram.z and the Gram singularity — the ruling answers the convention, not the singularity'
status: completed
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-08-15T00:00:00Z
updated_at: 2026-11-24T09:21:02Z
parent: qou-wxhi
---

Parent: `qou-cdx1`. Predecessor: `qou-wgta` item 11. **Highest-risk item in the
plan.** Blocks `qou-cdh2`.

## The state the ruling inherits

`trace-convention-registry.json → blocked_migrations[0]` was the registry's only
`owner_decision_required: true`:

> `tools/pyhecke/python/pyhecke/gram.py::z` **stays C**, because
> `G_INV = np.linalg.inv(G)` runs at **module import**, and under D the
> Markov–Gram form on the `H₃(q)` NF basis is **SINGULAR** — exactly one null
> direction (the row-cap one).

Measured at the proton pin: bilinear eigenvalues
`−0.752702, 0, +0.752702 ×3, +4.230339`; `det 3.998e-17`; `cond 4.9e16`.
**numpy raises nothing** — it returns entries up to `7.6e15` with
`‖G·G_INV − I‖ = 1.64`. Switching that one line silently corrupts every consumer
of `G_INV`.

**The 2026-08-15 ruling removes the convention question. It does not remove the
singularity.** That is the whole content of this bean.

## Corank accounting

`n=3` corank 1; `n=4` corank 10 (`3²+1²`); `n=5` corank 78 (`6²+5²+4²+1²`).

## The named repair

Quotient by the radical — `QOU/QBeta/GramSignature.lean`. Post-retraction the
quotient is a genuine **positive-definite** inner product, so the repair is more
attractive than it first looked. The supporting Lean already exists in
`QOU/QBeta/MarkovGramDegenerate.lean`:

1. `TemperleyLiebTower.conventionD_kills_antisymmetriser` — the pin forces `y_(1³) = 0`
2. `block_mem_radical` — a zero-weight block lies in the trace radical
3. `gram_det_eq_zero_of_radical_combination` — hence `det G = 0`
4. `TemperleyLiebTower.traceRadical_two_sided` — the quotient is a ring
5. `pairing_descends` — the pairing is constant on radical cosets
6. `mem_radical_of_pairing_zero` — and is non-degenerate on the quotient

## Signature caveat — quote only the post-retraction statement

Quote `QOU.QBeta.GramSignature` **only after** its in-file retraction (commit
`748ba9b1`). The original *"(5,1) under C, (4,1)+null under D, LORENTZIAN"* used
the **bilinear** pairing and is **WITHDRAWN**. The Hecke `*`-structure is
`T_w* = T_{w⁻¹}`, giving C `(6,0,0)` positive definite and D `(5,0,1)` positive
semidefinite. The **singularity** under D is common to both pairings and is the
only thing the dependent blocks rely on.

## Blast radius

`G_INV` is **exported at import**, so every consumer of `pyhecke.gram` is
affected — that is the 13 re-exporters + 13 consumers of `qou-cdh2`, plus
whatever imports `gram` directly.

## Two findings from the TL_n survey (PR #5241, 2026-08-16)

**1. `pyhecke/gram.py` is internally CONVENTION-SPLIT.** The float64 `z`
(L175) is convention D; but `z_mp` / `tr_m_mp` (L622-652) and
`gram_matrix_mp` (L746) are still convention **C** (`1/(sqrt q + 1/sqrt q)`),
per their own docstrings. So the 50-dps path and the float64 path in the SAME
MODULE do not build the same form — anything reading `gram_matrix_mp` is not
reading the same object as `G`.
Note this is exactly the "returned, not assigned" spelling that PR #5124
showed `scripts/convention-c-producer-audit.py` is structurally blind to, and
`1/(sqrt q + 1/sqrt q)` equals `sqrt q/(q+1) = z_C` exactly. Relevant to the
C-excision tranche (qou-cdx1) as well as to this bean.

**2. The singularity has a principled fix, not just a guard.** The radical is
exactly `ker(H_n -> TL_n)`, dimension `n! - Catalan(n)` (= 1 at n=3), proved
sorry-free for all n by
`QOU.QBeta.WenzlWeight.conventionD_weight_eq_zero_iff`
(docs/audits/2026-08-16-tl-all-n-weight-vanishing.md). On the 5-dimensional
TL_3 quotient the form is genuinely NON-SINGULAR — so the pinv at
`gram.py:407` / the rank-one-shift Moore-Penrose at `gram.rs:339` are
working around a degeneracy that disappears if the form is built on TL_3 in
the first place. Costed in bean `qou-8iru` at ~2-3 days, moderate-high risk
(touches Rust engine + Python wrapper + confinement-operator-selection);
should be its own PR.

Also surfaced: `qbeta_crossing_weight_hecke_probe.py:128` does an UNGUARDED
`np.linalg.solve` against this same singular form — the one site with no
degeneracy handling at all. Split out as bean `qou-yof3`.

## MEASURED 2026-08-18: the singularity is EXACT, not a conditioning artifact

This bean held two readings at once and did not separate them:

  det 3.998e-17, cond 4.9e16          (looks ill-conditioned)
  'np.linalg.inv is inverting rounding noise -- which is exactly the observed
   cond 4.9e16'                        (says it is noise)

Both are consistent with the float64 data.  The distinction decides whether
quotient-by-the-radical is the right repair or an over-reaction, so I measured
it instead of inferring.

Probe: computations/qbeta/gram_convention_d_singularity_structural_probe.py
(3/3, witness gram-convention-d-singularity-structural.witness.json).  Rebuilt
the 6x6 Gram at 30/60/120 dps from pyhecke's own _nf_of_word_mp / NF_BASIS,
swapping ONLY z:

   conv   dps       |det|         cond      min|eig|
      C    30     0.189205        34.16     0.101797
      C    60     0.189205        34.16     0.101797
      C   120     0.189205        34.16     0.101797
      D    30            0    9.748e+31   4.33951e-32
      D    60            0    3.331e+61   1.26988e-61
      D   120            0   1.587e+121   2.6656e-121

|det| under D is EXACTLY ZERO at all three precisions -- not small, zero.  And
min|eig| falls ~30 orders per 30-dps step, i.e. pinned to epsilon rather than
converging to a nonzero limit.  That is an exact null direction being resolved.
C is rock-steady (|det| 0.1892, cond 34) at every precision, so the collapse is
attributable to z alone.

VERDICT: the bean's float64 reading is that exact zero seen through f64
epsilon.  The form is genuinely rank-deficient, the radical is genuinely
nontrivial, and quotient-by-the-radical is a STRUCTURAL fix, not a numerical
patch.  The repair is correctly aimed.

## Correction to my own probe, recorded

My first assertion tested '|det| collapses by >20 orders as dps rises' and
FAILED -- because the outcome is stronger than the test: |det| is exactly 0, so
the comparison "0 < 0/1e20" is false.  Rewrote to test (a) det exactly zero at every dps and
(b) min|eig| tracks working precision.  A test written for 'very small' does
not fire on 'exactly zero'.

## Also found: gram.py has NO convention-D path at all

Both gram_matrix_mp (line ~747) and z_mp (line ~634) hardcode
z = 1/(sqrt(q) + sqrt(1/q)).  That IS sqrt(q)/(q+1) -- a detector-blind C
spelling.  Anyone measuring D through gram.py measures C without being told.
The probe therefore reimplements the construction rather than calling it.

## Already done in gram.py (this bean understates its own progress)

G_INV is GONE rather than rebound; G_PINV = np.linalg.pinv(G) exists; and
safe_inverse() (line 542) raises the singularity guard numpy does not give.
The silent-corruption hazard the bean leads with is already mitigated at
source.  What remains open is the convention switch itself plus routing
consumers through the quotient.


## 2026-08-19 — the module was straddling C and D internally; migrated (commit ab11d493b, PR #5265)

Owner directive: "d path. no float64."

**The straddle.** The f64 `z` went D on 2026-08-15; the mpmath mirror stayed
C. 0.6126880371464652 vs 0.4993203341836944 — 22.70% apart inside one
module, with BOTH docstrings asserting lockstep. Two consequent false
claims: `gram_matrix_mp` said it "agrees with G to ~1e-15" (real gap 0.172),
and `z_mp` warned that splitting the mirror "would be strictly worse than
the stale convention" while describing the live state. The C spelling was
the detector-blind `1/(sqrt(q)+1/sqrt(q))` = `sqrt(q)/(q+1)` from PR #5124 —
a grep for the C form does not find it. Three sites migrated: z_mp,
tr_m_mp, gram_matrix_mp.

**Why not one line.** Under D the mp Gram is exactly singular and
`mp.lu_solve` DOES NOT RAISE — swept 20..120 dps it returned at every
precision with max|x| ~ 10^dps and residual ~1e-3. Same silent-corruption
shape as the numpy `np.linalg.inv` behaviour this bean was opened for. One
arrangement raised ZeroDivisionError; that is the exception, and "it would
raise so we'd notice" is the wrong lesson.

**Shipped** (float64-free, mirroring the f64 side): `radical_mp()`,
`gram_quotient_solve_mp()` (min-norm on H_3/rad, RETURNS the unreachable
radical component), `gram_inverse_mp()` (raises like `gram_inverse`).
Verified: lockstep 4.1e-18; G-vs-mp agreement 0.172 -> 2.1e-16 so the
docstring is TRUE again; quotient solve max|x| 0.90 vs lu_solve 2.9e50,
residual 1.7e-51, min-norm. pyhecke suite unchanged (21F/148P/13S with AND
without — baseline measured, the 21 are pre-existing native failures).

**NEW FINDING, not repaired.** `qbeta_braid_nf_sdp_offset_probe` assumes "G
is invertible (rank 6)". Under D both anchors carry a radical component of
~47% of NF norm (0.47268915 each, identically), so `G x = nf` is
UNSATISFIABLE and the question is ill-posed, not merely harder. I did NOT
re-solve on the quotient and re-report an angle — that laundering is exactly
what the anti-fit discipline forbids. The probe now refuses to run (exit 2)
with the measurement in the message. Re-derivation under D = separate work.

**NOT DONE — cds2 stays open.** 19 witness-emitting producers consume the mp
path (mass chain included: build_proton_mass_50dps_chain,
mass_formula_6term_mpfr_50dps, atomic_tr_m_*, paper_six_term_isotope_sweep,
rho_k_full_via_wenzl_lr, regenerate_y_lambda_mpfr). Every committed value
moves. Scoped bulk sweep with long-compute members per the qou-1c4y posture
— needs its own pass, not an idle drain.


## 2026-08-19 RETRACTION — the "19 downstream producers" figure was wrong (commit d3875aac8)

The entry above says 19 witness-emitting producers consume the mp path, "mass
chain included", and defers regenerating them as a sign-off-gated bulk sweep.
**That is a substring-grep artifact.** `tr_m_mp` is a substring of
`tr_m_mpfr`, and my grep had no word boundaries, so it matched every file
that merely NAMES `atomic_tr_m_mpfr_50dps.py` in a docstring.

    substring grep (used)      26 files, 19 witness-emitting
    word-boundary grep (right) 13 files,  9 witness-emitting

**The mass chain is NOT downstream of the mp path** — verified per file:
every mass-chain hit is a string literal naming that producer, not a call.
Same error class as the detector-blind z_C spelling and the sibling's habiro
family, but in the OTHER direction: over-matching inflates a scope estimate
rather than hiding work, and drove a wrong "needs sign-off" decision.

**Of the real 9:** 2 are this branch's probes, 1 is the SDP probe already
guarded, and 4 ran clean and are regenerated — compound_shift_nf 19/19,
mass_formula_6term_mpfr_50dps 10/10, qbeta_confinement_sdp_offset_homogeneity
2/2, qbeta_lorentzian_gram_offset 3/3. The other 2 FAIL IDENTICALLY on the
pre-change baseline (atom_dual_q0_mpfr_demo: no path bridge;
proton_residual_rootcause: float() on mpc) — pre-existing, not D-induced. I
had begun attributing the second to the convention change.

**Lorentzian probe — a clean-looking regeneration worth distrusting.** It
moved (5,1) -> (4,1), i.e. a two-number signature for a 6x6 matrix whose
pos+neg is now 5. `signature()` now returns full inertia (pos, neg, zero):
**(4,1,1) at EVERY q from 1.02 to 2.5**, so the degeneracy is structural in
q. Header now carries the GramSignature retraction (748ba9b1): the Lorentzian
signature is the BILINEAR form's; the *-form tr(a·b*) is POSITIVE — (6,0,0)
C, (5,0,1) D. The "causal structure" reading is withdrawn.

**Still open:** the 2 pre-existing failures, and re-deriving
qbeta_braid_nf_sdp_offset_probe's question under D.

**Process note:** do not use `git stash` to baseline here — producers write
witness files and the pop collides (12 conflicts, including an unrelated
sibling branch's stash). Use `git worktree` / `git show HEAD:<file>`.


## 2026-08-19 — both consumer failures fixed; one hid a stale C-frame witness (commit 179f030c2)

Neither failure was where it appeared to be.

**atom_dual_q0_mpfr_demo** — could not be imported (`from pyhecke import gram`,
no sys.path wiring; `_path_bridge` does not reach outside computations/, and
must be imported FIRST because gram.py resolves `q_parameter` from
computations/substrate/ before falling back to the uninstalled `qou_substrate`).
That import failure had been masking two more: `wb.write()` does not exist
(API is `wb.save()`), and `float(res["duality_gap"])` raises when the solver
did not run. All three were swallowed by `hasattr` guards inside a bare
`except Exception` printing "(witness emission skipped)" and exiting 0 — the
same "cannot fail loudly" shape as lu_solve on the singular D Gram. Now
returns 2 with an explicit message when the clarabel binary is absent, instead
of emitting a witness of Nones. It still cannot produce numbers here (needs the
Rust binary) and now says so.

**proton_residual_rootcause** — `float(phi0)` on an `mpc`. Obvious reading:
the |v|>=1 product fallback goes complex. MEASURED, THAT IS WRONG:
`PhiQ_euler_mpfr` returns mpc in EVERY regime (v=0.5 -> 378.207990286 + 0.0j,
well inside convergence), imaginary part exactly 0 at v = 0.1 … 1.2 at 50 dps.
Branch C could never run at all. Fixed with `_re()` which ASSERTS Im == 0 and
raises otherwise — a genuine imaginary part would be a fact about the
q-exponential, not a cast nuisance.

**The finding that unblocked:** its witness was committed but its producer had
been crashing, so it was never regenerated — and it is convention C:

    z_markov  0.49932033403356124  ->  0.6126880505488901

last touched 2026-08-10. This is C surface invisible by construction: no grep
finds it, because the producer that would rewrite it cannot run. Worth
checking whether other committed witnesses have crashing producers — that is a
detector class the campaign does not currently have.

**Gates:** all blocking GREEN; raw-float64 NEW (not baselined) = 0 — the 38
float64 fields in that witness were already baselined, so re-running adds no
violation. Draining them is separate and NOT claimed.

**State of the 9 real consumers:** 6 run clean, 2 are this branch's probes, 1
is the SDP probe that correctly refuses. Remaining cds2 item: re-derive that
probe's question under D.


## 2026-08-19 — the radical pairing IS the sign rep; the obstruction is UNIVERSAL (commit a4b310b07)

    <v, nf(beta)> = (-1/q)^writhe(beta)     exact, 13 words, writhe -3..+3, 1.3e-51

`-1/q` is the antisymmetric eigenvalue of (sigma-q)(sigma+1/q)=0 and the
q-antisymmetriser is its projector, so the radical pairing is beta's value in
the one-dimensional SIGN REPRESENTATION. It is what the radical IS. The pairing
depends on the word only through writhe (`s1 s2` and `s1^2` pair identically).

**Consequence.** G symmetric with kernel span(v) ⇒ range = v-perp ⇒ `G x = nf`
solvable iff `<v,nf> = 0`; a zpow of a nonzero base never vanishes. So
**`G x = nf` is unsatisfiable for EVERY braid** — not a bad anchor choice, not
fixable by another knot. That is what makes "re-solve on the quotient and
report an angle" a category error rather than a repair.

Lean `QOU/QBeta/RadicalPairingIsSignRep.lean`, sorry-free, generic Field,
axioms clean: signRepValue_append (from writhe_append), signRepValue_inv (from
writhe_inv; needs NO q≠0 — the linter caught the hypothesis as unused and
zpow_neg is unconditional), signRepValue_ne_zero, and
radical_pairing_ne_zero_of_sign_rep (measured identity as an explicit
hypothesis, not smuggled in).

**Method note worth keeping.** My first prediction used the NORMALISED pairing
`<v,nf>/<v,v>` and failed at every row — but the ratio was 0.22343503365538
in all of them, exactly 1/<v,v>. "Wrong by a constant factor at every point"
is a different signal from "wrong"; reading it as refutation would have
discarded a correct result.

**Where the missing piece belongs:** graded by WRITHE — precisely what the
Ocneanu trace does not carry (invariance needs a writhe prefactor OUTSIDE the
trace, Jones 1987 §5) and what D's pin kills outright
(conventionD_kills_antisymmetriser). Same writhe thread as the cds1
ladder-phase result, reached from the other end.

**NOT done:** re-posing the SDP on H_3(q)/rad. cds2's remaining work is that
re-derivation, now with the obstruction characterised rather than merely
observed.


## 2026-08-19 — the SDP offset angle is NOT an invariant under D (commit a0a8e5682)

Last open cds2 science item, and the answer is a sharp negative.

Under D the solution set is `x_0 + t*v` for ALL real t (`G v = 0`), and the
C-frame probe never imposed its net constraint as an input — it read the net
off as an OUTPUT — so t is free. Sweeping it:

    separation angle  in  [0.000899, 2.10987] rad   for t in [-1000, 1000]

essentially all of (0, pi). **The committed C-frame 0.355119 rad lies INSIDE
that range**, reachable at t ~ ±2.2 — so "does D reproduce C?" carries no
information whichever way it comes out. Hence this probe reports NO D-frame
offset angle.

**A trap I walked into.** I wrote a "quotient-intrinsic" reading (project off
the symmetric direction P(1)) and asserted in the output that it was
"t-independent by construction". It is NOT — v ⊥ P(1), so projecting off P(1)
leaves the t·v component untouched; the sweep gave 2.110 → 0.822 → 0.296 →
0.090 and refuted my own printed claim. The DOUBLE projection is genuinely
t-independent (2.10986587031 at every t out to 1e3) but only because
projecting off v IS the min-norm selection — the choice restated, not removed,
and Euclidean at that, on top of a metric the C witness already listed under
`untried_not_excluded`. **D needs two choices where C needed none.**

**Effect on the C result:** `homogeneity_broken: true` at 0.355119 rad was
well-defined ONLY because G is invertible under C. Scope-(a) — the measurement
stands in its frame; its PORTABILITY is withdrawn. Not a number that changes,
a number with no D counterpart absent an added choice.

**Also measured:** nf vectors are convention-INDEPENDENT (fold with h = q−1/q,
no z; committed C nf matches D recomputation to 8.5e-22). Every C/D difference
in this probe localises to G — the geometry, not the braid data.

**Deliberately NOT attempted:** choosing a canonical metric (the G-induced form
on the quotient, positive definite per GramSignature post-retraction) to make
the angle well-defined. Picking a metric so an angle comes out is the fit this
corpus forbids. Honest state: needs a structural reason to prefer one
representative.

### cds2 status
Science items are now DONE: convention straddle migrated, quotient API shipped,
obstruction characterised and proved universal, SDP question re-posed and
answered (negatively). All 9 real consumers run or correctly refuse. Remaining
is not science: draining the 38 baselined float64 fields in
proton-residual-rootcause, and the detector-class question of committed
witnesses whose producers crash.


## 2026-08-19 RECONCILIATION — a sibling migrated this three days before me (commit 2eaa4eafd)

Rebasing onto main 1998a5f0a surfaced `5046347e5` (2026-08-16):
**"S2(qou-cds2): pyhecke's mpmath path to convention D — and the singularity
was mis-located"**. Same bean, same migration, three days earlier. Theirs is
on main; mine is dropped as redundant.

**Independent agreement** (corroboration, not duplication): the straddle
itself; that a stale JUSTIFICATION is harder to spot than a stale value
because it reads as a reason; the restored lockstep at **4.1e-18** — same
number to the digit; the Lorentzian (4,1) signature surviving; and that the
SDP probe must not be repaired inside a library migration.

**Divergence that is not a disagreement.** They say 18.5 %, I said 22.70 %:

    gap = z_D - z_C = 0.113367703 ;  gap/z_C = 22.7044 % ;  gap/z_D = 18.5033 %

One gap, two denominators — the FOURTH instance of that trap on this branch
(c_2/c̃_2, 3.47/3.35, 2.98/2.88, now this) and the first hit independently by
two agents on the same quantity. Both labelled, neither corrected. Their
lu_solve figures (2.127e-10 / 1.313e-10) and mine (max|x| ~ 10^dps, resid
~1e-3) likewise differ only by right-hand side — their probe anchors vs my
identity-NF sweep — with the same conclusion.

**What I re-added:** their migration lacks the quotient API, and three of my
probes need it. `radical_mp` / `gram_quotient_solve_mp` / `gram_inverse_mp`
(81 lines) restored ADDITIVELY onto their gram.py. Justified because that API
carries the science they explicitly deferred — *"a science decision about the
probe, not part of a library migration"* — which is precisely what the
sign-rep identity and the quotient re-posing answer.

**Gates GREEN.** The raw-float64 RED I had been carrying and attributing to
main is fixed on main (55ac29d94). Nothing red on this branch now.

── CORRECTION 2026-08-22 (branch n24484): the 'missing detector' EXISTS ──
The remaining-item note 'the detector-class question of committed witnesses whose
producers crash — a detector class the campaign does not currently have' is STALE.
Corpus-grep found computations/witness_producer_executes_audit.py (committed
witness dated 2026-08-10, i.e. it PREDATES the 2026-08-19 note): 'Coverage-complete
check that every *.witness.json names a producer that exists, parses, and (with
--smoke) still runs and still emits the committed values.' Its tally already
classifies static PRODUCER_NOT_FOUND (11) + smoke CRASHED (6) / DIFFERS (5) /
TIMEOUT (5) / ENV_MISSING (6) / REPRODUCES (18) — precisely the crashing/stale-value
class this item wanted. I started building a redundant static-only version
(scripts/witness_producer_integrity.py), caught the duplication by corpus-grep, and
DISCARDED it (mine over-counted 'absent' at 89 vs the authoritative audit's 11
because it did not resolve producer basenames tree-wide, and it could not smoke-test).
NET: this cds2 sub-item is not open work — the tool is built. The genuinely
actionable subset is that audit's smoke CRASHED(6)/DIFFERS(5) rows, not a new
detector. Caveat learned: running that audit re-emits its own witness (side effect);
inspect its committed witness or run read-only rather than executing it in a clean
tree.


## MEASURED 2026-08-23 — the TL-ideal identification is CONFIRMED EXACTLY (the repair is correctly aimed)

The bean asserts *"the radical is exactly ker(H_n -> TL_n) ... on the
5-dimensional TL_3 quotient the form is genuinely NON-SINGULAR"* and cites Lean.
[`probes/gram_radical_cellular_revalidation.py`](../computations/probes/gram_radical_cellular_revalidation.py)
tests exactly that, independently (it does **not** import `pyhecke.gram`), and
had **never been run to a recorded result** — it prints JSON to stdout and
writes no witness, so nothing durable existed. Run 2026-08-23, exit 0, 192 s:

| n | dim | ideal dim | rank_ℚ | corank | n! − Catalan(n) |
|---|---:|---:|---:|---:|---:|
| 3 | 6 | 1 | 5 | **1** | 1 ✓ |
| 4 | 24 | 10 | 14 | **10** | 10 ✓ |
| 5 | 120 | 78 | 42 | **78** | 78 ✓ |

**Rank pinned from both sides at every n**: the exhibited TL ideal is annihilated
by G *exactly over ℚ* (upper bound), and the GF(p) rank forces the lower bound;
they meet at Catalan(n). GF(p) is used only for the inequality it always
satisfies, never as an approximation. No float64 anywhere.

- **H1 confirmed** — corank(n) = n! − Catalan(n) at n = 3, 4, 5.
- **H2 confirmed** — corank constant at **all 12 rational q spanning [1/3, 5]**,
  so the degeneracy is **generic in q**, not a Jantzen/Graham-Lehrer
  special-parameter reducibility.
- **H3 confirmed** — at n=3 the null vector **equals the q-antisymmetriser
  `(-1/q)^len(w)` identically in q**.

**Consequence for this bean.** Quotient-by-the-radical is the classical
Jones/TL construction, not a repair invented here, and the quotient has
dimension Catalan(n) where the form has full rank by construction. The named
repair is **correctly aimed**, now on exact-arithmetic evidence rather than on
the Lean alone.

**Gap worth closing:** the probe emits no witness. Its result is not durable and
had to be re-derived to be known. Worth a `WitnessBuilder` so the next reader
does not repeat this.

## Two currency corrections to this bean

1. **Finding 1 is STALE.** It says *"pyhecke/gram.py is internally
   CONVENTION-SPLIT ... z_mp / tr_m_mp (L622-652) and gram_matrix_mp (L746) are
   still convention C"*. Measured: `gram.py` now has **zero** convention-C —
   `z_mp`'s docstring reads `z = q³/(q² + 1)` — **convention D**, MIGRATED
   2026-08-16 (bean qou-cds2)`. This bean's own work fixed it; the finding was
   never updated.
2. **A NEW unregistered C site exists in the shipped package.**
   `tools/pyhecke/python/pyhecke/regime_scanner.py:94` —
   `z = mp.mpf(1.0) / (mp.sqrt(q) + mp.sqrt(qi))` in `scan_h2_molecule`,
   classified *"C with NO registry row (unexplained)"*. It has **no importers**.
   Invisible until 2026-08-23, when `scripts/convention-c-producer-audit.py`
   learned to see an `mpf(1)` numerator (bean `qou-324i`, PR #5494) — the
   detector had accepted only a bare literal, so **complying with NO-FLOAT64
   hid the site from the convention gate**. That fix took actionable C sites
   **1 -> 31** corpus-wide, which also re-sizes the C-excision tranche
   (`qou-cdx1`).


## Currency correction, 2026-08-23: finding 1 ("gram.py is internally
## CONVENTION-SPLIT") is CLOSED — measured, not assumed

That finding is from the PR #5241 survey (2026-08-16) and is recorded above as
live. It is not, and an agent reading this bean will chase a fixed defect (I
did). Measured on `main` today at the proton pin:

    float64 z            0.6126880371464652
    z_mp(50)             |z_mp - z_D|/z_D = 1.29679e-17
                         |z_mp - z_C|/z_C = 0.227044        -> convention D
    gram_matrix_mp(50)   worst relative entry difference vs float64 G
                         = 1.90062e-16                      -> the SAME form

`z_mp` was migrated on 2026-08-16 under this very bean, and its docstring
records the fix and the reason (the C justification "in lockstep with the
module's float64 z" outlived the 2026-08-15 move of that z to D). So the
50-dps and float64 paths now build the same object; nothing reading
`gram_matrix_mp` is reading a different form from `G`.

**The singularity is untouched by this** — it is convention-D's own property,
not an artefact of the split, and remains this bean's subject. Only the
"internally split" half is stale.

### A methods note, because it nearly went the other way

My first detector reported `z_mp -> C`. It was wrong: I compared against
`z_D` with an absolute `1e-20` tolerance, while `q0` enters as a float64,
so agreement caps at ~1e-16 and a **correct** value cannot pass. A false
positive here is worse than a false negative — the indicated remedy is to
change a correct value to the wrong one, inside a campaign whose purpose is
excising C. Use a two-way relative comparison (which candidate is closer),
never a threshold, when the result is numerical rather than exact-symbolic.
Written up as a new section in
`docs/audits/2026-08-15-detector-blindness-taxonomy.md`, which previously
catalogued only the false-negative direction.


## Worked 2026-08-23 — two stale claims corrected, and one live defect found

Owner directed this bean. Attacked the **consumer-side** hazard rather than the
quotient build (that is `qou-8iru`, running in parallel).

### 1. The Blast-radius section is STALE — `G_INV` is already gone

This bean says *"G_INV is exported at import, so every consumer of
pyhecke.gram is affected -- that is the 13 re-exporters + 13 consumers of
qou-cdh2"*. Measured today: `pyhecke.gram.G_INV` is **ABSENT**, and
`gram_inverse()` raises a clear `NotImplementedError` naming the
singularity. The deletion happened; the bean did not record it.

**The singularity itself is unchanged**, exactly as recorded:
det 3.998e-17, cond 4.94e16, eigenvalues −0.752702, ~0, +0.752702×3, +4.230339.

### 2. The DELETED function has an unguarded general-n successor — the live defect

`computations/pyhecke_n_generic.py::gram_inverse_n` did a bare
`np.linalg.inv(G)`. Its own docstring said it *"replaces 6×6 hardcoded
pn.gram_inverse"* — i.e. it is the generalisation of the very function this
bean had deleted for being unsafe, and **the guard did not come with it**.
Worse, the module header actively recommended migrating onto it
("Replace: ... gram_inverse / With: ... gram_inverse_n").

    n=3   dim 3   rank 2   corank 1   cond 2.54e16   max|G^-1| 5.03e16
    n=4   dim 5   rank 3   corank 2   cond 1.83e16   max|G^-1| 3.27e16

### 3. 🛑 A WARNING WOULD NOT HAVE BEEN ENOUGH — the residual check is deceptive

    n=3   ||G . G^-1 - I|| = 1.11e-16
    n=4   ||G . G^-1 - I|| = 0          <- EXACTLY zero

numpy raises nothing, and the entries are large enough that the product rounds
to the identity in float64. **A consumer validating `G @ G_inv ≈ I` is handed
a clean bill of health on a meaningless inverse.** There is no downstream check
that would notice, which is why the fix raises rather than warns.

### 4. The rank is the Temperley-Lieb structure, reached independently

rank = the number of partitions of n with **at most two rows** — n=3: 2 of 3
({(3),(2,1)}); n=4: 3 of 5 ({(4),(3,1),(2,2)}). That is `qou-8iru`'s
`y_λ = 0 for ≥3 rows` result, arriving here from the numerical rank of a
Gram rather than from the weights. Two independent routes to the same
structure.

### Shipped

- `gram_inverse_n` now raises, naming rank/corank/cond and pointing at the
  TL_n quotient. **No external callers** — verified before changing it, so the
  guard breaks nothing.
- The module no longer advertises an inverse that cannot exist; the migration
  recipe says so explicitly.
- `computations/qbeta/gram_inverse_n_singular_guard_probe.py`, 8/8, asserting
  all four facts above including the deceptive residual, so a future
  un-guarding is caught.

**Not done, deliberately:** the quotient build. That is `qou-8iru`.


## The uniqueness result closes off "maybe the weights are wrong" (from qou-uer7 / PR #5575)

Adding a finding rather than taking the bean — the repair decision stays yours.

PR #5575 proves, sorry-free, at convention D and every `n`:

- `ocneanuWeight q z_D` satisfies both Markov trace properties
  (`markov_conventionD`, `sum_dim_weight_eq_one`);
- **a Markov trace is determined by its parameter** (`markovTrace_unique`, generic `[CommRing K]`:
  any two families satisfying cyclicity + normalisation + Markov + tower-consistency agree);
- the instance exists, so `eq_wtrace_of_markov` says **every** Markov trace with parameter `z_D`
  *is* the Ocneanu-weighted seminormal trace.

**What that means here.** The singularity you measured is a property of *the* Markov trace at
`z_D`, not of a particular choice of weights — because at `z_D` there is no other choice. So
"try a different weight family and the form stops being singular" is **not** available as an
escape route, and the corank ladder (1, 10, 78) is intrinsic to the convention rather than to
`pyhecke.gram`'s basis or normalisation. That strengthens the case for the named repair —
quotient by the radical — over any hope of re-choosing weights.

**One conditional, stated because it is the only way this could fail to apply.** Uniqueness is
against four axioms: linearity, cyclicity `tr(xy) = tr(yx)`, normalisation `tr(1) = 1`, and
tower-consistency `tr_{n+1}(ι x) = tr_n x`, plus the Markov relation. If the form behind `G` is
built from something that drops one of those — a *non*-normalised functional, say — the inference
does not reach it. Worth one check against `gram.py` before quoting this.

Hypotheses on my side: `q ≠ 0`, `q² ≠ 1`, `q² + 1 ≠ 0`, `q²` not a root of unity. The proton pin
satisfies all four.


### The conditional on that inference is now DISCHARGED — measured, not assumed

I flagged one way the uniqueness inference could fail to reach your form: if `G` were built from
something that drops one of the four axioms (a non-normalised functional, say). Checked it rather
than leaving it as a to-do:

    _TR_M_FRAC = [1, z, z, z², z², 344379115289871/498227041000000]
    _Z_FRAC    = 1367631/2232100        # = q³/(q²+1) at q = 111/100 — convention D
    tr_m_mp()[0] = 1.0                   # 50 dps, at the real q₀

- **Normalisation holds exactly**: `tr(1) = 1` in the exact-rational path *and* at 50 dps.
- **Markov holds at the visible levels**: `tr(σ₀) = tr(σ₁) = z`, and `tr(σ₀σ₁) = z²` exactly
  (`1870414552161/4982270410000 = (1367631/2232100)²`), which is `tr(ι(σ₀)·σ₁) = z·tr₂(σ₀)`.

So the form behind `G` is a normalised Markov trace at `z_D`, and the inference applies: **the
singularity is a property of *the* Markov trace at that parameter, not of a weight choice.**
Re-choosing weights is not an escape route, and the radical quotient is the way.

Also noticed while looking, and reported to the AGENTS.md-currency branch (#5599) rather than
edited here: AGENTS.md lines 1545–1548 still name `pyhecke/gram.py:634` (`z_mp`) as *"the only
return-form C site left in the tree … registered and R10-waived"*. It is at line 645 and its
docstring says **convention D, MIGRATED 2026-08-16 (bean `qou-cds2`)** — this bean. The AGENTS.md
paragraph is stamped the same day, which is presumably how they crossed. The surrounding posture
("treat the remaining C surface as UNMEASURED") is unaffected, and I did not re-run the detector.

## Rust increment landed — PR #5625 (2026-08-24)

The Rust counterpart to #5592, additive at n = 3.

`gram.rs` gains `TL_BASIS_INDICES`, `gram_matrix_tl`, `gram_tl_inverse`,
`det_gram_tl`, `det_gram_tl_closed_form`. `gram_quotient_inverse`,
`gram_radical`, `gram_matrix_markov` and every consumer are UNTOUCHED —
nothing repointed, per this module's own header on why `gram_inverse` was
deleted rather than rebound.

**What n = 3 is, recorded so n >= 4 is not mis-scoped.** The TL quotient
form is the principal 5x5 submatrix of the full form, dropping
`e- = s0 s1 s0` — the longest element of S_3, whose permutation (3,2,1) is
the unique 321 pattern. Confirmed to 0.0 difference against `pyhecke.tl` in
exact Q(q) before the Rust was written. At n >= 4 the quotient is NOT
obtained by deleting one basis element, so this shortcut does not
generalise.

**A hazard checked rather than assumed.** Rust's `NF_BASIS` order and
Python's `tl_basis_words(3)` = `((), s1, s0, s0s1, s1s0)` swap positions 1
and 2. The matrices agree anyway because the form is invariant under exactly
that swap. Test `tl_gram_matches_python_at_q0` pins it entrywise; the doc
comment flags it as a coincidence not to carry forward.

`cargo test --lib` 206 passed (gram: 21, was 16).

### Still open on this bean

1. **General-n Rust TL form.** `gram.rs` is hard-coded at n = 3 throughout
   (`[[f64;6];6]`, six-word `NF_BASIS`). Matching Python's general-n
   `pyhecke.tl` is a NEW Rust module, not an extension of this file — a
   separate, larger increment.
2. **Consumer migration.** `gram.py::G_PINV` (module-import time),
   `gram.rs::gram_quotient_inverse`, `gram_inverse()`'s raise, and
   `confinement-operator-selection.py::_pg_safe_inverse` all still use the
   pseudoinverse. Deliberately out of scope in both #5592 and #5625:
   `G_PINV` is computed at import, so changing what it means is the
   documented failure mode. Needs its own PR with per-consumer adjudication.

## The general-n Rust module: DO NOT BUILD IT — no consumer (measured 2026-08-24)

The remaining item I listed after PR #5625 was "general-n Rust TL form", to
give `gram.rs` parity with Python's `pyhecke.tl`. I raised the objection
twice that it "buys nothing until something calls it" and did not check.
Checked now, and the objection holds:

  * `gram_inverse_n` — the general-n inverse, guarded in #5591 — has ZERO
    callers anywhere outside its own module and the probe written to test
    the guard.
  * `gram_matrix_n` at general n appears once outside its module, in a
    DOCSTRING comment in `per_atom_audit_witnesses.py` ("pn.gram_matrix_n(
    n=3A, q_0) -> diagonal Gram"). Not a call.
  * Nothing in `tools/hecke-engine/src/*.rs` asks for an n >= 4 Gram,
    Markov or quotient form.

So a Rust general-n port would be a second implementation of code nothing
runs. It is not blocked and not hard -- it is unwanted, which is a different
and better reason not to do it. Build it when a consumer exists, and let
that consumer define the interface.

Two things this also settles, worth recording so they are not re-derived:

  * The #5591 guard broke nothing, because nothing calls the function it
    guards. It is preventive, not load-bearing. That is the correct reading
    of it and slightly less impressive than it sounded when landed.
  * The n = 3 Rust form in #5625 IS used -- it is additive beside
    `gram_quotient_inverse`, which the SDP/confinement path exercises.


## 🛑 CURRENCY CORRECTION 2026-08-28 — four claims in this bean are STALE, and they propagated

This bean's body was used verbatim to brief a sub-agent on 2026-08-28. **Four of
its facts were wrong**, and the agent had to spend its first pass correcting them
before it could work. Recording them here so the next reader is not sent the same
way. Each verified independently against `origin/main`, not taken on report.

| this bean says | measured on `main` |
|---|---|
| `G_INV = np.linalg.inv(G)` runs at module import (8 mentions) | **`G_INV` DOES NOT EXIST** — deleted, not renamed. `tools/pyhecke/tests/test_gram_values.py:174` asserts `not hasattr(pyhecke_gram, "G_INV")`. The import-time export is **`G_PINV = np.linalg.pinv(G)` at line 432** (this bean says 429). |
| `‖G·G_INV − I‖ = 1.64` | **1.64 belongs to the DELETED `np.linalg.inv`.** `G_PINV`'s residual is `‖G·G_PINV − I‖_F = √corank = 1` — the rank-5 projector defect, which is **correct pseudoinverse behaviour**. Quoting 1.64 against `G_PINV` makes a working object look broken. |
| `qbeta_crossing_weight_hecke_probe.py:128` does an UNGUARDED `np.linalg.solve` (split as `qou-yof3`) | **Fixed 2026-08-23; `qou-yof3` is `completed`.** The live call is gone — the one remaining `np.linalg.solve` occurrence in that file is inside a **comment** recording the removal. Verified by reading the line, not by grep count. |
| "13 re-exporters + 13 consumers", "every consumer of `pyhecke.gram` is affected" | **Far smaller.** Most importers take only the scalars `gram.h` / `gram.z`. Grepped `G_PINV|RADICAL` corpus-wide: outside `pyhecke`'s own files/tests and `_deprecated/`, it is **one genuine consumer** (`computations/gram-matrix-dual.py`), **two re-export hubs** (`substrate/hecke_core.py`, `hecke_core_legacy.py`), **one generated mirror** (`qou-mass/.../hecke_core.py` — never hand-edit), **one comment-only** mention (`confinement-operator-selection.py`, which uses its own `_pg_safe_inverse`), and **two** files where `RADICAL` appears only in an output string. |

**Finding 1 of this bean was already corrected on 2026-08-23** (`gram.py` has zero
convention-C left; `z_mp` is convention D, migrated 2026-08-16). That correction
is above. The four here are additional.

### Why this matters beyond the four facts

A bean is a primary source for the next agent, and this one was quoted as fact
into a briefing without re-verification — by me. AGENTS.md already records that
*"a sibling's bean is not a primary source either"*, with a worked case. This is
a second instance, and the failure mode is identical: specific, recent, and
authoritative-looking content that had simply been overtaken.

**The live science in this bean is unaffected.** The convention-D singularity is
exact and structural (|det| exactly 0 at 30/60/120 dps; corank = n! − Catalan(n)
confirmed exactly at n=3,4,5 — PR #5531), and `quotient by the radical` remains
the correctly-aimed repair. Only the *infrastructure* facts had rotted.

Scope upgrade landed since: **PR #5894** gives `det G_TL(n)` in closed form at
n = 3, 4, 5 with every irreducible factor root-free on `(0,∞)` by exact Sturm
counting — so the quotient form is non-singular for **every real q > 0** at those
n, not merely non-singular over ℚ(q).

## 2026-08-30 (PR #6110) — the positive half is DONE

`computations/probes/gram_h3_quotient_nondegeneracy_probe.py`. What replaces `gramMatrix_det_ne_zero` under D:

    det( G_D | H_3/rad ) = -(q^4+1)(q^2-q+1)^4(q^2+q+1)^4 / (q^2+1)^10

in the complement basis e_0..e_4. Every factor is real-rootless, so the degree-20 numerator has **zero real roots** (sympy.real_roots, not sampling): the induced form is **nondegenerate for every real q**, strictly stronger than the q > 1 the substrate needs. So the D successor is the same strength as the C theorem, about the quotient instead of the whole algebra.

Determinant is NEGATIVE throughout (−0.16223009063 at proton), so the quotient form is nondegenerate and **INDEFINITE** — a D successor to the positive-definiteness reading must say `nondegenerate`, never `positive`.

Basis note: the VALUE is basis-dependent (changes by the square of a change-of-basis determinant); the NONVANISHING is not, and that is what replaces the theorem.

Remaining: Lean. Ready to formalise, but `GramMatrixH3Symbolic.lean` also carries the C entries, so it is the wider file migration (qou-zf9n), not a one-theorem edit.


## 2026-08-30 — the detector-class follow-on: re-measured, drained, and the class RECURS

The last open cds2 item was *"worth checking whether other committed witnesses
have crashing producers — that is a detector class the campaign does not
currently have."* The detector **does** exist (`producer_importability_audit`,
written for this bean 2026-08-19, "Reported, not fixed"). What was missing was
the drain — and a re-measurement, because the audit's own witness was stale.

### Re-measured on 2378 producers

|  | committed 2026-08-19 | now |
|---|---|---|
| UNIMPORTABLE | 113 | **36** |
| in-repo-wiring | 72 | 14 |
| other | 32 | 14 |
| optional-dep | 9 | 8 |
| | drained **93** | persistent **20**, NEW **16** |

**The drain was a side effect.** The largest class, `pyhecke` = 35, went away
because `_path_bridge` gained `tools/pyhecke/python` on **2026-08-24** — five
days after the audit — inside `cdb64587b8`, a commit about float64 in
`averaged_block_swap_binding`. Only one of the 93 (`qou-ti1n`, 10) was drained
by work aimed at this bean.

**Cuts both ways.** The unrefreshable population is a third of what was
recorded; but 93 producers became refreshable and *nothing has re-run them*.
They left the class this detector watches for the one `scriptHash` drift covers
— which only fires once someone runs them.

### The bootstrap-order defect RECURRED (13 instances)

`qou-0e1t` is correctly `completed` — its six are still fixed. A **disjoint
six** landed on **2026-08-30**, all in `computations/probes/`, all from the
coordination-weight / SU(4)-Casimir / body-order cluster. `path_bridge_
bootstrap_audit.py` detects all six and is correct; **nothing runs it**, so six
more landed within days of the last drain. A guard nobody invokes is
documentation — the same finding AGENTS.md records for `precision-gates.sh`
before it got a commit hook.

Seven more are the same defect under a different module name (`q_parameter` 3,
`substrate.*` 2, `_precision` 1, `canonical_braid_crossings` 1), which that
guard's pattern (`import _path_bridge`) structurally cannot see; three have the
bootstrap present but *later* in the file. All 13 fixed and verified standalone
under `env -u PYTHONPATH`.

### Two real payloads from re-running the frozen producers

**1. A layer straddle inside one witness (`deuteron_trefoil_qinvariant_closed_form`).**
Committed: `q0Anchor: proton`, `q0Value` = the proton pin, and
`inputs.z_markov = 0.612688050548890157…` — which is `z_D` at the **muon** pin
to 16 digits (proton gives `0.612688037146465252…`). **21.87 ppb**, exactly the
21.9 ppb this probe's own header predicts. The `qou-1c4y` migration
(2026-08-29) switched q0 to resolve proton and left four strings describing the
muon literal it deleted — *and the same edit made the producer unrunnable*, so
nothing ever exposed the contradiction it had just created. Verdict unaffected
(it turns on a 0.6904 % miss).

**2. A standing gate that was 100 % false-positive
(`gswz_program_convention_immunity`).** Committed witness GREEN; fresh run RED
at 4/7. **53 hits, 53 false, 0 real** — every one is prose *asserting* the
compliance being checked: a `q0AnchorReason` saying *"no pyhecke/Gram/Markov
import exists in the cone"*, twelve docstrings saying *"no z_C/z_D"*, and 39 of
39 probes flagged for `from qou_substrate.witness import WitnessBuilder` plus
`q0_anchor=False` — the latter a **declaration of anchor-freedom counted as
evidence against it**. The more carefully a probe documents its immunity, the
more certainly this gate flagged it. Its control was a substring test against a
literal and never touched the file scan. Fixed by blanking comments and string
literals before scanning (positions preserved, so spacing-sensitive tokens still
match), and the control now plants must-fire and must-stay-quiet text through
the real scan. 7/7; planting `import pyhecke` takes it to 5/7 exit 1.

Same defect and same fix as this PR's `trm5_zcubed` corpus scan flagging its own
fixtures. **Two instances in one PR: it is a class, not an accident.**



## 2026-09-03 (session tender-keller) — the last Lean item, claimed additively

Owner picked this lane ("1") to unblock the Q_beta L2 route; on re-reading the
live bean the science here is DONE (2026-08-19, 2026-08-30) and cds2 does NOT
block cds1 — cds1's terminus is upstream (alpha axiomatised, functional form must
change: qou-pdix / qou-n1dj). What remains on cds2 is the Lean for the positive
half, which the 2026-08-30 entry says is "ready to formalise" but deferred to
the wider file migration qou-zf9n. qou-zf9n's backing branch
claude/rag-document-ingestion-options-orasrw no longer exists on origin and the
bean has been idle since 2026-08-24 — so I am NOT taking over its rename item;
I am landing the determinant ADDITIVELY in a new file
QOU/Interactions/GramQuotientDetD.lean that imports GramMatrixH3Symbolic
unchanged: gramQuotientD := leading 5x5 principal minor of gramMatrixD (the
complement basis e_0..e_4, valid because gramRadicalD's last coordinate is 1),
det = -(q^4+1)(q^2-q+1)^4(q^2+q+1)^4/(q^2+1)^10 (the witness
gram-h3-quotient-nondegeneracy-probe), hence det ≠ 0 and det < 0 for EVERY real
q. That is the D successor to gramMatrix_det_ne_zero, stated about the quotient.



## 2026-09-03 — LANDED (PR #6476, commit 338d40f57c): the Lean for the positive half

QOU/Interactions/GramQuotientDetD.lean, additive. gramQuotientD :=
(gramMatrixD q).submatrix Fin.castSucc Fin.castSucc (derived, not re-typed);
gramQuotientD_det : det = -(q^4+1)(q^2-q+1)^4(q^2+q+1)^4/(q^2+1)^10;
gramQuotientD_det_neg / _det_ne_zero with NO hypothesis on q. Nine
declarations, lean-direct exit 0, axioms [propext, Classical.choice,
Quot.sound]; sympy cross-check parsed the 36 gramEntryD entries out of the
Lean source and matched the witness to 3.7e-31. The 2026-08-30 'Remaining:
Lean' item is closed; the gramMatrix→D rename (qou-zf9n) is still not done and
was deliberately not touched. TRAP found on the way: the shared QOU olean tree
(and the lake-cache branch it came from) is pre-convention-D for this file
(Jul 2 olean, zero gramRadicalD) — presence of an olean is not currency;
grep -c -a <declName> <olean> is the 1-second test. Independent skeptic pass
pending at the time of this note.


## 🛑 CURRENCY CORRECTION 2026-09-07 — the OPENING blocker is resolved, and this bean never recorded it

This bean's §"The state the ruling inherits" is what a reader meets first, and
it is stale on both of its load-bearing claims. Measured on `main`
`906f1f59bc`:

**1. `gram.py::z` does NOT stay C. The migration COMPLETED 2026-08-15.**
`tools/pyhecke/python/pyhecke/gram.py:68` now opens:

    │ TRACE CONVENTION D. The C → D migration COMPLETED here 2026-08-15. │

and its banner records that *"the two facts the exception rested on were
measured under `qou-w8zz` (PR #5025) and NEITHER SURVIVED."* There is no live
`G_INV = np.linalg.inv(G)` at import; line 75 speaks of it in the past tense.

**2. The registry no longer carries that entry, or any owner decision.**
`docs/coordination/trace-convention-registry.json`: `blocked_migrations` has
**one** entry and it is `computations/probes/markov_reduction_h3_to_h4_verify.py`,
not `gram.py::z`; **no** entry has `owner_decision_required: true`.

**And the resolution is a better result than the blocker.** The singularity is
not a precision artefact to be worked around — it is **exact**. `z_D` and `h`
are rational in `q`, so at rational `q` the whole Gram is rational and sympy
settles it: at `q = 11/10, 7/5, 13/7` → `det(G) = 0` EXACTLY, rank 5 of 6,
nullspace dimension exactly 1; convention C at the same `q` → rank 6, `det ≠ 0`.
The old banner's `det 3.998e-17` / `cond 4.9e16` was measuring this module's
float64 NF path, not the mathematics.

**Why this bean did not notice:** the work landed under a **sibling** bean
(`qou-w8zz`, PR #5025) and was recorded in `gram.py`'s banner. Grepping this
bean for `COMPLETED`, `NEITHER SURVIVED`, `qou-w8zz` or `5025` returns nothing
across all 866 lines and twelve update sections — including four written
*after* 2026-08-15.

**Bean stays OPEN, and is NOT wholly resolved.** Only the opening framing is.
Its live work continues — the Lean for the positive half landed 2026-09-03
(PR #6476, `338d40f57c`), and the detector-class follow-on §2026-08-30 records
that the class RECURS. What is retired is *"the ruling removes the convention
question, it does not remove the singularity — that is the whole content of this
bean"*, and with it the `priority: high` / *"highest-risk item in the plan"*
framing.

**An inference, marked as such rather than measured:** this bean records the
null direction as **the row-cap one**, and the D7 ruling of 2026-09-07 confines
convention D — hence the row cap — to the **decay/`Q_β` channel**, with
mass/binding on the full tower. If that identification holds, a mass/binding
consumer should not meet this singularity at all, because it should not be in D.
I have not verified the null direction against `transposeEquiv`, and the
row/column collision (`qou-cds1`) is exactly the trap that makes such an
identification easy to get backwards. Recorded as a question for whoever owns
the next tranche, not as a finding.

## 2026-09-08: canonical ledger for the convention-C excision family is qou-wgta (the P0 excision tracker; owner-ruling milestone qou-cdx1, S2 science blocker qou-cds2); see docs/audits/2026-09-08-l2-1ppq-research-program-gaps.md §6.3 item 2 / §7.3 C3. Nine trackers, previously linked only cds2↔8iru and htsi→t9r1, now all point there.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-08 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## 2026-09-13 — MEASURED: confinement-operator-selection's witness is still C/muon, and its own downgrade guard is why

Found while screening the raw-float64 drain queue (194 dirty fields, rank 15).
**Not drained — this bean and `qou-8iru` both name this producer, so it is out
of scope for an idle pass.** Recording the measurement so the next pass does not
re-derive it.

**The producer is already correct on both counts; only the witness is behind.**
Live: `q_parameter.Q = 1.1099785827513808` (proton), `pyhecke.gram.z =
0.6126880371464652` (convention D). The producer runs clean in **0.28 s** and
its own self-check passes (max |diff| 4.6e-5 against its hardcoded reference).

Committed witness vs a live in-memory run of the unmodified producer:

| field | committed | live | rel |
|---|---|---|---|
| `q0` | 1.1099785955541805 (**CODATA-2018 muon**) | 1.1099785827513808 (**proton**) | 1.15e-8 |
| `z` | 0.4993203340335982 (**convention C**) | 0.6126880371464652 (**D**) | **22.70 %** |
| `HA` | 0.20906032198987945 | 0.20906029879563937 | 1.11e-7 |
| `E_cross` | 0.10453016099493972 | 0.10453014939781968 | 1.11e-7 |
| `gram_det` | **-0.1892052530713217** | **3.998399968397726e-17** | — |

That `gram_det` is this bean's own `det 3.998e-17`, reproduced independently —
the committed witness is carrying the pre-singularity C value. `max|G_live -
G_comm| = 0.1722` (this bean's 0.172) and `max|Ginv_live - Ginv_comm| = 2.0965`.
The witness also predates the `gram_inverse_kind: "moore-penrose-pseudoinverse"`
field the producer now emits, so its `gram_inverse` (36 fields) is a true inverse
of a matrix that is exactly singular — the `qou-cnbm` failure mode, one producer
over and still live.

## The unblocker is `qou-lpio`, and neither bean says so

**The producer refuses to write, by design.** Re-running prints:

    Witness NOT written -- refusing a downgrade.
      the committed witness holds 12 key(s) this producer cannot emit:
        active_set, commitSha, dual_obj, dual_obj_status, duality_gap,
        duality_gap_status, engine, primal_obj, scriptFile, y0_star,
        y0_star_status, y_star
      (9 of those are None/STUB placeholders, 3 are real provenance.)

Those 9 STUB placeholders are exactly why `confinement-operator-selection` sits
on `qou-lpio`'s **five all-empty** null-dual list. So the two beans are coupled:
**`qou-lpio`'s "drop the names" option — which that bean already measured SAFE
(its drop-safety scan found nothing reading a dual field from this witness; the
three apparent hits read their duals from `lp-confinement-nf-forcing`) — is the
thing that would let this witness be refreshed to D at all.** Until then the
guard is correct to fire and the witness cannot self-heal.

`QOU_ALLOW_WITNESS_DOWNGRADE=1` overrides the guard, but that would silently
drop the 3 real provenance keys as well as the 9 stubs. Not done.

**Consumer count for whoever scopes the refresh: ~20 content blocks**, including
`appendix-mass-binding-algorithms/mba-step10-confinement-sdp`,
`nuclear-interactions/confinement-lp`, `confinement-operator-selection-proof`,
`predicted-spectra/meson-to-proton-via-borromean`, and the definition index.
Every one of them reads C/muon numbers today.



2026-11-15: moved under epic `qou-wxhi` (c_k ladder under convention D). Previous parent kept in history.


## Round 44 Update (2026-11-15 — Owner Ruling `Q-WXHI-2 = 1`, PR `litlfred/qou#8058`)

- **Ruling executed (`Q-WXHI-2 = 1`)**: Regenerated `computations/confinement-operator-selection.witness.json` via `computations/confinement-operator-selection.py` at canonical Convention D ($z_D = q_0^3/(q_0^2+1) = 0.6126880371464652$, Moore-Penrose pseudoinverse on $H_3/\text{rad}$ with `gram_det = -1.4583173593018384e-17`) and proton pin $q_0 = 1.1099785827513808$, stamped `q0Anchor: "proton"` + 50-digit `q0Value`, stripped the 9 null/STUB LP-dual keys (`qou-lpio`), and updated `confinement-operator-selection-table{1,2}-data.md` ($\operatorname{tr}_M(X) = 0.544/0.699/0.526/0.541/0.887/0.621$) and `confinement-operator-selection.ts`.
- **PR**: [`litlfred/qou#8058`](https://github.com/litlfred/qou/pull/8058) (`cc8046889bb857a933d60f20c74e29d4c8739d8a`). Status kept `in-progress` pending PR merge.

Closed via post-merge reconciliation: landed on origin/main in PR #8058 (54cc56151ab).
