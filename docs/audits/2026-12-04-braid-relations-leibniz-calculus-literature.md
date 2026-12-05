# Braid relations, Leibniz calculus and Hopf–Frobenius: literature map (Dec 4 2026)

Owner question (Dec 4 2026, 6:47 PM ET): *is there literature that looks at braid relations and
Leibniz calculus, applicable to QOU, or that helps tease apart the Hopf–Frobenius aether
structure?*

Corpus check (main at 2fb517f2e): Woronowicz calculus has Lean (`QOU/Core/WoronowiczHeckeWedge`,
`CalculusDimensionObstruction`); Larson–Sweedler is cited in `TwistedFrobeniusHopf/SweedlerFrobenius`.
**Absent from Lean:** self-distributive/Leibniz braidings (0 files), Nichols algebras (0),
weak Hopf algebras (0, but 322 library hits), Collins–Duncan and Duncan–Dunne (0 anywhere).
No empirical value enters any statement below.

## Proved in this PR

`QOU/Core/BraidLeibniz.lean`, over any commutative ring, no `sorry`:

* `shelfBraid_braid_iff`: `σ(a,b) = (b, a◁b)` satisfies the braid relation iff `◁` is right
  self-distributive.
* `leibnizBraid_braid_iff`: on `V = 𝟙 ⊕ L`, `σ(u⊗v) = v⊗u + 𝟙⊗[u,v]` satisfies
  `σ₁σ₂σ₁ = σ₂σ₁σ₂` iff `[[x,y],z] = [[x,z],y] + [x,[y,z]]`, i.e. **iff `[·,z]` obeys the Leibniz
  rule**. No antisymmetry is assumed.
* `lie_leibnizBraided`: every Lie algebra gives such a braiding.

Human statement: *the braid relation and the Leibniz rule are the same equation.*

`QOU/Core/BraidCounit.lean` (lead 2 of the list below, Lebed braided systems):

* `sigmaMu_braid_iff_assoc`: `σ(x⊗y) = e⊗xy` is braided iff the product is associative
  (unit `e`, a form with `φ e = 1`).
* `mixedBraid_iff_mul`: with `σ_A(x⊗y) = 1⊗xy` and `σ_C(x⊗y) = ε(x)Δ(y)`, a left counit,
  `Δ1 = 1⊗1` and `ε1 = 1`, the mixed relation `σ_A,₁σ_C,₂σ_A,₁ = σ_C,₂σ_A,₁σ_C,₂` holds iff
  `ε` is multiplicative.
* `not_mixedBraided_of_blocks`: if `ef = 0` and `ε(e)ε(f) ≠ 0`, the mixed relation fails for
  every such `Δ`. Applied to the block idempotents of `H_n/rad` with nonzero trace weights:
  the trace is not a bialgebra counit, as a braid statement.

Human statement: *Hopf counit and Frobenius trace differ by one mixed braid relation; a trace
that sees two blocks breaks it.* The two hypotheses that a weak Hopf algebra drops
(`ε` multiplicative, `Δ1 = 1⊗1`) are exactly the ones this test uses.

`QOU/Core/BlockWeakCounit.lean` (weak Hopf lead, ordered field):

* `weak_counit_forces_unit_weights`: on the commutative block algebra `K^n` with a positive
  weighted trace `ε = ∑ wᵢ fᵢ`, a multiplicative `Δ` with `ε` as two-sided counit forces every
  `wᵢ = 1` and `Δ eᵢ = eᵢ ⊗ eᵢ`. `Δ 1 = 1 ⊗ 1` is not assumed.
* `unit_weights_weak_counit`: the converse (discrete groupoid on the blocks).

Human statement: *a trace weighted by quantum dimensions is not a weak counit on the block
centre; only plain block counting is.*

Connected terms and further leads (Dec 5, 00:20–01:10 UTC):

* `BraidCounit.mixedBraid_defect`: the mixed braid defect on `x⊗y⊗1` is `κ₂(x,y) = ε(xy) − ε(x)ε(y)`.
* `kappa3_eq_iterated`, `kappa3_braid`: the free cumulant `κ₃ = κ₂(xy,z) − ε(x)κ₂(y,z) − ε(y)κ₂(x,z)`,
  a combination of braid defects; `kappa3_brunnian`: with all pair defects zero,
  `κ₃ = ε(xyz) − ε(x)ε(y)ε(z)`; `kappa3_centre`, `kappa3_centre_pos`: in a commutative block chart
  `κ₃` is the weighted joint centred third moment, positive under the stated block sign condition.
* `BlockWeakCounit.no_weak_counit_of_sum_one`: a normalised positive trace on ≥ 2 blocks is never a
  weak counit.
* `ClusterCumulant`: under the Markov trace with the disjoint-block law, `κ₂` and `κ₃` vanish as soon
  as one factor is on split strands (cluster property).
* `HeckeAntisymThree`: degree-3 Woronowicz/Nichols wedge, `X = Σ λ^{ℓ(w)} T_w` with `sᵢX = Xsᵢ = λX`
  and `X² = (1+λ²)(1+λ²+λ⁴)X` for either root `λ` of `t² = ht + 1`.
* `TwistedFrobeniusHopf/SweedlerAntipodeFromFrobenius`: Collins–Duncan on Sweedler's `H₄`
  (`S² ≠ id`): with the integral `Λ = X + GX` and the Frobenius form `λ = frob`, `λ(Λ) = 1`,
  `S(a) = ∑ Λ₍₁₎ λ(a Λ₍₂₎)`. The antipode is the composite of the Frobenius dualities.
* Majid's braided binomial theorem with divided powers is already on main
  (`MathlibExt/HasseSchmidtAndQDividedPowerRMatrix`: `q_binomial_braided_pow`,
  `q_divided_power_braided_binomial`); lead 5 needs no new Lean.

## Reading as braids-as-processes

| Lean result | Process reading |
|---|---|
| braid ⟺ Leibniz | A crossing either swaps two strands or lets one act on the other and leave the vacuum `𝟙`. The braid move says the two histories of three pairwise exchanges agree; that is exactly "acting on a composite = acting on each part in turn" (Leibniz). |
| braid ⟺ self-distributivity | `a ◁ c` = strand `a` after passing under `c`. Reidemeister III: passing under `b` then `c` equals passing under `c` after `b` has also passed under `c` (Wirtinger colourings, racks). |
| braid ⟺ associativity | `σ_A` = two strands fuse, vacuum on the left. The order of fusions does not change the history. |
| mixed braid ⟺ ε multiplicative | `σ_C` = discard the left strand (ε) and split the right one (Δ). The mixed move says discarding a fused pair equals discarding each strand: discard is **local**. |
| block trace fails | The Markov trace is braid **closure**, a global process. Closing a fused process across two sectors is not the product of closures, so closure is not a local discard. |
| weak counit ⇒ weights 1 | Even allowing the vacuum to be a sum over sectors (`Δ 1 = ∑ eᵢ ⊗ eᵢ`, weak Hopf), a local discard counts each sector once. Quantum-dimension weights belong to closure (loop value), not to deletion. |

## Ranked reading list

| # | Source | What it gives | QOU use | Label |
|---|---|---|---|---|
| 1 | Böhm–Nill–Szlachányi, *Weak Hopf algebras I*, J. Algebra 221 (1999), arXiv:math/9805116; Nill–Szlachányi, depth-2 Jones inclusions, arXiv:math/9806130; Ostrik, Transform. Groups 8 (2003), arXiv:math/0111139 | Every fusion category is Rep of a weak Hopf algebra; the counit is not multiplicative and Δ(1) ≠ 1⊗1; weak Hopf algebras are Frobenius; depth-2 steps of a Jones tower are weak Hopf | Explains why `H_n/rad` is Frobenius but not Hopf and why the trace is not a bialgebra counit (PRs 11610, 11630): the semisimple quotient at a root of unity is weak Hopf, not Hopf. The jet/Jones tower depth-2 steps are the natural place to look | Candidate |
| 2 | Lebed, J. Algebra 391 (2013), arXiv:1204.3312; Carter–Crans–Elhamdadi–Saito, arXiv:math/0607417 | Associativity, Leibniz, self-distributivity and bialgebra compatibility each become a braid relation of one explicit σ ("braided systems") | Leibniz case proved here. Next: associativity ⟺ braid for `σ(x⊗y) = 1⊗xy`, then bialgebra vs Frobenius compatibility as two different mixed braid relations: a test that separates Hopf from Frobenius on the same algebra | Candidate (partly proved) |
| 3 | Collins–Duncan, *Hopf–Frobenius algebras and a simpler Drinfeld double*, QPL 2019, arXiv:1905.00797 | A Hopf algebra carries Frobenius structures from its integrals; the antipode is the composite of the two Frobenius dualities; a simpler double | Direct vocabulary for "Hopf–Frobenius aether"; compare with `frobenius_antipode_unifies` and `MirrorFrobeniusFromAntipode` | Candidate |
| 4 | Duncan–Dunne, *Interacting Frobenius algebras are Hopf*, LICS 2016, arXiv:1601.04964 | Two special commutative Frobenius algebras that form a bialgebra are automatically Hopf, antipode built from the Frobenius forms | Converse direction to #3: when does a Frobenius pair force Hopf | Candidate |
| 5 | Majid, *Free braided differential calculus, braided binomial theorem and the braided exponential map*, J. Math. Phys. 34 (1993), arXiv:hep-th/9302076 | Braided derivations ∂ⁱ with a braided Leibniz rule; braided binomial theorem; braided factorials `[n;R]!`; braided exponential | Divided powers in braided form (matches the divided-power rule); exp only as a formal label | Candidate |
| 6 | Bazlov, *Nichols–Woronowicz algebra model for Schubert calculus*, Adv. Math. (2006), arXiv:math/0409206; Rosso, Invent. Math. 133 (1998); Heckenberger–Schneider, *Hopf algebras and root systems* (AMS 2020) | Woronowicz's exterior algebra is the Nichols algebra; Nichols ideal = kernel of braided symmetrisers = what all braided skew-derivations kill | Extends `WoronowiczHeckeWedge` (degree 2) to all degrees algebraically | Candidate |

Recommended order: 2 (finish the braided-systems test), 1, 3, 4, 6, 5.
