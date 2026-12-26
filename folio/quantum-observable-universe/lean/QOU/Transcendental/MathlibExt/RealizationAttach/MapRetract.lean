import QOU.Transcendental.MathlibExt.RealizationAttach.HomotopyFunOne

/-!
# RealizationAttach: `map_retract`

* `retract`: the retraction to `|F|`.
* `map_retract`

Archimedean step: T3 `map_retract`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

/-- The retraction to `|F|`. -/
noncomputable def retract : of (punctured y) ⟶ toTop.obj F :=
  ofHom ⟨fun p => (h.homotopyFun_one p).choose, by
    have := h.mono
    rw [(isClosedEmbedding_toTop_map f).isInducing.continuous_iff]
    refine Continuous.congr (h.continuous_homotopyFun.comp
      (Continuous.prodMk_right (1 : I))) fun p => ?_
    exact (h.homotopyFun_one p).choose_spec.symm⟩

theorem map_retract (p : punctured y) : toTop.map f (h.retract p) = h.homotopyFun 1 p :=
  (h.homotopyFun_one p).choose_spec

end IsAttach

end SSet
