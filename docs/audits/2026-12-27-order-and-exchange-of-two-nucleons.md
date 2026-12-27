# Two nucleons: which pair is lower, the sign of exchange, and one aether factor each (2026-12-27)

Issue #18350, beans `qou-o16c`, `qou-r6r0`, `qou-8d6i`. No measured value is used. `p = q⁻¹`, `d = q + p`. Continues `2026-12-27-one-strand-bond-between-nucleons.md` and `two-nucleons-2026-12-27/RESULT.md` (*project file*).
Files named here that are not in the repository are marked *project file*; their results are quoted as reported by the threads that hold them.

Pairs are written (isospin, label).

| Question | Answer | Status |
|---|---|---|
| Is (0,1) below (1,0)? | Yes, given that the bond is an attractive energy of its own, or that the energy rises with the main term P of the action | conditional; neither is derived, the first is a chosen assumption (section 1) |
| Does the change of sign follow from the strands? | At `q = 1` yes. At general `q` no: no pair of nucleons is left at all | Lean, given the cable values below |
| Is one aether factor per nucleon derived? | One shared aether is impossible if two distant nucleons can be prepared independently | by hand, given that premise |

## Literature
Not searched for this note. Used from memory: a cabled braiding is natural, and the braiding of `U_q(sl_N)` is a power of `q` times the Hecke generator. Both are standard. The powers were checked exactly (section 2).

## 1. The order
The action reaches a strand through the frame coaction, so P acts on the isospin leg and not on the label. On two strands `P = c h² (d − e)`, `h = q − p`, with `e = q − σ` and `c = 1/d`, given the one-spinor-strand construction of the
first-principles chain. So a larger bond `e` means a smaller P. Two independent routes give the same order:

* **Whole pair.** P sees total isospin only: isospin 1 minus isospin 0 is `c d h²`, positive (`inter_triplet_sub_singlet`, on main).
* **One strand of each.** The bond is larger by `d(d² − 2)²/(4(d² − 1)²)` in isospin 0 (`BondIsospinOrder.lean`, *project file*), given the inner state fixed by strand exchange.

So **(0,1) is below (1,0) for any energy that increases with P**, with a relative sign that is not a free choice. What is not derived is that the energy increases with P. The paper's `L₂ − L₀` contains N as well, and to lowest order it gives
the opposite order (`2026-12-26-two-nucleon-hamiltonian-levels.md`). That is the one open point for the order.

**It is a choice, by the first-principles thread (its chain, section 5u).** If each nucleon has its own spinor strand, the energy is a sum of two single terms, so there is no pair term and the two pairs are level. The order above follows if one spinor
strand circles both nucleons, or if the bond is a separate attractive energy. Neither is derived. litlfred chose the second on 2026-12-27 (02:53 UTC, that thread's card), as a
starting assumption of the energy derivation only. Given it, (0,1) lies below (1,0), by twice the bond strength `c'` per touching pair at `q = 1`, without use of P. Its size is unknown.

**Leading order, all nine strand pairs.** At `q = 1` the sum of `e` over the nine strand pairs of two nucleons is `9·(2/3) = 6` for (0,1) and `9·(4/9) = 4` for (1,0). Treating a nucleon as one doublet gives 2 and 0. The difference is 2 both ways. These two sums need only isospin 1/2 for each nucleon, not its inner state. But
if a range factor weakens `e` strand by strand, isospin 1 is then bound as well, and the best energies of two, three and four nucleons are as 6 : 15 : 30, not 2 : 3 : 6. So section 5s of the chain depends on whether the factor
sits on strands or on nucleons.

## 2. The sign of exchange
Inside one nucleon every strand pair must have one common exchange value. Both inner channels occur, so the exchange has to cross the two legs inversely, `a ↦ σ a σ⁻¹`; with `a ↦ σ a σ` the two channels get `q²` and `p²`. The colour part is the
volume form, with value `−p`. So each strand exchange is `−p` on the nucleon, which is strand exclusion as the paper states it.

Exchanging two nucleons is nine strand crossings. Suppose exclusion holds for all six strands. Then the nine crossings give `(−p)⁹ = −p⁹`. By naturality they also equal:

| Part | Nine crossings give | Check |
|---|---|---|
| colour, two volume forms | `q³` | exact, `q = 2, 3/2` (`nucleon_cable.py`, *project file*) |
| isospin | `q⁴ σ` on the two doublets, for the channel pairs tried (0,0), (0,1), (1,0) | exact, same values |
| label, inverse crossing | `p⁴ σ⁻¹` | inverse of the row above |

So the state must satisfy `q³ σ a σ⁻¹ = −p⁹ a`. The exchange `σ a σ⁻¹` has the values `1` on (1,1) and (0,0), `−q²` and `−p²` on the two mixed parts (`cross_ee`, `cross_ff`, `cross_ef`, `cross_fe`).

* **`q = 1`:** exactly (0,1) and (1,0) are left (`pair_at_one`, for 2 a unit). So the change of sign is **derived there from strand exclusion and the colour singlet**.
* **General `q`:** `a = 0` when `q¹² + 1`, `q¹⁴ − 1` and `q¹⁰ − 1` are units (`no_pair`). So strand exclusion between the strands of different nucleons, in this form, forbids every pair of nucleons.
* **A free power of `q` does not repair it.** The two mixed parts have different values, `−q²` and `−p²`. For `q⁴ ≠ 1` one scalar can admit one of them, not both.

The sign change assumed in `two-nucleons-2026-12-27` uses `a ↦ σ a σ`, which is `−1` on both. It is a different exchange from the one that holds the strands of a nucleon together. It stays an assumption for `q ≠ 1`.

Lean: `NucleonExchangeSign.lean`, commutative ring, no `sorry`, standard axioms. The table of cable values and the step from strands to that equation are not in Lean.

## 3. One aether factor per nucleon
A nucleon has 4 states, (1/2, 1/2). Two nucleons prepared independently have 16. Multiplied in one aether, only (1,1) and (0,0) survive (`coeff_channel_ne`, *project file*), which is 9 + 1 = 10. The 6 lost states are exactly (0,1) and (1,0), at any distance.
So if distant nucleons can be prepared independently, they cannot share one aether. The tensor product with one factor each is the smallest space that keeps all 16.

The premise is close to cluster decomposition (ruling of 2026-12-01), but that ruling is about energies, and this is about states. It is a premise, not a consequence of it. It also uses that the label can be observed. It does not use the deuteron.

## Missing statements
1. One spinor strand around both nucleons, or the bond as a separate attraction. Without one of them the pairs are level.
2. A form of exclusion between nucleons for `q ≠ 1` that agrees with the exchange inside a nucleon.
3. Independent preparation of distant nucleons, as a postulate or from one.
