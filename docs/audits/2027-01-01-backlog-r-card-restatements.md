# Backlog R card: restatements and what was applied (2027-01-01)

**Owner, verbatim, 2027-01-01:** "then drain math conjecture backlog" and "dispatch agents.  work tractable conjectures.   restate if needed".

**Owner card tap, 2027-01-01** (relayed by swarm manager #2), verbatim option: *"A Retire two, restate one (Recommended)"* ("The per-braid tower and the remainder bound go to the Recycle Bin. The Borromean one becomes a proposition with the exact expansion. I show you the changed sentences before landing.").

The source triage is PR #22390, `docs/audits/2027-01-01-conjecture-backlog-mass-tower-lot.md`. Its Lean file `QOU/MassTheory/PerBraidMassTowerNotMass.lean` is carried in this PR.

| block | verdict | applied here |
|---|---|---|
| `conj:per-braid-mass-tower` | false as the mass; its levels are not defined in the corpus | retired to the Recycle Bin |
| `conj:archimedean-remainder-exponential-decay` | not well posed | retired to the Recycle Bin |
| `conj:borromean-bloch-group-element` | not well posed; the coefficient is exact | now `prop:borromean-bloch-group-element` |
| `conj:bring-figure-eight-depth-2-witness` | classical identity plus an identification | proposal only (not covered by the tap) |
| `conj:bring-trilog-depth-3-witness` | definitional identity; the class is open | proposal only (not covered by the tap) |

## 1. `conj:per-braid-mass-tower`

**Are the levels defined?** No content block defines the JSJ stratification levels $\mathcal{S}^{(n)}_1$, $\mathcal{S}^{(n)}_2$. The symbol appears only in the block itself and in `pentagon-uv-commutation-significance`, with no definition. The producer `docs/audits/scripts/audit_2026_05_01_per_braid_tower.py` (witness `docs/audits/2026-05-01-per-braid-tower.witness.json`) gives one operational reading, for one level only: $\mathcal{S}_1$ is the set of per-nucleon sub-braids and $\mathcal{S}_2$ the set of nucleon pairs. So as stated for general $n$ the conjecture is not well posed.

**On the producer's reading the level-1 set is non-empty and its entry lies in the positivity window.** The proton sub-braid of the deuteron word is $\sigma_1^{7}\sigma_2^{4}$ on three strands (`murnaghan_nakayama.atomic_braid_word(1, 0, include_inter=False)`), and its permutation has cycle type $(2,1)$. The producer's trace (`schur_weyl_mpmath.markov_trace_mpmath`) sums $w_\lambda \chi^\lambda$ over partitions with at most two rows. Since $\chi^{(3)} = 1$ and $\chi^{(2,1)} = 0$, it equals

$$
  w_{(3)} \;=\; \frac{s_{(3)}(q, q^{-1})}{[1]_q [2]_q [3]_q} \;=\; \frac{[4]_q}{[2]_q [3]_q}
  \;=\; \frac{q^{4} + 1}{q^{4} + q^{2} + 1}.
$$

- At the proton pin $q_0$ it is $0.671453178629176816702836203238158636258962367066572494453223$ (mpmath, 70 digits), which agrees with the witness to all 60 printed digits.
- The neutron sub-braid has the same word and value.
- For every $q > 0$ the value lies in $(0, 1) \subset (0, \max(q, q^{-1}))$.
- This is the producer's trace: the classical character at the permutation, with two-row quantum weights. It is not the Jones–Ocneanu trace of the Hecke word, and the claim is proved for that trace only.

**Lean** (`QOU/MassTheory/BacklogRCardRestatements.lean`, Mathlib only):
- `s3_eq_qint2_mul`: $q^3 + q + q^{-1} + q^{-3} = (q + q^{-1})(q^2 + q^{-2})$ over a commutative ring with $q\,q^{-1} = 1$;
- `level1_trace_mul`: the same with $q^2$ cleared;
- `level1_trace_mem`: the value lies in $(0, 1)$ for $q > 0$, over an ordered field;
- `level1_trace_in_positivity_window`: the value lies in $(0, \max(q, q^{-1}))$.

With `PerBraidMassTowerNotMass.not_mass_of_pos_entry` and `NegLi2qPositive.neg_Li2q_neg_pos` (on main), the deuteron tower is positive on this reading. So $|\mathrm{tr}\,W| - \text{tower} \neq |\mathrm{tr}\,W|$, which contradicts `def:mass-identity`.

**Strongest true statement.** $\mathfrak{m}(W) = |\mathrm{tr}\,W| - \text{tower}$ holds exactly when the tower vanishes. The tower is positive as soon as one level-1 entry lies in $(0, \max(q, q^{-1}))$.

**Applied:** retired to `fsh-guts/retired-blocks/mass-archimedean-realisation/` (bin commit `be5216c5fa`).

## 2. `conj:archimedean-remainder-exponential-decay`

$R_N = \mathfrak{Q}_\beta^{(N)} - \mathfrak{Q}_\beta^{\mathrm{exact}}$ names two objects that have been undefined since the $Q_\beta$ $c_k$ ladder was retired (#20378, #20411, #20431). The Lean class took the remainder as a free sequence.

**Strongest true statement, proved** (`exp_decay_of_geometric_ceiling`, `geometric_ceiling_eq_exp`, and the ring-first `geometric_ceiling_eq`): if $|R_N| \le \hbar^{2(N+1)}/(1 - \hbar^2)$ for all $N$, with $0 < \hbar < 1$, then $|R_N| \le C e^{-cN}$, where $c = -2\log\hbar > 0$ and $C = \hbar^2/(1-\hbar^2) > 0$. It has content only once a specific sequence is named.

**Applied:** retired to `fsh-guts/retired-blocks/nuclear-interactions/` (bin commit `ad5e82c308`).

### Re-scope of `rem:categorical-chain-convergence-mechanisms`

**What stays true without the bound.** The split-pair factorisation $\mathrm{tr}_M(K_1 \sqcup K_2) = \mathrm{tr}_M(K_1)\,\mathrm{tr}_M(K_2)$, from the split form of the recursive reducer. Hence $\log|\mathrm{tr}_M|$ is additive over split pairs, and cross terms come only from pairs that are not split. Linking number zero is not enough: the Whitehead link is a counterexample.

**What dies with the bound:**
- Mechanism 1, the per-knot finite truncation;
- the boxed combined factorisation of $\mathfrak{Q}_\beta^{\text{cat,full}}$;
- the "categorical analog of asymptotic freedom";
- the Habiro-ring paragraph on $F_k = 1 + c_k b^k \hbar_q^{2k}$, which is the retired ladder.

The block now states only the factorisation, and says that it gives no finite-truncation statement.

**Dependent blocks:**
- `rem:categorical-chain-convergence-mechanisms-neutron-truncation`: its only claim, "$N = 3$ suffices for 1 ppb", dies, and its text now says that no depth follows. **Proposed for the next card: retire it.**
- `tbl:categorical-chain-convergence-mechanisms-table-data`: keeps the arithmetic values of the ceiling, retitled to say that they bound no defined quantity. The "physical interpretation" column is removed. **Proposed: retire it with the remark.**
- The sibling Lean: `cKBound_geometric_decay` is true arithmetic and stays. Its Mechanism 2 carries a factor $z^k$ that the `.md` does not; that normalisation question is left open.

## 3. `conj:borromean-bloch-group-element` → `prop:borromean-bloch-group-element`

**The statement.** The Jones polynomial of the Borromean rings in the variable $t$ is $V(t) = -t^3 + 3t^2 - 2t + 4 - 2t^{-1} + 3t^{-2} - t^{-3}$, with $V(1) = 4$. Put $t = q^2$, $h = q - q^{-1}$ and $u = t + t^{-1} = h^2 + 2$. Then:
- $V = -u^3 + 3u^2 + u - 2$;
- $V(q^2) = 4 + h^2 - 3h^4 - h^6$;
- $V/4 = 1 + h^2/4 - \tfrac34 h^4 - h^6/4$.

**Lean** (the block's sibling, Mathlib only): `QOU.MassTheory.BorromeanJonesExpansion.borromean_jones_h_expansion`, over a commutative ring with $q\,q_i = 1$. Also `borromean_jones_u_form`, `u_eq_h_sq_add_two`, `borromean_jones_div_four` (field of characteristic $0$), `h_sq_add_four` and `borromeanJones_one`.

**Relation to the Markov trace (corpus-derived).** `prop:borromean-markov-trace-closed-form` gives $\mathrm{tr}_M(\beta_{\mathrm{Bor}}) = V(q^2)/[2]_q^2$. Its expansion is $1 - \tfrac34 h^4 - \tfrac1{16} h^6 + O(h^8)$: the $h^2$ coefficient is $0$, and the $h^4$ coefficient is again $-3/4$. The witness `borromean-markov-trace-h-expansion-50dps` (chart `wenzl_jm`) fits $a_2 \approx 1.2\cdot10^{-8}$ and $a_4 = -0.7500009817$. That fit is of this trace, not of $V/4$, and its departure from $-3/4$ is a fitting artifact.

**Dropped.** The reading $r_2^{(2)}[\mathcal{B}_3] = -6G$. No $r_2^{(2)}$ is defined.

**Kept, as cited facts,** in `rem:borromean-bloch-group-element-significance`:
- the Neumann class;
- $\mathrm{Vol} = 8G$;
- $8[i]$ and $D(i) = G$;
- universality of the Borromean rings.

**Old sibling Lean:** an $8G$ derivation from an assumed $D(i) = G$, plus the $-6G$ shadow. It is in `fsh-guts/retired-lean/borromean-bloch-regulator-2027-01-01/` (bin commit `dcf1b0f634`).

**Dangling links between merges.** `renamedFrom` does not make the old label resolve. `validate.ts` builds its label set from `label` fields only; `renamedFrom` is read only by the `id-stable` and `id-unique` QA criteria. Until the Bring worker's PR switches them, two pages still cite `conj:borromean-bloch-group-element`, and they are reported:
- `poincare-lefschetz-borromean`: an error (unresolved `uses`) and a warning (undefined cross-reference in its `.md`);
- `pieri-photon-shift-borromean-bloch-intro`: a warning (undefined cross-reference).

## 4. `conj:bring-figure-eight-depth-2-witness` (proposal only)

**Proposed:** a cited proposition. $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) = 3\,\mathrm{Cl}_2(2\pi/3) = 6\,\Lambda(\pi/3)$, and $\mathrm{Im}\,\mathrm{Li}_2(e^{i\theta}) = \mathrm{Cl}_2(\theta)$. Cite Milnor 1982, Thurston 1978, and Lewin 1981 for the duplication formula $\mathrm{Cl}_2(2\theta) = 2\mathrm{Cl}_2(\theta) - 2\mathrm{Cl}_2(\pi - \theta)$. The Bring embedding and the depth-2 reading become an identification remark.

**Lean:** `clausen_pi_div_three` derives $3\,\mathrm{Cl}(2\pi/3) = 2\,\mathrm{Cl}(\pi/3)$ and $6\Lambda(\pi/3) = 3\,\mathrm{Cl}(2\pi/3)$ from the duplication formula at $\pi/3$, taken as a hypothesis. Mathlib has no Clausen function.

**Numerical check** (mpmath, 60 digits): $2\mathrm{Cl}_2(\pi/3) - 3\mathrm{Cl}_2(2\pi/3) = -3\cdot10^{-61}$.

**Consumers:**
- `vc-as-depth-2-instance.md`
- `gb-depth-period-correspondence.{ts,lean}`
- `archimedean-period-factorisation-borromean-trace-intro.md`
- `transcendental-accounting-table-data.md`
- `explicit-central-idempotent.ts` (comment)
- `bring-embeddable-knots.ts` (note)
- `QOU/Core/GrothendieckPeriodDownstreamConjectures.lean`
- `computations/gb_depth_period_bring_fig8.py`

Minimal repair: relink each to the proposition, or to the identification remark. Open PR #22292 (VSTF R6) edits the wording of this `.md`.

## 5. `conj:bring-trilog-depth-3-witness` (proposal only)

**The classical identity.** For $0 \le \theta \le 2\pi$, $\mathrm{Li}_3(e^{i\theta}) = \mathrm{Cl}_3(\theta) + i\,S_3(\theta)$, where $\mathrm{Cl}_3(\theta) = \sum \cos(k\theta)/k^3$ and $S_3(\theta) = \sum \sin(k\theta)/k^3 = \pi^2\theta/6 - \pi\theta^2/4 + \theta^3/12$ (Lewin 1981).

**At $\theta = 2\pi/5$** the imaginary part is $4\pi^3/125$:
- Lean: `trilog_imag_part_at_two_pi_fifths`;
- mpmath: $0.99220085376959424561524208214724464647120923410832$ on both sides.

So $\mathrm{Im}\,\mathrm{Li}_3(\zeta_5)$ is a rational multiple of $\pi^3$, a product of weight-one periods. `transcendental-accounting-table-data.md` lists it as depth 3; that row needs checking.

**What stays open:** the class of $\mathrm{Cl}_3(2\pi/5)$ in $\mathcal{P}_3/\mathcal{P}_2$, and the meaning of $\tau_{\mathrm{arch}}$ at a root of unity. Proposed: narrow the conjecture to $\mathrm{Cl}_3(2\pi/5)$ and keep it open, with a bean.

**Consumers:**
- `cl3-zeta5-geometric-realization.md`
- `borel-partial-resolution-depth-rows.md`
- `transcendental-accounting-table-data.md`
- `knot-indexed-convolution-grid-table1-data.md`
- `bring-figure-eight-depth-2-witness.md`
- `bi-filtration-adelic-realization-bridge-intro.md`
- `chirality-period-pairing.ts`
- `Cl3DiffEqSqrt5L3Chi5.lean`
- `BraidKnotOctonion/BringTrilogDepth3Witness.lean`
- `GrothendieckPeriodDownstreamConjectures.lean`
- `computations/kummer_reflection_zeta5.py`
- `computations/bring_trilog_zeta5_depth_3.py`

Open PR #22280 (VSTF R4) edits the wording of this `.md`.

## Verification

- **lean-direct:** Lean 4.35.0, `-DautoImplicit=false -s 65536`, Mathlib import cone. Exit 0 and no `sorryAx` on `BacklogRCardRestatements.lean`, `PerBraidMassTowerNotMass.lean`, `borromean-bloch-group-element.lean` and `categorical-chain-convergence-mechanisms.lean`. Axioms are within `propext`, `Classical.choice`, `Quot.sound`.
- **Arithmetic:** no float64 and no fitted number. The numerics are mpmath at 60–70 digits, or exact.
