# Can nucleons exchange as at q = 1 while q acts inside them? (2027-01-02)

Bean qou-6ldx. Continues [no bond rule ignores the nucleons in between](2027-01-02-no-spectator-free-bond.md), whose fourth way out this note follows. Research only: no page, definition or number changes. No measured value is used.

Status words: **Lean** = proved in `QOU/Nuclear/WholeNucleonExchange.lean`; **by hand** = a short argument here; **exact** = exact arithmetic on examples; **paper** = on the page named; **assumption** = not derived.

`s` is the strength of the bond of two neutrons divided by that of the deuteron. `q` is real and positive.

## Answer

1. **Not with the paper's present choices.** Colour drops out of the exchange of two nucleons, because a nucleon is a colour singlet. Isospin does not: the named choice N71 gives it the same `q` as colour. Two whole nucleons then exchange their isospin with that `q` (by hand, section 1).
2. **No cleverer exchange helps.** If the labels keep their symmetry at `q`, an exchange of two nucleons that squares to one and can be reordered like a permutation exists only for `q² = 1` (Lean, section 2).
3. **If isospin and spin are put at `q = 1`, and only colour keeps `q`, the exchange is as wanted, but then `s = 1` exactly.** This holds for every bond made by moving strands, whatever colour does (Lean, section 3). So `s < 1` does not follow. It is excluded.
4. **So the last way needs a new assumption,** and there are two forms of it (section 4). In both, `s` comes from something other than the exchange of whole nucleons.

Points 2 and 3 together: what makes the exchange simple also makes the two bonds equal.

## 1. What the axioms and the named choices say

| Label of a quark | Its `q` | Source | In the exchange of two whole nucleons |
|---|---|---|---|
| Colour `W` | the one `q` | axiom S0 (paper) | drops out |
| Isospin `F` | the same `q` | named choice N71 (paper) | stays, with the crossing of a single doublet, up to a number |
| Spin | not in the axioms | the [note on spin in the q-ILP](https://github.com/litlfred/qou/blob/claude/spin-in-the-q-ilp-2027-01-02/docs/audits/2027-01-02-spin-in-the-q-ilp.md) finds, under four premises, the same `q` with the inverse crossing | stays, as for isospin |

**Why colour drops out** (by hand). Crossing the volume form of three colours with a further colour strand gives the factor `r³q`, where `r` is the scale of the crossing, and the paper has `r³q = 1` ([volume form and roots of q](../../folio/meqou-foundations/quantum-observable-universes/volume-form-root-of-q.md)).

**Why isospin stays** (by hand, where `[2]` and `[3]` are not zero). The crossing of three strands with three strands is fixed by the crossing of single strands, and it is compatible with every map that respects the symmetry. The isospin doublet of a nucleon is one strand times a pair of isospin zero. The pair crosses everything by a number. So two such doublets cross as two
single strands do, up to a number.

**The two together.** With spin as the inverse of isospin, the exchange `T` of two nucleons has, up to one common number, the values `1`, `−q²` on the deuteron kind and `−q⁻²` on two neutrons of spin zero. Its square is a number only if `q⁴ = 1`.

The paper's table of named choices says the same in words (N26): the commutator acts trivially on the colour singlet, and nucleon binding acts on `F` by N71.

The axioms themselves (W0 to W3, N0 to N2, S0 to S2) do not mention `F` or a spin label. So an isospin at `q = 1` does not contradict an axiom. It contradicts N71, and N71 would have to be changed.

## 2. No exchange at `q` behaves as at `q = 1`

Let each nucleon carry a doublet of `U_q(sl₂)`, for example the spins of neutrons. An operator on two doublets that keeps the symmetry is `P = a + b u`, where `u` is the cup followed by the cap: `u² = δu` with `δ = q + q⁻¹`, and `u₁u₂u₁ = u₁`.

**Statement** (Lean, `exchange_loop_sq`, `exchange_q`). *Over a domain, suppose `P² = 1` and `P₁P₂P₁ = P₂P₁P₂`, and that `1, u₁` and `u₁ − u₂` satisfy no linear relation as used there. Then `b = 0`, or `δ² = 4`, that is `q² = 1`.*

**Why.** The two sides of the braid relation differ by `b(a² + abδ + b²)(u₁ − u₂)`. From `P² = 1` comes `a² = 1` and `bδ = −2a`. Put together, `b² = 1`, and so `δ² = 4`.

If `b = 0`, the exchange does nothing to the doublets. So whole nucleons can exchange as at `q = 1` only if their doublets are doublets of the ordinary group.

**What is known.** For every `q > 0` there is an exchange that squares to one: Drinfeld's unitarised R-matrix. It satisfies the relations of the cactus group and not the braid relation (Kamnitzer and Tingley, arXiv:0707.2248; Henriques and Kamnitzer, arXiv:math/0406478). It is the second rule in the table of the previous note, and there it fails because the nucleon in between matters.

## 3. With spin and isospin at `q = 1`, `s = 1`

Now let spin and isospin be ordinary, and let colour keep its `q`.

**Statement** (Lean, `value_relabel`, `deuteron_swap`). *Take any rule that is a sum of terms, each of which permutes the strands and acts in any way on their colours. Then it has the same value on a state and on the state with the label of every strand renamed. Renaming spin as isospin turns the deuteron kind (spin one, isospin zero) into two neutrons or protons of spin
zero. So both have the same value.*

**What it covers.** The nucleon at `q = 1` is symmetric in spin and isospin together (Lean, `nucleon_symmetric`), and renaming takes the nucleon of spin `s` and isospin `t` to the one of spin `t` and isospin `s` (Lean, `nucleon_swap`). That the pairs of states correspond with the same colour part and the same norm is by hand. The coefficients may depend on `q`. Products of such rules
are such rules, so repeated exchanges, and excited nucleons in between, are included.

**Examples** (exact, without colour). Swap one strand: `−1/27` for the deuteron kind and `−1/27` for two neutrons. Swap two strands: `1/27` and `1/27`. Swap all three: `−1` and `−1`. This is why the two-swap exchanges of the earlier note had `s = 1` at `q = 1`.

**It is a known symmetry.** In nuclear physics the equality of the two bonds is part of Wigner's SU(4), and the exchange of spin and isospin is discussed as a symmetry by itself (arXiv:2010.09420, by title and abstract of the search only).

**When `s` can differ from 1.** Spin and isospin must be told apart. If both cross with the same `q` and in the same direction, renaming is still a symmetry and `s = 1` (by hand). With colour at `q`, isospin at `t` and spin at `t⁻¹`, renaming turns `t` into `t⁻¹`. So a rule of one fixed form has

> `s(t) · s(t⁻¹) = 1`, and `s(1) = 1`.

(by hand). The bond `1 − στ⁻¹` is an example, with `s = q⁻²`. So `s < 1` needs a `q` in the spin and isospin of the nucleon. That is what section 2 forbids if the exchange is to be as at `q = 1`. **Symmetry does not fix `s` either:** every `s = tⁿ` satisfies the relation, and which of the two bonds is stronger turns round with `t`.

## 4. The four ways out, and what each costs

| Way | What it would cost | New assumption? | What it gives |
|---|---|---|---|
| **1. Bonds only between neighbours** | An order of the nucleons, and at most two bonds for each | Yes: the order. A nucleus has none in the paper's axioms | Helium-4 gains no more than two deuterons, at the values tried |
| **2. Energies of an operator that is not symmetric** | The gain is no longer a mean value in a state, so the usual comparison of states by energy is lost | Yes: how the gain is read, and the side on which bonds pass | Five nucleons stop at helium-4, at the values tried |
| **3. A three-nucleon force** | The bond of two nucleons depends on those in between | The passing rule must be derived or chosen. Otherwise it keeps the axioms, N71 and real energies | With the mean rule, five nucleons gain more than helium-4. Other rules are not tested |
| **4a. Isospin and spin at `q = 1`** | N71 changes, and every result that uses `F` at `q` has to be checked again | Yes: replaces N71 | The exchange follows from colour neutrality. But `s = 1`: two neutrons gain exactly what a deuteron gains, and the range of costs, which needs `1/3 < s < 1`, is empty. A term that sees spin alone would be needed as well |
| **4b. `q` inside, an exchange at `q = 1` outside** | The exchange of whole nucleons no longer comes from that of their strands. The doublets at `q` are identified with ordinary doublets by hand | Yes, two: that exchange, and the two-nucleon bond from which `s` is read | With the bond `1 − στ⁻¹`, `s = q⁻²`. Then there is a range of costs for `1 < q² < 3`, and it saturates in the cases computed |

In 4b the range `1 < q² < 3` belongs to this reading only. An earlier note withdrew it for the case where the exchange itself is at `q`.

**What I would try next: way 3.** It is the only one that keeps the axioms, N71 and real energies. The question is then whether the paper's crossings fix the three-nucleon term, and whether the sum saturates.

## Not claimed

- That `s = 1` at `q = 1` is new. It is a form of Wigner's symmetry.
- That a term which sees spin alone is absent from the paper. The page `cottingham-charge-sq-and-jucys-murphy-hyperfine` has one inside a nucleon, and says that its second factor is not derived. Whether it gives `s < 1` between nucleons was not studied.
