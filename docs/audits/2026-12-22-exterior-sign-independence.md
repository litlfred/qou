# The sign on Λ²V is independent of the other axioms (bean qou-x09d, items 1 and 4)

## Question

The axioms take the braiding on `Λ²V ≅ 𝟙` to be `−s⁻¹`, where `θ_V = s`. Balancing gives
`s²c² = 1`, so `c = ±s⁻¹`. Can the minus sign be derived? And can the groupoid of fibre functors
be the source of the cube root of unity in the twist of `W`?

## Result

File: `folio/quantum-observable-universe/lean/QOU/Core/TwistCharacterSign.lean`. No `sorry`; the
axioms used are `propext`, `Classical.choice` and `Quot.sound`. Any commutative ring.

**The sign cannot be derived.** A balancing twist can be multiplied by any invertible tensor
character `χ` of the category (a monoidal natural automorphism of the identity). The braiding is
unchanged. If `χ_V = −1`, the twist scalar becomes `s' = −s`, so the same braiding scalar `−s⁻¹`
now reads `+s'⁻¹`. The q-faithful witness has such a character, parity of the first weight.

| statement | Lean |
|---|---|
| retwisting by a character is balancing | `TensorCharacter.retwist` |
| `χ_V = −1` turns `c = −s⁻¹` into `c = +s'⁻¹` | `sign_flip` |
| parity is a character of the witness category and is `−1` on `V` | `parity`, `parity_objVf` |
| a quantum universe with `c = +s⁻¹`, epi volume form, coform and both snake identities | `exists_symmetric_sign_model` |
| a character is inverse on the dual | `character_dual` |
| a character keeping the ribbon condition on `X` has `ω² = 1`; if also `ω³ = 1` it is trivial | `character_sq_of_ribbon`, `cube_root_eq_one_of_ribbon` |
| an isomorphism of functors carries a scalar to the same scalar | `scalar_of_fibre_iso` |

So `exteriorSquare_antisym` is an axiom that chooses the twist, and no argument from the braiding,
the balancing axiom, the fibre functor, the volume form and the coform can replace it. The
choice is equivalent to a positive loop (`ExteriorSignFromLoopPositivity`), so a derivation
would need a premise that sees the order on the scalars.

**The groupoid of fibre functors is not a source of a cube root.** Its morphisms preserve scalars.
The automorphisms of one fibre are the grouplikes, covered on 2026-11-27. A ℤ/3 character changes
`c²t`, but the ribbon condition excludes it.

## Scope

- The model theorem states the fields listed in the table. The remaining fields of
  `QuantumObservableUniverse` (the adjoint object, the Noetherian vacuum algebra) do not mention
  the twist and are those of `qFaithfulQOU`; the theorem does not restate them.
- The ribbon condition is not a field of `QuantumObservableUniverse`. The two ribbon statements are
  about scalars on one object and its dual.
- The Hecke relation on all of `V ⊗ V` (item 2) stays a hypothesis.

## Literature

- A. Joyal, R. Street, *Braided tensor categories*, Adv. Math. 102 (1993): balancing twists. That
  two twists for one braiding differ by a monoidal automorphism of the identity is standard.
- The parity twist is the known sign ambiguity between the quantum dimension `[2]` and `−[2]` of
  the fundamental representation of `U_q(sl₂)`.
