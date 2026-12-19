import QOU.StandardModel.Sm36HookIdempotent
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Prod

/-!
# SM-36 hook idempotent: the two-dimensional (2,1) representation, `K ≠ 0`

The thin concrete half of `QOU.StandardModel.Sm36HookIdempotent`: the generic statements there hold
in any `S`-algebra with the `H₃(q)` relations; here the 2-dimensional (2,1) representation is given
by explicit linear endomorphisms of `S × S`, `a (x, y) = (q x + y, −qi y)`,
`b (x, y) = (−qi x, x + q y)`, and the hook element is shown to be nonzero on it at the classical point `q = qi = 1` over `ℤ`.
Basis-free (`Module.End`), no coordinate matrices.
-/

namespace QOU.StandardModel.Sm36HookIdempotent

variable {S : Type*} [CommRing S]


section TwoDim

variable (q qi : S) (hinv : qi * q = 1)

/-- The generator `a (x, y) = (q x + y, −qi y)` on `S × S`. -/
def endA : Module.End S (S × S) :=
  (q • LinearMap.fst S S S + LinearMap.snd S S S).prod ((-qi) • LinearMap.snd S S S)

/-- The generator `b (x, y) = (−qi x, x + q y)` on `S × S`. -/
def endB : Module.End S (S × S) :=
  ((-qi) • LinearMap.fst S S S).prod (LinearMap.fst S S S + q • LinearMap.snd S S S)

@[simp] theorem endA_apply (v : S × S) : endA q qi v = (q * v.1 + v.2, -qi * v.2) := rfl
@[simp] theorem endB_apply (v : S × S) : endB q qi v = (-qi * v.1, v.1 + q * v.2) := rfl

/-- The two-dimensional representation of `H₃(q)` on `S × S`, as linear endomorphisms:
`a (x, y) = (q x + y, −qi y)`, `b (x, y) = (−qi x, x + q y)`. -/
def rep2 : H3Data S (Module.End S (S × S)) where
  q := q
  qi := qi
  a := endA q qi
  b := endB q qi
  inv := hinv
  rela := by
    refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
      simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply, endA_apply, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
        Prod.smul_snd, smul_eq_mul] <;>
      first
        | linear_combination v.1 * hinv
        | linear_combination v.2 * hinv
        | linear_combination (-v.1) * hinv
        | linear_combination (-v.2) * hinv
  relb := by
    refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
      simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply, endB_apply, Prod.fst_add, Prod.snd_add, Prod.smul_fst,
        Prod.smul_snd, smul_eq_mul] <;>
      first
        | linear_combination v.1 * hinv
        | linear_combination v.2 * hinv
        | linear_combination (-v.1) * hinv
        | linear_combination (-v.2) * hinv
  braid := by
    refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
      simp only [Module.End.mul_apply, endA_apply, endB_apply] <;>
      first
        | linear_combination (-(q * v.1 + qi * v.1 + v.2)) * hinv
        | linear_combination (q * v.1 + qi * v.1 + v.2) * hinv
        | linear_combination (v.1 + (q + qi) * v.2) * hinv
        | linear_combination (-(v.1 + (q + qi) * v.2)) * hinv

/-- In the 2-dimensional representation over `ℤ` at the classical point `q = qi = 1`, `Sym` and `Alt`
vanish on the vector `(1, 0)` and the hook element is a nonzero integer scalar: `K ≠ 0`. -/
theorem hook_two_dim_ne_zero :
    hook (rep2 (1 : ℤ) 1 (by norm_num)) ≠ 0 := by
  intro h
  have h00 := congrArg (fun f : Module.End ℤ (ℤ × ℤ) => (f (1, 0)).1) h
  simp [hook, sym, alt, H3Data.swap, pSym, pAlt, rep2, LinearMap.sub_apply,
    LinearMap.smul_apply, Module.End.mul_apply] at h00

end TwoDim

end QOU.StandardModel.Sm36HookIdempotent
