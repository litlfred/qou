import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# The flattening datum of a symmetric form, and of the `W₁₂` plumbing star

Neumann and Zagier (1985) attach to a triangulated cusped hyperbolic 3-manifold a pair of integer
matrices `(A, B)` whose rows span a Lagrangian lattice. A *flattening* is an integer solution
`(f, f'')` of `A f + B f'' = ν`. The link of the singularity `W₁₂ : x² + y⁴ + z⁵ = 0` is a
Seifert fibred space and is not hyperbolic, so no triangulation supplies such a pair. Its plumbing
form `Q` gives a pair of the same shape, namely `(Q, 1)`. This file proves the structure of that
pair.

## Any symmetric form, over any commutative ring

Let `M` be a module and `Q : M → M*` linear. On `M × M*` take the symplectic form
`ω((x, f), (y, g)) = g x − f y`.

* `graph_eq_perp_iff`: the graph of `Q` equals its own `ω`-orthogonal, so is Lagrangian, exactly
  when `Q` is symmetric. The graph is the row space of `(1, Q)`.
* `shear`: `(x, f) ↦ (x, f + Q x)` is an automorphism of `M × M*`; `omega_shear` says it preserves
  `ω` when `Q` is symmetric. It carries `M × 0` to the graph (`map_shear`), so the pair completes to
  a symplectic automorphism, as Neumann–Zagier pairs do.
* `isFlattening_iff_vadd`: flattenings of `ν` exist, `(0, ν)` is one, and any two differ by a
  unique element of `M`.
* `exists_flattening_snd_zero`: a flattening with `f'' = 0` exists exactly when the class of `ν` in
  `M* / Q M` is zero.

## The star of `W₁₂`

The plumbing graph has a centre of weight `−1` and three leaves of weights `−2, −5, −5`
(`QOU.BringsSurface.W12.euler_unique`).

* `smith`: explicit automorphisms of `ℤ⁴` carry `Q` to `diag(1, 1, 1, 5)`, which is its Smith
  normal form.
* `range_eq_ker`, `cokerEquiv`: the cokernel of `Q`, which is the first homology of the link, is
  `ℤ/5`.
* `canonical_flattening`: the class `ν_v = −Q_vv − 2` of the adjunction formula has exactly one
  flattening with `f'' = 0`, and it is `(−2, −1, −1, −1)`.

The identification of the cokernel with the homology of the link is classical (Neumann 1981) and
is not proved here. No statement about hyperbolic volume or a Chern–Simons value is made.

-- Ref: [neumann-zagier1985] W. D. Neumann, D. Zagier, Volumes of hyperbolic three-manifolds.
-- Ref: [neumann1981] W. D. Neumann, A calculus for plumbing (the homology of a plumbed manifold).
-/

namespace QOU.PlumbingFlattening

section General

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

open Module

/-- The symplectic form on `M × M*`. -/
def omega (p q : M × Dual R M) : R := q.2 p.1 - p.2 q.1

/-- The graph of `Q`, a submodule of `M × M*`. -/
def graph (Q : M →ₗ[R] Dual R M) : Submodule R (M × Dual R M) := LinearMap.graph Q

/-- **The graph is Lagrangian exactly when the form is symmetric.** -/
theorem graph_eq_perp_iff (Q : M →ₗ[R] Dual R M) :
    (∀ q, q ∈ graph Q ↔ ∀ p ∈ graph Q, omega p q = 0) ↔ ∀ x y, Q x y = Q y x := by
  simp only [graph, LinearMap.mem_graph_iff, omega, Prod.forall]
  constructor
  · intro h x y
    have := (h y (Q y)).1 rfl x (Q x) rfl
    exact (sub_eq_zero.1 this).symm
  · intro h y g
    constructor
    · rintro rfl x f rfl
      rw [h, sub_self]
    · intro hg
      ext x
      rw [sub_eq_zero.1 (hg x (Q x) rfl), h]

/-- The shear `(x, f) ↦ (x, f + Q x)`. -/
def shear (Q : M →ₗ[R] Dual R M) : (M × Dual R M) ≃ₗ[R] M × Dual R M where
  toFun p := (p.1, p.2 + Q p.1)
  invFun p := (p.1, p.2 - Q p.1)
  map_add' p q := by ext <;> simp; abel
  map_smul' c p := by ext <;> simp
  left_inv p := by simp
  right_inv p := by simp

/-- The shear of a symmetric form is symplectic. -/
theorem omega_shear {Q : M →ₗ[R] Dual R M} (h : ∀ x y, Q x y = Q y x) (p q : M × Dual R M) :
    omega (shear Q p) (shear Q q) = omega p q := by
  simp only [omega, shear, LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk,
    LinearMap.add_apply, h q.1 p.1]
  ring

/-- The shear carries `M × 0` to the graph. -/
theorem map_shear (Q : M →ₗ[R] Dual R M) :
    (LinearMap.range (LinearMap.inl R M (Dual R M))).map (shear Q).toLinearMap = graph Q := by
  ext ⟨x, f⟩
  simp [graph, shear, eq_comm]

/-- A flattening of `ν` for the pair `(Q, 1)`: a solution of `Q f + f'' = ν`. -/
def IsFlattening (Q : M →ₗ[R] Dual R M) (ν : Dual R M) (p : M × Dual R M) : Prop :=
  Q p.1 + p.2 = ν

/-- `(0, ν)` is a flattening of `ν`. -/
theorem isFlattening_zero (Q : M →ₗ[R] Dual R M) (ν : Dual R M) : IsFlattening Q ν (0, ν) := by
  simp [IsFlattening]

/-- **Flattenings form a torsor under `M`**, acting by `x · (f, f'') = (f + x, f'' − Q x)`. -/
theorem isFlattening_iff_vadd {Q : M →ₗ[R] Dual R M} {ν : Dual R M} {p : M × Dual R M}
    (hp : IsFlattening Q ν p) (q : M × Dual R M) :
    IsFlattening Q ν q ↔ ∃! x : M, q = (p.1 + x, p.2 - Q x) := by
  constructor
  · intro hq
    refine ⟨q.1 - p.1, Prod.ext (by simp) ?_, fun x hx => by rw [hx]; simp⟩
    have h : Q p.1 + p.2 = Q q.1 + q.2 := hp.trans hq.symm
    rw [map_sub, sub_sub_eq_add_sub, add_comm p.2, h, add_sub_cancel_left]
  · rintro ⟨x, rfl, -⟩
    rw [IsFlattening, map_add, ← hp]
    exact add_add_sub_cancel _ _ _

/-- A flattening with second part zero exists exactly when `ν` vanishes in the cokernel of `Q`. -/
theorem exists_flattening_snd_zero (Q : M →ₗ[R] Dual R M) (ν : Dual R M) :
    (∃ f, IsFlattening Q ν (f, 0)) ↔ (LinearMap.range Q).mkQ ν = 0 := by
  simp [IsFlattening]

end General

/-! ## The star of `W₁₂` -/

section Star

/-- `ℤ⁴`, with coordinates (centre, `2`-leaf, first `5`-leaf, second `5`-leaf). -/
abbrev Z4 := ℤ × ℤ × ℤ × ℤ

/-- The plumbing form as a bilinear expression. -/
def star (x y : Z4) : ℤ :=
  (-x.1 + x.2.1 + x.2.2.1 + x.2.2.2) * y.1 + (x.1 - 2 * x.2.1) * y.2.1 +
    (x.1 - 5 * x.2.2.1) * y.2.2.1 + (x.1 - 5 * x.2.2.2) * y.2.2.2

/-- The plumbing form as a map to the dual lattice. -/
def Q : Z4 →ₗ[ℤ] Module.Dual ℤ Z4 :=
  LinearMap.mk₂ ℤ star
    (by intros; simp only [star, Prod.fst_add, Prod.snd_add]; ring)
    (by intros; simp only [star, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)
    (by intros; simp only [star, Prod.fst_add, Prod.snd_add]; ring)
    (by intros; simp only [star, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring)

@[simp] theorem Q_apply (x y : Z4) : Q x y = star x y := rfl

theorem Q_symm (x y : Z4) : Q x y = Q y x := by simp only [Q_apply, star]; ring

/-- The graph of the plumbing form is Lagrangian. -/
theorem graph_Q_lagrangian (q : Z4 × Module.Dual ℤ Z4) :
    q ∈ graph Q ↔ ∀ p ∈ graph Q, omega p q = 0 := (graph_eq_perp_iff Q).2 Q_symm q

/-- The values of a functional on the four basis vectors. -/
def coords : Module.Dual ℤ Z4 ≃ₗ[ℤ] Z4 where
  toFun ν := (ν (1, 0, 0, 0), ν (0, 1, 0, 0), ν (0, 0, 1, 0), ν (0, 0, 0, 1))
  invFun a :=
    { toFun := fun x => a.1 * x.1 + a.2.1 * x.2.1 + a.2.2.1 * x.2.2.1 + a.2.2.2 * x.2.2.2
      map_add' := by intros; simp only [Prod.fst_add, Prod.snd_add]; ring
      map_smul' := by
        intros; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring }
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv ν := by
    refine LinearMap.ext fun x => ?_
    have hx : x = x.1 • ((1, 0, 0, 0) : Z4) + x.2.1 • ((0, 1, 0, 0) : Z4) +
        x.2.2.1 • ((0, 0, 1, 0) : Z4) + x.2.2.2 • ((0, 0, 0, 1) : Z4) := by
      ext <;> simp
    conv_rhs => rw [hx]
    simp only [map_add, map_smul, smul_eq_mul, LinearMap.coe_mk, AddHom.coe_mk]
    ring
  right_inv a := by ext <;> simp

theorem coords_Q (x : Z4) : coords (Q x) =
    (-x.1 + x.2.1 + x.2.2.1 + x.2.2.2, x.1 - 2 * x.2.1, x.1 - 5 * x.2.2.1, x.1 - 5 * x.2.2.2) := by
  ext <;> simp [coords, star]

/-- The row operations of the Smith reduction, an automorphism of `ℤ⁴`. -/
def rowOp : Z4 ≃ₗ[ℤ] Z4 where
  toFun a := (-a.1, -a.1 - a.2.1, -4 * a.1 - 2 * a.2.1 - a.2.2.1 - a.2.2.2,
    -10 * a.1 - 5 * a.2.1 - 2 * a.2.2.1 - 3 * a.2.2.2)
  invFun b := (-b.1, b.1 - b.2.1, b.1 + b.2.1 - 3 * b.2.2.1 + b.2.2.2,
    b.1 + b.2.1 + 2 * b.2.2.1 - b.2.2.2)
  map_add' _ _ := by ext <;> simp <;> ring
  map_smul' _ _ := by ext <;> simp <;> ring
  left_inv _ := by ext <;> simp <;> ring
  right_inv _ := by ext <;> simp <;> ring

/-- The column operations of the Smith reduction, an automorphism of `ℤ⁴`. -/
def colOp : Z4 ≃ₗ[ℤ] Z4 where
  toFun x := (x.1 + x.2.1 + 2 * x.2.2.1, x.2.1 + x.2.2.1, x.2.2.1 - x.2.2.2, x.2.2.2)
  invFun y := (y.1 - y.2.1 - y.2.2.1 - y.2.2.2, y.2.1 - y.2.2.1 - y.2.2.2, y.2.2.1 + y.2.2.2,
    y.2.2.2)
  map_add' _ _ := by ext <;> simp <;> ring
  map_smul' _ _ := by ext <;> simp <;> ring
  left_inv _ := by ext <;> simp <;> ring
  right_inv _ := by ext <;> simp ; ring

/-- **Smith normal form.** After the two changes of basis the plumbing form is `diag(1, 1, 1, 5)`. -/
theorem smith (x : Z4) :
    rowOp (coords (Q (colOp x))) = (x.1, x.2.1, x.2.2.1, 5 * x.2.2.2) := by
  rw [coords_Q]
  ext <;> simp [rowOp, colOp] <;> ring

/-- The plumbing form is nondegenerate over `ℤ`. -/
theorem Q_injective : Function.Injective Q := by
  refine (injective_iff_map_eq_zero Q).2 fun x hx => ?_
  have h := smith (colOp.symm x)
  rw [LinearEquiv.apply_symm_apply, hx, map_zero, map_zero] at h
  refine colOp.symm.map_eq_zero_iff.1 ?_
  simp only [Prod.ext_iff, Prod.fst_zero, Prod.snd_zero] at h ⊢
  omega

/-- The invariant of a class: the difference of its values on the two `5`-leaves, modulo `5`. -/
def leafDiff : Module.Dual ℤ Z4 →ₗ[ℤ] ZMod 5 :=
  (Int.castAddHom (ZMod 5)).toIntLinearMap ∘ₗ
    LinearMap.applyₗ (R := ℤ) ((0, 0, 1, -1) : Z4)

theorem leafDiff_apply (ν : Module.Dual ℤ Z4) : leafDiff ν = ((ν (0, 0, 1, -1) : ℤ) : ZMod 5) := rfl

theorem apply_leafDiff (ν : Module.Dual ℤ Z4) :
    ν (0, 0, 1, -1) = (coords ν).2.2.1 - (coords ν).2.2.2 := by
  have h : ((0, 0, 1, -1) : Z4) = (0, 0, 1, 0) - (0, 0, 0, 1) := by ext <;> simp
  rw [h, map_sub]
  rfl

/-- **The image of `Q`** is the set of classes with the same value modulo `5` on both `5`-leaves. -/
theorem range_eq_ker : LinearMap.range Q = LinearMap.ker leafDiff := by
  ext ν
  rw [LinearMap.mem_range, LinearMap.mem_ker, leafDiff_apply, apply_leafDiff,
    ZMod.intCast_zmod_eq_zero_iff_dvd]
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x.2.2.2 - x.2.2.1, by rw [coords_Q]; push_cast; ring⟩
  · rintro ⟨k, hk⟩
    push_cast at hk
    set a := coords ν with ha
    refine ⟨colOp (-a.1, -a.1 - a.2.1, -4 * a.1 - 2 * a.2.1 - a.2.2.1 - a.2.2.2,
      -2 * a.1 - a.2.1 - a.2.2.2 - 2 * k), coords.injective (rowOp.injective ?_)⟩
    rw [smith, ← ha]
    ext <;> simp only [rowOp, LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk]
    linear_combination 2 * hk

theorem leafDiff_surjective : Function.Surjective leafDiff := fun z => by
  obtain ⟨n, rfl⟩ := ZMod.intCast_surjective z
  exact ⟨coords.symm (0, 0, n, 0), by rw [leafDiff_apply, apply_leafDiff]; simp⟩

/-- **The cokernel of the plumbing form is `ℤ/5`.** -/
noncomputable def cokerEquiv : (Module.Dual ℤ Z4 ⧸ LinearMap.range Q) ≃ₗ[ℤ] ZMod 5 :=
  (Submodule.quotEquivOfEq _ _ range_eq_ker).trans
    (leafDiff.quotKerEquivOfSurjective leafDiff_surjective)

/-- The class of the adjunction formula, with value `−Q_vv − 2` on the vertex `v`. -/
def canonicalClass : Module.Dual ℤ Z4 := coords.symm (-1, 0, 3, 3)

/-- The values are `−Q_vv − 2` at the four vertices. -/
theorem canonicalClass_values :
    coords canonicalClass =
      (-Q (1, 0, 0, 0) (1, 0, 0, 0) - 2, -Q (0, 1, 0, 0) (0, 1, 0, 0) - 2,
        -Q (0, 0, 1, 0) (0, 0, 1, 0) - 2, -Q (0, 0, 0, 1) (0, 0, 0, 1) - 2) := by
  rw [canonicalClass, LinearEquiv.apply_symm_apply]
  simp [star]

/-- **The canonical class has exactly one flattening with second part zero.** -/
theorem canonical_flattening (f : Z4) :
    IsFlattening Q canonicalClass (f, 0) ↔ f = (-2, -1, -1, -1) := by
  have h : Q (-2, -1, -1, -1) = canonicalClass := by
    apply coords.injective
    rw [coords_Q, canonicalClass, LinearEquiv.apply_symm_apply]
    norm_num
  rw [IsFlattening, add_zero, ← h]
  exact Q_injective.eq_iff

/-- Not every class has one: the class that is `1` on one `5`-leaf and `0` elsewhere does not. -/
theorem no_flattening_leaf : ¬ ∃ f, IsFlattening Q (coords.symm (0, 0, 1, 0)) (f, 0) := by
  rintro ⟨f, hf⟩
  rw [IsFlattening, add_zero] at hf
  have h : coords.symm (0, 0, 1, 0) ∈ LinearMap.ker leafDiff := range_eq_ker ▸ ⟨f, hf⟩
  rw [LinearMap.mem_ker, leafDiff_apply, apply_leafDiff, LinearEquiv.apply_symm_apply] at h
  exact absurd h (by decide)

end Star
end QOU.PlumbingFlattening
