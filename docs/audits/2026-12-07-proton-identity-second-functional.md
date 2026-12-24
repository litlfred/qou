# Where a double pole can come from, and the proton identity as a second mass functional (2026-12-07)

Bean `qou-kpja` (milestone `qou-mfx1`, gap 2): "The identity that fixes q0 is not the framework's mass".
Follows [`2026-12-07-proton-identity-vs-ruled-tower.md`](2026-12-07-proton-identity-vs-ruled-tower.md) §4 and
[`2026-12-07-q0-tower-pin.md`](2026-12-07-q0-tower-pin.md). Scope (b) for the Lean, scope (a) for the vacuum
test. Nothing is wired, no content block changes, no number in the paper moves, no Conditional row is added.
Preregistration: [`PREREGISTRATION.md`](../../computations/probes/proton_second_functional/PREREGISTRATION.md)
(committed `c77587dd32` before the run). Lean:
[`QOU/MassTheory/MTower/ProtonSecondFunctional.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/ProtonSecondFunctional.lean),
sorry-free, axioms `propext, Classical.choice, Quot.sound` at most, ring-level, no fractions, no measured value.

## Literature and corpus first

- **Already proved, reused, not redone.** `ProtonTowerPoleOrder.identity_ne_tower_mass` (the identity has a double
  pole, a ruled-tower rest mass at most a simple one); `ProtonTowerBound.mass_ratio_le`;
  `ProtonTowerPinWindow` (no hadron or lepton tower identity can pin q₀); `FilteredLocality.jet_pow` (the ħ-jet);
  `FiniteJetNormPoleOrder.hbar_inv_sq_pole_iff_order_two_vanishing` (a finite Laurent trace ratio has a
  `ħ_q⁻²` pole iff its denominator has an order-2 zero at `q = 1`).
- **Kashaev route, already on record** ([`2026-12-06-kashaev-4_1-explained-and-proved.md`](2026-12-06-kashaev-4_1-explained-and-proved.md)):
  K2 the log of `⟨4₁⟩_N` is order `Vol/ħ`; K3 only its ħ-derivative reaches `Vol/ħ²`
  (`tendsto_hbar_derivative_kashaev`); K4 the root-of-unity family and real `q₀` are different points and
  different ħ's. Outside: the perturbative expansion `log Z(ħ) = S₀/ħ + δ log ħ + S₁ + S₂ħ + …` of
  Dimofte–Gukov–Lenells–Zagier (2009) for the state integral of `4₁`, with `δ = 3/2` (the `N^{3/2}` in the
  Andersen–Hansen asymptotic, proved in the corpus).
- **The 12, already on record.** The 12 is a fit (owner 2026-11-18); `12 = 2F_Bor(1)` is a reading; seven
  counts on `β_Bor` give no 12; every natural q-deformation of the 6 misses by O(h²)
  ([`2026-12-06-proton-twelve-term-derivation-search.md`](2026-12-06-proton-twelve-term-derivation-search.md));
  the tower on `β_Bor` is not `−12 m_e` (T1b).

**Overlap check.** No open PR touches `ProtonTowerPoleOrder`, q₀ or the proton identity (checked against the open
PR list at 21:25Z). The sibling thread's work ("can the ruled tower fix q₀", commit `210d6ec429`) is on main and is
cited, not repeated. What is new here: §1 the three mechanisms side by side with their pole orders, the paired-class
bound and its no-go (Lean), the vacuum each mechanism forces (Lean for the derivative, probe for the values), and
the second-functional statement of §4.

## 1. Which structures carry `1/ħ_q²`

| mechanism | what it is | pole order | Lean |
|---|---|---|---|
| ruled tower (linear class) | `U·|Σ τ_k s_k|`, `|s_k| ≤ 1` | ≤ 1 (from the unit `U ~ m_e/ħ`) | `ProtonTowerBound.mass_ratio_le` (on main) |
| jet, one departure at weight 1 | `Σ_n (n+1) q⁻ⁿ = 1/ħ_q²` ("pointed words") | 2 | `pointed_words_sum`, `euler_inv_hbar` |
| ħ-derivative of a log (Kashaev energy) | `−∂_ħ(Vol/ħ) = Vol/ħ²` | 2 | `KashaevCarrierFacts` (on main); `neg_deriv_expansion` |
| paired (Frobenius / product) | `m₁ m₂/m_e`, two tower masses | ≤ 2 | `paired_mass_le`, `tower_paired_mass_le` |

**Jet.** In `jet_pow`, a departure from the raising word carries the factor `ħ`. Resummed over word length with the
Dirac weights (which sum to 1), every sector stays finite; the only simple pole is the unit. A double pole needs one
departure (a marked position) counted with weight 1 instead of `ħ`: `ħ_q² Σ_{n<N}(n+1)q⁻ⁿ = 1 − (N+1)q⁻ᴺ + N q⁻ᴺ⁻¹`
(`pointed_words_sum`). The same fact as an operator: `(1 − q∂_q)(1/ħ_q) = 1/ħ_q²` (`euler_inv_hbar`), which uses
only `q⁻¹ + ħ_q = 1`.

**Paired class (new no-go).** A product of two ruled-tower rest masses over `m_e` can carry a double pole, but its
size is bounded: `m (q²(q² − 1))² ≤ m_e (([2]² − 1)(q⁴ + 1))²`. Near `q = 1` the identity exceeds this bound too:
`identity_exceeds_paired_bound` and `identity_ne_paired_tower_mass`, on `1 < q ≤ 21/20`, for `v ≥ 2`
(`Vol(4₁) = 2.0299…` is carried as the hypothesis `2 ≤ v`, a fact about a constant, not a measurement). The limit
ratio is about 2.7 against the `f(1) ≤ 1` bound and about 4 against the sharp `f(1) → π²/12`, so a sum of two paired
terms is also short; three or more are not excluded by this bound. On `β_Bor` each tower factor itself vanishes as
`q → 1` (T3, measured), so pairing the tower on the proton word gives no pole at all.

So the pole order is supplied by the jet (marked position), the derivative, or a pairing, but in each case the
coefficient must have a nonzero limit at `q = 1`, and the ruled tower on `β_Bor` does not.

## 2. Does the same mechanism force the −12? (preregistered; refuted)

Each mechanism fixes its own vacuum constant, with no free parameter:

- **V_E, electron vacuum.** `m_p = 2F_Bor(q)(m_μ − m_e)`: forced `c = 2F_Bor(q)`, equal to 12 only at `q = 1`.
- **V_J, empty word of the pointed-word sum.** Removing `n = 0` from `2 Vol F_Bor Σ(n+1)q⁻ⁿ`: forced
  `c = 2 Vol F_Bor(q)`, which is `12 Vol(4₁)` at `q = 1`, not 12.
- **V_K, derivative.** `neg_deriv_expansion`: for `S = a/ħ + δ log ħ + b + c ħ`, `−∂_ħ S = a/ħ² − δ/ħ − c`.
  A vacuum constant `b` never reaches the mass. The mass's constant is `−c`, the next coefficient of `S`.
- **V_P, paired.** `(m₁ − v₁)(m₂ − v₂)/m_e` has constant `v₁v₂/m_e`, but nothing in the tower fixes `v_i`. Not scored.

Run `probe.py` (`probe.out.txt`), at the muon pin `q_μ` (CAL-2), CODATA 2022. Pass: no worse than the selected 12
(−243.86 ppb):

| arm | forced c at q_μ | c at q = 1 | m_p/m_e error | result |
|---|---|---|---|---|
| 12 (selected, reference) | 12 | 12 | −243.86 ppb | reference |
| V_E electron vacuum | 8.9383 | 12 | +1.667·10⁶ ppb | fail |
| V_J empty word | 18.1437 | 12 Vol = 24.359 | −3.346·10⁶ ppb | fail |
| V_K derivative | 0 | 0 | +6.535·10⁶ ppb | fail |

All three scored arms fail, as predicted. V_E is the only one that gives 12 at `q = 1`, and it is the
"q-deformed 6" class already refuted on 2026-12-06. **The 12 is not the vacuum that any of these mechanisms forces.**
It stays a selected constant.

## 3. Option A, the tower gains the term: what it would take

To get a derived `Vol/ħ²` term in the tower, a ruled principle would have to change in one of three ways. (i) A
marked-position or derivative readout: then the mass is `−∂_ħ` of a log-type quantity, and §2 shows its constant is
the next coefficient `−c`, not a vacuum. (ii) A pairing with a coefficient that stays nonzero at `q = 1`. (iii)
Fugacities growing like `exp(c/ħ)` (audit T3). Each is a new principle of the tower. None supplies the 12. This bean's
first done-condition ("the tower gains a derived leading Vol/ħ² term and vacuum −12") is not reachable by these
three mechanisms as they stand.

## 4. Option B, the second-functional statement (for the owner card)

**Definition (named class, prose).** A *second mass functional* is a map `P` from words to masses with
`ħ_q² P(W) → m_e A_W` as `q → 1`, `A_W > 0`: pole order exactly two. The ruled tower is the *first* mass functional,
pole order at most one.

**Proton identity as a second functional.** `P(β_Bor) = P₂ + P₀`, `P₂ = 2 Vol(4₁) F_Bor(q) m_e/ħ_q²`, `P₀ = −12 m_e`.
Relation to the tower, proved (`identity_split` with `ProtonTowerPoleOrder.identity_ne_tower_mass`):

1. near `q = 1`, `P` is not the tower's rest mass of any word (`identity_ne_tower_mass`);
2. near `q = 1`, `P` is not the product of two tower rest masses (`identity_ne_paired_tower_mass`, `Vol ≥ 2`);
3. `|P₀| = 12 m_e` is inside the ruled tower bound on `1 < q ≤ 23/20`, which contains both pins
   (`twelve_tower_sized`). So the constant is tower-sized, while no word is known to give it (T1b).

So the two functionals differ by pole order, and the difference is in `P₂`. `P₀` is within the tower's range but is
selected, not computed. The muon relation `Vol/ħ_q²` is the same class with `A = Vol` and no constant (audit T1c).

**What the card would ask.** Option B: record the identity in the paper as a second mass functional, pole order
two, with the three relations above and the 12 marked Selected. Option A: keep the bean open for a tower principle of
type (i) to (iii), knowing §2 shows none of them yields the 12. No-op: leave both open. Recommendation (judgement, not
a finding): Option B, because it states what is proved and moves nothing.

## Checks

- Lean: verified with `scripts/verify-lean-direct.sh` against the restored cache (cone built with
  `lean-direct-cone.sh`); `#print axioms` on all 11 declarations: `propext, Quot.sound`, plus `Classical.choice`
  for 9 of them.
- No measured value in Lean; the probe uses CODATA only as the scoring target, with precision set through
  `qou_substrate.precision.set_compute_dps(60)`.
