import Mathlib.LinearAlgebra.Lagrange
import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.Algebra.Algebra.Subalgebra.Lattice

/-!
# Projections to the joint eigenspaces of commuting operators

Let `K` be a commutative ring that contains `ℚ`, and let `H_i` be commuting elements of a `K`-algebra `𝓔`, killed by a product of factors `X − w` with distinct
integers `w ∈ Z`.

* `exists_weights`: there are elements `P_μ`, `μ ∈ ℤ^I`, almost all `0`, with sum `1` and with `H_i P_μ = μ_i P_μ = P_μ H_i`.
* `smul_eq`: on every `𝓔`-module, `P_ν v = δ_{μν} v` if `H_i v = μ_i v` for all `i`. So the `P_μ` are orthogonal idempotents (`proj_mul`).
* `mul_shift`: if `[H_i, y] = β_i y`, then `y P_μ = P_{μ+β} y`.

*Proof.* `P_μ` is the product over `i` of the Lagrange polynomials for the points of `Z`, at `H_i`. Their denominators are integers. If `H_i v = μ_i v`, then
`ν_i P_ν v = P_ν H_i v = μ_i P_ν v`, so `P_ν v = 0` for `ν ≠ μ`, because `ν_i − μ_i` is a unit for some `i`. The sum of all `P_ν v` is `v`. ∎

`ℚ ⊆ K` is needed: over `𝔽_p` the integers `w` and `w + p` give the same eigenvalue.
-/

set_option autoImplicit false

namespace WeightProjections

open Polynomial

variable {K 𝓔 I : Type*} [CommRing K] [Ring 𝓔] [Algebra K 𝓔] [Fintype I] [DecidableEq I]

/-- The polynomial with the simple roots `w ∈ Z`. -/
noncomputable def nod (K : Type*) [CommRing K] (Z : Finset ℤ) : K[X] := ∏ w ∈ Z, (X - C (w : K))

theorem nod_dvd {Z Z' : Finset ℤ} (h : Z ⊆ Z') : nod K Z ∣ nod K Z' := Finset.prod_dvd_prod_of_subset _ _ _ h

/-- The Lagrange polynomial, over the prime field. -/
noncomputable def lag (Z : Finset ℤ) (z : ℤ) : ℚ[X] := Lagrange.basis Z (fun w : ℤ => (w : ℚ)) z

theorem X_mul_lag {Z : Finset ℤ} {z : ℤ} (hz : z ∈ Z) : ∃ F : ℚ[X], (X - C (z : ℚ)) * lag Z z = F * nod ℚ Z := by
  refine ⟨∏ w ∈ Z.erase z, C ((z : ℚ) - w)⁻¹, ?_⟩
  rw [lag, Lagrange.basis, nod, ← Finset.mul_prod_erase Z _ hz]
  simp only [Lagrange.basisDivisor, Finset.prod_mul_distrib]
  ring

theorem map_nod [Algebra ℚ K] (Z : Finset ℤ) : (nod ℚ Z).map (algebraMap ℚ K) = nod K Z := by
  rw [nod, nod, Polynomial.map_prod]
  exact Finset.prod_congr rfl fun w _ => by rw [Polynomial.map_sub, map_X, map_C, map_intCast]

theorem isUnit_intCast [Algebra ℚ K] {n : ℤ} (hn : n ≠ 0) : IsUnit (n : K) := by
  simpa using (Int.cast_ne_zero.2 hn).isUnit.map (algebraMap ℚ K)

omit [DecidableEq I] in
/-- **The projections act by `0` and `1` on the joint eigenvectors** of every module. -/
theorem smul_eq [Algebra ℚ K] {M : Type*} [AddCommGroup M] [Module K M] [Module 𝓔 M] [IsScalarTower K 𝓔 M] {H : I → 𝓔} {S : Finset (I → ℤ)}
    {P : (I → ℤ) → 𝓔} (h1 : ∑ μ ∈ S, P μ = 1) (hP : ∀ i μ, P μ * H i = (μ i : K) • P μ) {μ : I → ℤ} {v : M}
    (hv : ∀ i, H i • v = (μ i : K) • v) (ν : I → ℤ) : P ν • v = if ν = μ then v else 0 := by
  have key : ∀ κ, κ ≠ μ → P κ • v = 0 := fun κ hκ => by
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hκ
    have h2 : (κ i : K) • P κ • v = (μ i : K) • P κ • v := by
      rw [← smul_assoc, ← hP, mul_smul, hv, Int.cast_smul_eq_zsmul, Int.cast_smul_eq_zsmul]
      exact map_zsmul (DistribSMul.toAddMonoidHom M (P κ)) _ v
    rw [← sub_eq_zero, ← sub_smul, ← Int.cast_sub] at h2
    exact (isUnit_intCast (sub_ne_zero.2 hi)).smul_eq_zero.1 h2
  split_ifs with h
  · subst h
    have h3 : ∑ κ ∈ S, P κ • v = v := by rw [← Finset.sum_smul, h1, one_smul]
    by_cases hν : ν ∈ S
    · rwa [Finset.sum_eq_single_of_mem ν hν fun κ _ hκ => key κ hκ] at h3
    · rw [Finset.sum_eq_zero fun κ hκ => key κ fun e => hν (e ▸ hκ)] at h3
      rw [← h3, smul_zero]
  · exact key ν h

omit [DecidableEq I] in
theorem proj_mul [Algebra ℚ K] {H : I → 𝓔} {S : Finset (I → ℤ)} {P : (I → ℤ) → 𝓔} (h1 : ∑ μ ∈ S, P μ = 1) (hH : ∀ i μ, H i * P μ = (μ i : K) • P μ)
    (hP : ∀ i μ, P μ * H i = (μ i : K) • P μ) (μ ν : I → ℤ) : P μ * P ν = if μ = ν then P μ else 0 := by
  refine (smul_eq (M := 𝓔) h1 hP (hH · ν) μ).trans ?_
  split_ifs with h
  · rw [h]
  · rfl

omit [DecidableEq I] in
/-- An element that moves the weights by `β` moves the projections by `β`. -/
theorem mul_shift [Algebra ℚ K] {H : I → 𝓔} {S : Finset (I → ℤ)} {P : (I → ℤ) → 𝓔} (h0 : ∀ κ ∉ S, P κ = 0) (h1 : ∑ μ ∈ S, P μ = 1)
    (hH : ∀ i μ, H i * P μ = (μ i : K) • P μ) (hP : ∀ i μ, P μ * H i = (μ i : K) • P μ) {y : 𝓔} {β : I → ℤ}
    (h : ∀ j, H j * y = y * H j + β j • y) (μ : I → ℤ) : y * P μ = P (μ + β) * y := by
  have h2 : ∀ κ ν, P ν * (y * P κ) = if ν = κ + β then y * P κ else 0 := fun κ => smul_eq (M := 𝓔) h1 hP (μ := κ + β) fun j => by
    rw [smul_eq_mul, ← mul_assoc, h, add_mul, mul_assoc, hH, mul_smul_comm, smul_mul_assoc, ← Int.cast_smul_eq_zsmul K, ← add_smul, Pi.add_apply, Int.cast_add]
  conv_rhs => rw [← mul_one y, ← h1, Finset.mul_sum, Finset.mul_sum]
  simp only [h2]
  by_cases hμ : μ ∈ S
  · rw [Finset.sum_eq_single_of_mem μ hμ fun κ _ hκ => if_neg fun e => hκ (add_right_cancel e).symm, if_pos rfl]
  · rw [h0 μ hμ, mul_zero]
    exact (Finset.sum_eq_zero fun κ hκ => if_neg fun e => hμ (by rwa [add_right_cancel e])).symm

theorem exists_weights [Algebra ℚ K] (H : I → 𝓔) (hc : ∀ i j, H i * H j = H j * H i) (Z : Finset ℤ) (hne : Z.Nonempty) (hZ : ∀ i, aeval (H i) (nod K Z) = 0) :
    ∃ (S : Finset (I → ℤ)) (P : (I → ℤ) → 𝓔), (∀ μ ∉ S, P μ = 0) ∧ ∑ μ ∈ S, P μ = 1 ∧ (∀ i μ, H i * P μ = (μ i : K) • P μ) ∧
      ∀ i μ, P μ * H i = (μ i : K) • P μ := by
  haveI hcomm : IsMulCommutative (Algebra.adjoin K (Set.range H)) :=
    Algebra.isMulCommutative_adjoin K (by rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ -; exact hc i j)
  letI : CommRing (Algebra.adjoin K (Set.range H)) :=
    { (Algebra.adjoin K (Set.range H)).toRing with mul_comm := fun x y => hcomm.is_comm.comm x y }
  let h : I → Algebra.adjoin K (Set.range H) := fun i => ⟨H i, Algebra.subset_adjoin ⟨i, rfl⟩⟩
  have hv : ∀ i (F : K[X]), ((aeval (h i) F : Algebra.adjoin K (Set.range H)) : 𝓔) = aeval (H i) F := fun i F =>
    (Polynomial.aeval_algHom_apply (Algebra.adjoin K (Set.range H)).val (h i) F).symm
  have hinj : Set.InjOn (fun w : ℤ => (w : ℚ)) Z := fun a _ b _ e => Int.cast_injective e
  let φ := algebraMap ℚ K
  let P0 : (I → ℤ) → Algebra.adjoin K (Set.range H) := fun μ => ∏ i, aeval (h i) ((lag Z (μ i)).map φ)
  let S : Finset (I → ℤ) := Fintype.piFinset fun _ => Z
  have h1 : ∀ i, ∀ z ∈ Z, h i * aeval (h i) ((lag Z z).map φ) = (z : K) • aeval (h i) ((lag Z z).map φ) := fun i z hz => by
    obtain ⟨F, hF⟩ := X_mul_lag hz
    have h2 := congrArg (fun G => aeval (h i) (G.map φ)) hF
    have h3 : aeval (h i) (nod K Z) = 0 := Subtype.ext ((hv i _).trans (hZ i))
    beta_reduce at h2
    rw [Polynomial.map_mul, Polynomial.map_mul, map_nod, map_mul, map_mul, h3, mul_zero, Polynomial.map_sub, map_X, map_C, map_intCast, map_sub, aeval_X,
      aeval_C, sub_mul, sub_eq_zero] at h2
    rw [h2, Algebra.smul_def]
  have h5 : ∀ i, ∀ μ ∈ S, h i * P0 μ = (μ i : K) • P0 μ := fun i μ hμ => by
    change h i * ∏ i, _ = _ • ∏ i, _
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), ← mul_assoc, h1 i _ (Fintype.mem_piFinset.1 hμ i), smul_mul_assoc]
  refine ⟨S, fun μ => if μ ∈ S then (P0 μ : 𝓔) else 0, fun μ hμ => if_neg hμ, ?_, fun i μ => ?_, fun i μ => ?_⟩
  · rw [Finset.sum_congr rfl fun μ hμ => if_pos hμ, ← AddSubmonoidClass.coe_finset_sum]
    have h6 : ∑ μ ∈ S, P0 μ = 1 := by
      rw [← Finset.prod_univ_sum (fun _ : I => Z) fun i z => aeval (h i) ((lag Z z).map φ)]
      refine Finset.prod_eq_one fun i _ => ?_
      rw [← map_sum, ← Polynomial.map_sum, show ∑ z ∈ Z, lag Z z = 1 from Lagrange.sum_basis hinj hne, Polynomial.map_one, map_one]
    rw [h6]; rfl
  · beta_reduce
    split_ifs with hμ
    · exact congrArg Subtype.val (h5 i μ hμ)
    · rw [mul_zero, smul_zero]
  · beta_reduce
    split_ifs with hμ
    · exact congrArg Subtype.val ((mul_comm _ _).trans (h5 i μ hμ))
    · rw [zero_mul, smul_zero]

end WeightProjections
