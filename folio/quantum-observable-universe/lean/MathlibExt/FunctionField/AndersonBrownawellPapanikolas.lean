import Mathlib.RingTheory.Algebraic.Defs
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Field.Basic

/-!
# The Anderson–Brownawell–Papanikolas theorem (cited, not proved)

Archimedean step: none (∞-adic completion of F_q(θ))

Over `A = F_q[θ]` the role of `ℂ` is played by `C_∞`, the completion of an algebraic closure of
the completion of `F_q(θ)` at `1/θ`. Thakur's geometric Γ-function
`Γ(z) = z⁻¹ ∏_{a monic} (1 + z/a)⁻¹` is a convergent product on `C_∞` (Thakur, "Gamma functions
for function fields and Drinfeld modules", Ann. of Math. 133 (1991)). Its special values are
`Γ(a/f)` at proper fractions, and its standard functional equations are reflection
`∏_{c ∈ F_q^×} Π(cz) = π̃ z / e_C(π̃ z)` and the multiplication formulas for monic `g`, plus
translation by `A`. The finite-level versions of reflection and of the multiplication
(distribution) identity are proved in `MathlibExt.FunctionField.ThakurGammaFinite`.

**Anderson–Brownawell–Papanikolas** (Ann. of Math. 160 (2004), no. 1, arXiv math/0207168):
all algebraic relations over `\bar k` among the special Γ-values and the Carlitz period `π̃` are
explained by the standard functional equations. The proof is by the ABP criterion
(linear independence via rigid analytic trivialisations of `t`-motives), not by any archimedean
estimate: there is no archimedean place of `F_q(θ)`, and every analytic step takes place in
the non-archimedean `C_∞`.

**Contrast with `RohrlichLangConjecture`** (`QOU.Transcendental.Zeta.GammaStandard`): the
classical statement for `Γ` at rational arguments and `π` is open; its function-field analogue
is this theorem. The class below records only the multiplicative consequence (every
multiplicative relation with algebraic value is in the saturation of the standard lattice),
which is the exact shape of `RohrlichLangConjecture`. ABP prove the stronger polynomial form.

**What is not constructed here.** `C_∞`, Thakur's Γ on it, and the concrete standard lattice
are not built in this repository. `ABPDatum` packages them as data, and the class is a
predicate on a datum; the cited theorem says it holds for Thakur's datum. It is never used as
an axiom; a declaration that needs it takes it as an instance argument.
-/

namespace QOU.MathlibExt.FunctionField

open Polynomial

/-- Data for the ABP statement over `F[X]`: a field `C` over `F[X]` (standing for `C_∞`), the
set of special arguments (proper fractions `a/f`), the Γ-values at them, the Carlitz period `π̃`,
and the subgroup of exponent vectors of the standard functional equations
(translation, reflection, multiplication). -/
structure ABPDatum (F : Type*) [Field F] where
  C : Type
  [field : Field C]
  [alg : Algebra F[X] C]
  arg : Type
  gammaVal : arg → C
  piTilde : C
  std : AddSubgroup ((arg →₀ ℤ) × ℤ)

attribute [instance] ABPDatum.field ABPDatum.alg

variable {F : Type*} [Field F]

/-- The value `π̃^n ∏ Γ(x)^{m x}` of the exponent vector `(m, n)`. -/
noncomputable def ABPDatum.monomialValue (D : ABPDatum F) (v : (D.arg →₀ ℤ) × ℤ) : D.C :=
  D.piTilde ^ v.2 * v.1.prod fun x k => D.gammaVal x ^ k

/-- Saturation of the standard lattice: `v` with some positive multiple standard. -/
def ABPDatum.saturation (D : ABPDatum F) : Set ((D.arg →₀ ℤ) × ℤ) :=
  {v | ∃ k : ℕ, 1 ≤ k ∧ k • v ∈ D.std}

theorem ABPDatum.std_le_saturation (D : ABPDatum F) {v : (D.arg →₀ ℤ) × ℤ} (hv : v ∈ D.std) :
    v ∈ D.saturation :=
  ⟨1, le_rfl, by simpa using hv⟩

/-- **Anderson–Brownawell–Papanikolas** (Ann. of Math. 160 (2004)), multiplicative form, cited,
not proved: a Γ-monomial in `π̃` and the special Γ-values whose value is algebraic over `F[X]`
lies in the saturation of the standard lattice. This is the function-field analogue of
`QOU.Transcendental.Zeta.GammaStandard.RohrlichLangConjecture`, which over `ℚ` is open.
The theorem is that Thakur's datum satisfies this class. -/
class AndersonBrownawellPapanikolas (D : ABPDatum F) : Prop where
  relations : ∀ v : (D.arg →₀ ℤ) × ℤ, IsAlgebraic F[X] (D.monomialValue v) → v ∈ D.saturation

/-- Under the class, an algebraic monomial is in the saturation. -/
theorem ABPDatum.mem_saturation_of_isAlgebraic (D : ABPDatum F)
    [AndersonBrownawellPapanikolas D] {v : (D.arg →₀ ℤ) × ℤ}
    (h : IsAlgebraic F[X] (D.monomialValue v)) : v ∈ D.saturation :=
  AndersonBrownawellPapanikolas.relations v h

end QOU.MathlibExt.FunctionField
