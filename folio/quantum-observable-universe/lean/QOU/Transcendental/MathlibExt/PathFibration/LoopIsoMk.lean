import QOU.Transcendental.MathlibExt.PathFibration.BoundaryEndpointBijective

/-!
# PathFibration: `loopIso_mk`

* `loopIso`: **The homotopy groups of the loop space.**
* `loopIso_mk`: a simplex of the path space with one free face gives a value of `loopIso`.

Archimedean step: T3 `loopIso_mk`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

variable (Y y) in
/-- **The homotopy groups of the loop space.** -/
noncomputable def loopIso (n : ℕ) :
    KanPi (singVertex y) (n + 1) ≃* KanPi (singVertex (constLoop (Y := Y) (y := y))) n :=
  (MulEquiv.ofBijective _ (boundary_endpoint_bijective Y y n)).trans
    (MulEquiv.ofBijective (KanPi.map (loopToFibre Y y) (singVertex constLoop) n)
      (KanPi.map_bijective _ _ n loopToFibre_bijective)).symm

/-- A simplex of the path space with one free face gives a value of `loopIso`. -/
theorem loopIso_mk {n : ℕ} {s : Sphere (singVertex y) (n + 1)}
    {l : Sphere (singVertex (constLoop (Y := Y) (y := y))) n}
    (z : (toSSet.obj (pathSpace Y y)) _⦋n + 2⦌) (hz : (toSSet.map (endpoint Y y)).app _ z = s.1)
    (h : ∀ i < n + 2, face i z = pt pathVertex (n + 1))
    (h' : face (n + 2) z = (toSSet.map (loopIncl Y y)).app _ l.1) :
    loopIso Y y n (KanPi.mk s) = KanPi.mk l := by
  refine (MulEquiv.symm_apply_eq (MulEquiv.ofBijective (KanPi.map (loopToFibre Y y)
    (singVertex constLoop) n) (KanPi.map_bijective _ _ n loopToFibre_bijective))).mpr ?_
  exact KanPi.boundary_mk (p := toSSet.map (endpoint Y y)) (x := pathVertex)
    (b := Sphere.map (loopToFibre Y y) l) ⟨z, hz, h, h'⟩

end TopCat
