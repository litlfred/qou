# Does a cap or cup carry an energy in the one-nucleon mass formula?

Date: 2027-01-02. Thread "Derive the 12 in the proton mass formula".
Prompt: the owner's remark "energy from cap / cup to vacuum". This note takes
the one-particle side. The two-to-five-nucleon side (bonds) is with the thread
"Find what pays for a nuclear bond" (split agreed 19:31Z).

Lean: `QOU/MassTheory/ClosingArcEnergy.lean` (standard axioms only).

## Answer in one paragraph

No. In the paper's mass formula a cap or a cup has no energy of its own. A
cap-cup pair with nothing between them (a pair made from the vacuum and
returned) has weight exactly 1 in the normalised trace that the formula uses,
so it adds nothing. The mass of one nucleon, with or without the 12, cannot be
written as a sum over the caps and cups of its closure without a new rule. At
`q = 1`, where the constant lives, any energy given to caps and cups by their
labels adds the same amount per state to every closure with the same number of
strands. Its sum over states differs between closures only through the number
of states, which is the trace itself. The electron, muon, tau and proton are
all closures of three-strand braids, so such an energy adds nothing that the
trace does not already carry, and it cannot give the proton a `-12 m_e` of its
own. The arithmetic `12 = 2 x 6`, with 6 the
number of caps and cups of a three-strand closure, is a reading only.

## 1. Where caps and cups enter the formula

The proton formula is `m_p = 2 m_mu F_Bor(q) - 12 m_e` with
`F_Bor = tr_M(beta_Bor) [3]_q! / q^3`
([proton residual constant](../../folio/meqou-standard-model/mass-archimedean-realisation/proton-residual-constant-fitted.md)).
The Markov trace is the quantum trace divided by `[2]^n`:
`qtr_n = [2]^n tr_M` (`thm:braid-closure-quantum-trace`, item 3). In the state
sum of a closure, each of the `n` closing arcs (one cup and one cap) labelled
`a` weighs `q^(2a-1-d)`, and crossings weigh entries of the braiding.

So caps and cups enter only as closing arcs, and only as factors of a product
in each state. The mass is linear in the trace, so those factors act
multiplicatively inside a sum over states. They are not terms that add.

## 2. What is proved

1. **A cap alone or a cup alone has no weight** (`closed_value_gauge`).
   Closed values depend on the cap and cup weights only through their product
   on each label. A unit moved from the cup to the cap on each label leaves
   every closed value unchanged. This is the usual uniqueness of duality data
   up to rescaling (Etingof, Gelaki, Nikshych and Ostrik 2015, Section 2.10).
   Only the closing arc (the pair) has a weight, and it depends on the label.
2. **The vacuum pair weighs 1.** An arc with no crossing adds the factor
   `[2]` to `qtr` (`[d]` in general, `d = 2` here) and the factor 1 to `tr_M`
   (`thm:braid-closure-quantum-trace`, item 2, already on main). The formula
   uses `tr_M`, so a pair from the vacuum and back costs nothing.
3. **At `q = 1` an arc energy cannot tell closures apart**
   (`arc_energy_label_symmetric`, `arc_energy_fixed`,
   `arc_energy_fixed_injective`). At `q = 1` the braiding is the flip and the
   arc weight is 1, so the states are the labellings fixed by the braid's
   permutation, each of weight 1. (This is checked by hand from the state sum:
   at `q = 1` both `Ř` and `Ř^-1` are the flip. The Lean takes this set as its
   definition and does not derive it from `Ř`.) Let `f(a)` be any energy given to an arc with label `a`, and
   `S` any set of states kept by renaming labels. Then
   `d * sum_{s in S} sum_i f(s_i) = n * (sum_a f(a)) * |S|`.
   *Why:* renaming labels by the swap of `a` and `b` is a bijection of `S`
   that turns "arc `i` has label `a`" into "arc `i` has label `b`". So each
   label is equally common on each arc, and the total is `n` arcs times the
   mean of `f` times the number of states.
   The total therefore depends on the braid only through `n` and `|S|`. For
   the plain closure `|S| = d^(components)`, and for the three-colour channel
   of `def:borromean-quark` (distinct labels on distinct arcs) `|S|` is the
   channel trace already found (6 on pure braids, 0 on the lepton words;
   proton-trace note, Result 10). The caps and cups add no information beyond
   that count.

## 3. What this rules out, and what it does not

- **Ruled out:** a cap or cup energy, with or without labels, that gives the
  proton `-12 m_e` at `q = 1` and gives the three leptons nothing. The
  electron `sigma_0 sigma_1 sigma_0`, muon `sigma_0^4 sigma_1^-1` and tau
  `sigma_0^6 sigma_1^-1` are three-strand words like the proton, and in the
  plain trace all have the same average per state, `3 * (mean of f)`. The sum
  over states differs only through `|S|` (`d^2` for the leptons, which close to
  two components, and `d^3` for the proton), and `|S|` is the plain trace
  itself. So the arc energy adds nothing that the trace does not carry.
- **Not ruled out:** a rule that gives energy only to coloured arcs, or only
  inside the three-colour channel (in that channel even a label-free arc energy
  already gives the leptons 0, since `|S| = 0` for them). Such a rule would be a new choice. Picking
  its size so that it gives 12 would be fitting.
- **At generic `q`** a label-dependent arc energy varies with `q`. On a single
  free arc its mean is `(q^-1 f(1) + q f(2)) / [2]`, which (for `f` not
  depending on `q`) is constant in `q` only when `f(1) = f(2)`. For closures
  with crossings this is not shown: their crossing weights make the spread of
  labels depend on `q`.

## 4. Readings (not derivations)

- `12 = 2 x 6`, with 2 the two muon units of the formula and 6 the number of
  caps and cups of a three-strand closure (3 cups and 3 caps), one `m_e` each.
  This differs from the paper's own reading `12 = dim V_(2,1) * |S_3|`, where
  2 is `dim V_(2,1)`.
- `12 = 2 x |S_3|` (three-colour channel, Result 10). For `n` strands the
  number of caps and cups is `2n` and the number of orders is `n!`. These agree
  only at `n = 3`, so no three-strand particle can tell the two readings apart.
- `12 = 2 F_Bor(1)` (already in the paper as a reading).

None of these is derived. Each was noticed after the 12 was known.

## 5. Where a choice enters

1. That an arc has an energy at all: the formula is linear in the trace, so
   arcs enter as factors. An additive arc energy is a new rule.
2. Which arcs pay: all arcs (ruled out by item 3 of section 2), or only
   coloured ones (a choice).
3. How much each arc pays (`m_e` per cap or cup): chosen to match 12.

## 6. For the bond thread

What this fixes for the two-to-five-nucleon side: a closed cap-cup pair with
no crossing has energy 0 (weight 1 in `tr_M`). This agrees with the bond
thread's rule that the vacuum sets the zero. A curl (cap, crossing, cup) is the
twist (`thm:curl-is-twist`), so a strand's energy read from its full turn comes
from the crossing, not from the cap or cup. No energy per open strand, and no
sign, is fixed here. The two-strand cup-cap `e = q - sigma` has
`tr_M(e) = q - z = 1/[2]` with `z = q^3/(q^2+1)`.

## Literature

- V. G. Turaev, The Yang-Baxter equation and invariants of links, Invent.
  Math. 92 (1988) 527-553: the state sum with arc weights from the pivotal
  element.
- L. H. Kauffman, An invariant of regular isotopy, Trans. AMS 318 (1990)
  417-471: state models in which maxima and minima carry rotation weights that
  only matter in pairs.
- P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, Tensor Categories, AMS
  (2015), Section 2.10: duality data are unique up to a unique isomorphism,
  which is the gauge of item 1.

No source was found that gives a cap or cup an additive energy in a Markov
trace mass.
