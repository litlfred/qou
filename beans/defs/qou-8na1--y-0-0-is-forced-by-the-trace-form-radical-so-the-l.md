---
# qou-8na1
$schema: bean/1.0.0
title: y_0* = 0 is forced by the trace-form radical, so the LP shadow price prices nothing
status: completed
type: task
priority: normal
created_at: 2026-08-16T13:18:20Z
updated_at: 2026-09-05T18:20:15Z
---


Split out of `qou/k4f8` (#5239), which established the fact. This bean carries
the **content** consequence, which is not a Lean question and needs an owner
decision.

## The fact

Exact in ℚ(q), 18/18 checks, no floating point —
`computations/operator_selection_lp_symbolic_qq.py`. For `H₃(q)`, `d = 6`:

- `t` is row 0 of `G`, structurally: `tⱼ = tr_M(bⱼ) = tr_M(b₀bⱼ) = G₀ⱼ`.
- `det G = 0` **identically**; rank 5; radical `v = (−q³, q², q², −q, −q, 1)`,
  the q-antisymmetriser.
- Pairing the dual equation with `v` gives `0 = ⟨t,v⟩ = y₀⟨𝟙,v⟩`, and
  `⟨𝟙,v⟩ = −(q−1)(q²−q+1)`. So **`y₀ = 0` for every dual-feasible `(y₀,s)` at
  every `q ≠ 1`** — no `s ≥ 0`, no symmetry, no primal feasibility needed.

Lean: `y_0_eq_zero_of_radical` in `operator_selection_lp.lean` (holds over any
commutative ring without zero divisors).

## Why it is a content problem

The dual objective is `n_target · y₀`. With `y₀ ≡ 0` the LP's optimal value is
`0` **for every `n_target`** — the quantity meant to price the net constraint
cannot respond to it. Consequences to adjudicate:

1. `a_K^{dual_ratio} = y₀*_atom / y₀*_free` is `0/0` symbolically.
   `aK_via_lp_dual_hecke_basis.py` guards `abs(u0) > 1e-12` and records
   `a_K^chi_active` as undefined when it trips. **The guard is firing on an
   identity, not on noise** — it is reporting the structure correctly while
   describing it as a numerical edge case.
2. The header of that script says the *previous* Wedderburn-block LP "gave
   degenerate duals (y_0^* = 0 for A ≥ 2)" and moved to the full Hecke basis
   to escape it. The full basis has the same property. `H₂` does **not**
   (`det G = (q⁴+q²+1)/(q²+1)² ≠ 0`), so this is an `H₃` fact, not a
   formulation artifact — the move could not have helped.
3. `prop:mass-coefficient-shadow-price` is the block that reads `y₀*` as a
   shadow price. That reading is what is in question, not the LP algebra.

## `qou/pin3` is NOT this — checked, and my guess was wrong

When this bean was filed I flagged `pin3` ("regeneration picks a DIFFERENT
optimal LP dual vertex") as plausibly the same degeneracy seen from the
numerics side. **It is not**, and the reasoning that suggested it does not
transfer. Checked in `computations/alpha_5_lp_dual_crystal_closed_form.py`:

`alpha_5_lp_dual_crystal.py` builds `G = diag(|weight_λ|)` — a *diagonal*
matrix, not a trace form — and its `t` is `q`-content of shapes, unrelated to
`G`. Neither hypothesis of `y_0_eq_zero_of_radical` holds there: no weight is
zero (min `|w|` = 2.2e-06), so there is **no radical at all**, and `t` is not
a row of `G`, so `⟨t,v⟩ = 0` would fail even if there were one.

That LP is in fact solvable in closed form — `x* = n_target·e_argmin(t)`,
`y₀* = min_j t_j`, `s*_j = (t_j − min t)/|w_j|` — verified against every field
of every stratum of the committed witness. Its dual optimum is a **unique
point**, so `pin3`'s own "different vertex" diagnosis is wrong too. The real
cause there is that `s*` divides by `|w| ~ 1e-06`, amplifying a
solver-tolerance error in `y₀*` by ~1e+05. Written up in `pin3`.

Keep the two separate. The only thing they share is the word "degenerate".

## Not claimed here

That the physics is wrong. The LP may simply be the wrong instrument for the
attribution it is being asked to make, or `n_target` may need to enter
somewhere other than the net constraint. Deciding that is the owner's, not a
mechanical check's.

## Next

- [ ] Owner decision on `prop:mass-coefficient-shadow-price`
- [x] Check `qou/pin3` against this — **different**, see above
- [ ] Re-read the `a_K` extraction chain for other divisions by `y₀*`

---

## 2026-08-21 — confirmed against the corpus's own committed numerics

The ℚ(q) analysis above was symbolic. `computations/a-K-via-lp-dual-hecke-basis.witness.json`
is the committed f64 solve of the same LP, and it agrees **exactly**, for both
atoms:

| predicted in ℚ(q) | witness (proton and neutron) |
|---|---|
| `y₀* = 0`, forced by the radical | `y0_star = -0.0` |
| `s = e₀`, the unique non-negative certificate for `q > 0` | `y_star = [1.0, 0, 0, 0, 0, 0]` |
| optimal value `n_target · y₀* = 0` | `primal_obj ≈ -5e-11`, `dual_obj = 0.0` |
| — | `chi_y_sum = 1.0`, `sc_y_sum = 0.0` |

So this is not a symbolic curiosity that numerics might contradict. The numerics
already showed it and were read as a solver artifact.

### The sharper consequence for `prop:mass-coefficient-shadow-price`

Re-reading the block: it claims `c_λ = y_λ* · m_e`, where `y_λ*` is the dual of
the **Frobenius** constraint on Wedderburn block `λ` — *not* the net-constraint
dual `y₀*`. My earlier note conflated the two, which understated the problem.

`y_star = e₀` says **every Frobenius shadow price except index 0 is exactly
zero**, and index 0 is `𝟙`, the identity element — not a partition block at all.
So if mass coefficients are Frobenius shadow prices, then on this LP **all but
one coefficient is zero**. That is a stronger and more direct contradiction of
the block than the `y₀* = 0` observation, and it does not depend on the
NF-index → Wedderburn-block assignment being exact (the script's own comment
calls that assignment "approximate").

### A tension worth flagging, not resolving

`x_star[0] = -1000000.0` in the witness — exactly `-M_bound`. **The box binds at
the solver's optimum.** Bean `qou/0tjt` concluded the box is non-binding at `x*`,
and `operator_selection_lp.lean` drops the box on that basis.

Both can be true without contradiction: the optimal face here is large (I showed
the radical direction `x* = c·v` is also optimal, with every Frobenius constraint
tight and the box slack), so the LP has many optima and the solver landed on a
box vertex while `0tjt` reasoned about a different one. The *value* and the
*duals* — which are what the content claims rest on — agree either way. But
"the box is non-binding at x*" is true of a particular `x*`, not of the LP, and
the Lean's justification for dropping the box should say so.

## Next

- [ ] **Owner ruling** on `prop:mass-coefficient-shadow-price`, now with the
      numerics confirming the symbolics. The options are unchanged — retract /
      restate, move the extraction off the LP, or change where `n_target`
      enters — but the evidence is no longer contestable as a precision artifact.
- [ ] Re-word the box justification in `operator_selection_lp.lean` and in
      `qou/0tjt`: non-binding **at the radical optimum**, not at every optimum.
- [ ] Re-read the `a_K` chain for other divisions by `y₀*` or by a `y_λ*` that
      is now known to be zero.

---

## 2026-08-22 — box justification re-worded, and the `a_K` chain re-read

Both mechanical follow-ups done. The owner ruling is now the only item left.

### The box: the old reason was wrong, and so was the replacement I expected

`IsFeasible` in `operator_selection_lp.lean` said the box was "absorbed into
the existence of a large `M`" and called the other two "the two binding
constraints". The witness contradicts that — `x*₀ = -1000000.0 = -M` exactly,
both atoms — so the box **is** active at the solver's optimum.

But "non-binding at the radical optimum" is not the right replacement either.
Dropping the box is sound for a reason that does not depend on where the
optimum sits:

1. **The drop only enlarges `IsFeasible`.** Every theorem in the file is
   either "`x*` satisfies these two constraints" (unaffected) or "optimal
   among all feasible points" / a lower bound over all feasible points, which
   admitting more points *strengthens*. Nothing here can be true of the
   relaxation and false of the box.
2. **The certificate, not the box, bounds the program.**
   `dual_bound_le_objective` uses the net constraint, Frobenius positivity and
   `s ≥ 0`, nothing else. The box exists in the narrative to make the
   polyhedron bounded; the dual bound already does that.

### What `0tjt` should have said

`0tjt` closed on "the paper says the multipliers vanish at the optimum, which
makes the `≤` tight". That is right, and it is **not** the same as "the box is
non-binding". At the witness optimum the box at index 0 is *active* with a
*zero multiplier*:

    μⱼ = tⱼ - y₀ - Σᵢ Gⱼᵢ yᵢ = tⱼ - Gⱼ₀ = 0    for every j,

since `y = e₀`, `y₀ = 0`, `t` is row 0 of `G`, and `G` is symmetric. Primal
degeneracy at a box vertex. The multipliers vanish for the structural reason
`t = G₀·`, **not** because `M` was chosen large — which is what the paper's
"driven to zero for large `M`" asserts. Same conclusion, different mechanism,
and the paper's stated mechanism is not the operative one.

`0tjt` also closed saying no witness pins the concrete `x*`, `y₀*`, `t`, `G`,
`M`. `a-K-via-lp-dual-hecke-basis.witness.json` does, and did at the time.

### The `a_K` chain: no unguarded division exists

Four divisions by a dual in the corpus, **all four guarded**:

| script | expression | guard |
|---|---|---|
| `aK_via_lp_dual_full.py:198` | `1 + chirality_dual_sum / abs(u0_star)` | `abs(u0_star) <= 1e-12` → `None` |
| `aK_via_lp_dual_hecke_basis.py:191` | `1 + chi_y_sum / abs(u0)` | `abs(u0) > 1e-12` → else `None` |
| `probes/ak_lp_dual_quotient_probe.py:189` | `1 + chir / abs(y0)` | `abs(y0) > 1e-12` → else `None` |
| `aK_via_lp_dual.py:185` | `1 + chi_contrib / abs_tr_M` | divides by the **trace**, not a dual |

Nothing divides by a `y_λ*`. So the "other divisions by a zero dual" this bean
went looking for **do not exist**. Two things turned up instead.

### (a) `aK_via_lp_dual.py` calls Plancherel weights shadow prices

Its header says a_K is "the **chirality-active dual sum** of the
operator-selection LP per `prop:mass-coefficient-shadow-price`", and its `y_λ`
come from `load_chi_cache` — `chi-proton-h3-at-q0-50dps.witness.json`, whose
own description is *"χ^λ_q(β_atomic) per partition, evaluated at q_0 via the
Hoefsmit seminormal basis"*. Those are **Markov-trace Plancherel weights**, not
LP duals. Checked, not inferred:

    y_[3]·χ^[3] + y_[2,1]·χ^[2,1] + y_[1,1,1]·χ^[1,1,1]
      = 0.505404·1.382494 + 0.247298·1.807703 + 0·(-0.739224)
      = 1.14575969…  =  tr_M_at_q0 ,

exactly the trace decomposition `tr_M(β) = Σ_λ y_λ χ^λ(β)`. The script's own
wiring note concedes it: *"the emitted witness has the LP-dual required fields
… even though the 'primal' is a direct decomposition rather than an LP solve"*,
and `y0_star` / `y_star` are emitted as **strings pointing at other fields**.

The consequence is a reading hazard. The three scripts look like a progression
— B.1a → B.1a-rev.4 → B.1a-rev.5 — in which the later, more rigorous LP solves
return `None` while the first returns finite numbers. The truth is the reverse:
only the later two compute what `prop:mass-coefficient-shadow-price` defines,
and they report it degenerate. The first computes a different quantity that
happens to be well-defined.

Also worth noting inside the Plancherel reading: `y_[1,1,1] = 0` **exactly**.
`Λ^chi = {[3], [1,1,1]}`, so `a_K^{D-sc}` and `a_K^{D-chi}` are one-term sums
presented as sums over the chirality-active set — and the vanishing term is the
sign block, the same q-antisymmetriser that spans the trace-form radical, seen
from the Plancherel side.

### (b) `y₀* = 0` is in **13** committed witnesses, not 2

Swept every `*.witness.json` for a `y0_star` field (`max|y₀*| ≤ 1e-12`):

```
confinement-lp                              lp-duality-check
a-K-via-lp-dual-full                        a-K-via-lp-dual-hecke-basis
all-nuclides-sdp-admissibility              co-bond-order-active-set
he3-pairknot-composite-lp                   molecular-frobenius-lp
pn-alpha-lp-dual                            frobenius-repose
qbeta-confinement-sdp-offset-homogeneity    qbeta-c3-barodd-binding-sdp-dual
qbeta-symbolic-sdp-strict-complementarity   wedderburn-pair-volumes
```

**Not claimed: that all fourteen share this bean's mechanism.** Nine of the
eleven producing scripts build a trace-form/Gram object, which is where the
mechanism lives; `all_nuclides_sdp_admissibility` and `co_bond_order_active_set`
mention neither, so at least two zero duals have a different cause. Whether
each of the nine satisfies `y_0_eq_zero_of_radical`'s actual hypotheses
(`Gv = 0`, `⟨t,v⟩ = 0`, `Σvⱼ ≠ 0`) is a per-script check I have **not** run —
`pin3` is the standing reminder that a shared symptom is not a shared cause.

The useful control: `rho-k-h3a-lp-dual` reports `y₀* = 8.671`. It is a real
`scipy.linprog` solve over a Wedderburn refinement with a Plancherel or
Frobenius cost — trace-adjacent and **not** degenerate. So this is not "every
LP in the corpus".

### The guard threshold sits below where the degeneracy lands

All four guards test `1e-12`. Two committed witnesses report a net-constraint
dual in the band `1e-12 < |y₀*| < 1e-7`:

- `borromean-axial-coupling` — `1.076e-10`
- `habiro-correction-shadow-price-test` — `5.949e-08` (and
  `nucleus-real-sdp-he4`, `5.933e-08`)

Neither divides by it today, so nothing is wrong now. But a guard at `1e-12`
would pass on `1.08e-10` and return a quotient inflated by ~1e10 with no
signal. The guard is calibrated to floating-point zero, not to the scale at
which these solves actually report a vanishing dual.

## Next

- [ ] **Owner ruling** on `prop:mass-coefficient-shadow-price` — the only item
      left on this bean.
- [x] Re-word the box justification in `operator_selection_lp.lean` and `0tjt`
- [x] Re-read the `a_K` chain for other divisions by a zero dual — none exist

---

## 2026-08-22 — CORRECTION to the "sharper consequence" of 2026-08-21

That section overstated the case against `prop:mass-coefficient-shadow-price`,
and re-reading the `a_K` chain is what caught it. **I had the wrong LP.**

It said:

> `y_star = e₀` says **every Frobenius shadow price except index 0 is exactly
> zero**, and index 0 is `𝟙`, the identity element — not a partition block at
> all. So if mass coefficients are Frobenius shadow prices, then on this LP
> **all but one coefficient is zero**.

`y_star = e₀` is from `a-K-via-lp-dual-hecke-basis`, which solves over the
**NF basis of `H₃`** — six basis *elements*. The block indexes its coefficients
by **partition** `λ ⊢ k`. Those are different index sets, and the inference
across them does not go through.

The LP whose duals *are* per-partition is `a-K-via-lp-dual-full`
(`aK_via_lp_dual_full.py`, which emits `u_lambda_star = result.y_star[i]`
alongside each partition). Its committed duals for the proton, `H₃`:

| λ | `y*_λ` | active |
|---|---|---|
| `[3]` | **1.0** | yes |
| `[2,1]` | **1.0** | yes |
| `[1,1,1]` | 0.0 | no |

`active_set = [0, 1]`. **Two of three are nonzero**, not one of six. So
`c_λ = y_λ* · m_e` is *not* contradicted at `H₃` by the committed numerics, and
the factorisation `uStar λ = C_λ · S_λ` is satisfiable with `S_λ` a unit for
both nonzero blocks — which is what `coefficient_nuclear_independent` needs.

And the one zero has a **stated, different cause**. The script's own status
string says so:

> "under convention D the `l(lambda) >= 3` blocks vanish identically, so this
> LP needs re-posing on the two-row quotient"

`[1,1,1]` has three rows. Its Plancherel weight in the chi-cache is `0.0`
exactly for the same convention reason, so `C_[1,1,1] = w̃·h/2 = 0` makes
`uStar = C·S = 0` **consistent** rather than contradictory. That is a
convention artefact worth its own scrutiny; it is not the trace-form radical.

### What survives unchanged

- `y₀* = 0` in **both** LPs, forced by the radical, exact in ℚ(q). Stands.
- The dual objective `n_target · y₀*` is therefore `0` for every `n_target`, so
  the *net-constraint* shadow price prices nothing. Stands — and it is the
  claim this bean's title makes.
- Every `a_K` extraction that **divides** by `y₀*` is undefined:
  `a_K^{dual_ratio}`, `a_K^{chi-active}`. Both scripts return `None` and say
  why. Stands.

### What the owner ruling is actually about, then

Narrower than the 2026-08-21 note implied, and still real: the block ties mass
coefficients to **Frobenius** shadow prices, and those look fine at `H₃`. What
does not work is the surrounding *extraction machinery*, which routes `a_K`
through the **net-constraint** dual — and that one is identically zero. So the
question is not "are the coefficients zero" (they are not) but "can `a_K` be
recovered from this LP at all", and the answer from both committed solves is
no, by a structural identity rather than by numerical noise.

The `[1,1,1]`-vanishes-under-convention-D note is a second, independent thread:
if `ℓ(λ) ≥ 3` blocks vanish identically, an `H₃` LP over three partitions is
really an LP over two, and the script says it "needs re-posing on the two-row
quotient". Nobody has re-posed it.

Recorded on the block as a `caveat` authorNote. `validation` left at
`validated`: the Lean is a §3b conditional carrier
(`MassCoefficientShadowPrice.factor` is a *hypothesis*), its three theorems are
sorry-free consequences, and nothing above shows the class uninhabited.

## 2026-08-22 (second) — lead with the identity, not the radical

`qou/augu` tested the fourteen zero-dual witnesses against
`y_0_eq_zero_of_radical`'s actual hypotheses. The radical is **not** the
operative one, and this bean's framing sent that search the wrong way.

`y₀ = 0` being *attained*, with optimal value 0, needs only `t = G e₀` — the
cost vector is a Gram row because the basis contains the identity. Then
`(0, e₀)` is dual-feasible with objective 0, and `Σⱼtⱼxⱼ = (Gx)₀ ≥ 0` is one of
the constraints. `k4f8` says this and has the Lean lemma
(`dualCertificateExists_of_cost_eq_gram_row`, hypothesis `ht` alone).

`y_0_eq_zero_of_radical` proves something strictly stronger — that `y₀ = 0` is
**forced** for every dual-feasible pair — and that *does* need the radical. It
is the uniqueness refinement, not the cause.

The discriminating datum: `frobenius-repose` reports `gram_rank = 6`,
`gram_invertible = true`, **and** `y* = e₀`. An invertible Gram with the same
certificate. Twelve of fourteen witnesses show `e₀` (14 of the 57 witnesses
carrying a numeric `y0_star` report it zero; the count was filed as 13 and
corrected in `augu`).

This bean's title stays accurate for `H₃` — `y₀* = 0` *is* forced there by the
radical. But anyone reading it as the explanation of a zero dual elsewhere will
go looking for a radical that need not exist.

## 2026-09-05 — the content decision was taken (O2 + O3'), and the reading it
## produced was WRONG and is corrected

Owner picked **O2** (fix the documentation) and **O3'** (re-pose the program on
the radical quotient) from
`docs/proposals/2026-09-05-operator-selection-objective-replacement.md`.  Both
landed.  Three PRs, and the second corrects the first.

**#6752 — O2 + O3'.**  Six documentation sites said the shadow price is what
the operator-selection LP assigns; it is not, and `lp_shadow_price` is a closed
form (`y_λ = w_λ/d_λ − 1/[k]_q!`) that solves no program.  Corrected in
`prop:mass-coefficient-shadow-price`, `knot-operator-energy`,
`unified-iterative-correction.lean` (docstring only, body byte-identical) and
three sites in `hecke_core_legacy.py`.  No number moved.  O3' itself: Lean
`BlockSDPNondegeneracy.lean`, 5 declarations sorry-free; compute 5/5 with
`y_0*` **nonzero on every row** (0.4470 / 0.4206 / 0.0643 / 0.0165 / 0.0288 /
0.0047) where the full NF-indexed LP has `y_0* ~ 1e-47`.  **That repair is
real and stands** — it is the defect this bean was filed for.

Also corrected there: §3.1 of the proposal claimed "there is no
partition-indexed LP anywhere in the corpus".  False —
`computations/aK_via_lp_dual_full.py` poses exactly that (`len(y_star)` =
3/11/30 at n = 3/6/9 = `p(n)`), and lines 231-258 of it had **already** said
the LP needs re-posing on the two-row quotient.  Cause: I surveyed `content/`
and skipped corpus-grep paths 3 (`computations/`) and 6 (`.beans/`).  O3' is
recorded as S7, i.e. as prior art, not as new.

**#6841 — the reading of the selection is REFUTED.**  #6752 read the O3'
optimum's support as "which Wedderburn blocks the bound state actually
saturates" — the corpus's own physical framing.  It does not mean that.  The
objective factors `t_λ = w_λ · χ^λ(W_atom)` into an atom-INDEPENDENT weight and
an atom-dependent character, and measured over all six committed rows
`argmin(t) == argmin(w)` **every time**: the character never moves the
selection.  Corroborated directly — the witness holds two atoms at n = 3 and
two at n = 9, and same n gives the **same block** with a **different price**.
So the price is atom-dependent and the block is not; at fixed n every bound
state gets the same block.

My first explanation for that was **spread dominance** and this probe
**refutes it**: chi-spread *exceeds* w-spread at n = 9 (6.448× and 6.712×
against 5.915×) and the argmin is unmoved anyway.

**#6847 — the mechanism, measured.**  `w` and `χ` are systematically
**anti-correlated**.  Concordant pairs per row: 0/1, 0/1, 1/6, 2/10, 1/10,
5/21 — aggregate **9/49 = 18 %** against 24.5 expected.  Exact
distribution-free tail (enumerate `k!`, `k ≤ 7`, returned as a `Fraction`):
one row per distinct n, least extreme within each group, **343/518400 ≈
6.6e-4**.  The all-six product 343/24883200 ≈ 1.4e-5 is recorded beside it as
the anti-conservative figure, since rows 0/1 and 3/4 share an n and two atoms'
characters there are plausibly correlated.

Consequence: the product is **flattened** relative to `w` on every row
(t-spread < w-spread, 1.26×–1.93×), never amplified — a large character lands
preferentially on a small weight and partly cancels it.  So chi-spread
exceeding w-spread cannot overturn the argmin: `χ` is a partial cancellation of
the very ordering it would have to reverse, not an independent perturbation.
The cancellation is **incomplete** (t-spread 1.35×–10.2×), so `w`'s ordering
survives into `t` — which is why the selection is stable rather than noise.
`|t| = w·|χ|` is checked in-probe at 3.9e-50 relative, not assumed.

**Still open:** *why* the anti-correlation holds — measured over six rows and
four n, not derived.  Structural property of the Markov weight against the
Hecke character, or an artifact of which partitions survive the radical
quotient?  Not settled.

**Not done, and a separate decision:** wiring O3' into `hecke_core_legacy`.
It recomputes every binding number in the corpus, so it is its own change with
its own gate — not a follow-on to these three.


## ✅ RESOLVED 2026-09-05 by owner ruling — the block now says it (checked, not assumed)

This bean asks for a content adjudication of `prop:mass-coefficient-shadow-price`,
whose reading of `y₀*` as a shadow price the `y₀ ≡ 0` identity kills. The
adjudication happened **today**, in `1b26c6d28d` — *"O2 (owner ruling): say WHICH
program, and stop calling `1/[k]_q!` an LP dual"* — and the block carries it:

- line 19: *"and by strong duality $y_0^\ast = 0$. Any quantity recovered by
  dividing by $y_0^\ast$ is undefined"*
- line 36: *"…and it is not $y_0^\ast$, which is $0$."*

So consequence 3 (the shadow-price reading) is settled and disclosed in the
block itself, and consequence 1 (`a_K^{dual_ratio}` as `0/0`) follows from it —
the guard in `aK_via_lp_dual_hecke_basis.py` is correct to fire, and the block
now says why it is an identity rather than noise. Consequence 2 is a historical
note about a formulation move that could not have helped; nothing to decide.

The fact itself (exact in ℚ(q), 18/18, plus `y_0_eq_zero_of_radical` in Lean)
is unchanged and remains this bean's durable contribution.

Nothing left to adjudicate. Closing.
## 2026-09-05 (second) — the mechanism reduces to the CONTENT SUM, and my own
## reduction carried a tie defect

Two further findings, the second correcting the first.

**The reduction (#6847, merged `620794f52b`).**  `w` is a strictly increasing
function of the content sum `c(lambda)` — **49/49 pairs, every pair on every
row, zero ties**.  So ordering the survivors by `w` IS ordering them by
`c(lambda)`, and

    conc(w, |chi|)  ==  conc(c(lambda), |chi|)

**identically** row by row: `0,0,1,2,1,5` against `0,0,1,2,1,5`.  The
anti-correlation is therefore not a fact about the Markov weight at all — it is
content-vs-character, with `w` wearing it as a monotone reparametrisation.  Note
`w` is NOT simply `q^c`: the residual `w·q^-c` is unimodal and moves 12.9x across
n=12, so the `q^c` factor dominates a non-monotone correction.

**The tie defect, mine, in that same PR.**  `concordant()` returned
`(concordant, ALL pairs)`, so a pair TIED in one variable landed in the
denominator and never the numerator — silently read as discordant.  There is
exactly **one** tie in the whole sample, in `dim`: at n = 6, `[5,1]` and `[3,3]`
both have `f^lambda = 5`.  It sits in precisely the row #6847 then reported as
the anomaly.  Corrected:

    dim -> |chi|     43/49 = 87.8 %   ->   43/48 = 89.6 %
    c(lambda) -> dim  6/49 = 12.2 %   ->    6/48 = 12.5 %
    row 2 (n=6)        3/6 = 50 %     ->     3/5 = 60 %

So #6847's "n = 6 is UNCORRELATED there" is **wrong** — it is weakly positive,
and n=6 is not an anomaly at all, just the weakest row on five pairs.  Per row
the link runs 1/1, 1/1, 3/5, 9/10, 10/10, 19/21: never anti-correlated anywhere.

**What the defect did NOT touch, and why that was not luck.**  The two EXACT
claims involve only `c(lambda)`, `w` and `|chi|` — all three tie-free on every
row.  Only the two REPORTED-not-asserted `dim` ratios moved.  #6847 deliberately
asserted just the exact links and reported the rest as measurements, and that is
the reason a sampling defect could land without invalidating a claim.
Tie-freeness of `c(lambda)`/`w`/`|chi|` is **now asserted**, which is the guard
that would have caught this.

**SETTLED NEGATIVELY: the dim -> |chi| link is STATISTICAL, not structural.**
#6847 left open whether it is exact-with-a-degenerate-case or only statistical.
The corpus already contained the answer: rows 3 and 4 are two atoms at n = 9 with
the **identical dimension multiset** {1, 8, 27, 42, 48}, and they disagree —

    row 4  |chi| = 2.394, 6.568, 7.569, 7.697, 16.067   monotone in dim, 10/10
    row 3  |chi| = 1.577, 3.741, 3.191, 4.425, 10.169   [7,2] out of order, 9/10

A partition-only law cannot return two answers for the same partitions, so there
is **no exact structural statement of this link to be found**.  Asserted.

The five discordant pairs sit on just three partitions — `[4,2]` at n=6 (two),
`[7,2]` at n=9 (one), `[7,5]` at n=12 (two) — each the LARGER-dimension member
carrying an out-of-order character.  Not a near-zero and not a sign flip: every
character in every row is positive, and `[7,2]`'s 3.191 sits mid-range in a row
spanning 1.577 to 10.169.

**Now open, and it is a smaller question than before:** WHY those three
partitions carry an out-of-order character for those atoms and not for others.
Five identified pairs on three named partitions — not a percentage, and n=6 is
no longer part of it.

## 2026-09-05 (third) — the selection MARGIN is thin, which weakens the
## atom-independence headline

Two more measurements.  The second matters more than anything above it.

**REFUTED, so nobody re-runs it: the q-dimension is not the missing notion.**
The obvious repair for the imperfect `dim -> |chi|` link is that `f^lambda` is
the CLASSICAL dimension while a Hecke character's natural size is the
q-dimension.  Measured at the proton `q_0` by the q-hook-length formula:

    f^lambda                                43/48 = 89.6 %
    dim_q, [m] = (q^m - 1)/(q - 1)          43/49 = 87.8 %
    dim_q, [m] = (q^(m/2) - q^(-m/2))/...   44/49 = 89.8 %
    q^c(lambda)                              9/49 = 18.4 %   (the anti-correlation)
    f^lambda * q^c(lambda)                  39/49 = 79.6 %

None is perfect; the symmetric q-dimension's 44/49 is within one pair of
`f^lambda`'s 43/48, i.e. noise on this sample.  The only thing q-dimensions buy
is breaking the n=6 tie.

**🛑 THE MARGIN, and it weakens my own headline.**  The right question was never
whether the argmin held in six rows — it did — but by how much.  Since `t` is
linear in `chi`, the factor by which `chi` at the argmin must grow to lose the
selection is exactly `t(runner-up)/t(argmin)`:

    row  n    argmin  runner-up   margin   w ratio   chi ratio   row's chi-spread
      0  3    [2,1]        [3]    1.563x    2.044      0.765          1.308x
      1  3    [2,1]        [3]    1.348x    2.044      0.660          1.516x
      2  6    [3,3]      [4,2]    1.199x    3.044      0.394          2.724x
      3  9    [5,4]        [9]    2.108x    5.915      0.356          6.448x
      4  9    [5,4]        [9]    1.840x    5.915      0.311          6.712x
      5 12    [6,6]       [12]    2.049x   17.338      0.118         12.508x

The weight gap is large (2.0x–17.3x) and the character anti-correlation eats
almost all of it (0.77x down to 0.12x), leaving **1.2x–2.1x**.  In **five of six
rows the margin is smaller than that row's own character spread** — at n = 12, a
margin of 2.05x against characters already spanning 12.5x.

So a flip needs **no outlier**: an ordinary 1.2x–2.1x ratio between two
particular partitions would do it.  `argmin(t) == argmin(w)` in 6/6 is a
**measurement**, not a structural law with room to spare, and must not be quoted
as one.  An earlier version of the probe called the selection "stable rather
than noise" — too strong, and corrected in place.

**Where a flip would come from.**  At n = 6 the runner-up **is** `[4,2]`, the
discordant partition — and that row carries the smallest margin in the sample
(1.199x).  That co-occurrence is **1 of 6 rows** and is not evidence on its own;
it is the thing to check next.  Recorded in the witness as
`selection_margin[].runner_is_discordant` rather than left as a null field.

**Open, unchanged in substance but now with a reason to care:** why those three
partitions carry an out-of-order character for those atoms.  The margin is what
makes it a live question rather than an academic one — the discordant partitions
are exactly where a character runs against the weight ordering, and the ordering
only survives by 1.2x–2.1x.

## 2026-09-05 (fourth) — two more candidate explanations refuted, and a caution
## that outlives both

Chasing WHY `[4,2]` (n=6), `[7,2]` (n=9) and `[7,5]` (n=12) invert.  The clean
structural story would be `|chi| = dim x (slowly varying factor)`, i.e. the
NORMALISED character `|chi|/dim` roughly constant or at least monotone.  It is
neither.

    row  n    max |chi|/dim         min |chi|/dim          range
      0  3    1.382  at   [3]       0.9039  at  [2,1]      1.53x
      1  3    1.122  at   [3]       0.8504  at  [2,1]      1.32x
      2  6    1.560  at   [6]       0.1860  at  [4,2]      8.38x
      3  9    1.577  at   [9]       0.1054  at  [5,4]     14.97x
      4  9    2.394  at   [9]       0.1833  at  [5,4]     13.06x
      5 12    2.420  at  [12]       0.0733  at  [7,5]     33.00x

Non-monotone in dim in **four of six rows**, and a **33x** swing within one row
— far more than the dimension ordering can absorb.  So the answer to "why is the
dim link only 89.6 %" is **not a better notion of dimension**; the normalised
character is simply not close to constant.  With the q-dimension refutation
recorded above, that is two candidate repairs closed.

**🛑 CAUTION, worth more than either refutation: THE CLASSICAL CHARACTER BOUND
DOES NOT HOLD HERE.**  For any finite group `|chi^lambda(g)| <= chi^lambda(1) =
dim`, so `|chi|/dim <= 1` always.  Measured here it is **violated in 6 of 6
rows** — always at the one-row partition `[n]`, where `dim = 1` and `|chi|` runs
**1.122 to 2.420**.

Two readings are consistent and this probe does not separate them: these are
Hecke characters at `q_0 > 1`, where the classical bound does not apply; or the
witness's `chi_lambda` field carries a normalisation that is not a bare
character.  **Either way, do not reason from `|chi| <= dim` anywhere in this
corpus.**  Asserted in the probe so it stays visible.

Where the discordant partition sits: it is the **argmin** of `|chi|/dim` in two
of three cases (`[4,2]` at n=6, `[7,5]` at n=12) and the **second** smallest in
the third (`[7,2]` at n=9 row 3, behind `[5,4]`).  Two of three is not a law and
no mechanism is invented here to make it one.

**Open, and now well-characterised rather than merely named:** the inversions
are driven by the normalised character's variation, which is large (up to 33x)
and not ordered by dimension.  Why it dips where it does — at those three
(partition, atom) pairs — is unanswered.  Two obvious repairs are closed.

### Correction to the entry above, same session — the caution was over-claimed

The note above first read *"no argument in this corpus may assume that bound"*.
That asserts something about the **whole corpus** which I had not checked, and
the corpus-grep checklist caught it — I ran the grep only because the caution
was about to become durable prose.

Checked: `computations/deltalambda/magnus_fs_transpose_prune_probe.py`
(bean `qou-o6ov`) already measures a normalised quantity
`|tr_lambda|/dim_lambda` reaching **29.0** at `(8,1)` — an order of magnitude
past anything in the a-K witness — and already handles it correctly, scoping
Féray–Śniady as *"a true theorem about a different regime (q = 1, single
permutation)"*.  So the corpus **already knows** the q=1 bound does not
transfer.  My measurement is **corroboration from a second direction**, not a
warning the corpus needed.

Two quantities, do not conflate: that probe's `|tr_lambda|/dim_lambda` is a
normalised trace of a fixed operator; this one's `|chi|/dim` is the character of
an atom's braid word.  At n = 9 they read **29.0** and **0.468 / 0.821** for the
same partition `(8,1)`.  Both exceed 1 somewhere; they are different objects and
neither checks the other.

The scoped claim that survives: **this witness's `chi_lambda` field is not a
classical `S_n` character**, measured 6/6.

## 2026-09-05 (fifth) — the n=9 pair is a MIRROR PAIR, and the inversion is
## caused by an excess mirror response

**The atoms have names, and this probe spent four revisions not using them.**
The six rows are proton, neutron, deuteron, **tritium** (Z=1, N=2), **helium-3**
(Z=2, N=1), helium-4.  So "two atoms at n = 9" is a **mirror pair** — same A = 3
with proton and neutron counts swapped.  Atom identity is now carried in every
record the witness emits.

That makes rows 3/4 the cleanest controlled comparison the corpus offers here:
identical partitions, dimensions, weights and `q_0`; the **only** difference is
the p↔n content of the braid word.

**The flip is not a constant rescale — it acts per partition:**

    lambda    chi(He-3)/chi(H-3)
      [9]           1.5180
    [8,1]           1.7559
    [7,2]           2.3721   <== outlier
    [5,4]           1.7394
    [6,3]           1.5800
                    spread 1.5627x

Four of five cluster in 1.518–1.756, and `tr_M_atom` itself scales by **1.7608**
— inside that cluster.  `[7,2]` sits at 2.3721, well outside.

**And that excess CAUSES the inversion.**  `[7,2]` has dim 27, `[8,1]` has dim 8,
so the larger irrep should carry the larger character.  In helium-3 it does
(7.569 > 6.568); in tritium it does not (3.191 < 3.741).  Counterfactually, had
`[7,2]` scaled by `[8,1]`'s ratio:

    chi([7,2]) = 7.5691 / 1.7559 = 4.3106  >  3.7407 = chi([8,1])   -- no inversion

So the tritium inversion is `[7,2]` being suppressed **35.09 % more** than
`[8,1]` under the p↔n flip, and nothing else differs between the rows.  Both
facts asserted (14 → 16 checks).

The other mirror pair (neutron/proton, A = 1) gives spread 1.1592x with `[3]` the
outlier — also not a constant rescale, on a row too small to carry an inversion.

Discordance by atom, recorded **without** a rule inferred from it: deuteron
`[4,2]` (self-mirror), tritium `[7,2]`, helium-3 **none**, helium-4 `[7,5]`
(self-mirror); proton and neutron have only 2 partitions.  Three of the four
atoms large enough to carry an inversion do, and the proton-rich member of the
only mirror pair big enough to show one is the exception.  Four data points, no
mechanism claimed.

**A defect caught in the writing, worth recording.**  The counterfactual's first
implementation picked the reference partition as "the largest character below
the discordant one", which selected the one-row partition `[9]` — dimension 1,
smallest character — and printed *"3.19 < 1.58   INVERTED"*, a comparison whose
own numbers contradict its verdict, and a 56.27 % excess.  The correct reference
is the partition it **actually** inverts against (smaller dim, larger character):
`[8,1]`, giving 35.09 %.  The printed line disagreeing with itself is what
exposed it.

**Open, one level deeper:** why the p↔n flip acts 35 % harder on `[7,2]` than on
its neighbours — i.e. why the mirror response is partition-dependent at all.
Answering it needs the braid word, which this witness does not record; the
character is its only trace here.
