import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Tactic

/-!
# QOU.Observations.StaticLatticeReduction — the field of a charge at rest

A walk on an additive group `G` has steps `e i` with weights `w i`, and Laplacian
`(Δ f)(x) = ∑ w i (f x − f (x + e i))`.  Let `π : G → H` be a homomorphism whose kernel is the
direction of rest.

1. `laplacian_comp`: a field `g ∘ π`, constant along the direction of rest, has Laplacian
   `(Δ_π g) ∘ π`, where `Δ_π` has the projected steps `π (e i)`.  Nothing is approximated.
2. `static_iff`: so `g ∘ π` is the field of the source `j ∘ π` iff `g` is the field of `j` for the
   projected steps.
3. `laplacian_character`: a field that is multiplied by `ζ` along a step pair `± t` gets the extra
   term `w (2 − ζ − ζ⁻¹)`, a mass term.  It vanishes for `ζ = 1` (`mass_zero`), and for `ζ = q` it is
   `w (2 − δ)`.  So a massless static field needs weight `0` along the direction of rest.
4. `moment_comp`, `isotropic_comp`: the second moment, as a form on additive functionals, restricts to
   the functionals that vanish on the direction of rest.  If it is `c` times a given form there, it
   stays so.  So isotropy survives for every direction of rest.
5. The ten steps `± p₀, …, ± p₄` with `∑ pₐ = 0` in four dimensions, with rest direction `p₀`, become
   the eight steps `(±1, ±1, ±1)`, the body-centred cubic neighbours, and two
   zero steps (`star_projects`), with second moment `8 δ_ab` (`bcc_second_moment`).

Fields take values in any additive group, and weights are additive operators on it.  Which lattice direction is the direction of
rest is a choice.  No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.StaticLatticeReduction

open Finset

variable {R M G H I : Type*} [CommRing R] [AddCommGroup M] [AddCommGroup G] [AddCommGroup H]
  [Fintype I]

/-- The Laplacian of the walk with steps `e i` and weights `w i`.  The field takes values in any
additive group and the weights are additive operators on it, for example scalars of a ring. -/
def laplacian (w : I → AddMonoid.End M) (e : I → G) (f : G → M) (x : G) : M :=
  ∑ i, w i (f x - f (x + e i))

/-- **A static field sees the projected steps.** -/
theorem laplacian_comp (w : I → AddMonoid.End M) (e : I → G) (π : G →+ H) (g : H → M) (x : G) :
    laplacian w e (g ∘ π) x = laplacian w (fun i => π (e i)) g (π x) := by
  simp [laplacian]

/-- **Static fields of static sources are the fields of the projected walk.** -/
theorem static_iff (w : I → AddMonoid.End M) (e : I → G) (π : G →+ H)
    (hπ : Function.Surjective π) (g j : H → M) :
    laplacian w e (g ∘ π) = j ∘ π ↔ laplacian w (fun i => π (e i)) g = j := by
  constructor
  · intro h; funext y
    obtain ⟨x, rfl⟩ := hπ y
    rw [← laplacian_comp, h]; rfl
  · rintro rfl; funext x; exact laplacian_comp w e π g x

omit [AddCommGroup M] in
/-- Every field that is constant on the fibres of `π` is a static field. -/
theorem exists_static (π : G →+ H) (hπ : Function.Surjective π) (f : G → M)
    (hf : ∀ x t, π t = 0 → f (x + t) = f x) : ∃ g : H → M, f = g ∘ π := by
  refine ⟨fun y => f (Function.surjInv hπ y), funext fun x => ?_⟩
  have := hf (Function.surjInv hπ (π x)) (x - Function.surjInv hπ (π x))
    (by rw [map_sub, Function.surjInv_eq hπ, sub_self])
  rwa [add_sub_cancel] at this

/-- **A character along the direction of rest is a mass term.**  If `f (x + t) = ζ (f x)` and
`ζ' ζ = 1`, the step pair `± t` with weight `w` contributes `w (2 − ζ − ζ')`. -/
theorem laplacian_character (w ζ ζ' : AddMonoid.End M) (hζ : ζ' * ζ = 1) (t : G) (f : G → M)
    (hf : ∀ x, f (x + t) = ζ (f x)) (x : G) :
    w (f x - f (x + t)) + w (f x - f (x + -t)) = (w * (2 - ζ - ζ')) (f x) := by
  have h : f (x + -t) = ζ' (f x) := by
    have := hf (x + -t)
    rw [neg_add_cancel_right] at this
    rw [this]; exact (DFunLike.congr_fun hζ (f (x + -t))).symm
  have h2 : (2 : AddMonoid.End M) = 1 + 1 := one_add_one_eq_two.symm
  rw [hf, h, ← map_add, h2]
  show w _ = w (f x + f x - ζ (f x) - ζ' (f x))
  congr 1; abel

/-- The mass term is zero for the trivial character. -/
theorem mass_zero (w : R) : w * (2 - 1 - 1) = 0 := by ring

/-- For the character `q` with `q + q⁻¹ = δ` the mass term is `w (2 − δ)`. -/
theorem mass_q (w q qi δ : R) (hδ : q + qi = δ) : w * (2 - q - qi) = w * (2 - δ) := by
  rw [← hδ]; ring

section Moment

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]

/-- The second moment of the steps, as a form on additive functionals. -/
def moment (w : I → R) (e : I → V) (ξ η : V →+ R) : R := ∑ i, w i * (ξ (e i) * η (e i))

/-- **The second moment of the projected steps is the restriction of the second moment.** -/
theorem moment_comp (w : I → R) (e : I → V) (π : V →+ W) (ξ η : W →+ R) :
    moment w (fun i => π (e i)) ξ η = moment w e (ξ.comp π) (η.comp π) := rfl

/-- **Isotropy survives the projection**, whatever the direction of rest. -/
theorem isotropic_comp (w : I → R) (e : I → V) (π : V →+ W) (c : R)
    (B : (V →+ R) → (V →+ R) → R) (h : ∀ ξ η, moment w e ξ η = c * B ξ η)
    (ξ η : W →+ R) :
    moment w (fun i => π (e i)) ξ η = c * B (ξ.comp π) (η.comp π) := by rw [moment_comp, h]

end Moment

section Star

/-- The star steps `p₀, …, p₄` in the basis `p₁, …, p₄`, `p₀ = −∑ pₐ`. -/
def starStep : Fin 5 → Fin 4 → ℤ :=
  ![![-1, -1, -1, -1], ![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]

/-- The four corners `(1,1,1)`, `(1,−1,−1)`, `(−1,1,−1)`, `(−1,−1,1)` of a regular tetrahedron. -/
def corner : Fin 4 → Fin 3 → ℤ := ![![1, 1, 1], ![1, -1, -1], ![-1, 1, -1], ![-1, -1, 1]]

/-- The projection along `p₀`, `pₐ ↦ corner a`. -/
def restProj : (Fin 4 → ℤ) →+ (Fin 3 → ℤ) where
  toFun v b := ∑ a, v a * corner a b
  map_zero' := by ext; simp
  map_add' u v := by ext b; simp [add_mul, sum_add_distrib]

/-- **The star of the four-dimensional lattice at rest:** `p₀` goes to zero and the other four steps
to the corners of a regular tetrahedron. -/
theorem star_projects : restProj (starStep 0) = 0 ∧ ∀ a : Fin 4, restProj (starStep a.succ) = corner a := by
  constructor
  · decide
  · decide

/-- The kernel of the projection is the line of `p₀`. -/
theorem restProj_eq_zero_iff (v : Fin 4 → ℤ) : restProj v = 0 ↔ ∃ n : ℤ, v = n • starStep 0 := by
  constructor
  · intro h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h2 := congrFun h 2
    simp [restProj, corner, Fin.sum_univ_four] at h0 h1 h2
    refine ⟨-v 0, funext fun i => ?_⟩
    fin_cases i <;> simp [starStep] <;> omega
  · rintro ⟨n, rfl⟩
    rw [map_zsmul, star_projects.1, smul_zero]

/-- **Isotropy of the eight projected steps:** the sum of `pₐ pₐᵀ` over `± corner a` is `8 δ`. -/
theorem bcc_second_moment (i j : Fin 3) :
    ∑ a, (corner a i * corner a j + (-corner a i) * (-corner a j)) = if i = j then 8 else 0 := by
  fin_cases i <;> fin_cases j <;> decide

/-- The same projection in the basis `p₁, p₂, p₃` of the projected lattice, so `p₄ ↦ −(1,1,1)`. -/
def restCoord : (Fin 4 → ℤ) →+ (Fin 3 → ℤ) where
  toFun v i := v i.castSucc - v 3
  map_zero' := by ext; simp
  map_add' u v := by ext i; simp; ring

theorem restCoord_surjective : Function.Surjective restCoord := fun u =>
  ⟨![u 0, u 1, u 2, 0], funext fun i => by fin_cases i <;> simp [restCoord]⟩

/-- `restProj` is `restCoord` followed by the embedding of the projected lattice in space. -/
theorem restProj_eq (v : Fin 4 → ℤ) (b : Fin 3) :
    restProj v b = ∑ i : Fin 3, restCoord v i * corner i.castSucc b := by
  fin_cases b <;> simp [restProj, restCoord, corner, Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

/-- The four projected steps in the basis `p₁, p₂, p₃`. -/
def step : Fin 4 → Fin 3 → ℤ := ![![1, 0, 0], ![0, 1, 0], ![0, 0, 1], ![-1, -1, -1]]

/-- The eight projected steps. -/
def steps : Finset (Fin 3 → ℤ) := univ.image step ∪ univ.image fun a => -step a

/-- The position in space of the lattice point with coordinates `v`. -/
def position (v : Fin 3 → ℤ) (b : Fin 3) : ℤ := ∑ i : Fin 3, v i * corner i.castSucc b

theorem sum_steps {M : Type*} [AddCommMonoid M] (f : (Fin 3 → ℤ) → M) :
    ∑ e ∈ steps, f e = ∑ a, (f (step a) + f (-step a)) := by
  rw [steps, sum_union (by decide), sum_image (by decide), sum_image (by decide), sum_add_distrib]

end Star

end QOU.Observations.StaticLatticeReduction
