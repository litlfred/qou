# Edge-share rules, the generator-mode unit and the colour-fidelity premise: verdicts and proposed texts (2027-01-01)

Work items `qou-5mph`, `qou-incu`, `qou-e2gh`, `qou-z5p7` (epic `qou-dtg1`). Rule applied: owner ruling of
2027-01-01, a choice becomes a definition, a reading becomes a remark, a proved fact plus a reading becomes a
proposition with a remark, and real open questions stay conjectures. The owner approved all
four on 2027-01-01 (17:26Z, two card taps, in the rulings ledger). Sections 4.1, 4.2 and 4.4 are applied in the PR
that carries this note; section 4.3 follows in its own PR after #22468.

## 1. Verdicts

| Block | Verdict | Proved here | Proposed |
|---|---|---|---|
| `conj:one-cell-edge-share-rule` | A choice; excluded by three trace readings | On a single tetrahedron it reproduces the trace of the closed quartet only at q = 1 | Definition, plus a proposition |
| `conj:edge-share-unknown-mechanism` | A choice picked for its closeness to 1/2 | Nothing new; `markovPower_sqrtTwo_not_rational` already shows it is no trace value | Recycle Bin, and its accuracy row goes |
| `conj:linear-spectral-measure` | A choice of unit | Exactly one I₀² meets it, for every q and every m_e | Definition; four more rows become Selected, after #22468 |
| `ident:colour-fidelity-bond-premise` | Refuted as a model of light nuclei, by its own text | Nothing new; `ColourFidelityBondPremise.ratios` forces 2 and 3 | Recycle Bin |

Not covered here: `per-nucleon-port-budget` (#22460), `bond-share-is-contact-count` and
`edge-share-markov-power-uncapped` (#22468). The Lean file does add one fact about the last one (section 2).

## 2. Lean

`QOU/Nuclear/EdgeShareRulesClosedQuartet.lean`. The six bonds of a closed quartet have a trace that braiding does
not change, and it is half the trace of six full bonds at every q (`QuartetCellShareInvariant.share_half`, on main).
In a single tetrahedron each edge lies in exactly one cell. Over an ordered commutative ring:

* `reproduces_iff`: for q > 0, equal shares s on the six edges reproduce the trace exactly when 2s = 1.
* `oneCell_reproduces_iff`: the one-cell rule gives s = z with z(q² + 1) = q³, so it reproduces the trace exactly
  when q = 1, because 2q³ = q² + 1 factors as (q − 1)(2q² + q + 1) = 0.
* `uncapped_not_reproduces`: the uncapped Markov power gives s³ = z² (four triangles, six edges). It fails for every
  q ≥ 1, also at q = 1, because 2z ≥ 1 gives 2(2z)² ≥ 2, while 2s = 1 needs 2(2z)² = 1.

What this does not show: that the shares of the binding network have to reproduce this trace. That is a reading.

`QOU/Nuclear/GeneratorModeUnitChoice.lean`. Over a commutative ring, with q and 1 − q⁻¹ units:

* `exists_unique_generatorModeUnit`: for every m_e exactly one I₀² satisfies I₀² w₂ = m_e. Uniqueness was known
  (`generatorModeUnit_unique`); existence is what shows that the premise restricts nothing.
* `modeUnit_shift`: choosing mode j + n in place of j multiplies the unit by qⁿ.
* `ladder_exists`: the equivalent ladder form has exactly one offset Γ₀ for each gap Δ.

In the paper I₀ is otherwise a free non-zero constant (`prop:spectral-loop-current-scale-bridge`, item 4). If a
later result fixes I₀² by other means, the premise becomes a statement again.

Both files compile with `lean` directly, without `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`. No
measured value enters.

## 3. Where √2 came from

The preregistration `computations/probes/edge_share_unknown_mechanism/PREREGISTRATION.md` starts from the fact that
z^√2 is within 3·10⁻⁴ of 1/2 at q₀ and counts how many expressions of a small grammar land as close. The exponent was
therefore picked by its closeness to the value it replaces, which the standing rule on choosing between alternatives
excludes. The scan of the bulk exponent gives 1.44 to 1.47 (and 1.5 scores better than √2 on the weighted error).
The sentence on the page, that this range "contains neither √2 ≈ 1.414 nor excludes it", is wrong: √2 lies outside it.
The accuracy page already says that the change from the one-cell row is "arithmetic, not evidence".

## 4. Proposed page texts

### 4.1 One-cell edge share

Kind: conjecture → definition, label `def:one-cell-edge-share-rule` (rename recorded). Before, first sentence:

> Let an edge of the tetrahedral complex lie in $t_e$ completed tetrahedra, and let $z = q^3/(q^2+1)$ be the two-row Markov weight. The edge carries the share

After:

> *This definition records a choice of the model, not a derived statement.*
>
> Let an edge of the tetrahedral complex lie in $t_e$ completed tetrahedra, and let $z = q^3/(q^2+1)$ be the two-row Markov weight. In the *one-cell edge-share rule* the edge carries the share

Before, in the second paragraph:

> The jump from the bulk value to $z$ at one cell is not derived from a trace rule; it is a count-based reading.

After:

> The jump from the bulk value to $z$ at one cell is a count-based choice. On a single tetrahedron it is [not compatible with the trace of the closed quartet](#prop:edge-share-closed-tetrahedron) unless $q = 1$.

New block `prop:edge-share-closed-tetrahedron`, title "The trace of the closed tetrahedron forces the edge share one half",
Lean `QOU.Nuclear.EdgeShareRulesClosedQuartet.closed_tetrahedron_share`:

> Work over an ordered commutative ring with a unit $q > 0$, and put $d = q + q^{-1}$. Let four strands close to the vacuum in the two-dimensional Temperley–Lieb module, with one bond for each pair of strands, where the bond of two strands that are not neighbours is a neighbouring bond carried across by the braiding. Let $T$ be the trace of the sum of the six bonds on this module. Then:
>
> 1. $T = 6d$, half the trace $12d$ of six full bonds $d \cdot 1$. So giving every edge of the tetrahedron the same share $s$ of a full bond reproduces $T$ if and only if $2s = 1$.
> 2. Let $z\,(q^2+1) = q^3$. The share $s = z$, which the [one-cell rule](#def:one-cell-edge-share-rule) gives to all six edges, reproduces $T$ if and only if $q = 1$.
> 3. Let $s^3 = z^2$, the share $z^{4/6}$ that the [uncapped Markov power](#meqou-empirics:conj:edge-share-markov-power-uncapped) gives to the six edges of four triangles. It does not reproduce $T$ for any $q \ge 1$.
>
> *Proof.* (1) In the basis of the two planar pairings the six bonds send $(x, y)$ to $(3d\,x - (q-q^{-1})^2 y,\; -(q-q^{-1})^2 x + 3d\,y)$, so $T = 6d$. Six full bonds act as $6d$, with trace $12d$. Since $d > 0$, the equation $6d = s \cdot 12d$ holds exactly when $2s = 1$. (2) $(2z - 1)(q^2+1) = 2q^3 - q^2 - 1 = (q-1)(2q^2+q+1)$, and $q^2 + 1$ and $2q^2 + q + 1$ are positive. (3) For $q \ge 1$ the same identity gives $2z \ge 1$. If $2s = 1$, then $1 = 8s^3 = 8z^2 = 2(2z)^2 \ge 2$, a contradiction. $\square$
>
> **Reading.** Two things are not derived: that the pair weight of a bond is a full bond, and that the edge shares of a nucleus reproduce this trace on a free tetrahedron. With both requirements the two rules are excluded for $q > 1$.

### 4.2 Edge share with the exponent √2

Page and accuracy row `binding_edge_share_unknown_mechanism` to the Recycle Bin, text unchanged there. The list in
the section introduction loses its link. The probe, its witness and the Lean class stay.

### 4.3 Generator mode

Kind: conjecture → definition, label `def:linear-spectral-measure`. Before, first sentence:

> The generator mode carries the electron unit: the pair current unit $I_0^2$ gives the Dirac word $X^2Y$ the weight $m_e$,

After:

> *This definition records a choice of the model, not a derived statement.*
>
> The *generator-mode unit* is the pair current unit $I_0^2$ that gives the Dirac word $X^2Y$ the weight $m_e$,

Added after the first display: "For every invertible $q$ with $1 - q^{-1}$ invertible and every $m_e$ there is exactly
one such $I_0^2$, so the choice restricts neither $q$ nor $m_e$." Elsewhere on the page "the conjecture gives" becomes
"the choice gives", "so the conjecture says" becomes "so the choice says", and "The premise" becomes "The choice".

Rows still Conditional on this block once #22468 has landed: `binding_pauli_ladder`, `q_beta_pauli_ladder`,
`q_beta_pauli_pairing`, `binding_min_port_budget`. Under the owner's card "B Relabel both together" they become
Selected. No number changes.

### 4.4 Colour-fidelity bond premise

Page to the Recycle Bin. Its text says it is refuted and kept only "because the row that uses it is still shown"; that
row left the accuracy tables on 2026-12-14. The section introduction loses its link. The provisional binding-cost
paragraph of the accuracy page does not cite the block and is not changed.

## 5. Literature

No new search was made. Both Lean files are finite computations on top of results already on main; the bond algebra
is the Temperley–Lieb module of `QuartetBondSumHalf`, and its sources are listed there. Nothing is claimed as new.
