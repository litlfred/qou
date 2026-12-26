import BraidKnotOctonion.Topology.OneLoop.OneLoopInvariant
import MathlibExt.OneLoopTorsion.FamilyDet

/-!
# The determinant of the 1-loop invariant for any gluing pattern

A gluing pattern is a finite family `J` of tetrahedra, a family `E` of edge equations and integers
`N e j q`: the edge `e` meets `N e j q` edges of the tetrahedron `j` with the angle `q`
(`q = 0, 1, 2` for `z`, `z' = (1 - z)⁻¹`, `z'' = 1 - z⁻¹`). The meridian equation is an equation of the
same kind, with integers of any sign, and it replaces one of the edge equations. So there are as
many equations as tetrahedra, and a bijection `σ : J ≃ E` lists them.

* `gluingRow`: a row of `G diag ζ + G' diag ζ' + G'' diag ζ''`;
* `oneLoopDet`: the determinant, from its rows;
* `gluingProd`: the value of the equation at the shape parameters;
* `exists_oneLoopDet_listing`: another listing of the equations changes at most the sign;
* `exists_famDet_border`: a row and a column more, where the new row is a unit vector, change at most the sign;
* `exists_famDet_elim`: a variable that one equation determines can be eliminated.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word

variable {A E J J' : Type*} [CommRing A] [Fintype J] [DecidableEq J] [Fintype J'] [DecidableEq J']

/-- The entry of `G diag ζ + G' diag ζ' + G'' diag ζ''` at the tetrahedron `j`. -/
def gluingRow (s : J → Fin 3 → Aˣ) (n : J → Fin 3 → ℤ) (j : J) : A :=
  ∑ q, (n j q : A) * zeta (s j) q

/-- The value of an equation at the shape parameters. -/
def gluingProd (s : J → Fin 3 → Aˣ) (n : J → Fin 3 → ℤ) : Aˣ := ∏ j, ∏ q, s j q ^ n j q

/-- The product `∏ ζ^f`, for a family `f` of integers. -/
def zetaPow (s : J → Fin 3 → Aˣ) (f : J → Fin 3 → ℤ) : Aˣ := ∏ j, ∏ q, zeta (s j) q ^ f j q

/-- The value of an equation at a family of integers, as for a flattening. -/
def gluingSum (n f : J → Fin 3 → ℤ) : ℤ := ∑ j, ∑ q, n j q * f j q

/-- **The determinant of `G diag ζ + G' diag ζ' + G'' diag ζ''`**, with the equations in the order `σ`. -/
noncomputable def oneLoopDet (s : J → Fin 3 → Aˣ) (N : E → J → Fin 3 → ℤ) (σ : J ≃ E) : A :=
  famDet fun i => gluingRow s (N (σ i))

theorem exists_famDet_listing (R : E → J → A) (σ τ : J ≃ E) :
    ∃ ε : ℤˣ, (famDet fun i => R (τ i)) = ((ε : ℤ) : A) * famDet fun i => R (σ i) := by
  refine ⟨Equiv.Perm.sign (τ.trans σ.symm), ?_⟩
  rw [← famDet_perm (τ.trans σ.symm) fun i => R (σ i)]
  simp

/-- **Another listing of the equations** changes at most the sign. -/
theorem exists_oneLoopDet_listing (s : J → Fin 3 → Aˣ) (N : E → J → Fin 3 → ℤ) (σ τ : J ≃ E) :
    ∃ ε : ℤˣ, oneLoopDet s N τ = ((ε : ℤ) : A) * oneLoopDet s N σ :=
  exists_famDet_listing (fun e => gluingRow s (N e)) σ τ

/-- **A bordered determinant.** The new row is a unit vector, in the new coordinate. -/
theorem exists_famDet_border (R : E → J → A) (R' : Option E → J' → A) (σ : J ≃ E) (τ : J' ≃ Option E)
    (κ : Option J ≃ J') (h1 : R' none (κ none) = 1) (h0 : ∀ j, R' none (κ (some j)) = 0)
    (h : ∀ e j, R' (some e) (κ (some j)) = R e j) :
    ∃ ε : ℤˣ, (famDet fun i => R' (τ i)) = ((ε : ℤ) : A) * famDet fun i => R (σ i) := by
  let τ₀ : J' ≃ Option E := κ.symm.trans σ.optionCongr
  obtain ⟨ε, hε⟩ := exists_famDet_listing R' τ₀ τ
  refine ⟨ε, hε.trans (congrArg _ ?_)⟩
  rw [← famDet_equiv κ]
  let b : Option J → Fin 2 := fun o => o.elim 0 fun _ => 1
  have ht : ∀ i j : Option J, b j < b i → R' (τ₀ (κ j)) (κ i) = 0 := by
    rintro (_ | i) (_ | j) hij
    · exact absurd hij (lt_irrefl _)
    · exact absurd hij (by simp [b])
    · simpa [τ₀] using h0 i
    · exact absurd hij (lt_irrefl _)
  rw [famDet_triangular_fintype (fun j i => R' (τ₀ (κ j)) (κ i)) b ht, Fin.prod_univ_two,
    blockDet_single _ b 0 none (by rintro (_ | j) <;> simp [b]),
    blockDet_equiv _ b 1 some (Option.some_injective J) (by rintro (_ | j) <;> simp [b])]
  simp [τ₀, h1, h]

/-- The determinant of a family is the one of the transposed family. -/
theorem famDet_transpose (C : J → J → A) : famDet (fun i j => C j i) = famDet C := by
  change ((Pi.basisFun A J).toMatrix _).det = ((Pi.basisFun A J).toMatrix C).det
  rw [← ((Pi.basisFun A J).toMatrix C).det_transpose]
  rfl

/-- The determinant of two vectors. -/
theorem famDet_two (C : Fin 2 → Fin 2 → A) : famDet C = C 0 0 * C 1 1 - C 0 1 * C 1 0 := by
  refine ((Pi.basisFun A (Fin 2)).toMatrix C).det_fin_two.trans ?_
  simp only [Module.Basis.toMatrix_apply, Pi.basisFun_repr]
  ring

/-- **Elimination of a variable by a new equation.** The new variable occurs with the coefficient `1` in the
new equation and with `c e` in the equation `e`. -/
theorem exists_famDet_elim (R : E → J → A) (R' : Option E → J' → A) (σ : J ≃ E) (τ : J' ≃ Option E)
    (κ : Option J ≃ J') (c : E → A) (h1 : R' none (κ none) = 1) (h0 : ∀ e, R' (some e) (κ none) = c e)
    (h : ∀ e j, R' (some e) (κ (some j)) - c e * R' none (κ (some j)) = R e j) :
    ∃ ε : ℤˣ, (famDet fun i => R' (τ i)) = ((ε : ℤ) : A) * famDet fun i => R (σ i) := by
  let τ₀ : J' ≃ Option E := κ.symm.trans σ.optionCongr
  obtain ⟨ε, hε⟩ := exists_famDet_listing R' τ₀ τ
  refine ⟨ε, hε.trans (congrArg _ ?_)⟩
  rw [← famDet_equiv κ, ← famDet_transpose]
  -- Subtract `c e` times the new equation from the equation `e`.
  let G : (Option J → A) →ₗ[A] Option J → A :=
    { toFun := fun x o => o.elim (x none) fun j => x (some j) - c (σ j) * x none
      map_add' := fun x y => by ext (_ | j) <;> simp; ring
      map_smul' := fun a x => by ext (_ | j) <;> simp; ring }
  let b : Option J → Fin 2 := fun o => o.elim 0 fun _ => 1
  have hG : LinearMap.det G = 1 := by
    rw [← famDet_single, ← famDet_transpose, famDet_triangular_fintype _ b, Fin.prod_univ_two,
      blockDet_single _ b 0 none (by rintro (_ | j) <;> simp [b]),
      blockDet_equiv _ b 1 some (Option.some_injective J) (by rintro (_ | j) <;> simp [b])]
    · have e1 : (fun j i : J => G (Pi.single (some i) 1) (some j)) = fun j => Pi.single j 1 := by
        ext j i; simp [G, Pi.single_apply, eq_comm]
      rw [e1, famDet_one]
      simp [G]
    · rintro (_ | i) (_ | j) hij <;> simp_all [b, G]
  rw [← one_mul (famDet _), ← hG, ← famDet_map]
  rw [famDet_triangular_fintype _ b, Fin.prod_univ_two,
    blockDet_single _ b 0 none (by rintro (_ | j) <;> simp [b]),
    blockDet_equiv _ b 1 some (Option.some_injective J) (by rintro (_ | j) <;> simp [b])]
  · have e2 : (fun j i : J => G (fun i' => R' (τ₀ (κ i')) (κ (some j))) (some i)) =
        fun j i => R (σ i) j := by
      ext j i
      simp [G, τ₀, ← h]
    rw [e2, famDet_transpose fun i => R (σ i)]
    simp [G, τ₀, h1]
  · rintro (_ | i) (_ | j) hij
    · exact absurd hij (lt_irrefl _)
    · exact absurd hij (by simp [b])
    · simp [G, τ₀, h1, h0]
    · exact absurd hij (lt_irrefl _)

end OneLoopTorsion
