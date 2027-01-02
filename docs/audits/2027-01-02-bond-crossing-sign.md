# Does a nuclear bond use the positive or the inverse crossing? (2027-01-02)

Bean qou-6ldx. Continues [spin in the q-ILP](2027-01-02-spin-in-the-q-ilp.md). Research only: no page, definition or number changes. No measured value is
used, and no sign is preferred because of which nucleus is bound.

Setting: isospin crosses by the word and spin by its mirror word, as proposed there (a premise). "Deuteron kind" is spin 1, isospin 0; "two neutrons" is spin 0,
isospin 1. T is the crossing of two whole nucleons.

Status words: **Lean** = `QOU/Nuclear/BondCrossingFree.lean`; **exact** = exact rational arithmetic; **numeric** = double precision; both at the values of q named;
**by hand** = a short argument here.

**Later the same day:** the lead in point 3 is now a statement with a Lean proof, for two-swap words that pass the rows (q up to 1.18); see [spin from the action](2027-01-02-spin-from-the-action.md), section 4.

## Answer

1. **The constraints and the first two costs of the q-ILP do not fix the sign.** Crossings, active pairs, and the rows of two nucleons, with spin rows included, are for an even number of crossings
   the same for a word and its mirror image, and the mirror image exchanges the deuteron kind and two neutrons (section 1). The word of the nucleon does not fix it
   either: it is conjugate to its mirror image (Lean, `core_mirror`).
2. **A bond that treats both crossings alike gives the deuteron kind and two neutrons the same value.** For a bond a + bT + cT⁻¹ they differ by (b − c)(q² − q⁻²)
   (Lean, `difference`, `equal_iff`). So separating them needs something that tells a crossing from its inverse.
3. **Colour can tell them apart.** Isospin goes with colour (N71), and colour is not mirror symmetric. If words with the same number of crossings are compared by least
   trace, which is the q-ILP's third comparison, the deuteron kind has its least value at inverse crossings in the cases computed, and that value is below the least for two
   neutrons (numeric, section 2). It is no common sign for both: two neutrons have theirs at inverse crossings for two-crossing words and at positive ones for four-crossing words.
   This depends on the scale of the colour crossing and on reading the action as a mean value.

So the sign is free as far as the constraints and the crossing count go. Whether the third comparison fixes it is open, with a definite lead.

## 1. What does not fix it

| Source | Finding |
|---|---|
| The nucleon's word (σ₀σ₁⁻¹)³ | Conjugate to its mirror image, from the braid relation alone (Lean). On the nucleon's own spin and isospin it acts as 1, so it leaves no direction behind |
| The photon 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ | Its last term is conjugate to its mirror image in the same way. Its terms φ₀σ₀ + φ₁σ₁ are positive crossings, so the photon does single out a direction. Nothing found links it to the crossing of a bond |
| The γγ bond words (σᵢσᵢ₊₁⁻¹)³ | One crossing of each sign. The word on strands 2, 3 and the word on strands 1, 2 (from 0) give opposite differences, +0.0042 and −0.0042 at q = 1.11 (numeric), so the choice of place is the same open sign |
| Chirality, axiom W3 | It says that a crossing differs from its inverse. It names neither |
| q > 1 | It fixes which factor is larger for a positive crossing, and not which crossing a bond uses |
| The bond letters of `pn-bond-cannot-be-extremal` | σ for two protons, σ⁻¹ for two neutrons and a mean for a proton and a neutron. This treats the two kinds of nucleon differently. It is not a crossing of isospin labels, and `mtower-framed-colour-tower` calls these letters superseded |
| `def:inter-nucleon-channel-color-tube`, `flavor-charge-assignments` | One crossing for each pair of neighbours, positive or inverse by flavour (+1 for the proton, −1 for the neutron). The first calls itself a choice of the model. They too treat the two kinds of nucleon differently |
| `quartet-bonds-close-loop` | Its bond is q − σ, which is also q⁻¹ − σ⁻¹. It treats both signs alike, so by answer 2 it does not separate the two pairs |
| Positivity | At q = 1.01 and 1.11 both signs pass. See below for larger q |

**Positivity above q = 1.** With the present rows the windows differ: two inverse crossings fail from about 1.18 to 1.20, two positive ones from about 1.38 to 1.40 (note on exchanges). With the spin rows they do not:

- the isospin and spin rows are the two-row characters of a word and of its mirror image, so the mirror only exchanges the two lists;
- the colour row (2,2,2) of a word is, up to the sign (−1)^length, the row (3,3) of the mirror word. This holds because σ → −σ⁻¹ exchanges a shape and its conjugate. It was
  checked exactly on 68 words at q = 1.25.

So for an even number of crossings a word passes exactly when its mirror image does, at every q (by hand). With three nucleons the same holds, since the shape (3,3,3) is its own conjugate.
For four or more nucleons the colour row is not of this kind, and the symmetry is not claimed.

For an odd number of crossings the colour row is minus the (3,3) row of the mirror word, which the spin rows also ask to be non-negative. So with spin rows an odd word passes only if that row is 0. One swap, which
passes the present rows between about q = 1.24 and 1.36, is then excluded unless the row vanishes.

**Why this decides nothing for a pair** (by hand). Exchanging the labels spin and isospin turns "isospin by w, spin by the mirror of w" into the same with the mirror word, and turns the deuteron kind into two neutrons. So whatever a mirror-blind rule gives
for one, it gives for the other (Lean for bonds in T, `mirror`; numeric for 23 words, all with exactly opposite differences). A cost that is the same for a word and its
mirror never prefers one of them (Lean, `undecided`).

**Whole nucleons cross like their strands** (numeric, q = 1.11). The nine crossings of two nucleons have on spin and isospin the mean values −q⁻² = −0.8116, −q² = −1.2321, 1 and 1. The earlier notes assumed this.

## 2. What is not mirror symmetric

**Crossing energy.** `def:crossing-energy` counts q for a positive and −q⁻¹ for a negative crossing, on words in which each generator has one sign. Its least value would prefer inverse crossings. But the q-ILP does not use it, and it has no least value: every further inverse crossing on a pair lowers it.

**Colour.** With N71 colour crosses like isospin. Then the value of a word on two nucleons is (colour)·(isospin and spin), and the colour factor differs between w and its mirror.
The colour crossing has a scale r. `def:labelled-mass-trace` fixes r = q^(−1/3) on a colour singlet, given the named choice N34. Two other scales are shown for comparison: r = 1, the Hecke crossing, and
r = q^(−1/5), for strands bound to the line L with their electroweak charges. The table gives the least and largest mean value over all 256 two-swap words with two crossings, and over the 16 words σ₃σ₂σ₄σ₃ with any signs (numeric, q = 1.11).

| Words | r | deuteron kind, least / largest | two neutrons, least / largest |
|---|---|---|---|
| two crossings | 1 | 0.0047 / 0.0338 | 0.0089 / 0.0278 |
| two crossings | q^(−1/5) | 0.0049 / 0.0324 | 0.0093 / 0.0290 |
| two crossings | q^(−1/3) | 0.0050 / 0.0315 | 0.0095 / 0.0298 |
| four crossings | 1 | 0.0049 / 0.0266 | 0.0112 / 0.0207 |
| four crossings | q^(−1/5) | 0.0053 / 0.0244 | 0.0103 / 0.0207 |
| four crossings | q^(−1/3) | 0.0056 / 0.0231 | 0.0097 / 0.0207 |

- **The least value is lower for the deuteron kind** in these six cases, and also at q = 1.02, 1.05 and 1.16 with the same three scales. For the four-crossing words the reason is plain: both factors are smallest at the four
  inverse crossings, where the deuteron kind has 0.022 and two neutrons 0.053 before colour.
  Two neutrons reach their least value at the four positive crossings.
- **The largest value** is also higher for the deuteron kind at q = 1.02, 1.05 and 1.11 with these scales, but for two crossings not at q = 1.16.
- **It depends on the scale.** For four crossings the order of the least values turns at about r = q⁻¹. For two crossings it is reversed at r = q⁻³.
- **It does not hold for every kind of word.** One crossing gives the opposite order of the least values, which are then negative. But a single swap does not pass the rows at this q. Two whole nucleons give equal ranges for r = q^(−1/3), since colour singlets then pass each other freely.

**What this is not.** Two nucleons apart have the value 1 and fewer crossings, so none of this binds. The mean value in the state of two nucleons is not the full-trace action of the definition. That the trace is a cost and not a
weight is itself a choice ([order of comparison](2027-01-02-q-ilp-order-of-comparison.md)).

## 3. What would settle it

The full-trace action of the q-ILP, written out with colour, isospin and spin, for two mirror words with the same number of crossings. The closest page is `def:labelled-mass-trace`, which has
r = q^(−1/3) but no spin label, and divides by one loop for each component. If the trace is a cost, the lead above says inverse crossings for the deuteron kind, and a lower least value than for two
neutrons. It gives no common sign for both pairs. Until then the sign is a choice.
