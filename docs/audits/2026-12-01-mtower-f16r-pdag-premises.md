# M_tower F16r: the P-dag premises in Lean (R-schur proved, R-dag is the unitary axiom)

2026-12-01. Request, verbatim: *"resolve/build -c ategory-level premises: the dagger-compatibility
and one-dimensional-hom-space premises are still cited, not proved in Lean."* This follows F16q
(#10703, merged), which reduced P-dag to R-dag and R-schur. Pre-registered in
`computations/probes/mtower/f16r_pdag_premises_preregistration.md` before the Lean. Probe only;
no paper content changed.

Lean: `computations/probes/mtower/f16r_pdag_premises.lean`. lean-direct exit 0; standard axioms
(`propext`, `Classical.choice`, `Quot.sound`); no sorry; no `axiom`.

## R-schur: PROVEN from Mathlib

`finrank_hom_tensor_unit_le_one` assumes:
- C is ℂ-linear and preadditive, monoidal, with linear whiskering (`MonoidalLinear ℂ C`) and
  kernels;
- (X, Y) is an exact pairing;
- Y ≅ X, i.e. X is self-dual;
- X is simple, with End(X) finite-dimensional.

It proves **finrank (X ⊗ X ⟶ 𝟙) ≤ 1**.

Proof:
- `toEnd` sends f to `tensorRightHomEquiv f ≫ λ ≫ (Y ≅ X)`. It is ℂ-linear (whiskering is
  linear) and injective (`toEnd_injective`, since the rigidity map is a bijection).
- Mathlib's Schur lemma `finrank_endomorphism_simple_eq_one` gives finrank End(X) = 1.
- `finrank_range_le_one`: the image under any ℂ-linear Φ has finrank ≤ 1. A fibre functor need
  not be assumed faithful for this.

The hypotheses hold for V₁ in Rep SU_q(2) (q > 0). It is simple and self-dual, and the category
is a semisimple rigid C*-tensor category over ℂ with finite-dimensional hom-spaces. These are
standard properties of the representation category, and not P-dag itself.

## R-dag: a DEFINITION, not a theorem

- A unitary fibre functor is by definition a dagger (∗-) functor. In BDV (library
  `arxiv-math-0502018v2`, proof of Thm 5.3) the functor ϕ is a ∗-homomorphism.
- On the one morphism P-dag uses, that axiom reads Φ(cup†) = cbar X. Here cbar X is the matrix
  of the adjoint functional ⟨X, ·⟩ on V ⊗ V.
- It is the field `UnitaryOnDuality.dagger`. Nothing weaker implies it: a non-unitary fibre
  functor (any E ∈ GL_n with loop −[2]_q, as in Etingof–Ostrik) violates it.
- So it is correctly an axiom of the structure, not a premise awaiting proof.

## P-dag: end to end, nothing cited

`pdag` takes a simple self-dual X and `U : UnitaryOnDuality X n` (the zigzags plus the dagger
axiom). It proves that there is λ with:
- λ ≠ 0 and λ ∈ ℝ;
- Φ(cap) = λ·cbar(Φ(cup));
- E·Ē = λ·1.

The finite core (`pdag_of_one_dim`, `lam_real`) is restated from `f16q_pdag.lean` (#10703),
because probe files are standalone.

## Verdict

| premise | status |
|---|---|
| R-schur (dim Hom(V₁⊗V₁, 1) ≤ 1, and of its image) | **PROVEN** in Lean (rigidity + Schur, Mathlib) |
| R-dag (F(cup†) = F(cup)†) | **DEFINITION** of a unitary fibre functor; it enters as a structure field |
| P-dag | **PROVEN** from the definition of a unitary fibre functor and the standard properties of V₁ |

## What remains outside this file

- Instantiating C := Rep SU_q(2) concretely needs a Mathlib model of the C*-tensor category of
  SU_q(2). Mathlib has no such object today.
- So the theorem is stated for any category with those properties.
- The properties of V₁ listed above (simple, self-dual, finite-dimensional End) are standard
  representation-theory facts. They are hypotheses of the theorem, not cited premises of P-dag.
