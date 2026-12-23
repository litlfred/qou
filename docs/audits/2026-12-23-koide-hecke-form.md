# Koide's relation on the Hecke deformation of the generation space (2026-12-23)

Owner, 2026-12-23 15:55Z, verbatim: *"On koida. Do we have a quantum deformed version"*. Bean `qou-kbeq`.
No paper text, scored number or label changes. Not proposed as a mass rule.

## What the repo had

`KoideQVersion.lean` and `prop:koide-fibre-generation-weight`: with the pivotal (Markov) weights,
`Q(q) = (q² + 1)²/(3(q⁴ + 1))`. It is `2/3` only at `q = 1`. At q₀ it is about 0.6595, excluded by the lepton
masses at about 1,400σ (`docs/audits/2026-12-01-tau-tie-breaker-and-koide-bridge.md`). That version deforms the
weights and keeps the S₃ split along `(1,1,1)`. The Hecke projections `projSym_3`, `projMixed_3` were in Lean. No
file found by a search for the relation applies them to a root-mass vector.

Literature: Koide 1983; Foot 1994; Jimbo 1986 and Dipper–James for the Hecke algebra and its permutation module. The
Hecke projections are standard. Two web searches on 2026-12-23 (Koide with Hecke algebra, quantum group,
`SU_q(2)`, q-deformed) returned only undeformed family-symmetry work, such as hep-ph/0612022 and arXiv:0812.2103, and
no Hecke form of the relation. That is a short search, not proof that none is published.

## The relation (Lean: `QOU/MassTheory/Backing/KoideHecke.lean`, no `sorry`, standard axioms)

The deformed singlet line is `(q², q, 1)`, `D = q⁴ + q² + 1`. Equal norm in the singlet and the doublet is

> `D (x² + y² + z²) = 2 (q² x + q y + z)²`   (`hecke_equal_norm_iff`)

with `x, y, z` the root masses in a chosen order. At `q = 1` it is Koide's relation (`heckeKoide_one`).

## The choices it depends on

1. **Order of the generations.** S₃ no longer acts by permutations, so the six orders give different relations.
2. **`q` or `q⁻¹`.** The same as reversing the order (`heckeKoide_reverse`), so it adds nothing to choice 1.
3. **Basis.** The root masses are read here as coordinates in the orthonormal basis, where the generators are
   symmetric. In the rescaled basis, where the singlet is `(1,1,1)`, they give
   `D (q⁴x² + q²y² + z²) = 2 (q⁴x + q²y + z)²`. Both return Koide at `q = 1`.
4. **Relative normalisation of the two sectors.** Call a symmetric bilinear form invariant when both generators are
   self-adjoint for it. With `w = (q², q, 1)`, `D` times every such form is
   `a (w·u)(w·v) + b (D u·v − (w·u)(w·v))` (`invariant_form`, `q` a unit), and every `a`, `b` occurs
   (`invariant_form_free`). Invariance never fixes `a : b`. The same holds at `q = 1`. Taking the standard form
   (`a = b`) is a choice.

## Is equal norm forced?

No. By 4, invariance leaves the ratio of the two norms free. For given `q, x, y` with `q⁴ + q² ≠ 1`, at most two values
of `z` satisfy the relation (`heckeKoide_at_most_two`), and the other premises do not mention `z`. So it stays an
extra premise, as at `q = 1`. One thing is worse: solving for `z` needs
`2(q²x + qy)² ≥ (q⁴ + q² − 1)(x² + y²)` when `q⁴ + q² > 1` (`heckeKoide_square`), which is not automatic for large `q`.

The no-go carries over, for nonnegative roots: if `q` satisfies no polynomial relation over the coefficient ring,
no nonzero masses that are rational in `q` and the volume satisfy the Hecke form (`heckeKoide_masses_not_rational`).
Reason: at `q = 1` the form becomes Koide's, which has no rational zero, and one can divide by `q − 1`.

## Comparison with the measured masses (all choices listed, none selected)

Share of `‖u‖²` in the deformed singlet, at q = 1.1100 (q₀ to four decimals) with the measured masses. Equal norm needs
0.5000. The undeformed split gives 0.500002. This is an after-the-fact check, not a preregistered probe.

| order (x, y, z) | orthonormal basis | singlet `(1,1,1)` basis |
|---|---|---|
| e, μ, τ | 0.4197 | 0.4368 |
| e, τ, μ | 0.4755 | 0.4654 |
| μ, e, τ | 0.4379 | 0.4731 |
| μ, τ, e | 0.5127 | 0.5286 |
| τ, e, μ | 0.5622 | 0.5371 |
| τ, μ, e | 0.5811 | 0.5644 |

None gives 0.5; the nearest misses by 0.013. The pivotal weights would need 0.5054, and none gives that either. So
the measured masses favour the undeformed relation over all twelve of these deformed ones at q₀.
