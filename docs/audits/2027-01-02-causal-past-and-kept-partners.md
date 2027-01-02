# What the causal past keeps: partners, joined strands, and the Planck factor

2027-01-02. Working note, beans `qou-vwl3`, `qou-axsp`. General quantum observable universe (QOU) first; the standard model appears only as
an example. Section 8 holds the page texts that the owner was asked about. The owner answered on 2027-01-02 (see section 8); the pages carry the applied wording.

Status words: **Lean** = proved in `MathlibExt/ForthAndBack.lean`, `MathlibExt/KeptPartner.lean` or the file named; **page** = proved on the page named; **by hand** = a short
argument here; **cited** = standard, reference given; **chosen**, **reading** = not proved.

## Owner's words (2027-01-02, relayed by swarm manager #2)

1. "always need to keep prior entaglemet/antimatter.. i think it is a general primciple adopted."
2. "it follows from the pilot wave/observation section, no?"
3. "perhaps need to invoke causal light cone.."
4. "inicial conditions are not knots... it is an ensamble of strands i think... we dont know the the (inverese?) limit alawys exists... and that if
   it did it was of clsoed strands/links/knots."
5. On crossings that cancel: "but still remmeberd in q^k higher power due to backscatter/frame coaction thing".
6. To "antimatter is always kept becomes a statement about pairs we have seen being made": "exactly...".
7. To "particles that were joined and then separated can be left out only up to this factor": "yes, and for us it is plank factor which is why
   obsevables and braids in the tower couldnt be distriguised in copenhagen interpretation."

## 1. Result in plain words

- Look only at a finite **window**: finitely many events, with strands coming in from below and going out above. Nothing is said about what was
  there before.
- **Parts of the window that share no event do not act on each other.** The window makes no entanglement between them, and one may be left out exactly.
  If the strands were already entangled when they came in, they stay entangled; the window cannot tell.
- **Inside one connected part nothing may be left out** in general.
- **A pair made inside the window keeps its partner.** Whatever is done to one of the two alone can be read back from the pair, as long as
  nothing irreversible is done to the partner. This is a theorem. If that strand
  then meets other strands, all of them have to be kept to read it back.
- **A strand that comes in from below stays open.** No partner is claimed. Closing it with the weighted trace is a choice of state at the lower
  boundary.
- **Playing wave steps backwards leaves a number behind**, `1 + f h - f^2` for a step of weight `f`. Its quantum part `f h` is proportional to the Planck
  factor. Its classical part `1 - f^2` is there without any quantum effect.
- **For equal strands with `σ - σ⁻¹ = h`, at order zero in the Planck factor a braid is seen only as a permutation.** Which strand went over appears at first order, and deeper
  entanglement at higher orders. A strand that picks up a plain phase `u` when it crosses its like is different: if `u² ≠ 1` at order zero, the
  crossing is already visible there.

## 2. The window

A window is a word with a lower and an upper boundary. Its value is a map from the strands below to the strands above. Two events depend on
each other when they share a strand; this generates the causal order (`prop:trace-prefix-causal-site`).

**Parts that were never joined (Lean for two sides next to each other, `Window.val_eq`; the sorting of interleaved strands is by hand; the closed form is on a page).** Events in different components of the order share no strand. So the value of
the window is a tensor product with one factor for each component. (In a braided category the strands of the components may first have to be sorted by a braiding.) Leaving out one
factor leaves the others unchanged. This is about the map. If the incoming state is not a product, the outgoing one need not be: entanglement from below the window
passes through. If both parts are closed, the value is the product
(`thm:categorical-trace-properties`, item 6).

**Inside one component** a strand cannot in general be left out: `prop:added-strand-keeps-the-sector-ratio` has an example where fixing the state of one
added strand changes a ratio.

**Which order is needed.** The dependence order is enough. In the light cone of `prop:cascade-termination-light-cone`, item 4, influence spreads along the
neighbour relation by one step at a time; it gives the analogous bound, counted in steps. A speed `c_q` is needed only to turn steps into lengths.

**A mismatch with the site.** In `prop:trace-prefix-causal-site` every sheaf has one single initial state, `F(1)` is a point. So there the incoming strands are
fixed data. The sheaf describes what follows from them; it does not describe the ensemble at the lower boundary.

## 3. Going further into the past

Enlarging the window downwards by `p` sends the state below the larger window to the state below the smaller one by the value of `p`. These maps
form an inverse system. By hand:

- If every step is a braid, the maps are invertible, and every state has exactly one past at every depth. The limit exists and is a copy of the present.
  Its strands are open.
- For finite non-empty sets the limit is not empty (cited: compactness, standard).
- In general it can be empty: the sets `{k, k+1, ...}` with their inclusions. For modules it can be zero: `Z <- Z <- Z ...`, each map multiplication by 2.
- Nothing forces the strands of a limit to be closed.

So no statement below uses the limit.

## 4. Pairs

**Theorem (Lean, `pairState_bijective`).** Let `X` have a dual, and let the pair be made in the window by the cup `∅ -> X ⊗ X*`. If `u : X -> Y` is done to `X` alone,
the state `(u ⊗ 1) ∘ cup` determines `u`: bend the partner back with the cap and use the snake identity. Operations on `X` and on `X*` commute, so the partner's strand is not touched by `u`.

**Limits.**
- If `X` meets other strands, then `u` is a map of all of them, and the whole output together with the partner determines it, not the pair alone.
- An operation on the partner that cannot be undone can lose `u`.
- It is about pairs, not about all matter. A strand of degree `k` has a volume form, so `k` copies can come from the vacuum without an antistrand.
  For `k ≥ 3` that is a real exception.
- The ruling of 2026-12-27 says that no strand is created: pairs are there from the start, inactive. Then no cup lies in the window. The theorem still applies
  if at some event of the window the state of the pair is a multiple of the cup by a unit. This holds for a pair in its singlet if `X` has only numbers as processes and the
  number is a unit. So the condition should read "a pair that is made at some event of the window, or whose state there is an invertible multiple of the cup".

**What survives of the earlier chain for an open strand.**

| Step of the earlier chain | For an open strand |
|---|---|
| A state is closed | withdrawn |
| The closing strand is the dual | only where there is a cup or a cap |
| Trace = value in the pair state | a choice of state below |
| A conjugation does not change a trace | true; the open value itself changes by the conjugation |
| Operations on different strands commute | survives |
| An observation of the partner is one of the strand | only for a pair in the window |
| Every observer reads the same number | closed diagrams only; open values agree up to a change of frame (`prop:closed-diagram-observer-independence`) |

## 5. Joined is not the same as entangled

For entanglement **made in the window**, joined pasts are necessary, by section 2. They are not sufficient: `σ σ⁻¹ = 1`.

The exact test is whether the value of the window factors as `a ⊗ b` across the cut. This departs from `def:virtual-subword`, which defines "entangled across" by the count `c_A ≠ 0`, the signed number of crossings between the two
sides. The count can vanish while the value does not factor: linkings with different strands add to zero, or all linkings are zero, as for the
Borromean word. There `V³ - 1 = h² (V - V²)` with `V = σ₀ σ₁⁻¹` (`prop:borromean-two-photon-factorisation`), so the entanglement starts at order `h²`.

Orders in `h`, for a homomorphism `ρ` from a group to the units of an algebra over any commutative ring:

| Statement | Status |
|---|---|
| If `σ - σ⁻¹ = h` then `σ² = 1 + h σ` | Lean, `square_eq` |
| The elements with `ρ g = 1 + hᵏ x` form a normal subgroup | Lean, `level` |
| If `σ - σ⁻¹ = h` for every `σ` in a set of crossings, two elements equal modulo the squares of these crossings have images that differ by a multiple of `h` | Lean, `sub_eq_of_same_class` |
| For braids of equal strands with `σ - σ⁻¹ = h`: same permutation, so difference a multiple of `h` | the line above, and that `S_n` is the braid group modulo the squares of the generators (cited, Coxeter presentation, J. E. Humphreys, *Reflection Groups and Coxeter Groups*, section 1.9, `humphreys1990`) |
| Orders add under commutators; the lower central series `P = P₀, P₁ = [P₀, P], ...` of a subgroup of order one has `Pₙ` of order `n + 1` | Lean, `commutator_mem_level`, `lowerCentralSeries_le_level` |

The condition `σ - σ⁻¹ = h` is needed. A line strand with `σ = u` has `σ² = u²`, which is not `1` modulo `h` in general.

So for such equal strands a pure braid starts at order one or higher, and a commutator of pure braids, such as the Borromean braid, at order two or higher. This is the algebra behind Stanford's theorem: links that
differ by a braid in the `n`-th term of the lower central series of the pure braid group (counted from `1`, so `Pₙ₋₁` above) have the same invariants of order less than `n` (T. Stanford, *Braid commutators and
Vassiliev invariants*, Pacific J. Math. 174 (1996) 269-276, Theorem 1).

## 6. What is remembered when crossings cancel

**The bare word remembers nothing.** `σ σ⁻¹ = 1`, with no power of `q`.

**The frame record remembers nothing either, at constant `q`.** By `prop:coaction-defect-composition` the record of `f⁻¹ f` is the record of the identity, which is zero. Reading the record in between
does not change this: looking twice gives the one record divided in two (coassociativity), and a crossing of comodules leaves none.

**The wave step does remember.** (Lean, any commutative ring.)

- `(1 + f σ)(1 - f σ⁻¹) = 1 + f h - f² = (q - f)(f + q⁻¹)`, if `σ - σ⁻¹ = h = q - q⁻¹` (`forth_back_crossing`; the factorisation is by hand).
- The weight of the way back is determined if `1` and `σ` are linearly independent: with weight `g` a part `(f + g) σ` is left (`return_weight`).
- A word of `n` steps played back in the opposite order leaves the product `∏ (1 + fᵢ h - fᵢ²)`, wherever the crossings were (`forth_back_word`).
- For different kinds of strands use the full turn `M`. If `M + c M⁻¹ = e` is a scalar, then `(1 + f M)(1 + f c M⁻¹) = 1 + f e + f² c` (`forth_back`).
  If `M` satisfies no such quadratic equation, one step back is not enough. For independent strands `M` is a number: a root of 1 that depends on the two degrees, and 1 in the explicit model.

**The power `k`.** For single crossings with weights `f` that do not depend on `h`, each pair of cancelled steps brings at most one factor `h`, so `n` pairs reach at most `hⁿ`. The power counts cancelled pairs and not the linking in between. For full turns the count differs, since
`σ² + σ⁻² = 2 + h²`.

**The Planck factor.** `h = (1 - q⁻¹)(q + 1)` (Lean, `h_eq_planck`), and `1 - q⁻¹` is the quantum Planck constant. One caution: at `q = 1` the scalar is
`1 - f²` and not `1`, so only the part `f h` is a Planck effect. An observation (`def:observation`) acts by `e^w` and is undone exactly by `e^{-w}`; it leaves no scalar.

**When it matters.** It multiplies one history as a whole, so it drops out of a normalised value of that history if it is a unit. It matters in a sum over several histories, where it is a relative
weight. It is zero exactly when `f = q` or `f = -q⁻¹` over a domain: then the step or its way back is not invertible.

**Other sources of memory.** A `q` that differs between the two crossings, and a curl of a strand with itself, which leaves its twist. Not worked out here.

**Correction to "a part may be left out exactly".** This holds for parts that were never joined. Parts that were joined by wave steps and separated by
exactly the reversed steps with weights `-f` may be left out up to the scalar above. Parts separated in another way in general may not;
a bare `σ σ⁻¹` is an exception, since it leaves nothing.

## 7. The neutron-proton split (N33) in this language

Let `Ω` be the weighted trace on three strands divided by `[2]³`, and `P_n`, `P_p` the two sectors. On the common word `V³` both sectors have the same plain trace `t`. The conditional value needs `3` and
`[2]` to be invertible.

| Quantity | Neutron sector | Proton sector |
|---|---|---|
| Weight of the sector, `Ω(P)` | `3 q / [2]³` | `3 q⁻¹ / [2]³` |
| Value given the sector, `Ω(P V³)/Ω(P)` | `t / 3` | `t / 3` |
| Joint weight, `Ω(P V³)`, the sector share | `q t / [2]³` | `q⁻¹ t / [2]³` |

So the split of the shares, `h t / [2]³`, comes entirely from how much weight each sector has, and not from the value of the word in it.

- **If the closure is a readout,** the joint weight is an allowed definition, and nothing here contradicts it. It is then a statement about the weights of the sectors.
- **If the closure is a claim about the strands below,** the weighted trace is the chosen state there. The value for a given nucleon is the conditional one, and the split is zero.

By section 4 no page may read the closure of an incoming strand as a fact about its past. So the conflict reported earlier is weaker: N33 is a definition that needs a reason, and not a
contradiction. Neither reading supplies the two sectors: the projections `P_n`, `P_p` commute with the braids but not with the whole symmetry, so they need a chosen direction that tells `u` from `d`.

The all-strands session has a general lemma for the same obstacle (`same_reading` in `GenericChargeVertex.lean`, PR #22811, checked by a second reader): a change of states that commutes with every process, and that the
functional does not see, gives both states the same value. The plain exchange of `u` and `d` is not such a change: it commutes with the braids only
at `h = 0`. An isomorphism between the two sectors that commutes with the braids, such as the raising operator where it is invertible, does the same work: it gives the plain trace `t` in both. The weighted trace is not the same on the two sectors, and this is the whole split.

## 8. Page texts

Owner card answers of 2027-01-02, relayed by swarm manager #2: 8.1 *"Yes, closed case beside it (Recommended)"*; 8.4 and 8.5 *"Yes, both (Recommended)"*; 8.7 *"Yes (Recommended)"*; 8.6 *"Acts from both sides (Recommended)"*.

The owner added for 8.6, verbatim: "observation, say phtoon interacting as cap/cup is not bisecting the strands or anything... it is like a lens on the strnads... hence the tangent.... its how we are cmoing in on the tetraheda (for example)...". The remark has this as one
sentence marked as a picture. No page says that an observation cuts strands. `prose:intro-observation-as-cut` calls an observation a *cut* in the sense of Dedekind, a pair of rational bounds; that is a different meaning and is unchanged.

The texts below are the proposals as they were shown. Applied differently: the isotopy equivalence, the category and the flow are now stated for closed initial conditions; 8.4 became a proposition of three items with a
proof; 8.5 speaks of the images of braids and says "can be visible"; 8.6 has the sentence on the lens, and the example in `rem:observation-braid-not-predetermined` is a computed conjugation.

**Not applied, for a separate answer:** `rem:observation-closure-reading`. Before: "On this reading an observation is a closure." After: "On this reading the result of an observation is read on a closure." Also `rem:observation-intent-energy` says
"Every observation costs at least one crossing's worth of $\hbar_q$", and "the crossing energy of the injected crossing", and
`rem:observation-physical-roles` speaks of "which combination of the crossings ... the probe injects". These speak of inserted crossings.

**8.1 `def:bundle-initial-conditions`** (the same definition restated, label kept)

Before: "Let $\mathbb{P}(V)$ be the projective line, with a reference point in an affine chart. A bundle initial condition is a formal sum of localized knots at base points, $\mathcal{S}_0 = \sum_{i \in I} (p_i, K_i)$,
where each $(p_i, K_i)$ is a localized knot, the index set $I$ may be infinite, and several knots may share the same base point."

After: "Let $\mathbb{P}(V)$ be the projective line, with a reference point in an affine chart. A bundle initial condition is a formal sum of strands at base points, $\mathcal{S}_0 = \sum_{i \in I} (p_i, X_i)$, where each $X_i$ is an
object of $\mathbf{C}$ and $p_i$ is a [categorical point](#def:categorical-point) of $\mathbb{P}(V)$. The index set $I$ may be infinite, and several strands may share the same base point. The strands are the ones that enter a window of finitely many events from below. They are
open: their past, a partner or a closure is not part of the data."

Crossings below the window are not part of the sum. If they matter, take a larger window that contains them.

**Second option: keep the closed case beside it.** Add: "Separately, a *closed* bundle initial condition is a formal sum of [localized knots](#def:localized-knot) $(p_i, K_i)$." Then the pages that need knots cite this case, and `def:localized-knot` stays as it is. I recommend this.

**8.2 `rem:bundle-initial-conditions-remark`**

Before: "Equivalently, $\mathcal{S}_0$ is a section of the free commutative monoid on the knot sheaf $\mathcal{K}$:" with its formula; and, as the last sentence, "The backward sequence represents the past light cone."

After, for the first: "$\mathcal{S}_0$ is a formal sum, possibly infinite, of pairs of a base point and a strand." The formula goes. In the next sentence "which constituent sits in which fibre" stays.

After, for the last: "A longer past is a larger window, with its own initial condition. Whether the initial conditions of all larger windows have a common limit is not assumed, and
neither is that the strands of such a limit are closed."

**8.3 Pages that use the definition**

| Page | Needs closed knots? |
|---|---|
| bundle-category | The objects and morphisms do not, if the isotopies are taken with fixed ends. Its flow is the torsion flow, which does |
| bundle-isotopy-equivalence and its remark | No; isotopies with fixed ends |
| observation-braid, observation-braid-not-predetermined, observation-intention-intro, bundle-observation-intro, chapter thread, outro | No, wording only |
| torsion-knot-flow and its remark | **Yes**: crossing number and Alexander polynomial of each `K_i`. Ask for the closed case. What replaces them for open strands is a new choice for the owner |
| localized-knot, its intro and remark | Unchanged in the second option. The intro says that a finite collection of localized knots models the initial state; that sentence changes |
| knot-particle-dictionary | **Yes** for the sentence "each entry is one row of this dictionary" |
| categorical-transfer-matrix-properties | **To be read again**: it writes `S_0 = Σ (p_i, K_i)` and bounds the crossing number. Ask for the closed case |
| big-bang-state, its remark, cmb-boundary-datum, cmb-photon-color-content | No; the formulas that write `K_i` change |
| big-bang-info, discrete-planck-step, information-theoretic-time | No, they use only the name |
| Lean `bundle-initial-conditions.lean`, `JetHorizon.lean` | Follow the definition; the first is marked not checked today |

**8.4 The principle** (a proposition with the theorem of section 4, and one remark)

"Take a window of finitely many events in a quantum observable universe. Parts of it that are not connected by shared strands do not act on each other, and the value of the window is the tensor product over its connected parts, up to sorting the strands. If a pair is made by a cup inside the window, or its state at some event of the window is an invertible multiple of the cup,
the partner is kept: whatever is done to the other strand alone afterwards can be read back from the pair, as long as nothing irreversible is done to the partner. Nothing is claimed about strands that enter from below, neither a partner nor that they are independent."

**8.5 The Planck factor** (remark)

"Let the crossings of equal strands satisfy $\sigma - \sigma^{-1} = h$. Then two braids with the same permutation differ by a multiple of $h = \hbar_q (q + 1)$. So at order zero in the Planck factor only the permutation is left, and which strand passed over the other is visible from the first order on. *Reading:* a description that keeps only
order zero has no place for the braid; we take this as the reason why the Copenhagen interpretation does not distinguish the observable from the braid behind it."

The last sentence is the owner's reading and is not derived. The word Copenhagen does not occur on the pages today, and the measurement chapter says that it does not derive the Born rule.

**8.6 `rem:observation-braid`**

The remark inserts one crossing. `def:observation` conjugates. They differ: one inserted crossing can change a trace, a conjugation cannot.

Before: "In the braid picture, an observation inserts a new crossing into the braid word."

After: "In the braid picture, an observation acts on a closed state by conjugation with $e^{w_p}$ ([observation](#def:observation)). Since $w_p$ is divisible by $h$, the change is the commutator $[w_p, \psi]$ to first order. The conjugation changes no trace."

The next sentences, "Each observation is one crossing injected at a discrete Planck step, supplying one bit of information" and the one on three crossings, say the same as the old text and must change too. `rem:observation-braid-not-predetermined` and the chapter
intros repeat it. Which of the two is meant, a conjugation or one inserted crossing, is the owner's to say: `def:observation` speaks only of closed states, and for open strands the two really differ.

Related: `rem:braid-closure-physical-reading` says "closure is not an observation" and `rem:observation-closure-reading` says "an observation is a closure". One of the two needs a qualifier; I suggest "the result of an observation is read on a closure" in the second.

**8.7 `rem:beta-decay-skein-separation`** (applies the ruling of 2026-12-27)

Before: "Lepton emission needs strand creation, $\operatorname{coev}_V : \emptystrand \to V \otimes V^*$, because a braid keeps the number of strands."

After: "A braid keeps the number of strands. We take the strands of the leptons to be there before the decay, as [inactive pairs](#meqou-foundations:def:fixed-strand-q-ilp); no strand is created."

## 9. Separate question: which strands make an electron

General rule: the line charges of the strands that come out of inactive pairs add to zero, because nothing charged comes from the vacuum (Lean, `MathlibExt/ChargeOfADual.lean`, `eq_zero_of_charge`, when the line strand is invertible and the charge minus one is a unit).

Example, beta decay: two inactive lepton pairs have line charges `y, -y, y, -y`. Three strands become the electron and one the antineutrino, of charge `-y`. So the electron's strands have charges `y, y, -y`: two lepton strands and one antilepton strand. If all
three had charge `y`, the total would be `2y`. This assumes that the line charge of the nucleon's own strands is unchanged by the decay. The signed count of strands is then `3` before and `3 + 1 - 1 = 3` after. By hand. It is a claim about the electron word and needs its own decision.

## 10. Open

- Memory from a varying `q` and from curls.
- The exact test of entanglement (factoring) has no page and no Lean.
- Whether the crossing rule `σ - σ⁻¹ = h` has a replacement for strands with a plain phase, in the statement about permutations.
