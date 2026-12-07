import UGB.UnitalGroebner.Definitions

/-!
# S-polynomial

Content block for `def:s-polynomial`.

An **S-polynomial** about `f, f'` is `λ u · f · v − λ' u' · f' · v'`, constructible when
`λ LT(u · LT(f) · v) = λ' LT(u' · LT(f') · v')` with `λ, λ' ≠ 0`.  The library states both
on the free-module objects of Defs. 3–5: `UGB.UnitalGroebner.Defs.SPolyConstructible`
(the block's `lean.ref`) and `UGB.UnitalGroebner.Defs.sPoly`.  This file names them for the
block and records the one identity the construction carries by definition.

**Repaired 2026-12-07 (bean `qou-k7ra` item 8).**  This file used to declare a structure
`SPolynomial G k` holding two scalars and nothing else, a placeholder that did not mention
`f`, `f'`, the multipliers or the leading terms.

## References

- [leitnerpawloski2004] https://arxiv.org/abs/math/0409565, Definition 5
-/

namespace QOU.GrobnerShirshov.ContentBlock

open UGB.UnitalGroebner.Defs

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [LinearOrder ι] (b : Module.Basis ι R A)

/-- An S-polynomial is constructible about `f, f'` with multipliers `u, u', v, v'` and
scalars `λ, λ'` (Def. 5.3). -/
abbrev SPolynomialConstructible (f f' : A) (u u' v v' : ι) (l l' : R) : Prop :=
  SPolyConstructible b f f' u u' v v' l l'

/-- The S-polynomial `λ u · f · v − λ' u' · f' · v'` (Def. 5.3). -/
noncomputable abbrev SPolynomial (f f' : A) (u u' v v' : ι) (l l' : R) : A :=
  sPoly b f f' u u' v v' l l'

omit [LinearOrder ι] in
/-- Exchanging the two elements (with their multipliers and scalars) negates the
S-polynomial. -/
-- Ref: [leitnerpawloski2004] https://arxiv.org/abs/math/0409565 Def. 5
theorem sPolynomial_swap (f f' : A) (u u' v v' : ι) (l l' : R) :
    SPolynomial b f' f u' u v' v l' l = -SPolynomial b f f' u u' v v' l l' := by
  simp [SPolynomial, sPoly]

/-- Constructibility is symmetric. -/
-- Ref: [leitnerpawloski2004] https://arxiv.org/abs/math/0409565 Def. 5
theorem sPolynomialConstructible_swap {f f' : A} {u u' v v' : ι} {l l' : R}
    (h : SPolynomialConstructible b f f' u u' v v' l l') :
    SPolynomialConstructible b f' f u' u v' v l' l :=
  ⟨h.2.1, h.1, h.2.2.symm⟩

end QOU.GrobnerShirshov.ContentBlock
