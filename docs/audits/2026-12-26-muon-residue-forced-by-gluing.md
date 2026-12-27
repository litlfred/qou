# Why should the undressed muon mass be a residue at q = 1? Candidates (2026-12-26)

Owner card, 2026-12-26: "Open it, then keep deriving". Follows `2026-12-26-muon-volume-as-residue.md`, which shows that the residue has
coefficient 1 and leaves open why the undressed mass should be that residue. Notation: p = q⁻¹, t = log q, ħ = 1 − p.

The logarithm of the quantum dilogarithm of one tetrahedron of shape x expands as

  Li₂(x)/t + (terms in log(1 − x) and in rational functions of x, with higher powers of t).

## Candidates, written before any proof

- **R1. Gluing.** The mass is some linear readout of this expansion, not assumed to be the residue. It must also be independent of the
  triangulation, so it respects the five-term relation. Question: which linear readouts survive?
- **R2. Undressing.** The quantum dilogarithm is the character of a gas of one-letter towers. Strip the tower from each term, as was done
  for the vacuum ring. Question: is what remains the residue?

To decide by proof only. No measured value is used.

## Answer

**R1 works. If the undressed mass is a linear readout added up over tetrahedra, it must be the residue at q = 1, up to one constant.** The
residue is no longer an extra assumption. What replaces it is weaker: the mass is a sum over tetrahedra, read linearly from the quantum
dilogarithm. R2 is refuted.

### R1: only the residue respects the five-term relation

The expansion is

  −log(x; p)_∞ = Li₂(x)/t + c₀·log(1 − x) + Σ_{k≥1} c_k·t^(2k−1)·Li_{2−2k}(x),   c₀ rational, c_k rational and nonzero.

Each Li_{−m}(x) is a polynomial in w = 1/(1 − x). A linear readout λ gives λ(1/t)·Li₂ plus a multiple of log(1 − x) plus a polynomial in w.

Fix y and let x tend to 1. The other four shapes of the five-term relation stay away from 1, so their values stay regular. The relation
then makes the first value regular as well. But log(1 − x) and every nonzero polynomial in w blow up. So both must vanish, and only
λ(1/t)·Li₂ is left.

Lean, `QOU/MassTheory/FiveTermPoleExclusion.lean`, over any commutative ring and without limits: `regular_of_fiveTerm`,
`polynomial_eq_zero_of_fiveTerm`, `order_coeff_eq_zero_of_fiveTerm`. One instance of the relation is enough.

Not formalised:

- The expansion itself (classical).
- The two parts are treated apart, with log(1 − x) a formal symbol independent of the powers of 1/(1 − x).
- The volume uses the imaginary part. The same argument applies to it, with x tending to 1 along a direction in which the leading pole has a
  nonzero imaginary part.

**The constant.** λ(1/t) is the weight of a bare simple pole. It is the same for 1/log q, 1/(1 − q⁻¹) and 1/(q − 1), since these differ only
in terms on which λ vanishes. Setting it to m_e is the choice of unit. Gluing cannot fix it (`relation_scales`, PR 19821).

### R2 is refuted

Stripping the tower from the n-th term means multiplying by 1 − pⁿ. What remains is Σ xⁿ/n = −log(1 − x), not the dilogarithm. By R1 it does
not respect the five-term relation. At the shape of 4₁, where 1 − ζ₆ has absolute value 1, its real part is zero.

## What this explains, and what it does not

The perturbative terms of the 4₁ expansion, about 4·10⁻⁴ in size, are absent from the law because no sum over tetrahedra can contain them.

**This does not cover readouts of the whole knot.** The complete quantum invariant of 4₁ is independent of the triangulation, with all its
loop terms. It satisfies the *operator* pentagon and is not a sum over tetrahedra. So the assumption that the mass is such a sum carries
real content, and a mass built from the complete invariant is not excluded by this argument. That case was tested numerically in PR 19748
and fails.

| Part | Status |
|---|---|
| factor 1/ħ² | derived for a freely dressed state (PR 19809) |
| volume, not a series in q | derived, if the mass is a linear sum over tetrahedra |
| constant m_e | choice of unit |
| the mass is a linear sum over the tetrahedra of the connector | **open** |
| ratio reading, with the electron as unit | **open** |
| the muon is the freely dressed state | **open** |

**On the gap.** Unchanged: these assumptions give the law exactly.

## Literature

- Suslin, *K₃ of a field, and the Bloch group* (1991): the five-term relation in the form used.
- Faddeev and Kashaev, *Quantum dilogarithm* (1994): the expansion and the operator pentagon.
- Bloch; Goncharov; Zagier, *The dilogarithm function* (2007): measurable solutions of the five-term relation are multiples of D. The result
  here is narrower and elementary: it treats only the functions in the expansion, and uses no measurability.
