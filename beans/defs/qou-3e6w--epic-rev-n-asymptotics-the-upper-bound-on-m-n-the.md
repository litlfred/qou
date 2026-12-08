---
# qou-3e6w
$schema: bean/1.0.0
title: 'EPIC: REV_n asymptotics — the upper bound on M_n (the deuteron-wall q-Borel gate)'
status: in-progress
type: epic
priority: low
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-10-10T07:01:20Z
updated_at: 2026-12-07T15:55:00Z
parent: qou-10v9
---

Arc-level container created 2026-10-10 on owner instruction ("reorganize this Arc within
the bean reorg").  Before this, the arc had **no epic** and was split across two levels
of the 2026-10-04 reorg:

| bean | was | what it is |
|---|---|---|
| `qou-hok7` | `parent: qou-v2om` (EPIC: low-isotope binding defect) | the arc's whole ledger, 1,967 lines, ~20 session appendices |
| `qou-0ie7` | `parent: qou-10v9` (PROGRAM root, directly) | one of the arc's open sub-problems |

Measured: `qou-10v9` carries **~70 direct task children** alongside 8 epics, and `qou-0ie7`
is one of them — so the reorg gave the arc two parents at two different depths and no
place of its own.  `qou-v2om`'s five fronts (F1 deuteron overshoot, F2 the n=3 term, F3
cluster substructure, F4 derive `R(q,x)`, F5 indexing) are all about `B_sym` and the
binding functional; this arc is about the **growth rate of a partition sum**, which gates
one of them rather than being one of them.  Hence a sibling epic, with the gate recorded
as a blocking edge rather than as containment.

## What the arc is

`qou-hok7` opened (2026-08-21) as *"the classical Borel transform is the wrong transform
for the deuteron wall; the substrate object `Z_n(q0)` is q-Gevrey"*.  Its open step was
the q-Borel–Laplace resummation.  Two things then happened, both recorded in that bean:

1. **The resummation was already run** and is a scope-(a) negative (correction of
   2026-09-07) — so the open item stopped being "run it".
2. The question narrowed to the one object the resummation needs and nobody has:
   **an upper bound on `M_n`** — equivalently, whether `REV_n` (the free energy over
   partition shapes: energy = excess hook length, entropy = shape multiplicity) is
   `O(√n)`.

So the arc's headline problem is a combinatorial-analysis bound, and everything since
2026-09-13 has been infrastructure for it.

## What is settled (cite, do not re-derive)

- **`REV_n`'s `Θ(√n)` coefficient is `A√2`**, where `e_∞ = A` is a k-free constant (#7294;
  an earlier verdict of mine in #7286 was withdrawn).
- **`e_∞` is a sum of three k-free pieces** (#7335):
  `e_∞ = max over (s_t, s_b) of [ Xblock(s_t) + Xrun(s_t+s_b) + Xbot(s_b) ]`, value
  `2.43929645512078402706542884314` at `(8,8)`.
- **Two of the three pieces are closed forms in `q₀`** (#7349).
- **Gap G2 is CLOSED** (#7349, merged `05eaebd6b2f`): the top edge's maximum is *certified*,
  not searched — concave relaxation + supergradient certificate, `B_cert = 2.25373556700090488296611`,
  slack `6.43e-12`, and every admissible block length covered, cutting the window `90 → 27`.
- **The `(ℓ,W)` reduction is TIGHT** (#7081), so it is *not* where the slack is.
- **The staircase leg is closed form and its asymptotic is an identity** (2026-09-13).
- **`ℓ` is padding, not a search dimension** (a caveat of mine, withdrawn 2026-09-13).

## What is open

Four items, now one bean each (see children).  The honest summary:

- The join still rests on **G1** (`Xbot(s) ≤ Xblock(s)`), which is **neither proved nor
  refuted**, and which **no enumeration can settle** — a capped maximum is a *lower* bound
  on its own supremum, so it can only refute.
- The arc's strategy is therefore to **remove G1 from the argument**, not prove it: the join
  needs a finite window, and separate certified caps on the two edges give the same cut.
- **`REV_n`'s sub-linearity is MEASURED to `n ≤ 44`, not proved.** That is the headline.
- The data **cannot yet distinguish `√n` from `n^{3/4}`** (2026-09-07).

## The gate this arc is for

`--blocking qou-v2om`: the deuteron leg of the low-isotope binding epic needs the q-Borel
resummation of `Z_n`, whose convergence needs the `M_n` bound.  Recorded as an edge so the
dependency survives either bean being re-parented again.

## Discipline carried into every child

Proton-pinned; `mpmath` end to end, no float64 (probes are **not** exempt); the arc's probes
**execute** `rev_e_infinity_edge_limit_probe.py`'s committed evaluator rather than re-deriving
it, splitting on an asserted banner rather than a line number, so the object under test is
*the* committed one.  Every "refuted" is scoped (a)/(b) with the invariant named.

**Do not close this epic, and do not close `qou-hok7`** — its subject is an open conjecture.

## Round 84 Progress (PR #8393)
- Branch: `feat/round84-colourdisc-fixedratio-comptrace-zeroslope-equidcap-43c1`
- Commit 1 (code + probe): `02a557115ca6d2779725ccfdca969ee6ef80dff4`
- Commit 2 (witness): `f21ac2e565e6a27158e92746366f1616c0d9fd98` (`scriptSha256 = 930736b7600cb1fb1ca87062021ff390088ea82549e2ac7bf6e2fad10cdf9749`)

## 2026-11-22: premise check (session_01Qmmkt8qREoAzcE1YKVx5nz)
The newest Round entries here cite a PR that is open and unmerged (#8393); its Lean is not on main 3c4c98fcc. Do not build on it until merged. Status unchanged.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: NEEDS-OWNER. The mathematics (REV_n = O(sqrt n), M_n upper bound) is anchor-free except eps_m at the proton q0, and uses no z, word or colour, so no ruling invalidates it. What is stale is its stated purpose, 'the deuteron-wall q-Borel gate' with blocking edge to qou-v2om: (1) the q-Borel-Laplace resummation of Z_n(q0) was already run and is a scope-(a) negative (best 2.745 % of B_D, reaching B_D only through the Borel singularity, a fit; recorded in qou-hok7, correction of 2026-09-07); an M_n bound can only certify that resummation, not enlarge it. (2) qou-v2om's body does not mention qou-hok7, qou-3e6w, REV_n or the wall; the edge exists only on this side. (3) v2om's current deuteron work is the log-bond B_sym route. So the arc gates nothing on the current derivation chain. Options for the owner: keep it as standalone combinatorics at low priority and drop the blocking edge (recommended); keep it as is; or park it with a reminder. Default if no answer: nothing changes. Open conjecture; not closed.


## 2026-11-22: owner decision (session_01Qmmkt8qREoAzcE1YKVx5nz)
Owner card choice "Keep as math, drop the link" (21:44Z) on "What should happen to the REV_n arc now that its gate purpose is stale?". Done: blocking edge to qou-v2om removed, priority set to low. The arc stays open as standalone combinatorics (REV_n = O(sqrt n) is an open conjecture; not closed). Reason recorded in the applicability note above: the q-Borel resummation it gated is already a scope-(a) negative.

## 2026-11-28: the kappa conjecture fails off the triangular numbers (session_01Qmmkt8qREoAzcE1YKVx5nz)

**Claim.** The conjecture `M_n = A√(2n+1/4) + κ + o(1)` with `κ = −10.72317` is false as a statement about ALL n. Along `n = T_k + 14` and `n = T_k + 21` the excess `e_n := M_n − A√(2n+1/4)` stays above κ by 2.1 and 2.7.

**Witness shapes (explicit, no search in the bound).** Gap sequence of the β-set, top to bottom, with a bulk of 2-gaps of any length:
- `3,3,2,3,2, 2^bulk, 1,2,2,1,2,1,2` gives n = T_k + 14, H − H_min(n) = 8;
- `3,3,2,3,2,2,3,2, 2^bulk, 2,2,2,1,2,2,1,2,1,2` gives n = T_k + 21, H − H_min(n) = 15.
For each family, `Ψ(λ) − L(H − H_min) − A(k+1/2)` (with `Ψ = Σ_c ε(h) − F(n)`) is independent of k to 15 digits at k = 109, 209, 409 and 115, 215, 415: **−8.61162632203045** and **−7.99685760615951**. Since `√(2n+1/4) − (k+1/2) → 0` at fixed offset, `liminf e_{T_k+14} ≥ −8.6116` and `liminf e_{T_k+21} ≥ −7.9969`, against κ = −10.7232.

**What it rests on.** H_min(n) = H(δ_k + r outer corners), proved by `diagonal_exchange` (#7731; see the 2026-10-11 entry above). ε at the proton pin q0 (one-term, `q_at(70)`). mpmath, 30 dps search and evaluation; the β-form evaluator agrees with a direct hook count to 2e-28 on the n = 449 member. Scratch code: `/mnt/project-files/qou-bean-drain/wave2/rev-kappa-probe/` (osc.py, ext.py, lim.py). Not yet a committed probe or witness.

**Scope.** This is a refutation by explicit construction of the conjunction "e_∞ = 2.4393 is the triangular limit AND e_n → κ for every n". At least one is false. Which one is open: either e_n has no limit (its limit points include κ_tri and ≥ −7.997), or the triangular maximum is larger than the e_∞ shape class found. Nothing is wrong with the proved two-sided bracket −21.955 ≤ e_n ≤ 85.366, and no physics number moves (this arc gates nothing since the 2026-11-22 ruling).

**Mechanism (reading, not proof).** At triangular n the e_∞ optimum carries an interior run (Xrun(16) = −1.49) to balance the two edge blocks' cell counts. Off the triangular numbers the extra r cells let the edge blocks sit with no run, and larger blocks become available as r grows. Local search at k = 20 and 30 shows the same hump inside each period (mid-period about 0.6 above the triangular value at those k), with the run visible in the r = 0 optimum and absent at r = 14.

**Next.** Find sup over r of the fixed-offset limits L(r) (local search at k = 40, 50 running), then decide whether to state the correct conjecture as a limit-point set. Bean stays open (13a).

## 2026-12-07 — applicability review after the q-Borel no-gos (thread "Close the resurgence and answered beans")

Note: the gate this epic serves (the deuteron-wall q-Borel resummation) is answered in the negative at both divisors (#12706, #12727; see `qou-hok7`). The REV_n asymptotics stay open as combinatorics, but they no longer gate a resummation. Status unchanged.

## 2026-12-07 — staffing census (thread "Staff every remaining open gap")
Census: the q-Borel gate is answered in the negative, so this is now pure combinatorics with no downstream row. Left unstaffed on purpose (low priority); revisit only if the owner asks.
