/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroResInjective

set_option autoImplicit false

/-!
# The ring of meromorphic functions on an open set of `ℂⁿ`

`Mero U` is the ring of functions that are, near every point of `U`, a quotient of two analytic functions with a denominator that does
not vanish identically; two functions are equal when they agree, near every point of `U`, off the zeros of such a function. `U` is a
set in any normed space over `ℂ`.

* `comap`: pullback along maps that are analytic and open.
* `meroRes_injective`: restriction to a dense subset is injective, so an extension is unique.
* `isUnit_of_meroRes`: a meromorphic function that is invertible on a dense subset is invertible.

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `isUnit_of_meroRes`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

/-- **Inverses extend**: a meromorphic function on `U'` that is invertible on a dense subset is invertible. -/
theorem isUnit_of_meroRes {U U' : Set E} (h : U ⊆ U') (hd : U' ⊆ closure U) {a : Mero U'} (ha : IsUnit (meroRes h a)) : IsUnit a := by
  obtain ⟨f, hf, rfl⟩ := exists_rep a
  refine IsUnit.of_mul_eq_one (a := _) (meroMk (fun x => (f x)⁻¹) fun p hp => (hf p hp).inv) (meroRes_injective h hd ?_)
  obtain ⟨b, hb⟩ := ha.exists_right_inv
  obtain ⟨g, hg, rfl⟩ := exists_rep b
  have h1 := meroMk_eq_meroMk.1 (hb.trans (rfl : (1 : Mero U) = meroMk 1 (meroFun U).one_mem))
  rw [map_mul, map_one]
  refine meroMk_eq_meroMk.2 fun p hp => (h1 p hp).mono fun x hx => ?_
  exact mul_inv_cancel₀ (left_ne_zero_of_mul (hx.trans_ne one_ne_zero))

end MeroRing
