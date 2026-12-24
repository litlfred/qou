---
name: precision-goals
description: "QOU's two-leg precision goal (compute precision ≤ 1 ppQ, per-observable accuracy σ_pred ≤ σ_exp/100), the q₀ anchor convention (CODATA 2022 muon pin) and their history. Read before any precision-affecting work."
roles: [collaborator]
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Precision goals

> **The general rule is [`exact-arithmetic`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/exact-arithmetic.md) in folio-assistant-sci.** This file is qou's instance of it: qou's paths, counts, rulings and worked cases. Where the two differ, the general skill wins unless an owner ruling below says otherwise.

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Precision goals (STRICT — read before any precision-affecting work)

The framework's headline precision goal has **two independent legs**.
Authoritative reference: [`docs/precision-goals.md`](../../docs/precision-goals.md).

| Leg | Target | Status |
|-----|--------|--------|
| **L1. Compute precision** | internal cross-method agreement ≤ 1 ppQ (10⁻¹⁵) at substrate q_0 | met — `_precision.py` default is **70 dps compute / 60 dps serialization** (10⁻⁶⁰ absolute truncation, guard 10). **Do not quote 65/50/10⁻⁵⁰** — that was this row until 2026-09-06 and had been stale since at least 2026-08-30 (bean `qou-0z4i`). Measure, do not quote: `python3 -c "import qou_substrate.precision as P; print(P.COMPUTE_DPS, P.OUTPUT_DPS, P.PRECISION_GUARD)"`. The change was a strict tightening — recomputed values agree with committed ones over their whole shared prefix, so no recorded result was invalidated; only this figure was wrong. It reached durable artifacts twice, most recently PR #6937, whose body names "65 dps" and "the 50-dps floor" and thereby **understates** the remaining optimisation headroom (70 → 60 is more than 65 → 50). |
| **L2. Per-observable accuracy** | for each predicted observable O: `σ_pred(O) ≤ σ_exp(O) / 100` | **1/6 scoreable met (`m_K/m_π` alone; `scoreable_total = 6` (α_em⁻¹ row added 2026-09-07, `d626761a34`; 238.3×)) — but that 1 is a truncation-fit + α_em-`sorry`-conditional, so 0/6 UNCONDITIONAL parameter-free (red-team 2026-08-22, see below)** — quote `beats_100x_scoreable`/`scoreable_total`, NOT `beats_100x_count=2`, which counts the calibration inputs `m_p` and `m_e` (corrected 2026-08-18) — see `per-observable-100x-status.witness.json` (`beats_100x_count=2`); the 5 missing observables (m_p, m_μ, Q_β, m_n, Δ_pn) — note **m_p misses by ~437× since 2026-07-04** (the fitted Habiro tower that landed it on CODATA to 0.0004 ppb was dropped; de-fitted round-trip +1.35 ppb — see [`docs/audits/2026-07-04-c4-mu-p-tension-pin-dependence.md`](../../docs/audits/2026-07-04-c4-mu-p-tension-pin-dependence.md)) and **m_μ misses by 970.2× post-re-pin**, see below — and the Q_β/m_n/Δ_pn trio share a single root cause documented in [`docs/audits/2026-05-30-l2-100x-status-3-failing-shared-root.md`](../../docs/audits/2026-05-30-l2-100x-status-3-failing-shared-root.md) |

**Key distinctions** (avoid agent confusion):

- **L1 ≠ L2.** A formula that is compute-stable to 50 digits (L1 met)
  can still miss its 100× experimental target by 10⁴ (L2 missed).
- **L2 is variable per observable.** Q_β target is 7.8 ppb; currently
  measured at **1.668e+8 ppb (2.139e+7× miss)** per the dashboard
  (`per-observable-100x-status.witness.json`, current with its producer at
  `scriptHash 98317bdcfb5c`) — the RULED base, `ε` = the Markov trace at
  `z_D = q³/(q²+1)`, on the **γγ-selected element `nuc11_interleaved`** and the
  canonical tower-summed `E₀`, with **zero `c_k` rungs**.

  > 🛑 **This read `4.316e+8 ppb (5.535e+7× miss)` until 2026-09-13, and that
  > figure was stale by TWO commits — the same prose-lag the element migration
  > left in the producer itself (PR #7283).** `4.316e+8` is `delta_S` at
  > **order-zero `E₀`** (−43.157 %), i.e. the cell the 2026-09-08 ruling entry
  > recorded and `22ff8a86d2` re-scored onto. Since then `173da443b6` made the
  > **tower-summed `E₀`** canonical (`delta_S` then reads 4.2594e+8 ppb,
  > −42.594 %) and `573b2ece24` migrated the scored **element** to
  > `nuc11_interleaved` (1.668e+8 ppb, −16.678 %). Net **2.588×**, and this
  > paragraph's own instruction — *"Quote the witness, not this paragraph"* —
  > is what catches it: the witness has carried 1.668e+8 since 2026-09-12.
  >
  > The three `delta_S` / `nuc11` cells differ only by which `E₀` and which
  > element, so **say both when you quote one**. The corresponding rows are
  > `m_n` **1.389e+5 ppb (2.718e+7×)** and `Δ_pn` **1.009e+8 ppb (2.327e+7×)**;
  > `m_μ` (970.2×) and `m_K/m_π` (0.195× ✓) are untouched by all of this.
  >
  > **The element is ruled in 6 of its 11 letters, not in all of them.** γγ
  > words have even length (`gammaGamma_length_even`, sorry-free) and
  > `nuc11_interleaved` is eleven letters, so the ruling reaches the 6-letter
  > core and provably not the 3-letter quark block (odd) or the 2-letter gluon
  > pair (both letters positive). Five letters remain census-derived against a
  > ruling that says not to use census (`qou-99qc`, still `todo`).
  >
  > **🟧 OWNER RULING 2026-09-13 — that is true of the γγ half ONLY, and the
  > SDP half reaches all eleven. The scored element FAILS it.** `qou-ales` has
  > two halves, and the paragraph above is about the *construction* half. The
  > scope of the *confinement SDP* half was put to the owner as a fork — does
  > it constrain only the 6 γγ core letters, or the whole word? — and the
  > answer is **(B) whole element**.
  >
  > 🛑 **THE READING NAMED HERE WAS WRONG, AND IT WAS MINE (corrected
  > 2026-09-14, bean `qou-99qc`).** This sentence read *"every Wedderburn
  > projection of the full 11-letter word must be `Matrix.PosSemidef`"*. That
  > is **reading 1**, and reading 1 is **parked**. The corpus enumerates three
  > PSD readings — 1 literal `Matrix.PosSemidef`, 2 symmetric-part PSD, 3
  > Frobenius positivity (`χ_λ(w) ≥ 0` on every block with `y_λ > 0`) — and
  > the owner selected **3** on 2026-09-12: *"try PSD condfinement 3 for now,
  > but keep 1 2 for later"* (bean `qou-ales`). The 2026-09-13 fork was
  > explicitly about **reading 3's** scope — the probe states it as *"(A)
  > reading 3 applies to the γγ-selected core only / (B) reading 3 applies to
  > the whole 11-crossing word"* — so **(B) moved the letter scope and did not
  > change the reading.** Live criterion: **reading 3, whole word.**
  >
  > **What that changes, and what it does not.** Under convention D
  > `y_(1³) = 0` — the Ocneanu weight of every shape with a third row vanishes
  > at `z = q³/(q²+1)`, unconditionally over any field with `q² + 1 ≠ 0`
  > (`QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows`,
  > sorry-free, general `n`; at `n = 3` specifically it is
  > `QOU.QBeta.TemperleyLiebTower.conventionD_kills_antisymmetriser`, which
  > derives `y₁₃ = 0` from the D pin plus the three moment equations) — so
  > reading 3 does **not** constrain the alternating block at all. Any
  > exclusion resting on the `(1,1,1)` sign is a reading-**1** exclusion, not
  > a live one.
  >
  > 🛑 **This cited `markovWeights_eq_jones_of_threeRow_eq_zero` until
  > 2026-09-26, and that lemma proves the CONVERSE (bean `qou-6moa`).** Read
  > its signature (`BraidsAndKnots/MarkovTraceTLUniqueness.lean:119`):
  > `hTL : y₁₃ = 0` is a **hypothesis** and `z * (q + qi) = q ^ 2` — convention
  > D — is its **conclusion**. So it gives **TL ⟹ D**, which is the direction
  > `docs/coordination/trace-convention-registry.json` correctly cites it for,
  > and the exact opposite of what this paragraph needs. It also carries
  > `hfaith : y₂₁ ≠ 0`, and that hypothesis is load-bearing rather than
  > decorative: the same file's `markovWeights_degenerate_root` proves that
  > dropping it makes the conclusion **false**, not merely unprovable (the
  > `y = (1,0,0)` trivial character at `z = q`). A lemma that *assumes* a form
  > of faithfulness on the two-row block cannot be evidence about the
  > three-row block vanishing. **The reading in this paragraph is unaffected —
  > only its citation was**, which is why this is a citation swap and not a
  > retraction.
  >
  > **The corpus already had the sentence, one file over.**
  > `QOU.BraidsAndKnots.FibreDimensionForcesTL.threeRow_eq_zero_of_jones_ocneanu`
  > (`:179`) is the converse in the **same variable frame** — same `q, qi`, same
  > three moment equations — and its own docstring states the distinction
  > verbatim: *"The converse direction of
  > `markovWeights_eq_jones_of_threeRow_eq_zero`: there, `y_(1³) = 0` implies
  > `z·[2] = q²`; here, `z·[2] = q²` implies `y_(1³) = 0`."* Prefer it over
  > `conventionD_kills_antisymmetriser` anywhere the site is on the **fibre /
  > generic side**, because the two differ in typeclass and it is easy to swap
  > the wrong one in:
  >
  > | forward-direction lemma | typeclass | scope |
  > |---|---|---|
  > | `ocneanuWeight_conventionD_eq_zero_of_three_rows` | `[Field R]`, one hypothesis `q²+1 ≠ 0` | general `n`, on the actual Ocneanu weight |
  > | `threeRow_eq_zero_of_jones_ocneanu` | `[CommRing R] [IsDomain R]`, division-free | `n = 3`, generic domain |
  > | `conventionD_kills_antisymmetriser` | **`[Field R] [LinearOrder R] [IsStrictOrderedRing R]`** — an ORDERED field (`section PinningOrdered`) | `n = 3`, archimedean side only |
  >
  > The third is correct *here* (the PSD / reading-3 context is archimedean) and
  > is the wrong citation at a §7c generic-`R` site. Do not propagate it into a
  > Lean docstring on the fibre side.
  >
  > **MEASURED, and the defect is a CLASS — 14 reversed citations across 9
  > files, against 49 correct ones.** Population: **81 hits / 56 files**
  > excluding `__pycache__` (82/57 if the stale `.pyc` is counted; say which).
  > The reversal is concentrated in **one arc** — the `qbeta` reading-3 / e-cat /
  > D-ladder probes, the two beans they feed (`qou-99qc`, `qou-cds1`), two audit
  > docs, and the Lean twin of this very paragraph at
  > `QOU/Mass/AltCharShiftMultiset.lean`. **Nothing reader-facing (`content/**/*.md`)
  > is affected and no validator's verdict changes**; three witness `source` /
  > `detail` fields carry it with no machine consumer. Per-site table and
  > blast radius: bean `qou-6moa`.
  >
  > **And the claim survives the citation fix**: three further files assert
  > *"that vanishing IS convention D"* with **no lemma named at all**
  > (`qbeta_knot_operator_ilp_ohara_cost_probe.py:270`,
  > `qbeta_ecat_lp_radical_pairing_probe.py:30,207`), so a sweep keyed on the
  > identifier cannot see them. **Grep the phrase, not the identifier** — the
  > same detector-blindness class as everything in
  > `docs/audits/2026-08-15-detector-blindness-taxonomy.md`.
  >
  > Measured, `nuc11_interleaved` fails on `(2,1)` and `(1,1,1)` for **both**
  > nucleons (proton block dets `1.38249446339` / `-1.02197249381` /
  > `-0.739223570776`; neutron `1.1221068216` / `-1.02197249381` /
  > `-0.910762214553`). **Only the `(2,1)` failure binds** — `y_(2,1) =
  > 0.2473 > 0` — and it binds for both nucleons, so **the element rejection
  > STANDS on `(2,1)` alone** and nothing downstream of it moves. This
  > paragraph previously called `(1,1,1)` an exclusion *"already on record"*
  > with `(2,1)` *"additional"*, which inverts which of the two is doing the
  > work. **So the
  > three L2 rows above are scored on an element the selection rule that is
  > supposed to produce it rejects** — do not quote them as though the element
  > were ruled-in, and do not read the 6-of-11 paragraph as an all-clear for
  > the other five.
  >
  > The same ruling rejects every alternative in the one-letter quark family,
  > including the bar-odd survivors that a parity constraint forces
  > (`Q_β = 0.353415698` MeV, −54.825 %). **What replaces the element is an
  > owner decision and has not been taken**; the dashboard is deliberately
  > un-re-scored. Probes
  > `qbeta_qbeta_scores_a_difference_probe.py` and
  > `qbeta_bar_parity_forces_a_unique_quark_letter_probe.py`; bean `qou-99qc`,
  > which stays `todo` with the replacement as its first open item.

  This
  read "1279 ppb (164.0× miss) per the dashboard (fresh run 2026-05-31)" until
  2026-09-12, when item (iii) of the 2026-09-08 ruling was re-scored on owner
  authorisation (`qou-99qc`); that figure was convention-C on the retired
  `z = 1` cell. **Do not quote the new figure as convention D's accuracy** —
  no ladder exists on an admissible base (`qou-cds1`; 🛑 the phase `qou-pdix`
  is **not** what blocks it — see the 🛑 SCOPING NOTE (2026-09-14) at the end
  of the Q_β ruling block in §"Canonical derivation chain", and
  [`docs/audits/2026-09-13-formb-probe-adjudication-and-cds1-state.md` §5.1](../../docs/audits/2026-09-13-formb-probe-adjudication-and-cds1-state.md)),
  and a second re-score is authorised for when one does
  (`qou-iagg`). Quote the witness, not this paragraph — the Habiro-exact 5.7 ppb result was against the
  pre-re-pin (muon-anchored) q₀ and has not been refreshed since the
  2026-05-28 proton-anchor re-pin
  (see [`docs/audits/2026-05-30-q0-repin-stale-witness-audit.md`](../../docs/audits/2026-05-30-q0-repin-stale-witness-audit.md)).
  Absolute m_p target is 3 ppt (research-grade, below CAL-2 floor).
- **m_μ is no longer a met goal (2026-05-31 correction).** Before the
  2026-05-28 proton-anchor re-pin, m_μ was the q₀ *anchor* (err ≈ 0).
  Post-re-pin it is a *prediction* (m_e × (m_μ/m_e)_CODATA) and misses
  the 100× target by **970.2×** (211.2 ppb vs 0.2177 ppb target) per
  the dashboard. An earlier version of this table listed "4/7 met
  (… m_μ …)"; that was stale (the q0-repin staleness class).

  > **The `963.6× / 209.8 ppb` this line carried until 2026-09-04 was
  > itself an instance of that same staleness class — one CODATA
  > edition later.** Those are the **CODATA-2018** figures. The muon
  > anchor moved to CODATA 2022 on 2026-08-22 (`fca08de7d2`, owner
  > ruling), which shifts the residual `209.755 → 211.165` ppb and the
  > miss `963.6 → 970.2×`. Live source, both fields on one row:
  > `per-observable-100x-status.witness.json`, `rows[]` where
  > `obs == "m_mu"` — `err_ppb 211.2`, `target_100x_ppb 0.2177`,
  > `miss_factor 970.2`. **Quote the witness, not this paragraph.**
  > Drained on `main` at four sites here plus `docs/precision-goals.md`
  > and two content blocks; the ~17 hits left in `docs/audits/` and
  > `docs/coordination/` are **dated records of their own analyses and
  > were deliberately left** — same decision as the `4.66e6` drain
  > (`qou-3nva`). Beans `qou-silm` (finding) / `qou-m4au` (drain).
- **m_p dropped from "met" 2026-07-04.** Through 2026-07-04 the count was
  3/7 (m_e, m_p, m_K/m_π), but m_p "met" only because a fitted Habiro
  tower `(1+46u⁴)(1+4u⁵)(1−29u⁶)` landed it on CODATA to 0.0004 ppb. That
  tower was a muon-era fit left applied to the proton-pinned q₀ (a live
  +242 ppb regression) and was **dropped**; the honest documented-pin
  round-trip is +1.35 ppb, a ~437× miss. Full analysis:
  [`docs/audits/2026-07-04-c4-mu-p-tension-pin-dependence.md`](../../docs/audits/2026-07-04-c4-mu-p-tension-pin-dependence.md).
- **🛑 The authoritative count is 1/6 SCOREABLE, not 2/7 (corrected
  2026-08-18; 1/5 → 1/6 with `scoreable_total = 6` (α_em⁻¹ row added 2026-09-07, `d626761a34`; 238.3×)).** `beats_100x_count = 2` counts **calibration inputs**
  alongside predictions. The dashboard already excludes `m_p` from scoring
  as an anchor round-trip ("the framework content cancels"), but **scores
  `m_e`**, whose `err_ppb` is not measured but *defined* zero — `m_e` is the
  CAL-1 input that fixes the MeV unit, so its ratio to itself is 1 by
  construction. That is the same argument `m_p` is excluded for, only
  stronger. Separating inputs from predictions, **1 of 6 scoreable
  predictions meets L2, and it is `m_K/m_π`** — the only *ratio* among the
  six. Quote `beats_100x_scoreable` / `scoreable_total` from the witness,
  **never** bare `beats_100x_count`. Full analysis:
  [`docs/audits/2026-08-18-mass-binding-accuracy-what-is-closeable.md`](../../docs/audits/2026-08-18-mass-binding-accuracy-what-is-closeable.md).
- **🛑 Even the 1/6 is inflated — the UNCONDITIONAL parameter-free count is
  0/6 (red-team 2026-08-22; denominators 5 → 6 on 2026-09-07).** The single "scoreable win" `m_K/m_π` is itself
  **not** a parameter-free prediction. Its derived core `√([3]_q·[4]_q)` (a
  legitimate ~0.1 % categorical postdiction of the strong ratio) misses this
  observable's own — unusually loose, 264 ppb — 100× target by **385×** on its
  own; the sub-100× result is manufactured by an EM correction
  `(α_em/π)·(3q²−1)/(2q²)` whose **truncation order beats the untruncated
  series** (chosen against the data — the same fit signature the `c_k` red-team
  caught) and whose `α_em` input is **conditional on an open Lean `sorry`**
  (Witten-κ Gram determinant). So `beats_100x_scoreable = 1` is the dashboard's
  arithmetic metric; the count of **unconditional, parameter-free** sub-100×
  predictions is **0**. State it as "1/6 scoreable — and that 1 is
  truncation-fitted + α_em-`sorry`-conditional ⇒ **0/6 unconditional**". Full
  analysis:
  [`docs/audits/2026-08-22-mK-mpi-l2-red-team.md`](../../docs/audits/2026-08-22-mK-mpi-l2-red-team.md).
- **"1 ppQ" by itself is ambiguous** — say "L1 compute met" or
  "L2 met for observable X" not bare "1 ppQ".
- **1 ppQ** = 1 part per quadrillion = 10⁻¹⁵ relative = 10⁻⁶ ppb.
  Upgraded from 1 ppb (2026-05-26) because the old target was noise.

**Two subgoals under L2:**

- **Subgoal-1 (achievable):** 100× targets ≥ ~780 ppb CAL-2 floor.
  Closure path: per-isotope Borromean-tower extension + operator-
  valued branching combiner.
- **Subgoal-2 (research-grade, OPEN for all EXCEPT q₀-derivation —
  see the 🛑 gate below):** 100× targets < CAL-2 floor (absolute
  m_p / m_n / m_⁴He). These absolute-mass targets classically *require*
  substrate-derivation of q_0, which the coordination ledger declined
  on 2026-05-08, the owner **generally reversed on 2026-07-11**, and the
  owner then **PERMANENTLY RE-GATED on 2026-08-02** (bean `qou-eic1`):

  > **🛑 OWNER RULING 2026-08-02 — substrate-q₀ derivation is FOREVER
  > GATED.** No agent may pursue deriving `q₀` from the substrate, in any
  > form, ever. This is a **permanent** gate, **not** a decline awaiting
  > reversal, and it **supersedes the 2026-07-11 "open for all" reversal
  > for the q₀-derivation item ONLY.** Everything else in Subgoal-2 stays
  > open for all: `Δ_λ` magnitude, the per-isotope binding `M_n(K)`
  > closure, absolute `m_p / m_n / m_⁴He` via any route that does **not**
  > go through deriving `q₀`, and the s5-so3 keystone. If a route you are
  > considering routes through "derive `q₀`," **STOP — it is forbidden.**

  For every non-q₀ route the anti-fit / anti-laundering discipline still
  gates *how* (a fit is not a derivation), not *whether*.
  - **Narrow owner reversal (2026-06-19, recorded 2026-06-22; PRs #2503 /
    #2524).** The owner reversed this decline **only for the s5-so3 keystone
    geometric-realization construction** — the differential-geometry /
    WRT(S³/2I) build of the `W_λ` index (see
    [`docs/coordination/s5-so3-keystone.md`](../../docs/coordination/s5-so3-keystone.md)).
    That specific geometric `W_λ` build was the first item brought in scope.
    *(Superseded in breadth by the 2026-07-11 general reversal below.)*
  - **🟧 GENERAL owner reversal — Subgoal-2 open for all (2026-07-11).** The
    owner reversed the 2026-05-08 decline **generally**: the geometric /
    substrate-derivation routes to the Subgoal-2 targets (absolute
    m_p / m_n / m_⁴He; ~~substrate-derivation of q_0~~ **[🛑 FOREVER GATED
    2026-08-02 — q₀-derivation is permanently excluded; see the ruling
    above]**; the per-isotope binding
    `M_n(K)` edge-set / coordination-graph closure; the s5-so3 keystone) are
    now **in scope for all agents** — no longer owner-gated, no per-item
    sign-off required (**except q₀-derivation, which is permanently gated**). Context: the qou-v0yw binding-weight closure (the
    M₃/M₄ weights of `conj:binding-manybody-eq-jet-filtration`) was blocked
    *only* by this gate plus the anti-fit rule; the gate is now lifted.
    **The anti-fit / anti-laundering honesty discipline is ORTHOGONAL to this
    scope gate and STILL STANDS:** the `Δ_λ` "no seventh fit-based ansatz"
    rule (below), the §"Axiomatization is NOT a Proof" anti-laundering rule,
    and "sorry-free ≠ derived" all remain in force. "Open for all" grants
    permission to *pursue and derive*, not to pass a fit off as a derivation
    or wire an anchor-inverted `wₙ(K)` to production as canonical. Full
    ruling: [`docs/audits/2026-07-11-subgoal2-owner-reversal-open-for-all.md`](../../docs/audits/2026-07-11-subgoal2-owner-reversal-open-for-all.md);
    [`docs/precision-goals.md`](../../docs/precision-goals.md).

**Δ_λ gate (Track A blocker).** The per-isotope binding-energy
formula `B(K) = m_e · Σ_λ y_λ χ^λ Δ_λ` requires per-partition Δ_λ
values. **The per-partition VALUE is now PROVED** (2026-08-02,
sorry-free, general-n): `Δ_λ = (-1)^{n(λ)}·dim V_λ` (the signed
Springer dimension; sign = jet-order valuation parity, magnitude =
Wedderburn dimension) —
`QOU.BraidsAndKnots.dtEuler_eq_deltaLambda_unconditional` (PR #4580),
wired to `computations/delta-lambda-witness.json` (value_only). **What
remains open is NOT the value — it is the many-body binding
MAGNITUDE**: the six closure ansätze (Frobenius co-Casimir, Demazure-
fibre, LP-Plancherel, LP-Frobenius, crystal-graph, augmented Markov)
all failed on the deuteron because they tried to force the magnitude
`r* ≈ 1.585` into a per-block Δ_λ, which is structurally impossible
(no per-block weight converts an intensive quantity into an extensive
one; the missing term is a separate, super-pairwise additive extensive
object — pairwise cap `ρ_A ≤ C(A,2)` proved in
`QOU.MassTheory.exchangeDet_pow_two_le_four`). **Do not propose a
seventh fit-based ansatz for the MAGNITUDE** — the three-calibration
discipline review will catch it. Full framing:
[`docs/audits/2026-08-02-deltalambda-value-proved-downstream-and-additive-term.md`](../../docs/audits/2026-08-02-deltalambda-value-proved-downstream-and-additive-term.md).

> **🟧 Extensive-term frontier + deuteron ruling (2026-08-29/30).** The "separate
> super-pairwise additive extensive object" above is the arc's one real open
> problem. It is now bounded by four sorry-free formalize-first results — the
> *scaling* is pruned from four directions; the *coefficient/mechanism* stays
> open (`qou-brng`). Do not re-attempt the excluded routes.
>
> - **Complete-graph coordination is excluded by saturation.**
>   `QOU.Mass.CoordinationSaturation` (lean-direct sorry-free): the complete
>   graph `M = C(A,2)` (the `z = A−1` law) gives `B/A = ε·(A−1)/2`, **unbounded**
>   (no plateau); bounded-degree gives `B/A = ε·k/2`, constant. Observed
>   saturation *forces* bounded degree and refutes `z = A−1` **structurally**
>   (not merely at ⁴He). Audit:
>   [`docs/audits/2026-08-30-coordination-saturation-formalized.md`](../../docs/audits/2026-08-30-coordination-saturation-formalized.md).
> - **Linear-chain coordination is excluded by arrangement-dependence.**
>   `QOU.MassTheory.ChainBondOrderDependence.orderIndependent_iff` — the chain
>   bond sum is arrangement-invariant iff `L_pp = L_pn = L_nn`; a nucleus has no
>   arrangement (scope-(b), bean `qou-m07y`). The saturation lemma's uniform-`ε`
>   is exactly that order-independent (physical) regime.
> - **Body-order recurrence depth ≥ 3 is forced**, and 3 terms cannot test it
>   (`QOU.MassTheory.BodyOrderRecurrenceDepth`).
> - **The connected 3-body cumulant of the multiplicative assembly is the third
>   Mayer coefficient of a lattice gas, and it is negative for every bond
>   triple — no threshold** (owner-adopted wording, 2026-09-12, PR #7198).
>   `b₃ = −φᵀ₃` exactly, where `φᵀ₃` is the third Ursell function of the
>   hard-core lattice gas on the nucleon sites with the interface-letter traces
>   `μ_e ∈ (0,1)` as pair weights (`QOU.MassTheory.UrsellPartitionFunctionB3`,
>   sorry-free); by the Ursell alternation `φᵀ₃ > 0`, so `b₃ < 0` for every
>   `f ∈ (0,1)³` — the `fpn > 2/3` escape of `MayerThreeBodySign.lt_of_b3_pos`
>   came from leaving `P₃` free and is never met. Scope (b), invariant = the
>   alternation. The 2026-08-30 "missing `(−1)^{n−1}`" reading is withdrawn:
>   restoring it is the same expansion at negative activity. Within Mayer a
>   positive term needs a bond factor above 1 (attractive channel; none in the
>   production word — measured in #7198 and independently in #7204, whose one
>   mechanism reaching `b > 1` is 4.0× short **against the SEMF asymmetry
>   coefficient `a_A` (23.7 / 5.963), NOT against `b₃`** — that arc is the
>   `δ ≤ 2 ln q` cap of #7165, a different quantity; scope a); the log assembly
>   is exactly pairwise (`b₃ = 0`). Zero-parameter magnitudes at the live chain
>   bonds: `−1.2277` MeV (³H) vs AME `+1.8081`, `−0.7973` MeV (³He) vs
>   `+1.0443`. Audit: `docs/audits/2026-09-12-ursell-partition-function-for-b3.md`,
>   beans `qou-rwhv` / `qou-rraz`.
>
>   🛑 **Those two magnitudes, and the chain bonds `μ_e` they come from, are on a
>   SUPERSEDED word (owner, 2026-11-15).** The γγ rule now covers the nuclear bond
>   letters, so the single-crossing interface letters `g_{3k+2} + d_k` of
>   `atom_braid_word_3A` are not canonical. The figures stay as records; the Lean
>   theorems above take generic bond weights and still stand. Redo waits on a
>   γγ-selected word per nucleus (#7876). Record:
>   `docs/audits/2026-11-15-gg-rule-rescopes-old-letter-binding.md`.
>
>   🛑 **"A bond factor above 1" is NECESSARY, NOT SUFFICIENT — do not read the
>   sentence above as "find an attractive letter and the sign follows"** (owner
>   ruling 2026-09-12, PR #7226, bean `qou-q8vl`). The production `A = 3` word is
>   a **chain** (`atom_braid_word_3A` lays `A−1` interfaces in a line), so `φᵀ₃`
>   collapses to a **product**, `φᵀ₃ = g₀₁·g₁₂` — and a product does not change
>   sign when **both** factors flip. Measured: reflecting every live bond to
>   attractive leaves `b₃` **byte-identical** (`−0.293278112721` ³H,
>   `−0.190468485549` ³He). A two-bond chain needs **exactly one** bond above 1,
>   i.e. a **sign-mixed** pair (`b3corpus_chain_pos_iff`).
>
>   Two further traps on this bullet. **The chain is covered by NEITHER standing
>   theorem**: `b3corpus_neg` needs all three bonds strictly inside `(0,1)` and a
>   chain's absent bond sits at exactly `f = 1`; `wMult_b3_nonpos` is the
>   **equal-bond** case and the chain bonds differ by ~0.105 — use
>   `QOU.MassTheory.B3SignOneRoot.b3corpus_chain_neg`. And **a bond above 1 is not
>   the only escape**: `AggregatorConvexity.b3Agg_nonneg_of_convexOn` gives
>   `b₃ ≥ 0` from an aggregator convex through the origin with every bond still
>   inside `(0,1)` (bean `qou-82mc`).
>
>   **The required sign-mixed pattern is the two-nucleon spectrum.** Both `A = 3`
>   chains impose the same one — `g_pn` opposite to both like-pair bonds — which,
>   since `B = −α·log μ > 0` iff `μ < 1`, reads *the unlike pair binds and the
>   like pairs do not*: deuteron bound, diproton and dineutron unbound. The live
>   model binds all three (dineutron **most** bound), so `b₃ > 0` and the correct
>   two-body isospin structure are **one condition, not two**. Both derived bond
>   families are excluded from supplying it — production letters by `d ≤ 0`
>   (`SingleCrossingAlwaysBinds.interface_mem_Ioo`), isospin projectors by an
>   **identity**, `μ₊ + μ₋ = 1` (`InterfaceScalar.mu_sum_eq_one`), so an
>   attractive channel forces its partner to `μ < 0` where the log is not real.
>
>   **Do NOT "fix" this by adopting `σ²`.** It does reach `μ = (q⁴+1)/(q²+1) > 1`
>   for every `q > 1`, but the topological argument that selects it assigns it to
>   the *distinguishable* pair, which bean `qou-kj4v` records as running backwards
>   (it **binds the diproton and unbinds the deuteron**); choosing it because it
>   yields `b₃ > 0` is selection against the target. And **`μ(σ^m)` does not
>   alternate by parity** — measured `m = −2…+8`, `μ > 1` at `m = 2, 4, 5, 6, 7, 8`,
>   so `+5` and `+7` are odd. Audit:
>   `docs/audits/2026-09-12-b3-sign-one-root-and-the-insufficient-escape.md`.
>
> **Deuteron leg — 🟧 OWNER RULING A (2026-08-29):** the deuteron knot is the
> canonical braid closure (trefoil / Hopf, `Vol = 0`); **the deuteron binding is
> NOT a hyperbolic-volume term** (Bloch volume leg proved 0, PR #5242). The 6₂
> census assignment (`Vol = 4.40`) is retired; `qou-e5jf` unblocked. Sourcing the
> binding from the **Gram/Frobenius pairing (⟨g,g⟩) + confinement SDP** was tested
> (`deuteron_real_sdp.py`, H₆) and is a **scope-(a) negative**: the diagonal Gram
> SDP is degenerate and 0 of 6 off-diagonal encodings derive the binding — the
> only non-zero result (`2.22456607`) is the AME value fed in as the constraint
> (circular). Same intensive/extensive gap. Audits:
> [`docs/audits/2026-08-29-deuteron-knot-owner-decision.md`](../../docs/audits/2026-08-29-deuteron-knot-owner-decision.md),
> [`docs/audits/2026-08-29-deuteron-binding-via-gram-sdp-compute.md`](../../docs/audits/2026-08-29-deuteron-binding-via-gram-sdp-compute.md).
>
> **Open positive target (`qou-brng`):** the linking-vs-self-energy amplitude
> assignment — why the binding multiplier is the *mutual* (coordination) linking
> count while the mass multiplier is the *self*-linking weight `lw`. The
> exact-`ℏ_q²` saturated-fraction value is **suspect numerology** (volume-defect
> route refuted); do not chase it. Consolidated arc ledger:
> [`docs/coordination/2026-08-29-bk-crossing-mass-binding-arc-reassessment.md`](../../docs/coordination/2026-08-29-bk-crossing-mass-binding-arc-reassessment.md).

> **🟧 GENERAL owner reversal — the Δ_λ gate is OPEN FOR ALL (2026-07-13).**
> The owner has lifted the *direction/scope* narrowing on the Δ_λ closure:
> any **derivation** route (geometric / substrate / categorical brane-tower /
> Option E and beyond) is now **in scope for all agents**, no owner per-item
> sign-off — mirroring the 2026-07-11 Subgoal-2 general reversal. The
> "productive directions" list below is now a *starting-point suggestion*, not
> a restriction. **The anti-fit / anti-laundering discipline is ORTHOGONAL and
> STILL STANDS:** the "no seventh fit-based ansatz" rule above, §"Axiomatization
> is NOT a Proof", "sorry-free ≠ derived", and "conditional-proved ≠
> premise-established" all remain in force. "Open for all" grants permission to
> *pursue and derive* — a Δ_λ obtained by inverting the AME anchors is still a
> **fit**, must be labelled one, and may **not** be wired to production as
> canonical; only a *derived* Δ_λ may. The **Lean-proved PROBE-4 prune** below
> (KL-positivity vs the mixed-sign target) is a *proved exclusion*, not a scope
> gate — it stays pruned. Full ruling:
> [`docs/audits/2026-07-13-delta-lambda-gate-open-for-all.md`](../../docs/audits/2026-07-13-delta-lambda-gate-open-for-all.md).

Suggested starting points (no longer a restriction): GAP-A-3 / GAP-A-4
(categorical brane-tower level selection / ρ general rule) and Option E **via
the A=4 interface operator (PROBE 2)** + `conj:s5-so3-fiber-action`.
**Option E's Kashiwara-crystal / KL-weight sub-path (PROBE 4) is
PRUNED**, not a productive direction: the target
`Δ_λ = sgn(w_0^{S_{λ'}})·dim` is mixed-sign (n=3: 1+/2−; n=6: 6+/5−)
but KL multiplicities `n^w_λ` are non-negative (KL positivity), so a
`Σ_w n^w_λ·X_w` sum supplies at most the magnitude `|Δ_λ| = dim`,
never the chirality sign — engine-verified at S₄ (PR #2381) and the
mixed-sign premise Lean-proved sorry-free (PR #2416,
`QOU.BraidsAndKnots.deltaSign_mixed`). Full context:
[`docs/audits/2026-05-18-delta-lambda-gating-context.md`](../../docs/audits/2026-05-18-delta-lambda-gating-context.md);
Option-E ledger
[`docs/coordination/option-e.md`](../../docs/coordination/option-e.md);
PROBE-4 prune
[`docs/audits/2026-06-16-option-e-probe4-kl-positivity-prune.md`](../../docs/audits/2026-06-16-option-e-probe4-kl-positivity-prune.md).

**Where to check status:**

- L1: `computations/onepb-status-dashboard.witness.json`
- L2: `computations/per-observable-100x-status.witness.json`

**When writing a precision-affecting change**, run BOTH dashboards
and report the deltas. Mention which leg the change addresses.
Do not regress either.

### q₀ anchor convention — ideal CAL-2 (muon) vs experimental anchor (proton) (STRICT)

> **🛑 OWNER RULING — the muon pin is CODATA 2022. The frozen value is retired.
> RULED 2026-08-22; IMPLEMENTED 2026-08-28; re-confirmed 2026-08-30.** The
> original wording is a sibling session's record of the owner's 2026-08-22
> ruling: *"2022 CODATA better than 2018. A --> CODATA 2022."* It was put to the
> owner again on 2026-08-30, against the three-values measurement below, and
> re-confirmed — *"C."* then *"CODATA 2022 for muon"*.
>
> **🛑 The 2026-08-30 half of this block was written as though nothing had been
> done yet. It had. Corrected the same day — read this before acting on the
> paragraphs below.** The ruling was dated 2026-08-30 (it is 2026-08-22), and the
> anchor was described as still frozen at A. `fca08de7d29` (2026-08-28, *"muon
> anchor -> CODATA 2022 (owner ruling): derive it, stop the self-certification"*)
> had **already migrated it**, and that commit is an ancestor of the one carrying
> the stale description. The corpus-grep checklist would have caught it — so
> would `git log` on the named file.
>
> **What the tree actually holds, measured on `main` `3a919ad14fe`:**
>
> - `computations/q-pinning-50-digit.witness.json` carries
>   `1.109978595642739046681795129380001752700065561029011556974045769999095`
>   — that is **C**, not A.
> - `computations/audits/muon_pin_stored_vs_live_gate.py`: stored and live agree,
>   **gap 0.0 ppb** (0.0 σ against σ(q₀) = 1.22335 ppb).
> - `q0_anchor_consistency_audit.py`: **`Q0_FLIP` = 1**, and it is
>   `hadron-knot-table.witness.json` alone, still carrying **A**.
>
> **The fix was to DERIVE, not to re-freeze**, which is why it did not repeat the
> 2026-08-19 breakage: `q_parameter`'s ideal/muon branch now takes q from
> `q_muon_at()` over `constants.MASS_RATIO_MU_E_STR`, so the witness records a
> value it did not choose. Previously `q_pinning_50_digit` was listed `ideal_muon`,
> so `q_at` was rebound *for that very producer* and it wrote back the value it
> had just read — **the anchor certified itself.** A also disagreed by 1.4 ppb
> with the ratio the same witness declares in its own `calibration_inputs`.
>
> `computations/audits/muon_pin_three_values_probe.py` establishes that **three
> different numbers are all called "the muon q₀"**, diverging at the 13th
> significant digit — five orders of magnitude above the framework's own 1 ppQ L1
> target, and inside the ~11.6 ppb μ–p separation the two-pin vocabulary exists to
> keep straight. Re-derived independently 2026-08-30 at `mp.dps = 60`, with
> `Vol(4₁) = 2·Cl₂(π/3) = 2.02988321281930725004240510855`:
>
> | | `m_μ/m_e` | `q₀ = 1/(1 − √(Vol(4₁)/(m_μ/m_e)))` |
> |---|---|---|
> | **A** former frozen pin (retired) | *(none — see below)* | `1.1099785955573347…` |
> | **B** CODATA 2018 | `206.7682830` | `1.10997859555418057528159407961` |
> | **C** CODATA 2022 | `206.7682827` | `1.10997859564273904668179512938` |
>
> **The ruling's reason is the dataset constraint, and it is measured rather than
> aesthetic: CAL-1, CAL-2 and CAL-3 must come from one experimental dataset.**
> Inverting **A** through its own defining relation gives `m_μ/m_e =
> 206.768282989315111`, which matches **neither published figure** — it sits
> strictly between them (5.17e-11 relative from 2018, 1.40e-9 from 2022). So A is
> not that derivation at *any* CODATA vintage and cannot be in a common dataset
> with anything; the tempting reading *"A is just the older CODATA"* is
> **measurably false**. Between B and C, the live table already decides:
> `constants.py` serves `MASS_RATIO_MU_E_STR = 206.7682827  # CODATA 2022` from
> the same `codata.py` that supplies `M_E_MEV` for CAL-1, so **C is the only
> choice that does not also require rolling CAL-1 back**.
>
> **What is already done:** both the live derivation path *and* the
> anchor-defining witness `computations/q-pinning-50-digit.witness.json` are at C
> (`fca08de7d29`, 2026-08-28), and `cfe73b8eb5f` drained the resulting flips
> `Q0_FLIP` 83 → 34. **Do not "migrate the anchor" — that step has run.**
>
> **🛑 WHAT REMAINS IS STILL NOT A BULK SWEEP, and the reason is on the record.**
> The anchor step above was done deliberately and by derivation. Re-pinning that
> witness *as a step in a bulk pass* is a different act, and it is what took
> `main` red on 2026-08-19: both anchors
> collapsed to one string, **262 correctly-stamped muon witnesses flipped to
> `Q0_FLIP`** (`Q0_OK` 654 → 392), and every `ideal_muon` producer hard-failed —
> including, circularly, the one that regenerates the anchor. `q0_repin_sweep.py`
> carries an `ANCHOR_DEFINING` exclusion for exactly this; **do not remove it** and
> do not re-pin that file as a step in a bulk pass. Note also that C is a **live**
> derivation over a CODATA input, so unlike A it moves whenever that table is
> updated — accepted deliberately as the price of reproducibility from a published
> source. Migration scope and staging: bean `qou-tekx`.
>
> **🛑 OWNER RULING 2026-08-15 — convention D canonical (C excised); proton pin
> canonical; colour weighting canonical.** Verbatim: *"convention D is
> convention. excise convention C."* / *"similarly, use proton pin and color
> wighting"*. Record, measured blast radius, and ordered tranche plan:
> [`docs/audits/2026-08-15-owner-ruling-convention-d-proton-color.md`](../../docs/audits/2026-08-15-owner-ruling-convention-d-proton-color.md).
> It supersedes the `disputed` registration of the `qbeta-decay` trace channel
> (PR #5111) and answers the trace-convention registry's one
> `owner_decision_required`.
>
> - **R1 — convention D (`z = q³/(q²+1)`) canonical; C (`z = √q/(q+1)`)
>   excised.** **Largely a RE-AFFIRMATION** — the 2026-08-09 ruling had
>   already excised C. R1's new work is the two surviving carve-outs: the
>   `qbeta-decay` channel registered `disputed` (PR #5111) and the registry's
>   one `owner_decision_required`. It removes the *convention* question from
>   `tools/pyhecke/gram.py::z` but **not** the Gram singularity under D —
>   that is a numerical blocker, bean `qou-cds2`.
>
>   **A clean detector run is NOT evidence the C surface is clear.**
>   [`scripts/convention-c-producer-audit.py`](../../scripts/convention-c-producer-audit.py)
>   once reported **0 actionable C producers**. That count was real but
>   **narrow**: it keyed on *assignment targets*, so a convention-C value
>   **returned from a function** was structurally invisible to it. Measured on
>   `main` 2026-08-16 — **7 files** returned `1/(√q + 1/√q)`, which is
>   `√q/(q+1) = z_C` *exactly* (`0.49932…` against D's `0.61268…`).
>
>   **Measured surface, 2026-08-24.** The `computations/` side is no longer
  unmeasured: `scripts/convention-c-producer-audit.py` reports **26 actionable**
  sites after the `regime_scanner` fix — 14 live producers, 11 probes, 1 in the
  **generated** `qou-mass/_internal/` mirror — against 14 further sites that are
  *deliberately* C-named comparisons and are not defects. Two cautions for
  whoever drains it. First, the mirror site
  (`qou-mass/src/qou_mass/_internal/_li_2_q_util.py:312`) must **not** be
  hand-edited; its source is `computations/_li_2_q_util.py`, which carries the
  same C at lines **302 and 312** and is load-bearing (`vol_density_*`), so
  changing it moves real numbers. Second, the detector labels `qou-mass` a
  **"SHIPPED PACKAGE"**, which contradicts this document's own measured row
  above — it is **not on PyPI** (404) — so do not treat that label as a reason
  to leave the site alone. The `content/` side was measured the same day:
  of 12 grep matches only **5** carried live unscoped C, the other 7 being
  correct records; 4 of the 5 are migrated and the fifth is a refutation whose
  scope under D is being established separately.

  **Status 2026-08-16, corrected 2026-08-24.** The detector now scans return
>   forms, and those seven are migrated, so *that* spelling is closed. This then
>   named `pyhecke/gram.py:634` (`z_mp`) as **the only return-form C site left in
>   the tree** — stale in both coordinates by the time it was written. `z_mp` is
>   at **line 645** and is **convention D**: its docstring reads *"z = q³/(q² + 1)
>   … MIGRATED 2026-08-16 (bean `qou-cds2`)"*, and the module's `_Z_FRAC =
>   _Q_FRAC**3 / (_Q_FRAC**2 + 1)` is D arithmetic. The paragraph was stamped the
>   same day as the migration, which is presumably how they crossed.
>
>   **Do NOT read that as "the return-form surface is clear."** The named instance
>   is retired; the count is not. Re-run 2026-08-24, the detector still reports
>   **1 site in `tools/pyhecke` as "C with NO registry row (unexplained)"**, and
>   this correction did **not** identify it.
>
>   **IDENTIFIED AND CLOSED 2026-08-24.** It is
>   `tools/pyhecke/python/pyhecke/regime_scanner.py:94`, inside `scan_h2_molecule`'s
>   `v_std`: `z = mp.mpf(1.0) / (mp.sqrt(q) + mp.sqrt(qi))`, which is
>   `√q/(q+1) = z_C` — unlabelled, no comparison rationale, no registry row.
>   Migrated to `z_D = q³/(q²+1)`; the detector now reports **26** actionable
>   sites and no `tools/pyhecke` row. The migration is behaviour-safe rather
>   than merely believed to be: the module has **zero importers** in the repo
>   (the only other hit is a sibling worktree's copy of itself) and **no
>   committed witness** references `scan_h2_molecule` or `rank_drop`, so the
>   crossings it reports change without invalidating any recorded number.
>
>   **The `.lean` surface has never been counted, by this or any other tool
>   (measured 2026-08-26, bean `qou-cxjq`).**
>   [`scripts/convention-c-producer-audit.py`](../../scripts/convention-c-producer-audit.py)
>   walks the tree four times and every one is `rglob("*.py")` — lines 635, 760,
>   785, 930. There is no `.lean` path in it. Its numbers are correct and
>   correctly scoped; they are simply not *about* Lean, and nothing else covers
>   Lean either. So do not read any figure in this section as an `.lean`
>   all-clear. **Nor is there one elsewhere in this document:** the single
>   "**0** in `.lean`/`.ts`" claim above belongs to the **Λ vs Cl₂ naming**
>   guard (`qou-zdz5`), a different defect class — the two were conflated once,
>   by shape rather than subject, in a bean about detector blindness.
>
>   Measured directly with
>   [`scripts/lean-markov-convention-audit.py`](../../scripts/lean-markov-convention-audit.py)
>   (which the producer audit structurally cannot do), the Lean
>   Markov-parameter surface is **22 convention-C *definitions* across 18 files,
>   under 3 spellings**, against **24** in convention D — roughly half the
>   Markov-parameter definitions in the Lean tree. **Quote `defs`, not total
>   sites:** the scanner reports 150 sites, but a `q³/(q²+1)` inside a proof
>   *mentions* a convention while one inside a `def` body *defines* it, and
>   conflating them inflates the count several-fold. **Not all 22 are defects**: the same script triages
>   them **14 actionable / 8 deliberate**, where deliberate means the site
>   announces itself (a `_legacy` name, an `@[deprecated]`, or a docstring saying
>   convention-C / comparison / historical). That is evidence of *intent*, not a
>   clean bill — a deliberate C object can still be cited as though it were D. An earlier hand-verified pass in
>   the audit below reported 7 across 6 files and was an undercount. And **`markovZ` is five
>   declarations spanning both conventions** — three C (`markov-trace-factorization`,
>   `QBetaCategoricalPrecisionLadder`, `HoefsmitV21CosSymmetrization`) against two
>   D (`MarkovBondRule`, `y-lambda-recipe-from-partition`). Same name, opposite
>   values: `z_C(q₀) = 0.49932…` vs `z_D(q₀) = 0.61268…`. Only **3** of the 7 use
>   the square-root-variable disguise (`u/(u²+1)` or `s/(s²+1)` with `u² = q`);
>   the other **4 write `Real.sqrt q` in plain sight** and are trivially
>   greppable — the surface is unscanned, not invisible-in-principle. Note also
>   that the Tier-2 migration which replaced `Real.sqrt` with a generic
>   `markovZ (u : R)` **did not change the convention**: it removed the square
>   root, which was its stated goal, and left C harder to see. Table and
>   per-site verdicts:
>   [`docs/audits/2026-08-26-convention-c-in-lean-and-the-markovz-overload.md`](../../docs/audits/2026-08-26-convention-c-in-lean-and-the-markovz-overload.md).
>
>   **🛑 RE-MEASURED 2026-08-29 (PR #5972) — every figure in the paragraph above
>   has moved, and one has moved in a direction worth noticing.** Run the same
>   two scripts before quoting any of them.
>
>   | quantity | recorded above | measured 2026-08-29 |
>   |---|---|---|
>   | `.lean` convention-C **defs** | 22 across 18 files | **14** |
>   | of those, actionable / deliberate | 14 / 8 | **0 / 14** |
>   | `.lean` convention-D defs | 24 | **38** |
>   | `computations/` actionable (shape audit) | 26 | **9** (7 registry-blocked on `qou-cds1`) |
>   | `markovZ` declarations | 5 (3 C, 2 D) | **13** (3 C, 10 D) |
>   | `content/` live unscoped C | 5 of 12 grep matches | **3** |
>
>   **The Lean surface reaching 0 actionable is real progress, not a detector
>   getting weaker** — the C defs that remain all announce themselves. But
>   `markovZ` went the OTHER way: 5 declarations became **13**, still spanning
>   both conventions. The paragraph above names `markov-trace-factorization` and
>   `QBetaCategoricalPrecisionLadder` as two of the three C `markovZ`; **both are
>   now D**. The live C three are `HoefsmitV21CosSymmetrization` (the
>   convention-neutral kernel), `EigenphaseCarrierVacuity`, and
>   `q-beta-cos-resummation`. So a name that spans two conventions keeps
>   accreting declarations while the convention question underneath it is being
>   settled — the overload is a naming defect that migration does not fix, and
>   it is tracked as bean `qou-961o` with the rename proposal and the
>   `lean`-direct verification recipe.
>
>   **RESOLVED 2026-08-29 (session tender-keller).** The three C `markovZ` were
>   renamed so bare `markovZ` now means convention D uniformly:
>   `EigenphaseCarrierVacuity` and `q-beta-cos-resummation` → `markovZC`;
>   `HoefsmitV21CosSymmetrization`'s convention-neutral kernel → `cosKernel`.
>   All three are file-local (no cross-file consumers) and `lean`-direct clean;
>   the 10 D declarations keep the `markovZ` name (one convention for the bare
>   name — re-measured 2026-08-29: **9 bare `markovZ`, all D**).
>
>   **But "no collision" is wrong, and the rename is what created the new one.**
>   `markovZC` (**upper** C) is convention C; `markovZc` (**lower** c), at
>   `categorical-chain-convergence-mechanisms.lean:83`, is convention **D**.
>   They differ by one letter's case and mean opposite things — `0.4993203342`
>   vs `0.6126880371` at the proton q₀, 0.113 apart. A case-insensitive grep
>   cannot separate them. Resolve any `markovZ*` to its definition body before
>   reasoning about its value; the suffix is now actively misleading rather
>   than merely absent. Bean `qou-961o` (reopened scope).
>
>   **RESOLVED 2026-08-29 (#6015), and the docstring was the worse half.**
>   `markovZc` is renamed to bare `markovZ` (convention D, matching the other
>   ten), so `markovZC` has no case twin. Underneath the collision its
>   **docstring** read *"z = 1 / (√q + 1/√q)"* — convention C — above a body
>   computing `q³/(q²+1)`. Name and docstring agreed with each other and both
>   were wrong; only the body was right. Docstring corrected to the body.
>   **Agreement between two labels is not evidence about the third thing.**
>
>   **And the `computations/` figure is NOT a measurement of the C surface.**
>   26 → 9 is real drain, but both numbers count only what a shape-matcher can
>   see. Measured by VALUE with
>   [`scripts/convention-c-value-audit.py`](../../scripts/convention-c-value-audit.py)
>   (new, PR #5972 — it evaluates each binding at two sample points instead of
>   matching its shape), `computations/` holds **85 confirmed convention-C
>   bindings**, of which **21 are reported by the shape audit NOWHERE** — not
>   actionable, not deliberate, not at all. All 21 use the sqrt-variable
>   spelling (`1/(sq + 1/sq)` or `u/(u²+1)` with the variable equal to `√q`).
>   That is the 14th entry for the blindness taxonomy and it hides BOTH buckets
>   at once, so draining the shape audit to zero would not end the excision.
>   Confirmed from the other side: five of those sites were registered in
>   `blocked_on_rederivation` on 2026-08-29 and the audit's printed count did
>   **not** move, because it never counted them. Live per-tree value counts —
>   `computations/` 85, `qou-mass/` 1 (the generated mirror of the deliberate
>   `_wenzl_constants_convention_C_HISTORICAL`), `tools/` **0**, `content/` 0.
>   Remainder tracked as `qou-t9r1`; the four sites that cannot be migrated by
>   substituting `z_D` at all are `qou-pmkh`.
>
>   **The posture below still does not change**, and the remaining 26 are the
>   reason. Closing one shape does not
>   close the class —
>   [`docs/audits/2026-08-15-detector-blindness-taxonomy.md`](../../docs/audits/2026-08-15-detector-blindness-taxonomy.md)
>   catalogues **fifty-eight** rows (re-counted 2026-10-12 with the anchored regex after #7583 merged as row 57 and #7734 as row 58, both renumbered on merge; previously fifty-six, re-counted 2026-10-10, twice in one day as `main` appended a row each time; 46 landed 2026-09-14
>   in `81a8ac98b9` after this line last said forty-five, then 47 and 48 landed,
>   49 is PR #7401's — which arrived numbered 46 and had to be renumbered on
>   merge — then PR #7318's two merged in at 50-51, main took 52-54, and **55 is
>   PR #7553's**, the prediction path that does no arithmetic, which arrived
>   numbered 50 and had to be renumbered on merge for the same reason #7401 did.
>   So **re-count before citing any number here, including this one.**
>   **Measure it with `grep -cE '^\| [0-9]+ \|'`, anchored.** A naive
>   `^\| [0-9]` reads **57**, because it also matches a second table's two rows
>   — and the trap is sharper than a two-row overcount: on `main` before this
>   merge the naive regex read 51, which was exactly the true count at an
>   earlier moment, so the wrong command and the right one have each been
>   correct at different times and neither can be checked against this sentence.
>   🛑 **And main's own version of this line read "fifty-one" against a table
>   that already held 54** — measured at the merge, anchored: main 54, resolved
>   55. A count line stating the lesson about count lines was itself three
>   behind, which is the fourth time this sentence has gone stale while warning
>   you not to quote it. 🛑 **Then it went stale AGAIN the same day, on the same
>   branch, for the same reason** — `main` appended a 55th row while the branch
>   held a 55th of its own, so the branch row became 56: measured at that merge,
>   anchored main 55 / resolved 56 (naive 57 / 58), and `main`'s own tail line in
>   `docs/audits/2026-08-15-detector-blindness-taxonomy.md` read **49**. Twice in
>   one day is the signal: this is not a number that goes stale occasionally, it
>   is a number that is stale by default. And the
>   groups
>   below split the FIRST THIRTY-FOUR seven ways — only the first group is
>   about conventions at all. **Rows 35-51 are NOT in this list**, and the
>   notes that follow describe only 35-46; 47-51 are in the table and are
>   unsummarised here: 35 (the
>   identifier's alphabet), 36 (the direction of the cast), 37 (the numerator
>   is an applied argument), 38 (the value audit's variable resolution),
>   39 (the freshness is on the wrong object), 40, which is the first row
>   in the table whose failure runs the OTHER way — an over-matching grep that
>   fails to a false **COVERED** rather than a false all-clear, so it ends the
>   search instead of prolonging it — 41 (the query's character encoding), and
>   **42-44, which are one arc and the sharpest group in the table**: 42 is the
>   body SHAPE of a self-assuming projection (an applied SINGLE field was
>   unseen, so the case where the conclusion is universally quantified — the
>   NORMAL case — was invisible by construction, 26 → 42 hits), and 43 is scan
>   SCOPE on the `--review-ledger` write path, found while fixing 42 and
>   **destroying 106 of 329 committed adjudications in the process**. Both are
>   repeats of a repair the corpus had already made once: 42's fix exists one
>   arity over as `APPLIED_TUPLE_PROJECTION`, and 43 is row 33 a second time on
>   the same API, where the `--json` path refuses a partial scan and the ledger
>   path never got the rule. **44 is the third**, and it is the one to
>   internalise: the ledger seeds only candidates whose exemption text matches
>   the literal `triage pending`, and a sibling emit site spells its reason
>   `derivation pending` — so 34 candidates were exempted into silence rather
>   than queued, while a code comment eight lines above the bug asserted they
>   "still enter the review ledger". Rows 33, 43 and 44 are one lesson said
>   three times: **a queue is only a queue on the paths that actually write to
>   it, and an exemption is only a deferral if the thing it defers to can see
>   it.** Do not read an empty ledger, or a clean `--check-ledger`, as evidence
>   about the corpus.
>
>   **46** is the newest — **the PROOF TERM'S GRAMMAR**: `lean-self-assuming-audit.py`
>   had a rule for a bare binder and one for a single qualified projection, and
>   the character `⟨` occurred NOWHERE in the file, so every CONJUNCTIVE form of
>   a self-assuming projection — Lean's anonymous constructor — was invisible.
>   Landed by a sibling in `81a8ac98b9`; see
>   [`2026-09-14-conjunctive-self-assuming-blind-spot.md`](../../docs/audits/2026-09-14-conjunctive-self-assuming-blind-spot.md).
>
>   **45** is about an ALGEBRAIC signature rather than a
>   spelling: `q**2 - 2*q - 1`, the factor identifying the retired Q_β base,
>   is also written with the **absolute value pre-resolved**
>   (`2*q + 1 - q**2`, legitimate since `q₀²−2q₀−1 < 0`, so no `abs()`
>   appears) and in **Horner form** (`q*(q - 2) - 1`) — a 45 % undercount,
>   29 → 42 files, the corrected set including `qbeta_ck_cache.py`, the
>   canonical `c_k` producer. Its reusable half is a rule about AUDITS and it
>   is row 44's twin from the other side: 44 is an exemption the queue cannot
>   see, 45 is a **calibration check that certifies itself**. The audit's was
>   a hardcoded `check(..., True, ...)`; replacing it with one that resolves
>   known consumers to their actual bucket and FAILS on a miss is what exposed
>   the blindness. **An audit that self-certifies its calibration cannot
>   discover its own blind spot** — 29 would otherwise have shipped with a
>   clean 3/3 beside it.
>
>   **46-47** are the newest and are one pair: *what a clean float64 signal
>   does NOT tell you.* **46** is the one to internalise, because it is a
>   blind spot in GREP rather than in an audit — reviewing `mpf(str(Q))` /
>   `mpf(Q)` by pattern, where `Q` is assumed to be the float64
>   `q_parameter.Q`. **`from q_parameter import Q_MP as Q` rebinds that
>   name**, so byte-identical call text is a float64 cap in one file and a
>   harmless decimal round-trip in another: measured, 3 of 8 casimir sites
>   were never caps, and the round-trip loss is **4.406e-70** against a cap's
>   **2.725e-17**. `f64_into_mpmath_audit.py` gets this RIGHT — it tracks the
>   import `asname` — and I was one step from filing a blind spot against a
>   `completed` bean (`qou-tj98`) and the ledger resting on its tier exiting
>   0. **The audit reads bindings; grep reads spellings.** **47** is the
>   corollary on the other gate: the **raw-float64 ratchet is evidence about
>   the RECORDED value, never about the computation** —
>   `casimir-macdonald-probe` read **0** on it while its producer computed
>   every value from a double, and fixing that moved 183 of 405 fields.
>   Corollary for ranking: its baseline says 196 and its live count was 0, so
>   **rank off disk, never off the baseline**, which never moves down by
>   design. Beans `qou-lz8f` / `qou-840k`, PR #7318:
>
>   - **1-16** — detector-blind *spellings* of convention C.
>   - **17-21** — the `qou-t9r1` family. These blind an *exemption* or a guard
>     rather than a detector: a labelled two-arm comparison whose D arm is a
>     call, a sibling scope, a derived closed form, a Lean declaration, or
>     unreachable to an mpmath-only guard, so each is reported as a leak
>     forever.
>   - **23-24** — `qou-4lbh`, the Lean statement-carrier arc: a defect that is
>     an **absent** field rather than a wrong one, and a carrier written as
>     `def … : Prop` instead of a `class`/`structure`.
>   - **22, 25, 26** — the NO-FLOAT64 / witness arc, and the three of them are
>     ONE root worth naming: *the interesting text is assumed to be a `str` in
>     the AST, at the call.* 22 read a call's operands positionally and so
>     examined 13 % of a corpus that writes 87 % of its calls with keywords
>     (`MEASURED: 0` against a true 56). 26 could not see a witness key written
>     as a keyword argument, because that key is an identifier. 25 could not see
>     a literal reaching an assertion through a **list slot** two hundred lines
>     up. Two different audits, two days apart, same assumption.
>   - **27-32** — `qou-dke6` / `qou-sof3`, and unlike every group above these
>     are **six blind spots in ONE detector**, found one at a time while it was
>     used. All six are about the SHAPE of the data around the fields, never
>     the fields themselves: a hoisted **wrapper** (54 of 241 matches, each
>     solve counted twice and the hoisted copy manufacturing a phantom
>     "no primal"), a **column-wise aggregate** whose `y0_star` is a list not a
>     scalar, a **prefixed key** (`lp_x_star_str`) reported as absent while the
>     record carried two primals, a **numeric proxy for a structural fact**
>     (`duality_gap != 0` taken to mean a solve happened — wrong on 6 of 9,
>     since a closed-form dual's gap is 0 by construction and four producers
>     never call a solver at all), an **SDP matrix primal** where a vector was
>     assumed, and a **threshold cliff** (62 flagged at 0.96, 7 at 0.98, with
>     the one confirmed positive ranking 59 of 146). The corrections ran
>     105 → 56 and 84 → 44 → 15 → 3 → 0, **every one making the problem
>     smaller**, and one of them nearly reached the owner as a contract change
>     that would have turned 29 correct records into violations.
>   - **33** — `qou-3ral`, and it is its own group: the guard is installed on
>     one of an API's several **write paths**. `WitnessBuilder` has three
>     routes into the anchor vocabulary — `stamp_staleness_metadata`
>     (guarded), `save(extra)` (a bare `witness.update`), and `wrap_legacy`
>     (payload keys emitted verbatim by `build()`) — and the one live
>     off-vocabulary producer travels the third. Not about data shape at all,
>     which is why it is not in the 27-32 family.
>   - **34** — `qou-t0wm`, and its own group because it blinds a detector by
>     what an author **NAMED** a quantity rather than by shape or write path.
>     An identifier matching `delta`/`err`/`resid` that also reaches both sides
>     of a comparison was taken to mean the quantity IS the residual. An
>     **error-propagation formula** mentions the measured quantities for
>     exactly the same reason the residual does —
>     `borromean_mass_MeV_err = sqrt((ratio_err·m_e)² + (ratio·m_e_err)²)` is a
>     1σ propagated uncertainty and entirely correct. The discriminator is that
>     **a residual is a difference**: requiring a `Sub` in the provenance keeps
>     the `qou-tol0` positive (`delta = M_derived − M_obs`) and drops the class.
>     Two things make it worth its own row. It was found by running the audit
>     **on a fix made with that audit** — the repaired producer was still
>     reported blocking. And the tier had fired on **nothing** on `main`, so
>     the false positive was latent: **zero hits is not the same as verified
>     sound**, and the audit doc asserted the second having measured only the
>     first.
>
>   Several were found *by* detectors written to catch the previous blind spot —
>   row 26 in the output of the audit that introduced it. Quote the split, not
>   the total, because folding the last ten into the C figure inflates exactly
>   the number this note exists to keep honest.
>   (This line has been stale SIX times — *thirteen* at 15 rows, *sixteen*
>   at 17, *eighteen* at 21, *twenty-two* at 26, *thirty-five* at 39 — and on
>   the fourth fix I first
>   wrote "twenty are spellings", miscounting the very split I was adding. On
>   the fifth, the agent adding rows 25-26 called them "the 17th and 18th"
>   in a commit, a bean and a PR comment before re-counting. On the sixth the
>   agent adding row 40 wrote "they split EIGHT ways" in the same edit that
>   fixed the row count — inventing a group count while correcting a row count,
>   when the group list had in fact stopped covering the table at row 34.
>   **Re-count the table; do not trust this sentence, including this
>   parenthesis.**) So: **treat
>   the remaining C surface as UNMEASURED rather than clear — and do not launch
>   a corpus-wide sweep off any of these numbers.** R1 settles which convention
>   is canonical; it does not tell you how much code still disagrees.
>
>   **The counter-move, when the result is exact and symbolic: test the ANSWER,
>   not the source.** Every detector above keys on how the convention was
>   *written*; the algebraic form of the result keys on what it *is*. The Markov
>   peel's deuteron denominator factors as `192·q²³·(q²+1)³` — one `(q²+1)` per
>   peel, because `z = q³/(q²+1)`. Convention C leaves half-integer powers and
>   cannot produce it, so *"`(q²+1)` divides the denominator"* is a complete
>   convention test needing no source, no `z` grep and no anchor
>   (`computations/markov/peel_anchor_identification_probe.py`, #5190). A value
>   cannot be stale, mislabelled, re-spelled, or inherited from a stale record
>   and still factor correctly.
>
>   Two examples of why the count is not the answer. The first has since
>   **moved, and is recorded because the moving is the point**: this named
>   `pyhecke/atom.py:691` binding a C `z_mark` consumed at `:713`. Measured
>   2026-08-24, `z_mark` occurs **once** in that file, at **line 720**, and it is
>   a **comment** — `#   local  z_mark = 1/(q^½ + q^-½) = 0.4993203  ← convention
>   **C**` — so there is no binding for a waiver to cover, and an AST-verified
>   detector cannot see it at all. Whether the binding was migrated or merely
>   re-spelled is **not** settled here. Second, a *declared* site is not a fixed
>   one — the audit's `DECLARED C in evaluators.z, R10-waived` bucket stays
>   **actionable** by design.
>
>   Three named instances in this one section have now gone stale between being
>   written and being read (`z_mp`, `z_mark`, and the `y_lambda_at` trap two
>   sections down). That rate is itself the argument for the posture above:
>   **cite the rule, re-measure the instance.**
> - **R2 — proton pin canonical.** Reaffirms the 2026-08-07 directive
>   immediately below; nothing in that directive changes. The *ideal CAL-2
>   definition* (`𝔇_β`, proxy `m_μ/m_e`) is untouched — R2 governs which pin
>   code **evaluates** at, not what the calibration **is**.
> - **R3 — `bring_color_weighted` canonical** as the p/n convention. Six live
>   non-comparison files are still off-canon (bean `qou-cds4`).
>
> **The Q_β `c_k` ladder is convention-C-frame throughout and has not been
> re-derived** (bean `qou-cds1`) — see the convention note on the `c_k`
> truncation-order banner earlier in this document before wiring or
> un-wiring any `c_k`.

> **🟧 OWNER DIRECTIVE (2026-08-07) — ALL AGENTS AND ALL PRODUCTION CODE
> DEFAULT TO THE EXPERIMENTAL (PROTON) ANCHOR.** When any code, probe,
> witness, dashboard, or agent needs a numerical `q₀`, the default is the
> **experimental / Physical-Observations** pin — proton, `m_p/m_e`,
> `q₀ ≈ 1.1099785827513808`, i.e. `q_parameter.Q` /
> `tools/qou-substrate/.../constants.py::Q`. **Do not read a muon-pinned
> value into new compute.** This supersedes the previous default in which
> the `computations/` layer silently supplied the muon pin.
>
> **What this does NOT change.** The *ideal mathematical* canonical is
> still CAL-2 = `𝔇_β` with proxy `m_μ/m_e` — that is the **definition** of
> the calibration and is unaffected. The directive is about which
> **numerical evaluation** code defaults to, not about redefining the
> 3-CAL triple. Prose describing the canonical derivation chain keeps the
> ideal framing; *compute* uses the experimental pin.
>
> **Never straddle the two layers inside one quantity.** Mixing an
> ideal-layer input with an experimental-layer input in a single computed
> number is a defect regardless of its size. Worked example + measurement:
> the μ₃ Fréchet probe took `y_λ` from the then-muon-built cache while
> evaluating `χ_λ` at the proton `q₀` — an 11.54 ppb layer separation (=
> the μ–p substrate tension itself), ~1e-7 relative on the result. See
> [`computations/deltalambda/mu3_anchor_consistency_probe.py`](../../computations/deltalambda/mu3_anchor_consistency_probe.py)
> and [`docs/audits/2026-08-07-mu3-door-status-consolidated.md` §4ter](../../docs/audits/2026-08-07-mu3-door-status-consolidated.md).
> *"then-"* is load-bearing: that cache was re-derived and re-pinned to proton
> in the 2026-08-09 convention-D cascade, so the incident is history and the
> **discipline** is what generalises. See the closed-case note below.
>
> **The shape to check for (the rule; its named instance is now closed).**
> A cached-witness accessor that serves precomputed data **when the caller's
> `q` matches the value the cache was built at** is a straddle waiting to
> happen: that gate is satisfied *trivially* when the caller passes the package
> constant itself, so an ideal-layer cache reaches an experimental-layer caller
> with **no signal that a layer boundary was crossed**. Audit any accessor with
> that shape.
>
> **🛑 The instance this rule used to name — `y_lambda_at` — no longer has the
> shape (corrected 2026-08-23, bean `qou-c1ya`/`qou-vu19`).** This paragraph
> read *"`wedderburn_jones_markov.y_lambda_at(n, q)` returns the cached
> muon-built `y-lambda-at-q0.witness.json` whenever `|q − q_parameter.Q| <
> 1e-12`"* and told you to call `y_lambda_at_q0_mpmath` instead. **That
> describes pre-2026-08-09 behaviour.** Read at the body rather than the
> docstring — the live function is five statements:
>
> ```python
> if q_val is not None:
>     return y_lambda_su_n(n, mpf(str(q_val)), 2)   # the CALLER's q
> return y_lambda_su_n_symbolic(n, Q_SYM, 2)        # symbolic, anchor-free
> ```
>
> No `.witness.json` anywhere in it, and `y_lambda_su_n` is read-only
> ("writes no witness, runs no producer") — the whole call cone is cache-free.
> The gate and the cache load moved into
> `_y_lambda_at_convention_C_HISTORICAL`, which is **dead** (convention C,
> excised 2026-08-09). So `y_lambda_at` is **anchor-neutral**: calling it says
> nothing about a producer's layer.
>
> **Do not "fix" call sites on the strength of the old wording.** Measured
> cost of trying: promoting `y_lambda_at` to a muon *identifier* check in
> `q0_producer_pin_classifier` — which is exactly what the old paragraph
> invites — reclassified **56 producers** from `proton` to `BOTH`, and `BOTH`
> shields a producer from triage as a possible deliberate comparison. It would
> have hidden 56 clean files behind an association the code no longer has.
> `y_lambda_at` has been removed from that classifier's `MUON_ARTIFACTS`.
>
> **The rule above still stands, and has been measured: zero live instances.**
> [`computations/audits/cached_accessor_shape_audit.py`](../../computations/audits/cached_accessor_shape_audit.py)
> keys on **provenance** (a name assigned from a file read, at module level or
> via `global` in a loader) rather than on a list of constant names, and
> requires the gate to involve a **caller argument** — without that it returns
> 34, almost all plain memoisation. Its `--selftest` fails unless the known
> dead positive is detected, so a future narrowing cannot report a clean tree
> the way a name-keyed version did. Current result: **2 hits, both the dead
> historical function and its generated `qou-mass/_internal/` mirror.**
>
> **The μ₃ Fréchet incident above is unaffected** — 11.54 ppb, `y_λ` from the
> muon-built cache against `χ_λ` at the proton `q₀`, is a real measured
> straddle and the reason the rule exists. Only the *mechanism* has changed.
>
> **Two producers bypass the accessor and read the cache file directly** —
> `probe_theta_carry_binding.py` and `delta_lambda_empirical_tabulation.py`.
> They get D-at-proton, which is correct; noting them so a future reader does
> not conclude the accessor is the only path to that file.
> Independent evidence for the same correction:
> [`docs/audits/2026-08-23-y-lambda-cache-agents-md-staleness.md`](../../docs/audits/2026-08-23-y-lambda-cache-agents-md-staleness.md).

The substrate modulus q₀ has **one** value but **two** documented pins
(authoritative corpus:
[`knots-particles-confinement/three-calibration-discipline.md` §3](../../folio/quantum-observable-universe/knots-particles-confinement/three-calibration-discipline.md),
[`observations/epistemic-status-of-calibrations.md`](../../folio/quantum-observable-universe/observations/epistemic-status-of-calibrations.md),
[`mass-theory/rem-qstar-decay-sector-q0.md`](../../folio/quantum-observable-universe/mass-theory/rem-qstar-decay-sector-q0.md) — the decay-sector point `q*`, which is **conditional on (H1)** and is **NOT** an independent third determination; see registry §9f):

> **Dead citation corrected 2026-08-11.** This list previously named
> `observations/substrate-anchor-alternatives.md`, which **does not exist**
> anywhere in `content/` or `docs/` — an authoritative pointer in this document
> resolving to nothing. Replaced with the live block covering the alternative
> (decay-sector) anchor. Found while adding the §"Which pin the numbers
> actually use" subsection to `epistemic-status-of-calibrations`.
>
> **Descriptive clause corrected 2026-08-15** (PR #5074, bean `qou-kh7e`). The
> replacement first read *"— the third, decay-sector determination of the same
> modulus"*. There is no such determination: `q*` is root-found on
> `S(q) = c₃(q) + Vol(4₁)` where `c₃ = (Q_β^exp/Q_N2 − 1)/u³` is **extracted
> from experimental Q_β**, so locating it **presupposes (H1)**
> `c₃^even = −Vol(4₁)`. It is independent of the two **mass** pins only, which
> is weaker and different. **Two** pins; μ–p is a **two-way** tension. The
> dead-citation fix above stands — only the clause describing the block was
> wrong.

| Layer | q₀ pin | m_μ status |
|---|---|---|
| **Ideal / canonical 3-CAL** | **CAL-2 = 𝔇_β**, pinned via its proxy `m_μ/m_e = Vol(4₁)/ℏ_q²` | proxy/anchor **input** — exact *by construction* when used to pin q₀ |
| **Experimental / Physical-Observations** | **m_p/m_e** (0.017 ppb; re-pin 2026-05-28) | **9.49σ on the RATIO / 9.70σ on the MASS** — say which (see the note below); misses L2 100× by **970.2×** (211.2 ppb) — the μ–p substrate tension |

> **🛑 "9.5σ" and "9.70σ" are the SAME residual against DIFFERENT σ, and
> neither is stale — do NOT sweep one into the other (measured 2026-09-14).**
> The residual is one number, `err_ppb = 211.20`. It is divided by two
> different published uncertainties, and this table cell used to carry one of
> each with no label, which is what makes the sweep look obviously right:
>
> | denominator | σ | t | source |
> |---|---:|---:|---|
> | **σ on the RATIO** `m_μ/m_e` | 22.247 ppb | **9.4934σ** | `qou_substrate.constants.MASS_RATIO_MU_E_ERR = 4.6e-6` over `206.7682827` |
> | **σ on the MASS** `m_μ` | 21.768 ppb | **9.7022σ** | `per-observable-100x-status.witness.json` row `m_mu`: `sigma_exp_MeV 2.30000e-6` over `codata_MeV 105.658375496`, published as `sigma_exp_ppb 21.77` |
>
> **The ratio σ is the right denominator for a residual on the ratio
> relation** `m_μ/m_e = Vol(4₁)/ℏ_q²`, which is what CAL-2 actually asserts;
> the mass σ is what the L2 dashboard scores against, and every *dashboard*
> figure — `211.2`, `21.77`, `target_100x_ppb 0.2177`, `miss_factor 970.2` —
> is mass-denominated. So a cell quoting `970.2×` alongside a bare `9.5σ` is
> mixing frames, even though both halves are individually correct. Quote the
> denominator, or quote both.
>
> **This was already adjudicated and the adjudication was already durable** —
> `epistemic-status-of-calibrations.ts`, `authorNotes` (bean `qou-silm`):
> *"Different denominators, not a stale figure — do not 'reconcile' them."*
> It was invisible from here, which is why it is restated here.
>
> **It is also not a CODATA-edition artifact**, the other tempting reading:
> at CODATA 2018 the ratio figure was **9.534σ** (recorded in
> `mu-p-residual-two-readings.ts`), at CODATA 2022 it is **9.4934σ**. The
> 2026-08-22 re-pin moved it by 0.04σ and it rounds to 9.5 on both sides, so
> the edition change did not make `9.5σ` wrong.
>
> Every live content block that says `9.5σ` says it of the **ratio**, in a
> sentence that names the ratio or the 22 ppb, and is correct as written:
> `epistemic-status-of-calibrations.md`, `mu-p-residual-two-readings.md`
> (which shows `σ_exp ≈ 2.2e-8` inline), `three-calibration-inputs-context.md`.
> Leave them.

The proton re-pin is a **precision substitution within the same
overdetermined H¹ datum — NOT a 4th calibration and NOT a change to
CAL-2.** (CAL-1 = m_e; CAL-2 = 𝔇_β, proxy m_μ/m_e; CAL-3 = 𝔇_π, proxy
m_π; Q_β = ℏ/𝔇_β is the **CAL-2 proxy**, not CAL-3 — see the decay-width
cheat-sheet ruling above.) Pin on the most precise ratio so the unavoidable ~11.6 ppb
theory residual lands where least significant (proton-anchor → 9.49σ on the
muon ratio; muon-anchor → ~1.4e4 σ on the proton ratio — that figure read "~4000σ" until
2026-09-04 and was the CODATA-2018 one, computed against σ(m_p/m_e) = 0.06 ppb;
at the live 0.017 ppb the same 243.86 ppb miss is 1.4e4 σ, and the two-line rule
above already carries the tighter σ).

**STRICT rules:**

1. **Every precision / accuracy / prediction artifact** — the L2 100×
   dashboard, `per-observable-100x-status`, accuracy audit docs,
   "N/7 met" counts — **must report m_μ as the proton-anchored
   prediction (970.2×, FAIL), never "exact / ~0 ppb / MET".** An m_μ
   value ≈ CODATA computed at the muon q₀ is the CAL-2 calibration
   tautology ("equality by construction"), **not** an accuracy win.
   **The same rule applies at CAL-1, and was not being applied.** `m_e` is
   the CAL-1 input that fixes the MeV unit; its `err_ppb` is *defined*
   zero, not measured. Scoring it as a "beat" is the identical tautology
   this rule forbids one line above. The canonical L2 count is therefore
   **1/6 scoreable** — `m_K/m_π` alone; `scoreable_total = 6` (α_em⁻¹ row added 2026-09-07, `d626761a34`; 238.3×) — **not** 1/5, 2/7, 3/7 or 4/7.
   Quote `beats_100x_scoreable` / `scoreable_total`; `beats_100x_count = 2`
   is retained in the witness for consumer compatibility and **must not be
   quoted as an accuracy result** (corrected 2026-08-18).
2. **Two q₀ live in the repo; do not conflate them, and default to the
   proton one (owner directive above):**
   - **Package layer** `tools/qou-substrate/.../constants.py` (`Q`,
     `q_at()`, `Q_50_DIGIT_STR`) is **proton-pinned**
     (`_solve_q_proton_f64`), q₀ ≈ 1.1099785827513808 — **this is the
     DEFAULT for all new compute and all production code**, not merely
     "for precision/prediction".
   - **`computations/` layer** historically carries **muon-q₀**
     witnesses: `…/q-pinning-50-digit.witness.json` holds the muon value
     **`1.1099785956427390466817…`** (−11.6 ppb) — see the 🛑 correction
     below; this read `1.10997859555733471…` until 2026-08-30 and that
     value has been **retired since 2026-08-22**. The **counts below are
     still the counts**: they describe witnesses computed under the OLD
     anchor, which is exactly the population the migration is about — do
     not read them as counts of the live value. It fed ~72 producers /
     **870** witnesses — the canonical 3-CAL (muon) derivation witnesses.
     (Re-measured 2026-08-15 and again 2026-08-16 over the 2941 tracked
     `computations/*.witness.json`: **870** carry the muon fingerprint —
     **801 muon-only** and **69 also carrying the proton pin**. The
     previous figure here was "~840"; the error was **low, not
     stale-high**. A both-pin witness is either a deliberate comparison
     or a layer straddle — see the straddling hazard above; triage is
     bean `qou-cds3`.)

     > **State the METHOD when you quote this number, or the next reader
     > will "correct" it downward (added 2026-08-26).** "Carries the muon
     > fingerprint" is ambiguous *in this corpus specifically*, because
     > [`muon_pin_three_values_probe.py`](../../computations/audits/muon_pin_three_values_probe.py)
     > establishes that **three different values are all called "the muon
     > q₀"** — the then-canonical frozen pin `1.1099785955573347…`
     > (**retired 2026-08-28**; C is canonical now), and the
     > lepton-tower derivation at CODATA 2018 (`…55541805…`) and 2022
     > (`…56427390…`). They diverge at the **13th significant digit**, so
     > the choice of prefix length silently selects which of the three you
     > are counting:
     >
     > | match on | counts | at 2026-08-16 | at 2026-08-26 |
     > |---|---|---|---|
     > | `1.109978595` (10 digits) | **all three** | **871** | **477** |
     > | `1.1099785955573347` (full) | ~~the canonical pin only~~ **the RETIRED pin — see below** | 468 | 149 |
     >
     > 🛑 **The second row's label is now WRONG, and the table is missing its
     > largest population (corrected 2026-08-30; found by bean `qou-silm`,
     > which did the diagnosis and deliberately did not edit this file —
     > the CODATA-2018 row below is the one part it does not carry).** On an
     > owner ruling — *"2022 CODATA better than 2018. A → CODATA 2022"* —
     > commit **`fca08de7d2` (2026-08-22)** re-derived the anchor witness, so
     > *(A sibling correction on `main` dated this **2026-08-28**. That is the
     > `computedAt` of a LATER regeneration, `83bab99730`; the VALUE changed on
     > 2026-08-22, verified with `git log -- <file>`. Bean `qou-silm` made and
     > corrected the same slip. Do not revert the date — reading a `computedAt`
     > stamp as the date a value changed is the same error class as reading a
     > `scriptCommitSha` as provenance.)*
     > `1.1099785955573347…` has been the **retired** pin for eight days and
     > the live canonical value is **`1.1099785956427390466817…`**. The row
     > above tells you to count the retired literal *while calling it
     > canonical*, which inverts its own warning: an agent following it counts
     > a dead value and reports it as the live one.
     >
     > **Re-measured 2026-08-30 with the recorded method** (`git ls-tree` on
     > `origin/main`, 3237 tracked `computations/*.witness.json`):
     >
     > | match on | is | count |
     > |---|---|---|
     > | `1.109978595` (10 digits) | all muon spellings | **403** |
     > | `1.1099785955541805` | **CODATA 2018** | **257** |
     > | `1.1099785956427390` | **CODATA 2022 — the LIVE canonical anchor** | **96** |
     > | `1.1099785955573347` | the **retired** self-certified pin | **40** |
     > | 10-digit hit, no full muon literal | unaccounted spellings | 17 |
     >
     > **That 40 is a count of FILES CONTAINING THE STRING, not of stale
     > pins — do not read it as 40 stale witnesses.** Bean `qou-silm`
     > independently reports *"exactly one witness"* still on the old pin, and
     > **both are right about different questions**: of the 40, only **4**
     > carry the literal in a `q0Value`/`q` *field*, and only **one**
     > (`hadron-knot-table.witness.json`) as the top-level `q0Value`. The
     > other three are payload data — a `scan[]` point, a cross-anchor
     > `residual_evaluations/muon_q0`, an `across_q[]` array — i.e.
     > deliberate multi-q records, not stale pins; the remaining 36 carry it
     > in prose, `description` or provenance. This is the same
     > string-match-vs-semantics gap the row above it warns about, one level
     > down, and it is why every row here names its method.
     >
     > **CODATA 2018 is 64 % of the muon population and the two-row table
     > cannot see it at all** — it is neither "the canonical pin" nor
     > distinguishable from the rest under a 10-digit match. That is the
     > sharper defect here: the old table's two rows do not partition what
     > they are counting, so *both* readings under-describe the tree. Quote
     > four rows, or say which single literal you matched.
     >
     > **The shift itself is small; do not confuse it with the μ–p tension.**
     > retired → live is **0.0769 ppb**, and it moves μ–p from 11.5371 to
     > **11.6141 ppb**. The witness drain for it is *already scoped* under
     > bean **`qou-3f7a`** /
     > [`2026-08-29-q0-muon-anchor-repin-drain.md`](../../docs/audits/2026-08-29-q0-muon-anchor-repin-drain.md)
     > (83 `Q0_FLIP` + 165 NEW drift sites, all at that same −0.0769 ppb) —
     > **do not duplicate it.** That audit cites this document nine times and
     > never flags that this passage is itself stale, which is why the
     > correction lands here rather than there.
     >
     > **This does NOT weaken rule 1 of the sweep constraints** ("NEVER re-pin
     > an anchor-defining witness"). That rule binds *agents*; the owner
     > re-pinned it deliberately, by ruling, having established that the old
     > value was **self-certifying** — `q_pinning_50_digit` is listed
     > `ideal_muon`, so `q_parameter` rebound `q_at` for that very producer and
     > it wrote back the value it had just read.
     >
     > The **870** above is the ten-digit reading and is correct. Measured
     > with the same script at both ends (`git ls-tree` on each revision,
     > so the denominator moves with the tree: 2947 → 3102 tracked). The
     > migration has genuinely run — **871 → 477 under the recorded
     > definition** — but it has *not* fallen to ~149, and an agent
     > measuring only the canonical literal will think it has.
     >
     > Recorded because that is exactly what happened on 2026-08-26: this
     > figure was measured at 149, called "stale by 5.8×", and was one
     > edit away from being replaced by a number answering a different
     > question. Quote the number **with its prefix**, or re-measure and
     > say which you used.
     These remain **valid as recorded** (they are what they say they are)
     but are **no longer the default an agent should reach for**; see
     rule 4 for the migration posture.
3. **Recurring bug to watch (bean `tnjb`):** a dashboard/witness that
   reads a **muon-q₀** `muon_check.m_mu_pred_MeV` (≈ CODATA, ~0 ppb)
   and scores it as the m_μ *prediction* silently flips m_μ FAIL→MET.
   The committed `per-observable-100x-status.witness.json`
   (m_μ ≈ 105.6583978, 970.2×) is the **canonical** value; a fresh run
   that reads the muon-q₀ Borromean witness (≈ 105.6583756, 1.36 ppb)
   is the symptom.
4. **Migration posture for the 870 muon-q₀ `computations/` witnesses
   (updated 2026-08-07; count re-measured 2026-08-16).** The owner
   directive above sets the *target end state*: experimental (proton)
   everywhere in compute. It does **not** authorise a bulk rewrite as an
   idle-drain — that sweep is large, is tracked under bean **`qou-1c4y`**,
   and still needs scoped sign-off before it runs. **The 2026-08-15 ruling
   (R2) does not change this.** R2 restates the end state; it does not
   scope the sweep, so the sign-off requirement stands. If the owner
   intends R2 to authorise the bulk migration, that has to be said here
   explicitly — do not infer it from R2's wording.

   > **🟧 OWNER AUTHORISATION, RECORDED 2026-08-19 (the gate above is now
   > SATISFIED — read the four constraints before running anything).**
   > The owner gave the directive in session on 2026-08-15, in these words:
   >
   > > *"we want proton unless for an explicit reason (like comparison on
   > > proton vs muon results). otherwise pin proton"*
   > > *"fix all, even if not visible."*
   >
   > **🟧 REAFFIRMED AND SHARPENED 2026-08-30, for the `qou-p77d` tranche
   > specifically.** The 32 q-dependent producers of `qou-p77d` had been held
   > as "an owner decision, 32 times". They are not. The owner ruled, in these
   > words:
   >
   > > *"it should be proton unless it is an explicit comparison / discussion
   > > on CAL 123 math ideal or so."*
   >
   > This is the 2026-08-15 directive restated, with the exception set made
   > explicit. **Proton is the default; there are exactly two exceptions**, and
   > a producer qualifies only if it can be shown to be one of them:
   >
   > - **(E1) An explicit proton-vs-muon comparison** — the producer's PURPOSE
   >   is to measure the difference between the two pins (the μ–p substrate
   >   tension). `mu_substrate_tension_audit_100dps` is the type case. Such a
   >   producer needs BOTH pins and belongs under `physical_proton` with a
   >   per-process override, per constraint 3 below.
   > - **(E2) The ideal CAL-1/2/3 mathematical layer** — the producer is
   >   *about* the canonical calibration triple as mathematics (CAL-2 = 𝔇_β
   >   with proxy `m_μ/m_e`), not about evaluating an observable. The muon pin
   >   is what that layer MEANS, so pinning it to proton would not migrate the
   >   producer, it would misstate the calibration. `q_pinning_50_digit` is the
   >   type case and is anchor-DEFINING besides (constraint 1).
   >
   > **The burden is on the exception, not on the default.** A producer is
   > proton unless someone can name which of E1/E2 it is and why. "It has
   > always been muon", "its witness says muon", and "it is in the
   > `ideal_muon` list" are NOT reasons — that list is what is being migrated.
   >
   > It is recorded **here** because the gate above asks for exactly that
   > and a chat transcript does not satisfy it. PR #5049 held the bulk
   > reclassification back on precisely this ground, and it was right to:
   > the branch could not show the directive, only infer it.
   >
   > **The authorisation is real, and it is not a blank cheque.** The first
   > attempt at this migration broke `main` for **208 producers**
   > (`qou-m9xp`), so it carries four constraints, each one bought:
   >
   > 1. **NEVER re-pin an anchor-DEFINING witness.**
   >    `q-pinning-50-digit.witness.json` is what
   >    `qou_substrate.witness._q0_value_for_anchor("muon")` READS. Re-pinning
   >    it does not migrate a consumer — it redefines what "muon" *means*, so
   >    every muon-stamped witness in the corpus then disagrees with its own
   >    anchor (262 `Q0_FLIP`s) and `q_parameter`'s anti-corruption guard
   >    hard-fails every `ideal_muon` producer, including the one that would
   >    regenerate the anchor. `q0_repin_sweep.py` now excludes it by name
   >    (`ANCHOR_DEFINING` / `ANCHOR_DEFINITIONS`); do not remove that.
   > 2. **The muon anchor keeps its definition.** "Proton everywhere"
   >    governs what new compute *pins to*, not whether the muon layer still
   >    has a value. Something in the tree must continue to hold the muon
   >    50-digit string or the ideal/CAL-2 layer becomes unstatable.
   > 3. **A comparison producer needs BOTH pins and the manifest cannot
   >    serve it.** A per-process override supplies one. Such a producer
   >    reads `q_at()` / `q_muon_at()` by name and belongs under
   >    `physical_proton` — see `mu_substrate_tension_audit_100dps`, which
   >    understated its own subject **155×** while listed `ideal_muon`.
   > 4. **Do not split the change.** The manifest reclassification and the
   >    witnesses it re-pins are one change. #5049 merged the witnesses and
   >    held the manifest, and the half that landed is the half that broke
   >    `main`. Land them together or not at all.
   >
   > Scope: `qou-1c4y`. Rules 1–4 immediately below still apply to
   > everything the sweep does not cover.

   Concretely:

   > **Bean reference corrected 2026-08-15.** This paragraph previously
   > said the sweep is "tracked under bean `tnjb`". It is not, and the
   > mis-reference is worse than a typo: `tnjb` is *completed* and is
   > about a **dashboard** defect (`per-observable-100x-status.witness.json`
   > scoring the muon tautology as the m_μ prediction — see item 3 above,
   > where the `tnjb` citation is correct). An agent following this
   > paragraph to find the migration lands on a closed, unrelated bean and
   > can reasonably conclude the sweep has already run. The live tracker is
   > `qou-1c4y` (in-progress); its predecessor `z5vu` is completed.
   - **New / touched code: use proton.** Any probe, producer, or witness
     you write or modify defaults to the experimental pin. No sign-off
     needed — that is the standing directive.
   - **Untouched muon witnesses: leave them.** Do not mass-regenerate.
     They stay valid as recorded until the tracked migration runs.
   - **Never mix.** If you touch a producer that consumes a muon-built
     cache, move the *whole* quantity to proton rather than leaving one
     input on each layer (see the straddling hazard above).
   - **Do NOT do it by emptying `ideal_muon` in the manifest.** The
     tempting one-line version of this migration is to move every stem
     from `ideal_muon` to `physical_proton` in
     [`computations/q0_anchor_manifest.json`](../../computations/q0_anchor_manifest.json)
     and declare the end state reached. **That is not a migration, it is a
     disabling.** `q_parameter.py` selects the anchor by
     `if _stem in _man.get("ideal_muon", [])`, so an empty `ideal_muon`
     means no producer ever resolves to the muon anchor again — and the
     anti-corruption guard that hard-fails when the muon anchor cannot be
     established (`"Refusing to fall back to proton silently"`) can no
     longer fire for any of them, because none of them ask for it. The
     relabel also decouples the declaration from reality across every
     listed producer at once: every witness they have already emitted was
     computed at the muon pin and stays that way, now labelled proton.
     Proposed in PR #5049 and deliberately NOT merged (#5315).
     **And the list does not end at zero.** Measured 2026-08-24: three
     producers refuse a proton run *by design* — `atomic_tr_m_mpfr_50dps`
     (dual-layer, emits one witness per layer),
     `he4_stage2_ranking_seminormal_xcheck` (asserts the muon prefix off
     the anchor-defining witness), and `cross_check_trM_1ppb` ("L1
     cross-check must run under the MUON q0 pin") — several more hold the
     muon value as a deliberate reference, and `q_pinning_50_digit`
     defines the anchor. A run that drove `ideal_muon` to zero would be a
     bug, not a completed migration.
   - **Measured cost of getting this wrong, 2026-08-19.** The sweep ran
     producer-by-producer, as it should — and still took main RED, because
     it regenerated `computations/q-pinning-50-digit.witness.json` at the
     proton pin. That witness is not a *consumer* of the muon anchor, it
     **is** the anchor: `witness._q0_value_for_anchor("muon")` reads
     `derived_50_digit.q` out of it. Both anchors collapsed to the same
     string, 262 correctly-stamped muon witnesses flipped to `Q0_FLIP`
     (`Q0_OK` 654 → 392), and every `ideal_muon` producer hard-failed —
     including, circularly, the one that would regenerate the anchor. Fixed
     in `2e4745448d` by restoring the witness and adding an
     `ANCHOR_DEFINING` exclusion list to `q0_repin_sweep.py`. The guard did
     its job; what was missing was an exclusion list. Read that commit
     before touching this sweep.
   - **Say which pin you used.** Any new witness must record its q₀ so a
     later reader can tell which layer it belongs to without inferring it
     from a call site.
