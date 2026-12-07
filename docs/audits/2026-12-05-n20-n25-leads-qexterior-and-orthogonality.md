# N20 and N25 leads: q-exterior normal words and the orthogonality reading (2026-12-05)

Follow-up to `2026-12-05-mass-tower-choices-n18-n20-n25-attack.md` (issue #11943). Literature first: the quantum exterior algebra of Manin (`ξ_i² = 0`, `ξ_jξ_i = −q⁻¹ξ_iξ_j`, `i < j`) is a quadratic algebra whose degree-lexicographic Gröbner basis is exactly those relations, so its normal words are the strictly increasing monomials; the sign-channel image of the Hecke antisymmetrizer on `V^{⊗n}` is its degree-`n` part, of dimension `C(L,n)` for `dim V = L`. Neither source treats the slot gas.

## Lead 1, N20: multi-strand exclusion (Gröbner / normal words)

Assertion tested: the common kernel of `σ_i + q⁻¹` (`i = 1..n−1`) on `V^{⊗n}`, `σ` the Jimbo braiding of `HeckeSignChannelIsFermi`, has dimension `C(L,n)`, the number of strictly increasing label tuples, which is the number of normal words of the quantum exterior algebra.

Result: **holds** in the probe (`computations/probes/n20_qexterior/sign_channel_dimension_probe.py`, floating-point rank, `q ∈ {1.3, 2}`, `(L,n) ∈ {(4,3),(5,3),(5,4),(6,3)}`: 4, 10, 5, 20 = `C(L,n)` in every case). This is a numerical check, not a proof, of a known fact. It extends the pair-level `sign_iff` to `n` strands for labelled one-strand states.

It does **not** close I1 (slot level = strand label). A framing `m` is a decoration of a strand of the same object `V`, not a label of a different object, so two strands of equal framing are two strands of the same state, and their crossing eigenvalue is not read off a labelled Jimbo braiding. N20 stays Conditional on I1. Negative for closing it by this route (scope (a)).

## Lead 2, N25: the cos²θ and Dirac reading

`x_k = ω̂(W)² / ω̂(E_Z(W)†E_Z(W)) = cos²θ_k`, with `θ_k` the angle between `W` and its centre average in the Hilbert space of the Markov trace. Orthogonality `θ = π/2` is `ω̂(W) = 0`. In this reading the Borromean core is orthogonal to its average at the real `q ∈ (1,2)` of `exists_omegaNum_zero`. So the cos²θ reading is the totality argument restated: `cos²θ` is defined at `π/2`, `sec²θ` is not. It adds no independent derivation. The denominator `ω̂(E†E)` is positive for every word because the top block `J = kn` has multiplicity one and `t_top = q^{e} ≠ 0`; so `x` is total on all words, and `R̂` is not.

A Dirac-operator reading was not found to give a different criterion: the orientation question is the choice of `cos²θ` or `sec²θ` as the fugacity, and no operator inequality distinguishes them without the totality requirement. Negative (a); no operator tried.

## Standing

N20: Conditional on N35 + I1 (unchanged). N25: Conditional on totality in `q` (unchanged). Nothing in the register changes.
