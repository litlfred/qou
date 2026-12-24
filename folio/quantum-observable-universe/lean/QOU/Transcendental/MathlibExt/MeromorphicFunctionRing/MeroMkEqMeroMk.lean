/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroAtComp

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `meroMk_eq_meroMk`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `meroMk_eq_meroMk`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

/-- The functions that are meromorphic at every point of `U`. -/
def meroFun (U : Set E) : Subring (E → ℂ) where
  carrier := {f | ∀ p ∈ U, MeroAt f p}
  mul_mem' hf hg p hp := (hf p hp).mul (hg p hp)
  add_mem' hf hg p hp := (hf p hp).add (hg p hp)
  one_mem' _ _ := MeroAt.of_analytic analyticAt_const
  zero_mem' _ _ := MeroAt.of_analytic analyticAt_const
  neg_mem' hf p hp := (hf p hp).neg

/-- The functions that vanish generically near every point of `U`. -/
def nullIdeal (U : Set E) : Ideal (meroFun U) where
  carrier := {f | ∀ p ∈ U, Generically p fun x => f.1 x = 0}
  add_mem' hf hg p hp := ((hf p hp).and (hg p hp)).mono fun x h => by
    change _ + _ = (0 : ℂ); rw [h.1, h.2, add_zero]
  zero_mem' _ _ := generically_of_eventually (Eventually.of_forall fun _ => rfl)
  smul_mem' c f hf p hp := (hf p hp).mono fun x h => by
    change c.1 x * f.1 x = 0; rw [h, mul_zero]

/-- **The ring of meromorphic functions on `U`**, for an open set `U`: quotients of analytic functions, locally, up to equality off
the zeros of analytic functions. -/
def Mero (U : Set E) : Type _ := meroFun U ⧸ nullIdeal U

instance (U : Set E) : CommRing (Mero U) := Ideal.Quotient.commRing (nullIdeal U)

/-- The class of a function. -/
def meroMk {U : Set E} (f : E → ℂ) (hf : ∀ p ∈ U, MeroAt f p) : Mero U := Ideal.Quotient.mk (nullIdeal U) ⟨f, hf⟩

theorem meroMk_eq_meroMk {U : Set E} {f g : E → ℂ} {hf : ∀ p ∈ U, MeroAt f p} {hg : ∀ p ∈ U, MeroAt g p} :
    meroMk f hf = meroMk g hg ↔ ∀ p ∈ U, Generically p fun x => f x = g x := by
  refine (Ideal.Quotient.eq (I := nullIdeal U)).trans ?_
  exact forall₂_congr fun p _ => ⟨fun h => h.mono fun x => sub_eq_zero.1, fun h => h.mono fun x => sub_eq_zero.2⟩

end MeroRing
