# Gluon / meson word selection: the meson is forced to the Hopf class; the gluon is not forced by its word

2026-12-01. Owner: *"how deriv gluon word/meson?"*. Parameter-free; no measured mass enters.
- Pre-registered: `computations/probes/mtower/gluon_meson_selection_preregistration.md`. The one scoping
  run is disclosed there.
- Probe: `gluon_meson_selection_probe.py` and its `.out.txt`. Exact sympy; H₄ at q = 2.
- Lean: `gluon_meson_selection.lean`. lean-direct exit 0, no sorry, standard axioms.
- Corpus digest: the light-hadron sibling.

## Part A: the candidate words against the forced criteria

| word | strands | crossings | components (a) | link class (c) | SL2 tr word (d) | class | corpus role |
|---|---|---|---|---|---|---|---|
| G1 σ₀² ∈ B₂ | 2 | 2 | 2 | Hopf link T(2,2) | 2 (B₂, R^k) | parabolic | gluon (borromean-quark), meson π± (gg table) |
| G1' σ₀² ∈ B₃ | 3 | 2 | 3 | Hopf ⊔ unknot (split) | 2 | parabolic | gluon record 'σ₀σ₀' (OR:123) |
| G1'' σ₀²σ₁ ∈ B₃ | 3 | 3 | 2 | Hopf link (stabilisation of σ₀²) | 0 | elliptic | Markov-equivalent of G1 |
| G2 L₊ = σ₀σ₁ | 3 | 2 | 1 | unknot (destabilises to 1 strand) | 1 | elliptic | gluon (particle-nf-table) |
| G2 L₋ = σ₁σ₀ | 3 | 2 | 1 | unknot | 1 | elliptic | gluon (OR:123 record) |
| G3 V = σ₀σ₁⁻¹ | 3 | 2 | 1 | unknot | 3 | hyperbolic | 'gluon unit' (hecke table) = photon term |
| G4 σ₁ ∈ B₃ | 3 | 1 | 2 | 2-component unlink (split) | 2 | parabolic | gluon record (OR:123) |
| G7 empty (no gluon) | 1 | 0 | 1 | unknot | — | — | model A |
| M1 (σ₀σ₁)²σ₁σ₀ | 3 | 6 | 1 | T(2,5) knot (corpus, reduced Burau) | -3 | hyperbolic | def:categorical-meson |
| M2 π± = σ₀^{±2} ∈ B₂ | 2 | 2 | 2 | Hopf link (±) | 2 (B₂, R^k) | parabolic | gg-hadron table |


Component counts are Lean (`comps_*`, by `decide`). The link classes come from Markov destabilisation and
the corpus, and are cited. The traces are Lean (F18f) or computed exactly.

## The criteria, one by one

- **(a) Components.**
  - A meson is q + q̄, so 2 nonsplit components. That leaves only the Hopf class: G1 = M2 = σ₀^{±2} ∈ B₂,
    equivalently σ₀²σ₁ ∈ B₃.
  - **M1 = (σ₀σ₁)²σ₁σ₀ fails.** Its closure is one component, the T(2,5) knot (`comps_M1`). So
    def:categorical-meson's word is not a two-constituent closure.
  - σ₁ ∈ B₃ and σ₀² ∈ B₃ have 2 and 3 components, but they are split (unlinks).
- **(b) Colour content from the word: impossible.**
  - Every Hecke generator is a unit, σ(σ − h) = 1 (`gen_inv`). So every braid word is a unit
    (`word_isUnit`), and its image in every Wedderburn block is nonzero (`unit_image_ne_zero`).
  - Block support therefore gives no singlet-versus-adjoint information. Colour is not carried by the
    word. This parallels the τ ledger's "gauge data live on the module, not the word".
- **(c) Markov class.**
  - L₊, L₋ and V all destabilise to the unknot, which is the class of G7 (no gluon). No Markov-invariant
    observable distinguishes these three from having no gluon.
  - The distinct classes among the candidates are: unknot, Hopf, unlinks, and T(2,5).
- **(d) SL₂(ℤ) class.**
  - It is not Markov-invariant. The Hopf words σ₀² ∈ B₂ (parabolic) and σ₀²σ₁ ∈ B₃ (trace 0, elliptic)
    share a closure but not a class. This is the F18e caveat, so (d) cannot select.
  - Recorded only: M1 has trace −3, the sister class.
- **(e) Minimal crossings.** The Hopf link (2 crossings) is the least-crossing nonsplit 2-component link
  (cited, link tables).

## Part B, criterion (f): the gluon as the colour-octet analogue of the photon's plane

  central z = L1+L2+L3+L4, eigenvalues (multiplicity = dim² of the block):
    85/64  ×1
    85/16  ×9
    25/4  ×4
    85/4  ×9
    85  ×1
  the two 9-multiplicity (3×3 = M₃) blocks: z-eigenvalues [85/16, 85/4]
  ψ(T_s) = h − T_s satisfies the Hecke quadratic; ψ swaps the two M₃ idempotents: True
    block z = 85/16: rank of right-mult by e = 9 (= 3·3)
    block z = 85/4: rank of right-mult by e = 9 (= 3·3)
    block z = 85/16: [eσ₀, eV] = 0 ? False
    block z = 85/4: [eσ₀, eV] = 0 ? False

- **The two blocks.** H₄(q) has exactly two 3×3 blocks, λ = (3,1) and (2,1,1). At q = 2 they sit at
  Jucys–Murphy values 85/4 and 85/16; the content sums are 1 + q² + q⁴ + q⁻² and 1 + q² + q⁻² + q⁻⁴. Each
  block's traceless part is sl₃, which gives the dimension 8 needed for the octet.
- **ψ exchanges them, so no ψ-invariant datum can force one.** ψ(T_s) = h − T_s = −T_s⁻¹. It satisfies
  the Hecke quadratic (`psi_quad`) and preserves the braid relation (`psi_braid`). At q = 2 it swaps the
  two M₃ idempotents exactly.
- **The photon's plane is non-abelian in both blocks.** In each block, e·σ₀ and e·V do not commute. W is
  abelian only at first order (photon_mul_photon_of_sq_eq_zero), and its block images are not.

## Verdict

- **Meson: DERIVED given (a) and (e).**
  - The meson word is the Hopf class σ₀^{±2}. This is unique among the corpus candidates and among all
    least-crossing nonsplit 2-component closures.
  - π⁺ and π⁻ are its two chiralities: a C-pair, mirror images.
  - The corpus conflict resolves against def:categorical-meson's M1. That word closes to one component
    (T(2,5)), which also collides with the second-generation dictionary entry.
- **Gluon: NOT forced by its word.** A choice remains at each level:
  - **Reading of (a).** Under the double-line reading (2 components), the gluon is again the Hopf class,
    the same word as the meson. Under the single-particle reading (1 component), it is the unknot class,
    which is Markov-equivalent to "no gluon".
  - **Colour.** By (b), the word cannot separate octet from singlet, so the gluon/meson distinction must
    sit on the colour module. That is where (f) puts it: the octet is the traceless part of an M₃ block
    of H₄, and **which M₃ block, (3,1) or (2,1,1), is a named choice.** The two are ψ-conjugate.
    - Data that break ψ exist: Markov convention D weights the blocks differently, and so does the
      Schur-element ratio under q ↔ q⁻¹.
    - Selecting a block by such a datum would be a new ruling, not a derivation.
- **Candidate selection theorem (meson only).** Under the component and minimal-crossing principles, the
  meson word is unique up to chirality. This needs an owner ruling on (a) as a principle; the corpus
  states it nowhere.
