import MathlibExt.BringJacobianIsogeny
import Mathlib.LinearAlgebra.Pi
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# The Jacobian of Bring's curve splits as `E₂³ × E₁`

Bring's period matrix is `τ P` with `P = 5 − eeᵀ` (Riera–Rodríguez), so its Jacobian is
`K⁴ / (ℤ⁴ + τ P ℤ⁴)`. Braden and Disney-Hogg (Proposition 4.6) state that this torus is
isomorphic to `E₂³ × E₁`, with `E₁`, `E₂` the elliptic curves of periods `τ` and `5τ`.

The reason is a statement about one integer matrix. Its Smith normal form is
`U P V = diag(5, 5, 5, 1)` with `U`, `V` invertible over `ℤ`. The linear map `U` sends `ℤ⁴` to
itself, and sends `P ℤ⁴` to `diag(5, 5, 5, 1) V⁻¹ ℤ⁴ = diag(5, 5, 5, 1) ℤ⁴`. So it carries the
period lattice onto a product of four lattices `ℤ + ℤ δᵢτ`, with `δ = (5, 5, 5, 1)`.

* `mem_jacLattice_iff`: `v` lies in the period lattice exactly when each coordinate of `U v` lies
  in `ℤ + ℤ δᵢτ`.
* `jacobianEquiv`, `bring_jacobian_product`: the quotients are isomorphic, by the map that `U`
  induces. `U` is linear over `K`, so over `ℂ` the isomorphism is one of complex tori.

This holds for every `τ` in every commutative ring. The isogeny onto `E₁⁴` with kernel `(ℤ/5)³`
is `BringJacobianIsogeny.bring_jacobian_isogeny`.

Not proved here: that the Jacobian of the curve is this quotient (Riera–Rodríguez, Theorem 2).

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 4.6.
-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Theorem 2.
-/

set_option autoImplicit false

namespace BringJacobianProduct

open Finset BringJacobianIsogeny

variable {K : Type*} [CommRing K]

/-- The linear map `U` of the Smith normal form `U P V = diag(5, 5, 5, 1)`, with its inverse. -/
def smithU : (Fin 4 → K) ≃ₗ[K] (Fin 4 → K) where
  toFun v := ![2 * v 0 - v 1 - v 2 + v 3, 2 * v 0 - v 1 - 2 * v 2 + 5 * v 3,
    -v 0 + v 1 + 2 * v 2 - v 3, v 3]
  invFun v := ![v 1 + v 2 - 4 * v 3, -2 * v 0 + 3 * v 1 + 2 * v 2 - 11 * v 3,
    v 0 - v 1 + 4 * v 3, v 3]
  map_add' v w := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp <;> ring
  left_inv v := by ext i; fin_cases i <;> simp <;> ring
  right_inv v := by ext i; fin_cases i <;> simp <;> ring

/-- The elementary divisors `(5, 5, 5, 1)` of `P`. -/
def divisors : Fin 4 → ℤ := ![5, 5, 5, 1]

variable (τ : K)

/-- **`U` carries the period lattice onto a product of four lattices.** -/
theorem mem_jacLattice_iff (v : Fin 4 → K) :
    v ∈ jacLattice τ bringSigns ↔ ∀ i, smithU v i ∈ ellLattice ((divisors i : K) * τ) := by
  have hP : ∀ n : Fin 4 → ℤ, pol (k := 3) bringSigns n =
      ![4 * n 0 + n 1 + n 2 - n 3, n 0 + 4 * n 1 - n 2 + n 3, n 0 - n 1 + 4 * n 2 + n 3,
        -n 0 + n 1 + n 2 + 4 * n 3] := by
    intro n; ext i
    rw [pol_apply, Fin.sum_univ_four]
    fin_cases i <;> simp [bringSigns] <;> ring
  constructor
  · rintro ⟨m, n, h⟩ i
    have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
    rw [hP] at h0 h1 h2 h3
    simp at h0 h1 h2 h3
    fin_cases i
    · refine ⟨2 * m 0 - m 1 - m 2 + m 3, n 0, ?_⟩
      simp [smithU, divisors, h0, h1, h2, h3]; ring
    · refine ⟨2 * m 0 - m 1 - 2 * m 2 + 5 * m 3, n 1 + 3 * n 3, ?_⟩
      simp [smithU, divisors, h0, h1, h2, h3]; ring
    · refine ⟨-m 0 + m 1 + 2 * m 2 - m 3, n 2, ?_⟩
      simp [smithU, divisors, h0, h1, h2, h3]; ring
    · refine ⟨m 3, -n 0 + n 1 + n 2 + 4 * n 3, ?_⟩
      simp [smithU, divisors, h3]
  · intro h
    choose a b hab using h
    have h0 := hab 0; have h1 := hab 1; have h2 := hab 2; have h3 := hab 3
    simp [smithU, divisors] at h0 h1 h2 h3
    refine ⟨![a 1 + a 2 - 4 * a 3, -2 * a 0 + 3 * a 1 + 2 * a 2 - 11 * a 3,
        a 0 - a 1 + 4 * a 3, a 3],
      ![b 0, -3 * b 0 + 4 * b 1 + 3 * b 2 - 3 * b 3, b 2, b 0 - b 1 - b 2 + b 3], fun i => ?_⟩
    rw [hP]
    fin_cases i <;> simp
    · linear_combination h1 + h2 - 4 * h3
    · linear_combination -2 * h0 + 3 * h1 + 2 * h2 - 11 * h3
    · linear_combination h0 - h1 + 4 * h3
    · linear_combination h3

/-- `U`, followed by the quotient maps `K → K / (ℤ + 5ℤτ)` on the first three coordinates and
`K → K / (ℤ + ℤτ)` on the last. -/
def toFactors : (Fin 4 → K) →+ (Fin 3 → K ⧸ ellLattice (5 * τ)) × (K ⧸ ellLattice τ) :=
  (Pi.addMonoidHom fun i : Fin 3 => (QuotientAddGroup.mk' (ellLattice (5 * τ))).comp
      ((LinearMap.proj i.castSucc : (Fin 4 → K) →ₗ[K] K) ∘ₗ
        (smithU : (Fin 4 → K) ≃ₗ[K] _).toLinearMap).toAddMonoidHom).prod
    ((QuotientAddGroup.mk' (ellLattice τ)).comp
      ((LinearMap.proj 3 : (Fin 4 → K) →ₗ[K] K) ∘ₗ
        (smithU : (Fin 4 → K) ≃ₗ[K] _).toLinearMap).toAddMonoidHom)

theorem toFactors_apply (v : Fin 4 → K) : toFactors τ v =
    (fun i => QuotientAddGroup.mk' (ellLattice (5 * τ)) (smithU v i.castSucc),
      QuotientAddGroup.mk' (ellLattice τ) (smithU v 3)) := rfl

theorem toFactors_surjective : Function.Surjective (toFactors τ) := by
  rintro ⟨s, t⟩
  choose w hw using fun i => QuotientAddGroup.mk'_surjective (ellLattice (5 * τ)) (s i)
  obtain ⟨x, hx⟩ := QuotientAddGroup.mk'_surjective (ellLattice τ) t
  refine ⟨smithU.symm ![w 0, w 1, w 2, x], ?_⟩
  rw [toFactors_apply, LinearEquiv.apply_symm_apply]
  refine Prod.ext (funext fun i => ?_) hx
  refine Eq.trans ?_ (hw i)
  fin_cases i <;> rfl

theorem ker_toFactors : (toFactors τ).ker = jacLattice (k := 3) τ bringSigns := by
  ext v
  have h5 : ∀ i : Fin 3, ((divisors i.castSucc : ℤ) : K) = 5 := by
    intro i; fin_cases i <;> simp [divisors]
  have h1 : ((divisors (Fin.last 3) : ℤ) : K) = 1 := by simp [divisors]
  rw [mem_jacLattice_iff, Fin.forall_fin_succ', h1, one_mul]
  simp only [h5]
  rw [AddMonoidHom.mem_ker, toFactors_apply, Prod.ext_iff, funext_iff]
  exact and_congr (forall_congr' fun i => QuotientAddGroup.eq_zero_iff _)
    (QuotientAddGroup.eq_zero_iff _)

/-- The isomorphism `K⁴ / (ℤ⁴ + τ P ℤ⁴) ≃ (K / (ℤ + 5ℤτ))³ × K / (ℤ + ℤτ)` induced by the
`K`-linear map `smithU`. -/
noncomputable def jacobianEquiv : (Fin 4 → K) ⧸ jacLattice (k := 3) τ bringSigns ≃+
    (Fin 3 → K ⧸ ellLattice (5 * τ)) × (K ⧸ ellLattice τ) :=
  (QuotientAddGroup.quotientAddEquivOfEq (ker_toFactors τ).symm).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective _ (toFactors_surjective τ))

/-- **`Jac ≅ E₂³ × E₁`** (Braden–Disney-Hogg, Proposition 4.6), for the quotient by the period
lattice: `E₂` has periods `1, 5τ` and `E₁` has periods `1, τ`. The isomorphism sends the class of
`v` to the class of `U v`, with `U` linear over `K` and invertible.

Cited result: s40879-023-00706-0#proposition:4.6 (part; the isomorphism for the lattice of the matrix
`τ P`; the proposition is `RiemannSurfaceField.exists_bring_jacobian`) -/
theorem bring_jacobian_product :
    ∃ f : (Fin 4 → K) ⧸ jacLattice (k := 3) τ bringSigns ≃+
        (Fin 3 → K ⧸ ellLattice (5 * τ)) × (K ⧸ ellLattice τ),
      ∃ U : (Fin 4 → K) ≃ₗ[K] (Fin 4 → K), ∀ v : Fin 4 → K,
        f (QuotientAddGroup.mk' (jacLattice (k := 3) τ bringSigns) v) =
          (fun i => QuotientAddGroup.mk' (ellLattice (5 * τ)) (U v i.castSucc),
            QuotientAddGroup.mk' (ellLattice τ) (U v 3)) :=
  ⟨jacobianEquiv τ, smithU, fun _ => rfl⟩

end BringJacobianProduct
