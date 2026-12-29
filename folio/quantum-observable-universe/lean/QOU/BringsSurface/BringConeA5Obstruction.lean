import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Star.Unitary
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

/-!
# Bring's `A₅` cannot act on the model cone by triad-respecting maps

Bean `qou-b5ic`. The model cone is `BringCone R = Quaternion R`
(`QOU/BringsSurface/BringCone.lean`); its Reeb triad is right multiplication by `i, j, k`. The
linear maps commuting with the triad are left multiplications
(`commutes_reeb_triad_iff_leftMul`), so a triad-respecting unitary symmetry is
`p ↦ g p` with `g` a unit quaternion (`star g * g = 1`).

This file proves that **no nontrivial homomorphism goes from `A₅` to the unit quaternions**, over
any field with `2 ≠ 0`. Argument: a unit quaternion with `u² = 1` is `±1`
(`unitary_sq_eq_one`). `A₅` is simple, so a nontrivial homomorphism is injective. It would then send
the two distinct involutions `(0 1)(2 3)` and `(0 2)(1 3)` to elements of `{1, −1}` other than `1`,
so both to `−1`, which contradicts injectivity.

Consequence. Bring's `A₅` (hence `S₅`) acts on the model cone by triad-respecting maps only
**projectively**: through the binary icosahedral lift `2I`, i.e. modulo `p ↦ −p`. And `−p` is
`M_i (M_i p)`, the Reeb involution `ξ ↦ −ξ` of `BringCone.lean`. The natural action of `S₅` coming
from the hyperplane `Σ xᵢ = 0` (`BringA4ChevalleySlice.onUnitSlice_perm`) is two-sided,
`p ↦ g p h⁻¹` with both factors nontrivial, so it commutes with neither triad.

No `sorry`, no axiom, no `native_decide`. Generic field (§7c): nothing archimedean is used.
-/

namespace QOU.BringsSurface.BringConeA5Obstruction

variable {R : Type*} [CommRing R] [IsDomain R]

/-- A unit quaternion squaring to `1` is `±1` (when `2 ≠ 0`). -/
theorem unitary_sq_eq_one (h2 : (2 : R) ≠ 0) (u : Quaternion R)
    (hu : star u * u = 1) (hsq : u * u = 1) : u = 1 ∨ u = -1 := by
  have hstar : star u = u := by
    calc star u = star u * (u * u) := by rw [hsq, mul_one]
      _ = (star u * u) * u := by rw [mul_assoc]
      _ = u := by rw [hu, one_mul]
  have hI : u.imI = 0 := by
    have := congrArg QuaternionAlgebra.imI hstar
    simp at this
    have : (2 : R) * u.imI = 0 := by linear_combination -this
    exact (mul_eq_zero.mp this).resolve_left h2
  have hJ : u.imJ = 0 := by
    have := congrArg QuaternionAlgebra.imJ hstar
    simp at this
    have : (2 : R) * u.imJ = 0 := by linear_combination -this
    exact (mul_eq_zero.mp this).resolve_left h2
  have hK : u.imK = 0 := by
    have := congrArg QuaternionAlgebra.imK hstar
    simp at this
    have : (2 : R) * u.imK = 0 := by linear_combination -this
    exact (mul_eq_zero.mp this).resolve_left h2
  have hre : u.re * u.re = 1 := by
    have := congrArg QuaternionAlgebra.re hsq
    simp [hI, hJ, hK] at this
    linear_combination this
  have : (u.re - 1) * (u.re + 1) = 0 := by linear_combination hre
  rcases mul_eq_zero.mp this with h | h
  · left; ext <;> simp [hI, hJ, hK] <;> linear_combination h
  · right; ext <;> simp [hI, hJ, hK] <;> linear_combination h

/-- The double transposition `(0 1)(2 3)` in `A₅`. -/
def invA : alternatingGroup (Fin 5) :=
  ⟨Equiv.swap 0 1 * Equiv.swap 2 3, by rw [Equiv.Perm.mem_alternatingGroup]; decide⟩

/-- The double transposition `(0 2)(1 3)` in `A₅`. -/
def invB : alternatingGroup (Fin 5) :=
  ⟨Equiv.swap 0 2 * Equiv.swap 1 3, by rw [Equiv.Perm.mem_alternatingGroup]; decide⟩

theorem invA_sq : invA * invA = 1 := by decide
theorem invB_sq : invB * invB = 1 := by decide
theorem invA_ne_invB : invA ≠ invB := by decide
theorem invA_ne_one : invA ≠ 1 := by decide

/-- **No nontrivial homomorphism from `A₅` to the unit quaternions.** -/
theorem A5_to_unitQuaternion_trivial (h2 : (2 : R) ≠ 0)
    (f : alternatingGroup (Fin 5) →* unitary (Quaternion R)) : ∀ x, f x = 1 := by
  have hpm : ∀ x : alternatingGroup (Fin 5), x * x = 1 →
      (f x : Quaternion R) = 1 ∨ (f x : Quaternion R) = -1 := by
    intro x hx
    apply unitary_sq_eq_one h2
    · exact Unitary.star_mul_self_of_mem (f x).2
    · have := congrArg (fun y => ((f y : unitary (Quaternion R)) : Quaternion R)) hx
      simpa [map_mul] using this
  -- `f` is not injective.
  have hnotinj : ¬ Function.Injective f := by
    intro hinj
    have hA : (f invA : Quaternion R) ≠ 1 := by
      intro h
      apply invA_ne_one
      apply hinj
      rw [map_one]; exact Subtype.ext h
    have hB : (f invB : Quaternion R) ≠ 1 := by
      intro h
      apply invA_ne_one
      have : invB = 1 := hinj (by rw [map_one]; exact Subtype.ext h)
      exact absurd this (by decide)
    have hA' := (hpm invA invA_sq).resolve_left hA
    have hB' := (hpm invB invB_sq).resolve_left hB
    exact invA_ne_invB (hinj (Subtype.ext (hA'.trans hB'.symm)))
  -- By simplicity the kernel is everything.
  have hker : f.ker = ⊤ := by
    rcases ((alternatingGroup.isSimpleGroup (α := Fin 5) (by simp)).eq_bot_or_eq_top_of_normal f.ker) with h | h
    · exact absurd ((MonoidHom.ker_eq_bot_iff f).mp h) hnotinj
    · exact h
  intro x
  have : x ∈ f.ker := by rw [hker]; trivial
  exact this

/-! ### No identification makes a double transposition triad-respecting

A linear map commuting with the Reeb triad is left multiplication by `T 1`
(`eq_leftMul_of_commutes`, re-proved here from scratch). If it is also an involution and
`T 1` has norm `1`, it is `±id` (`triadCommuting_involution`). Under any isometric
identification of the hyperplane fibre `Σ xᵢ = 0` with the quaternions, a double transposition of
`S₅` acts as an involution with eigenvalues `1, 1, −1, −1` (character value `0` on the
4-dimensional representation), so it is not `±id`. Hence **for every choice of identification,
Bring's `S₅` moves the Reeb triad.** The character-value step is cited (the standard
representation of `S₅`), not formalized here. -/

/-- The quaternion units `i, j, k`. -/
def qi : Quaternion R := ⟨0, 1, 0, 0⟩
def qj : Quaternion R := ⟨0, 0, 1, 0⟩
def qk : Quaternion R := ⟨0, 0, 0, 1⟩

theorem decomp (p : Quaternion R) :
    p = p.re • (1 : Quaternion R) + p.imI • ((1 : Quaternion R) * qi)
      + p.imJ • ((1 : Quaternion R) * qj) + p.imK • ((1 : Quaternion R) * qk) := by
  ext <;> simp [qi, qj, qk]

/-- A linear map commuting with right multiplication by `i, j, k` is left multiplication by
`T 1`. -/
theorem eq_leftMul_of_commutes (T : Quaternion R →ₗ[R] Quaternion R)
    (hi : ∀ p, T (p * qi) = T p * qi) (hj : ∀ p, T (p * qj) = T p * qj)
    (hk : ∀ p, T (p * qk) = T p * qk) (p : Quaternion R) : T p = T 1 * p := by
  conv_lhs => rw [decomp p]
  simp only [map_add, map_smul, hi, hj, hk]
  conv_rhs => rw [decomp p]
  simp only [mul_add, mul_smul_comm, mul_one, ← mul_assoc]

/-- **A triad-commuting involution with unit `T 1` is `±id`.** -/
theorem triadCommuting_involution (h2 : (2 : R) ≠ 0) (T : Quaternion R →ₗ[R] Quaternion R)
    (hi : ∀ p, T (p * qi) = T p * qi) (hj : ∀ p, T (p * qj) = T p * qj)
    (hk : ∀ p, T (p * qk) = T p * qk) (hunit : star (T 1) * T 1 = 1)
    (hinv : ∀ p, T (T p) = p) : (∀ p, T p = p) ∨ (∀ p, T p = -p) := by
  have hL := eq_leftMul_of_commutes T hi hj hk
  have hsq : T 1 * T 1 = 1 := by
    have := hinv 1
    rw [hL (T 1)] at this
    exact this
  rcases unitary_sq_eq_one h2 (T 1) hunit hsq with h | h
  · left; intro p; rw [hL p, h, one_mul]
  · right; intro p; rw [hL p, h, neg_one_mul]

/-! ### At a simplex-vertex basepoint, `u` and `−u` lie in different `S₄`-orbits

Take the basepoint of the unit fibre at a vertex of the 4-simplex, the direction
`(1, 1, 1, 1, −4)`. Its stabilizer in `S₅` is `S₄`, which acts on the tangent space
`{x₅ = 0, x₁ + x₂ + x₃ + x₄ = 0}` (the pure quaternions, once the basepoint is the identity) by
permuting `x₁, …, x₄`: the tetrahedral group `T_d`. The vertex direction `(3, −1, −1, −1)` and its
negative `(−3, 1, 1, 1)` are not related by any element of `S₄`, odd ones included. So the two
chirality choices `u` and `−u` are **not** equivalent under Bring's basepoint stabilizer. This is a
labelling, not a prediction: the scalar `−1` commutes with `S₅`, moves the basepoint to the
antivertex `−v`, and swaps the vertex and face orbits. The chirality bit therefore equals the choice
of basepoint orbit, simplex or dual simplex (audit 2026-12-04, Addendum 3). -/

/-- The tetrahedral vertex direction in the tangent space. -/
def vtx : Fin 4 → ℤ := ![3, -1, -1, -1]

theorem vtx_not_conj_neg : ∀ σ : Equiv.Perm (Fin 4), (fun i => vtx (σ i)) ≠ fun i => -vtx i := by
  decide


/-! ### The 4-simplex vertex basepoint in five coordinates

`vtx5 = (1,1,1,1,-4)` lies on the trace-free slice (`Σ x = 0`) with
`Σ x² = 20`; after scaling by `1/√20` it is a point of the unit slice
`OnUnitSlice`. Its stabilizer in `S₅` is exactly the copy of `S₄` fixing
the last index, and `vtx5` and `-vtx5` lie in different `S₅`-orbits.
Since `-1` commutes with every permutation, the two orbits are swapped
by `-1`: choosing one of them is a labelling (simplex versus dual
simplex), not a fact fixed by `S₅`. -/

/-- The 4-simplex vertex of the trace-free slice, unnormalised. -/
def vtx5 : Fin 5 → ℤ := ![1, 1, 1, 1, -4]

theorem vtx5_eq (j : Fin 5) : vtx5 j = if j = 4 then -4 else 1 := by
  fin_cases j <;> rfl

theorem vtx5_sum : ∑ i, vtx5 i = 0 := by decide

theorem vtx5_sumSq : ∑ i, vtx5 i ^ 2 = 20 := by decide

/-- The stabilizer of `vtx5` in `S₅` is the `S₄` fixing index `4`. -/
theorem vtx5_stab_iff :
    ∀ σ : Equiv.Perm (Fin 5), ((fun i => vtx5 (σ i)) = vtx5 ↔ σ 4 = 4) := by
  intro σ
  constructor
  · intro h
    have h4 := congrFun h 4
    by_contra hne
    rw [vtx5_eq, vtx5_eq, if_neg hne, if_pos rfl] at h4
    norm_num at h4
  · intro h
    funext i
    by_cases hi : i = 4
    · subst hi; rw [h]
    · have hσ : σ i ≠ 4 := fun e => hi (σ.injective (e.trans h.symm))
      rw [vtx5_eq, vtx5_eq, if_neg hσ, if_neg hi]

/-- `vtx5` and `-vtx5` lie in different `S₅`-orbits. -/
theorem vtx5_not_conj_neg :
    ∀ σ : Equiv.Perm (Fin 5), (fun i => vtx5 (σ i)) ≠ fun i => -vtx5 i := by
  intro σ h
  have h0 := congrFun h (σ.symm 0)
  simp only [Equiv.apply_symm_apply] at h0
  rw [vtx5_eq (σ.symm 0)] at h0
  split_ifs at h0 <;> simp [vtx5] at h0

/-- Negation commutes with every permutation of coordinates, so it maps the
`S₅`-orbit of `vtx5` onto the `S₅`-orbit of `-vtx5`. -/
theorem neg_perm_comm (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → ℤ) :
    (fun i => -(x (σ i))) = fun i => (fun j => -x j) (σ i) := rfl


/-! ### The cubic Chevalley invariant decides the orbit

`p₃ = Σ xᵢ³` is `S₅`-invariant and odd under `x ↦ -x`. It takes the value
`-60` on `vtx5` and `+60` on `-vtx5`, so the simplex/dual-simplex choice
is the same as the sign of the cubic invariant at the basepoint. -/

theorem cubic_perm (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → ℤ) :
    ∑ i, x (σ i) ^ 3 = ∑ i, x i ^ 3 := Equiv.sum_comp σ (fun i => x i ^ 3)

theorem cubic_neg (x : Fin 5 → ℤ) : ∑ i, (-x i) ^ 3 = -∑ i, x i ^ 3 := by
  rw [← Finset.sum_neg_distrib]; congr 1; funext i; ring

theorem vtx5_cubic : ∑ i, vtx5 i ^ 3 = -60 := by decide

/-- Any point in the `S₅`-orbit of `vtx5` has cubic invariant `-60`; any
point in the orbit of `-vtx5` has `+60`. -/
theorem orbit_cubic_sign (σ : Equiv.Perm (Fin 5)) :
    ∑ i, vtx5 (σ i) ^ 3 = -60 ∧ ∑ i, (-vtx5 (σ i)) ^ 3 = 60 := by
  refine ⟨(cubic_perm σ vtx5).trans vtx5_cubic, ?_⟩
  rw [cubic_neg, cubic_perm σ vtx5, vtx5_cubic]; norm_num


/-! ### The two end nodes of the A₄ diagram

In the trace-free `ℤ⁵` (scaled by 5), the fundamental weight of the last
node is `vtx5 = (1,1,1,1,-4)` and that of the first node is
`omega1 = (4,-1,-1,-1,-1)`. `-omega1` lies in the `S₅`-orbit of `vtx5`, while
`omega1` itself does not, since its cubic invariant is `+60`. So the two
ends of the diagram give the two orbits that `-1` swaps. -/

def omega1 : Fin 5 → ℤ := ![4, -1, -1, -1, -1]

theorem neg_omega1_in_orbit :
    (fun i => -omega1 i) = fun i => vtx5 (Equiv.swap (0 : Fin 5) 4 i) := by
  funext i; fin_cases i <;> rfl

theorem omega1_cubic : ∑ i, omega1 i ^ 3 = 60 := by decide

theorem omega1_not_in_orbit (σ : Equiv.Perm (Fin 5)) :
    (fun i => vtx5 (σ i)) ≠ omega1 := by
  intro h
  have h2 : ∑ i, (fun i => vtx5 (σ i)) i ^ 3 = ∑ i, omega1 i ^ 3 := by rw [h]
  have h3 := (orbit_cubic_sign σ).1
  simp only at h2
  rw [h3, omega1_cubic] at h2
  norm_num at h2


/-! ### The cubic invariant is extremal exactly at the two end-node orbits

On the trace-free sphere over any ordered field `Σ x = 0, Σ x² = 20`, the cubic invariant
lies in `[-60, 60]`. The value `-60` is attained on the simplex orbit
(`vtx5`) and `+60` on the dual simplex (`omega1`). So a Landau-type energy
`b · p₃` with `b > 0` is minimised on the simplex orbit and with `b < 0`
on the dual simplex: the chirality bit is the sign of the cubic coupling.
Proof: each coordinate is at most `4` (Cauchy–Schwarz), and
`t³ = 2t² + 7t + 4 + (t + 1)²(t - 4)`. -/

section Ordered
variable {K : Type*} [CommRing K] [IsDomain K] [LinearOrder K] [IsStrictOrderedRing K]

theorem coord_le_four (a b c d e : K) (h1 : a + b + c + d + e = 0)
    (h2 : a^2 + b^2 + c^2 + d^2 + e^2 = 20) : a ≤ 4 := by
  nlinarith [sq_nonneg (b - c), sq_nonneg (b - d), sq_nonneg (b - e), sq_nonneg (c - d),
    sq_nonneg (c - e), sq_nonneg (d - e), sq_nonneg (a - 4)]

theorem cube_le (t : K) (ht : t ≤ 4) : t^3 ≤ 2*t^2 + 7*t + 4 := by
  nlinarith [mul_nonneg (sq_nonneg (t + 1)) (sub_nonneg.mpr ht)]

theorem cubic_le_sixty (a b c d e : K) (h1 : a + b + c + d + e = 0)
    (h2 : a^2 + b^2 + c^2 + d^2 + e^2 = 20) :
    a^3 + b^3 + c^3 + d^3 + e^3 ≤ 60 := by
  have ha := cube_le a (coord_le_four a b c d e h1 h2)
  have hb := cube_le b (coord_le_four b a c d e (by linarith) (by linarith))
  have hc := cube_le c (coord_le_four c a b d e (by linarith) (by linarith))
  have hd := cube_le d (coord_le_four d a b c e (by linarith) (by linarith))
  have he := cube_le e (coord_le_four e a b c d (by linarith) (by linarith))
  nlinarith

theorem neg_sixty_le_cubic (a b c d e : K) (h1 : a + b + c + d + e = 0)
    (h2 : a^2 + b^2 + c^2 + d^2 + e^2 = 20) :
    -60 ≤ a^3 + b^3 + c^3 + d^3 + e^3 := by
  have := cubic_le_sixty (-a) (-b) (-c) (-d) (-e) (by linarith) (by nlinarith)
  nlinarith

end Ordered

/-! ### No invariant volume under an orientation-reversing map

On `ℍ ⊃ S³ = SU(2)` the odd elements of `S₅` act with determinant `-1`.
A linear map of determinant `-1` cannot preserve a nonzero multiple of a
basis determinant (characteristic `≠ 2`). So `ℍ` carries no
`S₅`-invariant volume (tetraplectic) form, only a sign-twisted one. -/

theorem no_invariant_volume {M ι : Type*} [AddCommGroup M] [Module R M]
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι R M) (h2 : (2:R) ≠ 0)
    (f : M →ₗ[R] M) (hf : LinearMap.det f = -1) (c : R) (hc : c ≠ 0) :
    ¬ ∀ v : ι → M, c * b.det (f ∘ v) = c * b.det v := by
  intro h
  have := h b
  rw [Module.Basis.det_comp, Module.Basis.det_self, hf] at this
  have : c * 2 = 0 := by linear_combination -this
  rcases mul_eq_zero.mp this with h' | h'
  · exact hc h'
  · exact h2 h'

end QOU.BringsSurface.BringConeA5Obstruction
