# Two nucleons with one aether factor each

2026-12-27. No measured value is used. Lean: `ChannelExclusion.lean` (commutative ring, no basis, no `sorry`). The plan was written before the counts were run; both are in the project files.

**Two added statements, neither derived for general q:**
1. Each nucleon has its own aether factor.
2. Two nucleons in one level change sign when they are exchanged.

## Verdict

* With both, two nucleons in the lowest level have exactly (isospin, label) = (0,1) or (1,0), for every q where 1 + q^2 and q + 1/q are invertible. If the label is spin, (0,1) is the deuteron's.
* A level holds four nucleons, and the full level is (0,0), as for helium-4. A fifth does not fit.
* Statement 2 follows from exchange of the strands at q = 1, and does not for general q (section 3).
* Statement 2 is equivalent to: the product of the two nucleons in one aether is zero.
* This does not say that the deuteron is bound, nor that (0,1) lies below (1,0). There is still no position in space and so no shells.

## 1. Exchange on End

The state of a pair is `a` in E = End(V (x) V), one leg on each side. The braiding is `sigma = q e - q^-1 f`, `e` for isospin 1 and `f` for isospin 0. Exchange crosses both legs: `a` goes to `sigma a sigma`.

| Part of `a` | (isospin, label) | Exchange multiplies by | Lean |
|---|---|---|---|
| `e a e` | (1,1) | q^2 | `cross_ee` |
| `f a f` | (0,0) | q^-2 | `cross_ff` |
| `e a f + f a e` | (1,0) and (0,1) | -1, for every q | `cross_mixed` |

| Statement | Lean |
|---|---|
| `sigma a sigma = -a` exactly when `e a e = 0` and `f a f = 0` (1 + q^2 a unit) | `exclusion_iff_mixed` |
| These are exactly the elements `sigma b - b sigma` (q + 1/q a unit) | `mixed_iff_commutator` |

The elements `sigma b - b sigma` are the quadratic relations that define multiplication in the aether (Faddeev, Reshetikhin, Takhtajan). So the excluded pairs are exactly those whose product in one aether is zero.
That last sentence uses that presentation of the algebra; it is not in the Lean file.

## 2. How many fit in one level

Dimension of the space of `a` in End(V^N) with `sigma_i a sigma_i = -a` for every i:

| N | States | (isospin, label) |
|---|---|---|
| 1 | 4 | (1/2,1/2) |
| 2 | 6 | (0,1) and (1,0) |
| 3 | 4 | (1/2,1/2) |
| 4 | 1 | (0,0) |
| 5 | 0 | none |

Computed exactly at q = 1, 2, 3, 3/2 for N = 2 to 5. For general q over a field (by hand): these spaces are the quadratic dual coalgebra of the 2 by 2 quantum matrices. That algebra has an ordered-monomial basis, so it is Koszul (Priddy),
its Hilbert series is 1/(1-t)^4, and the dual's is (1+t)^4 = 1, 4, 6, 4, 1. Not in Lean.

## 3. Is one factor per particle derived?

No. The paper builds a composite by a tensor product, and does not say whether over the ground ring (two factors) or over the aether (one factor). Both are consistent.
There is one conditional argument: **if** the label is spin and the deuteron is two nucleons, one factor is impossible, since it forces label = isospin.

A later result, in the note named below, gives a second conditional argument: one shared aether keeps 10 of the 16 states of two nucleons and loses exactly (0,1) and (1,0). So it is excluded **if** distant nucleons can be prepared independently.

**Exclusion follows from the strands only at q = 1.** That note shows that the exchange of two nucleons built from strands is `sigma a sigma^-1`, not the `sigma a sigma` used here. On the two mixed parts it gives -q^2 and -q^-2, not -1.
At q = 1 the two agree, and strand exclusion gives (0,1) and (1,0). For general q, strand exclusion with their colour factor leaves no pair at all. So for q not 1 statement 2 is a separate assumption, and it is not the strand exchange.
These two statements are from a separate note in the project files, `unpaired-pair-2026-12-27/order-and-exchange-of-two-nucleons.md` (its cable values are checked at q = 2 and 3/2, not for all q).

## 4. What is still missing for a bound deuteron

| Missing | Why |
|---|---|
| A bond between two factors | The free energies of all six pair states are equal, so only a bond or an isospin term can separate (0,1) from (1,0) |
| Position in space | The relative frame `u_12^-1 u_13` is an isospin angle, not a separation |
| Shells above the first | In this model the level number is the isospin; the next level is (3/2,3/2), not an orbital |

## Literature

For q = 1 this is Wigner's supermultiplet count: the antisymmetric powers of the four spin-isospin states, 1, 4, 6, 4, 1. Koszul duality of quadratic algebras: Priddy 1970; Manin, Quantum groups and noncommutative geometry. Cited from memory, not read for this note.
