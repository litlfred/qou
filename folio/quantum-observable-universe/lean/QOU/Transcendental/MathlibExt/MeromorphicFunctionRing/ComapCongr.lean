/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.ComapComap

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `comap_congr`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `comap_congr`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem comap_congr {φ ψ : E → E'} {U : Set E} {U' : Set E'} (hφ : GoodMapOn φ U U') (hψ : GoodMapOn ψ U U') (h : ∀ p ∈ U, ∀ᶠ x in 𝓝 p, φ x = ψ x)
    (a : Mero U') : comap hφ a = comap hψ a := by
  obtain ⟨f, _, rfl⟩ := exists_rep a
  exact meroMk_eq_meroMk.2 fun p hp => generically_of_eventually ((h p hp).mono fun x hx => congrArg f hx)

end MeroRing
