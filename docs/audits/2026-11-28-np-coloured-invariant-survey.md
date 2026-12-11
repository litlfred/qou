# Which algebraic invariants can tell the neutron from the proton? (2026-11-28)

**Thread:** "Split n from p with a coloured invariant" (owner: *"Any algebraic invariance that we can use
for the mess proton neutron difference?"*, *"We have enumerated all algebraic invariants on Bring's, no?"*).
**Starting point:** draft PR #10120, audit `2026-11-28-charge-sector-log-energy.md` §8–§10. Every additive,
Markov-invariant energy with a vacuum unknot is `E = −Λ log(m/[2]^c)`. That energy is equal for n and p,
so a separating invariant must be coloured and Markov-invariant, and must tell `K = q` from `K = q⁻¹`.
**Lean:** [`QOU/Nuclear/ColourTensorNucleonBlind.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ColourTensorNucleonBlind.lean).
**Probes:** [`computations/probes/np_coloured_invariant/`](../../computations/probes/np_coloured_invariant/)
(`typed_crossing_np_probe.py`: exact sympy over ℚ(q), 22/22; `borromean_orientation_symmetry_probe.py`: SnapPy, combinatorial).
No measured value enters any statement. The proton `q₀` appears only in display rows.

## 0. Bring's surface: is there an enumeration?

No. Searched with grep over `docs/audits/`, `folio/`, the Lean tree and the beans. The corpus graph search
returned no seeds for any query, so that check did not run. What exists is partial:

- the unique `S₅`-invariant theta characteristic (`BringThetaCharacteristicsSymplectic.lean`);
- the chiral cubic taken from "Bring's invariant ring" (`bring-fibre-q0-figure`);
- the Descartes elliptic invariants and the period residue sums.

Nothing classifies the `S₅`-invariant ring, the invariant differentials, or the Hodge and period data. For
this question it does not matter: n and p close to the same link, so what is needed is an invariant of
braid elements and coloured links, not of the surface.

## 1. The obstruction, in one sentence

In the corpus a strand's flavour is a **weight vector** (`u`, `d` of `ℂ²`). Every braid element commutes with
the quantum isospin action, so the Weyl reflection `P` carries the proton weight space to the neutron one
(`NucleonSplitSingleElement.trace_rhoB_eq_trace_rhoA`). Any trace against a weight that is a scalar on each
weight space therefore sees n and p only through `K = q^{±1}`.

**New (this thread), `ColourTensorNucleonBlind`:** the same holds when the strand also carries a colour
factor. Take any colour matrices `C i` for the four letters, with no braid relation, no Hecke or cubic
relation, and any colour subspace, such as the colour singlets. Each letter acts as `C i ⊗ A i` or
`C i ⊗ B i`. Then:

- `trace_colour_insert_eq`: `tr((M ⊗ 1)·ρ_n(x)) = tr((M ⊗ 1)·ρ_p(x))` for every colour insertion `M` and
  every element `x`;
- `tauNc_eq`: `q²·τ_n(x) = τ_p(x)` with any colour weight `K_c`.

So neither the owner's working assumption of 2026-11-22 (the three states of a strand are its three
colours) nor the tensor colour braiding ruling of the same day gives a separating invariant when one element
is used for both nucleons.

## 2. The candidates, checked

| candidate | Markov-invariant? | separates n from p? | why |
|---|---|---|---|
| Jones, HOMFLY-PT, multivariable Alexander, linking matrix, Milnor `μ̄₁₂₃` of the closure | yes | **no** | n and p have the same closure (Borromean rings) |
| weight-sector traces `tr_W` on `k = ±1` | **no** (stabilisation flips the sector parity, #10120 §8) | only through the prefactor `q^{±1}` | Weyl symmetry: `tr_{W_{+1}} = tr_{W_{−1}}` (checked here on every element below) |
| colour factor on the strand (11-22 assumption, any colour braiding) | yes | **no** | `ColourTensorNucleonBlind.tauNc_eq` |
| `u`, `d` as the two orientations of the strand (`up-quark.md`, `down-quark.md`): colours `W`, `W*` for any quantum group | yes | **no** | the 24 orientation-preserving symmetries of the Borromean rings act transitively on all 8 orientations (SnapPy; 12 of them reverse an odd number of components), so `(W,W,W*)` and `(W,W*,W*)` are the same coloured link |
| `u`, `d` as **different** representations on the components (e.g. spins `j_u ≠ j_d`) | yes | **yes** in general | the coloured invariant is symmetric in the colours but depends on the multiset, `{u,u,d}` ≠ `{u,d,d}`. **But** the corpus has no such assignment, and choosing `j_u, j_d` is a selection |
| typed-crossing nucleon element (`typed-crossing-operator.md`): `C(u,u) = σ`, `C(d,d) = σ − h = σ⁻¹`, `C(u,d) = (σ + σ⁻¹)/2` | yes (framed trace on `H₃`, or per-word on `ℤ[B₃]`) | **yes, but not robustly** | see §3 |

## 3. The typed-crossing element, measured

The flavour enters the word, so the single-element theorem does not apply. Exact results (probe, 22/22):

1. **Weyl symmetry survives** inside each element: `tr_{W_{+1}} = tr_{W_{−1}}` for all six orderings.
2. **The element depends on the ordering of the flavours**, not only on the flavour content. `uud = udu ≠ duu`
   and `dud = ddu ≠ udd`, under both functionals. The definition pairs (1,2) and (1,3) with `σ₀` and (2,3)
   with `σ₁`, so it is not `S₃`-symmetric. Picking one ordering is a selection. Below the `S₃` average is used.
3. **The closure is no longer the Borromean rings.** Every term has permutation `(2 3)`, so the closure has
   two components (value `4 = [2]²` at `q = 1`).
4. **The split vanishes at `q = 1`** (factor `(q−1)(q+1)`), as `qou-az9l` requires. n is not the bar image of p.
5. **The sign depends on the framing convention.** `S₃`-averaged, at the proton `q₀` (display only):

| functional | p | n | n − p | log(n/p) |
|---|---|---|---|---|
| F: framed `tr(K^{⊗3}ρ(x))`, linear on `H₃` | 4.64870 | 3.82129 | −0.82741 | −0.19600 |
| U: per-word `q^{−2w}·tr(Kρ(word))`, linear on `ℤ[B₃]` | 3.78187 | 4.72282 | +0.94094 | +0.22219 |

   Exact: `n − p = −(q−1)(q+1)(q²+1)(q¹⁶ − 9q¹⁴ + 17q¹² − 11q¹⁰ + 28q⁸ − 11q⁶ + 17q⁴ − 9q² + 1)/(12q¹⁰)` under F,
   and `(q−1)(q+1)(q²+1)(q⁴+1)(q²−q+1)(q²+q+1)(3q¹⁴ − 6q¹² + 6q¹⁰ − 9q⁸ + 15q⁶ − 8q⁴ + 4q² − 1)/(12q¹²)` under U.
   This agrees with `2026-11-20-qbeta-epsilon-is-ruled-not-derived.md` §13: the typed-crossing difference is a
   writhe effect, and U is not a functional on `H₃`, since `σ⁻¹` and `σ − h` get different framing factors.

## 4. Result

**Under the current axioms no Markov-invariant algebraic invariant separates the neutron from the proton,
except through the `K`-weight.** That holds for every invariant of the closure, every colour factor on the
strand, and both orientations as dual colours. Separation needs one new input, and each candidate is a
choice the corpus does not yet derive:

- **(a) different elements for n and p.** The typed crossings do this, but they are a definition (the block
  says so). They depend on the ordering, and their sign depends on the framing.
- **(b) different representations for u and d.** A genuine coloured invariant that separates n from p,
  but `j_u, j_d` would be selected.
- **(c) a functional that is not a weighted trace,** or a non-additive energy map (owner call `qou-91w7`).

Of these, only (b) is a Markov-invariant coloured link invariant in the strict sense. It needs a derivation of
why u and d carry different objects, and nothing in the corpus supplies that. This is reported as a negative
within scope (a): these objects and these functionals.
