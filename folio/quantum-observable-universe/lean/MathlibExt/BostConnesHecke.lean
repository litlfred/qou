import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic

/-!
# Algebraic pieces of the Bost–Connes system

Source: J.-B. Bost and A. Connes, *Hecke algebras, type III factors and phase transitions with
spontaneous symmetry breaking in number theory*, Selecta Math. (N.S.) 1 (1995) 411–457
(preprint IHES/M/95/38). Only short statements of the results formalised here are reproduced.

**Human statements.**

1. *The averaging projection (Prop. 18 (f)).* In the Hecke algebra the isometries `μ_n` act on the
   group ring `ℚ[ℚ/ℤ]` by `μ_n e(γ) μ_n* = (1/n) Σ_{nδ = γ} e(δ)`. Abstractly: let `G` be an
   additive group, `n` a natural number with `x ↦ n x` surjective and finite kernel `K_n`, and
   `s` any section of `x ↦ n x`. Put `e_n = (1/|K_n|) Σ_{κ ∈ K_n} e(κ)` and
   `ρ_n(γ) = e(s γ) · e_n = (1/|K_n|) Σ_{nδ = γ} e(δ)`. Then `e_n` is an idempotent
   (`avgProj_mul_self`, it is `μ_n μ_n*`), `ρ_n(γ)` does not depend on the section
   (`single_mul_avgProj_of_mem`), and `ρ_n(γ) ρ_n(γ') = ρ_n(γ + γ')` (`rho_mul`). So
   `x ↦ μ_n x μ_n*` is multiplicative on `ℚ[ℚ/ℤ]`, with unit `e_n`.
2. *Galois symmetry (Thm 5, §5).* An automorphism `u` of `G` commuting with `x ↦ n x` (for `ℚ/ℤ`,
   multiplication by a unit of `Ẑ`, i.e. an element of `Gal(ℚ^cycl/ℚ)`) fixes `e_n` and carries
   `ρ_n(γ)` to `ρ_n(u γ)` (`mapDomain_avgProj`, `mapDomain_rho`). This is the symmetry that the
   low-temperature KMS states break.
3. *One prime is one Gibbs factor (Prop. 8 (a)).* The unique KMS_β state on the Toeplitz factor
   of a prime `p` has eigenvalue list `(1 − v) v^j`, `v = p^{−β}`. Its moments
   `Σ_j (1 − v) v^j (v^j)^m` are the formal series `(1 − v)/(1 − v^{m+1}) = 1/[m+1]_v`
   (`gibbsMoment_mul`). This is the same rational function as Woronowicz's Haar moment of
   `O_q(SU(2))`, `h((βγ)^m) = (−q)^m (1 − q²)/(1 − q^{2(m+1)})`
   (`QOU.AlgebraicSubstrate.OqSU2.haarMoment_eq`), at `v = q²`.

Nothing here uses `ℝ`, limits or a measured value. The partition function `ζ(β)` of the paper is
the normaliser `Tr(e^{−βH})`, `H e_k = (log k) e_k`; it enters as a normaliser only and carries no
information about the zeros of `ζ`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.BostConnes

open AddMonoidAlgebra

section Averaging

variable {G : Type*} [AddCommGroup G]

/-- The averaging idempotent `e_K = (1/|K|) Σ_{κ ∈ K} e(κ)` of a finite set `K ⊆ G`. -/
noncomputable def avgProj (K : Finset G) : AddMonoidAlgebra ℚ G :=
  ((K.card : ℚ)⁻¹) • ∑ κ ∈ K, single κ (1 : ℚ)

/-- Translating by an element of a finite subgroup permutes it, so `e(κ) e_K = e_K`. -/
theorem single_mul_avgProj_of_mem (K : Finset G) (hadd : ∀ a ∈ K, ∀ b ∈ K, a + b ∈ K)
    (hneg : ∀ a ∈ K, -a ∈ K) {κ : G} (hκ : κ ∈ K) :
    single κ (1 : ℚ) * avgProj K = avgProj K := by
  unfold avgProj
  rw [mul_smul_comm, Finset.mul_sum]
  congr 1
  simp_rw [single_mul_single, one_mul]
  refine Finset.sum_nbij' (fun a => κ + a) (fun a => -κ + a) ?_ ?_ ?_ ?_ ?_
  · intro a ha; exact hadd _ hκ _ ha
  · intro a ha; exact hadd _ (hneg _ hκ) _ ha
  · intro a _; simp
  · intro a _; simp
  · intro a _; rfl

/-- `e_K` is an idempotent (for a nonempty finite subgroup): it is `μ_n μ_n*`. -/
theorem avgProj_mul_self (K : Finset G) (hadd : ∀ a ∈ K, ∀ b ∈ K, a + b ∈ K)
    (hneg : ∀ a ∈ K, -a ∈ K) (hne : K.Nonempty) :
    avgProj K * avgProj K = avgProj K := by
  nth_rewrite 1 [avgProj]
  rw [smul_mul_assoc, Finset.sum_mul]
  rw [Finset.sum_congr rfl fun κ hκ => single_mul_avgProj_of_mem K hadd hneg hκ,
    Finset.sum_const]
  have hc : (K.card : ℚ) ≠ 0 := by exact_mod_cast hne.card_pos.ne'
  rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hc, one_smul]

variable (n : ℕ) (s : G → G) (K : Finset G)

/-- `ρ_n(γ) = e(s γ) · e_n = (1/|K_n|) Σ_{nδ = γ} e(δ)`, for a section `s` of `x ↦ n x`. -/
noncomputable def rho (γ : G) : AddMonoidAlgebra ℚ G := single (s γ) (1 : ℚ) * avgProj K

/-- **Relation (f) is multiplicative.** If `s` is a section of `x ↦ n x` and `K` is the kernel
`{κ | n κ = 0}`, then `ρ_n(γ) ρ_n(γ') = ρ_n(γ + γ')`. -/
theorem rho_mul (hs : ∀ γ, n • s γ = γ) (hK : ∀ κ, κ ∈ K ↔ n • κ = 0) (hne : K.Nonempty)
    (γ γ' : G) : rho s K γ * rho s K γ' = rho s K (γ + γ') := by
  have hadd : ∀ a ∈ K, ∀ b ∈ K, a + b ∈ K := by
    intro a ha b hb; rw [hK] at *; rw [smul_add, ha, hb, add_zero]
  have hneg : ∀ a ∈ K, -a ∈ K := by
    intro a ha; rw [hK] at *; rw [smul_neg, ha, neg_zero]
  have hdiff : s γ + s γ' - s (γ + γ') ∈ K := by
    rw [hK, smul_sub, smul_add, hs, hs, hs, sub_self]
  unfold rho
  calc single (s γ) (1 : ℚ) * avgProj K * (single (s γ') 1 * avgProj K)
      = single (s γ + s γ') (1 : ℚ) * (avgProj K * avgProj K) := by
        rw [show single (s γ + s γ') (1 : ℚ) = single (s γ) 1 * single (s γ') 1 by
          rw [single_mul_single, one_mul]]
        ring
    _ = single (s (γ + γ') + (s γ + s γ' - s (γ + γ'))) (1 : ℚ) * avgProj K := by
        rw [avgProj_mul_self K hadd hneg hne, add_sub_cancel]
    _ = single (s (γ + γ')) (1 : ℚ) * avgProj K := by
        rw [show single (s (γ + γ') + (s γ + s γ' - s (γ + γ'))) (1 : ℚ) =
            single (s (γ + γ')) 1 * single (s γ + s γ' - s (γ + γ')) 1 by
              rw [single_mul_single, one_mul],
          mul_assoc, single_mul_avgProj_of_mem K hadd hneg hdiff]

/-- **Galois symmetry fixes `e_n`.** An additive automorphism `u` preserving `K` fixes `e_K`. -/
theorem mapDomain_avgProj (u : G ≃+ G) (hu : ∀ κ, κ ∈ K ↔ u κ ∈ K) :
    (mapDomainAlgHom ℚ ℚ u) (avgProj K) = avgProj K := by
  unfold avgProj
  rw [map_smul, map_sum]
  congr 1
  simp only [mapDomainAlgHom_apply, Finsupp.mapDomain_single]
  refine Finset.sum_nbij' (fun a => u a) (fun a => u.symm a) ?_ ?_ ?_ ?_ ?_
  · intro a ha; exact (hu a).mp ha
  · intro a ha; rw [hu]; simpa using ha
  · intro a _; simp
  · intro a _; simp
  · intro a _; rfl

/-- **Galois equivariance of `ρ_n`.** If `u` commutes with `x ↦ n x`, then `u(ρ_n(γ)) = ρ_n(u γ)`. -/
theorem mapDomain_rho (hs : ∀ γ, n • s γ = γ) (hK : ∀ κ, κ ∈ K ↔ n • κ = 0)
    (u : G ≃+ G) (γ : G) :
    (mapDomainAlgHom ℚ ℚ u) (rho s K γ) = rho s K (u γ) := by
  have hadd : ∀ a ∈ K, ∀ b ∈ K, a + b ∈ K := by
    intro a ha b hb; rw [hK] at *; rw [smul_add, ha, hb, add_zero]
  have hneg : ∀ a ∈ K, -a ∈ K := by
    intro a ha; rw [hK] at *; rw [smul_neg, ha, neg_zero]
  have hu : ∀ κ, κ ∈ K ↔ u κ ∈ K := by
    intro κ; rw [hK, hK, ← map_nsmul]; exact ⟨fun h => by rw [h, map_zero],
      fun h => u.injective (by rw [h, map_zero])⟩
  have hdiff : u (s γ) - s (u γ) ∈ K := by
    rw [hK, smul_sub, ← map_nsmul, hs, hs, sub_self]
  unfold rho
  rw [map_mul, mapDomain_avgProj K u hu]
  simp only [mapDomainAlgHom_apply, Finsupp.mapDomain_single]
  change single (u (s γ)) (1 : ℚ) * avgProj K = _
  rw [show single (u (s γ)) (1 : ℚ) = single (s (u γ)) 1 * single (u (s γ) - s (u γ)) 1 by
      rw [single_mul_single, one_mul, add_sub_cancel],
    mul_assoc, single_mul_avgProj_of_mem K hadd hneg hdiff]

end Averaging

section Gibbs

open PowerSeries

variable (R : Type*) [CommRing R]

/-- The moment series `Σ_j (1 − v) v^j (v^j)^m = (1 − v) Σ_j v^{j(m+1)}` of the one-prime
Gibbs weights `(1 − v) v^j` (Bost–Connes Prop. 8 (a), `v = p^{−β}`). -/
noncomputable def gibbsMoment (m : ℕ) : R⟦X⟧ :=
  (1 - X) * PowerSeries.mk fun j => if (m + 1) ∣ j then (1 : R) else 0

/-- `Σ_j v^{j(m+1)}` inverts `1 − v^{m+1}`. -/
theorem one_sub_X_pow_mul_mk (m : ℕ) :
    (1 - X ^ (m + 1)) * (PowerSeries.mk fun j => if (m + 1) ∣ j then (1 : R) else 0) = 1 := by
  ext j
  simp only [sub_mul, one_mul, map_sub, coeff_mk, coeff_one, coeff_X_pow_mul']
  by_cases hj : m + 1 ≤ j
  · have key : (m + 1) ∣ j - (m + 1) ↔ (m + 1) ∣ j := by
      rw [Nat.dvd_sub_self_right]; constructor
      · rintro (h | h)
        · exact h
        · rw [show j = m + 1 by omega]
      · exact Or.inl
    rw [if_neg (by omega : j ≠ 0)]
    by_cases hd : (m + 1) ∣ j
    · simp [hd, key.mpr hd, hj]
    · have hd' : ¬ (m + 1) ∣ j - (m + 1) := fun h => hd (key.mp h)
      rw [if_neg hd, if_pos hj, if_neg hd']; simp
  · rw [if_neg hj, sub_zero]
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · simp
    · have hnd : ¬ (m + 1) ∣ j := fun h => hj (Nat.le_of_dvd hj0 h)
      rw [if_neg hnd, if_neg hj0.ne']

/-- **Gibbs moment = `1/[m+1]_v`.** `[m+1]_v · (1 − v) Σ_j v^{j(m+1)} = 1`, i.e. the KMS moment
of one Bost–Connes prime factor is the rational function `(1 − v)/(1 − v^{m+1})`, the Haar moment
`h((βγ)^m)/(−q)^m` of `O_q(SU(2))` at `v = q²`. -/
theorem gibbsMoment_mul (m : ℕ) :
    (∑ i ∈ Finset.range (m + 1), (X : R⟦X⟧) ^ i) * gibbsMoment R m = 1 := by
  rw [gibbsMoment, ← mul_assoc, mul_comm (∑ i ∈ _, _), mul_neg_geom_sum,
    one_sub_X_pow_mul_mk]

end Gibbs

end QOU.MathlibExt.BostConnes
