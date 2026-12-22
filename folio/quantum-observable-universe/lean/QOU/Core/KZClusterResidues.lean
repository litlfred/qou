import QOU.Core.KZLocalMonodromyAlgebra

/-!
# QOU.Core.KZClusterResidues — cluster residues and their exchange symmetry

Step 2a of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

The spin-`j` KZ system on `n` points embeds in the spin-½ system on `n · bl` strands
(`bl = 2j` strands per point), restricted to the symmetric corner (the Jones–Wenzl corner; the
classical symmetriser at `q = 1`). The Casimir is additive, `(Δ ⊗ Δ)Ω`, so the residue between
points `A` and `B` is the **cluster residue** `Ω_AB = Σ_{i, j < bl} (ρ(s_{(A,i),(B,j)}) − c)`, a sum of
strand residues. It subtracts `c` once per strand pair, `bl² c` in all: `c = ½` is the `𝔰𝔩₂`
Casimir `P − ½` per pair, `c = 0` the `𝔤𝔩₂` one. The restriction to the symmetric corner is not
proved here. These residues are not of the form
`ρ'(s_AB) − c'` for a representation `ρ'` of `S_n`, so the local-monodromy chain of
`KZHolonomy.LocalMonodromy` (built for `resid ρ c`) does not apply to them as it stands.

What that chain uses about the residues is only their **exchange symmetry** under one
involution `P`. This file proves that symmetry for cluster residues, with `P` the swap of the
first two clusters (`cableSwap`), and restates the coefficient symmetry for any residue family
with that symmetry.

* `clus ρ c A B`: the cluster residue; `clus_comm`: it is symmetric in `A, B`.
* `Pc ρ = ρ(cableSwap 0 1)`, an involution (`Pc_sq`); `conj_clus`: conjugation by it moves cluster
  residues by the swap of clusters `0, 1`; so `Pc Ω₀₁ Pc = Ω₀₁` and `Pc Ω₀ₖ Pc = Ω₁ₖ`.
* `McOf Ω κ b`: the KZ coefficient series near the collision `z₀ = z₁` for an arbitrary residue
  family `Ω`, the same formula as `McGen`; `McOf_sym`: any `Ω` and involution `P` with
  `P Ω₀₁ P = Ω₀₁`, `P Ω₀ₖ P = Ω₁ₖ`, `P Ω₁ₖ P = Ω₀ₖ` give `Mₙ = (−1)ⁿ P Mₙ P`; `McOf_resid`: on
  `resid ρ c` it is `McGen`; `McOf_clus_sym`: cluster residues qualify.

With `formalSol_sym` (already general in `P`), the formal solution of the cluster system has the
same exchange symmetry. The analytic steps (convergence, monodromy relation) are not yet
restated for general residues.

Base ring: `A` any ring that is an algebra over a commutative ring `K`. No analysis, no
measured values.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §2.2 (fusion to higher spin).
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.Cluster

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-! ## Cluster residues -/

section Clusters

variable {m bl : ℕ} (ρ : Equiv.Perm (Fin (m + 2) × Fin bl) →* A) (c : K)

/-- The residue `ρ(s_xy) − c` between two strands. -/
def sres (x y : Fin (m + 2) × Fin bl) : A := ρ (Equiv.swap x y) - algebraMap K A c

/-- **The cluster residue** between clusters `A` and `B`: the sum of the strand residues. -/
def clus (P Q : Fin (m + 2)) : A := ∑ i : Fin bl, ∑ j : Fin bl, sres ρ c (P, i) (Q, j)

theorem clus_comm (P Q : Fin (m + 2)) : clus ρ c P Q = clus ρ c Q P := by
  unfold clus sres
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [Equiv.swap_comm]

/-- The permutation swapping clusters `P` and `Q`, strand by strand. -/
def cableSwap (P Q : Fin (m + 2)) : Equiv.Perm (Fin (m + 2) × Fin bl) :=
  Equiv.prodCongr (Equiv.swap P Q) (Equiv.refl _)

theorem cableSwap_apply (P Q : Fin (m + 2)) (x : Fin (m + 2) × Fin bl) :
    cableSwap (bl := bl) P Q x = (Equiv.swap P Q x.1, x.2) := rfl

theorem cableSwap_mul_self (P Q : Fin (m + 2)) :
    cableSwap (bl := bl) P Q * cableSwap P Q = 1 := by
  ext x <;> simp [cableSwap_apply, Equiv.Perm.mul_apply]

/-- `Pc = ρ(cableSwap 0 1)`. -/
abbrev Pc : A := ρ (cableSwap 0 1)

theorem Pc_sq : Pc ρ * Pc ρ = 1 := by
  rw [Pc, ← map_mul, cableSwap_mul_self, map_one]

theorem conj_sres (x y : Fin (m + 2) × Fin bl) :
    Pc ρ * sres ρ c x y * Pc ρ = sres ρ c (cableSwap 0 1 x) (cableSwap 0 1 y) := by
  unfold sres
  have hinv : (cableSwap (bl := bl) (0 : Fin (m + 2)) 1)⁻¹ = cableSwap 0 1 :=
    inv_eq_of_mul_eq_one_right (cableSwap_mul_self 0 1)
  have hconj : Pc ρ * ρ (Equiv.swap x y) * Pc ρ =
      ρ (Equiv.swap (cableSwap 0 1 x) (cableSwap 0 1 y)) := by
    rw [Equiv.swap_apply_apply, Pc, ← map_mul, ← map_mul, hinv]
  rw [mul_sub, sub_mul, hconj, ← Algebra.commutes, mul_assoc, Pc_sq, mul_one]

/-- Conjugation by `Pc` moves cluster residues by the swap of clusters `0` and `1`. -/
theorem conj_clus (P Q : Fin (m + 2)) :
    Pc ρ * clus ρ c P Q * Pc ρ = clus ρ c (Equiv.swap 0 1 P) (Equiv.swap 0 1 Q) := by
  unfold clus
  simp only [Finset.mul_sum, Finset.sum_mul, conj_sres, cableSwap_apply]

theorem conj_clus01 : Pc ρ * clus ρ c 0 1 * Pc ρ = clus ρ c 0 1 := by
  rw [conj_clus, Equiv.swap_apply_left, Equiv.swap_apply_right, clus_comm]

theorem conj_clus0 (k : Fin m) :
    Pc ρ * clus ρ c 0 (LocalMonodromy.spec k) * Pc ρ = clus ρ c 1 (LocalMonodromy.spec k) := by
  rw [conj_clus, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne
    (LocalMonodromy.spec_ne_zero k) (LocalMonodromy.spec_ne_one k)]

theorem conj_clus1 (k : Fin m) :
    Pc ρ * clus ρ c 1 (LocalMonodromy.spec k) * Pc ρ = clus ρ c 0 (LocalMonodromy.spec k) := by
  rw [conj_clus, Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne
    (LocalMonodromy.spec_ne_zero k) (LocalMonodromy.spec_ne_one k)]

end Clusters

/-! ## The coefficient series for any residue family -/

section Series

variable {m : ℕ} (Ω : Fin (m + 2) → Fin (m + 2) → A)

/-- The coefficients of `M(u) = 2κ Ω₀₁ + 2κ Σ_k (u/(u+a_k) Ω₀ₖ + u/(u−a_k) Ω₁ₖ)`, with
`b k = a_k⁻¹`: the formula of `LocalMonodromy.McGen` for an arbitrary residue family. -/
def McOf (κ : K) (b : Fin m → K) : ℕ → A
  | 0 => (2 * κ) • Ω 0 1
  | n + 1 => ∑ k : Fin m, (2 * κ) •
      (((-1) ^ n * b k ^ (n + 1)) • Ω 0 (LocalMonodromy.spec k) -
        (b k ^ (n + 1)) • Ω 1 (LocalMonodromy.spec k))

/-- On the permutation residues `resid ρ c` the series is `McGen`. -/
theorem McOf_resid (ρ : Equiv.Perm (Fin (m + 2)) →* A) (c κ : K) (b : Fin m → K) (n : ℕ) :
    McOf (resid ρ c) κ b n = LocalMonodromy.McGen ρ c κ b n := by
  cases n <;> rfl

/-- **Exchange symmetry for any residue family with the swap symmetry.** -/
theorem McOf_sym (P : A) (h01 : P * Ω 0 1 * P = Ω 0 1)
    (h0 : ∀ k, P * Ω 0 (LocalMonodromy.spec k) * P = Ω 1 (LocalMonodromy.spec k))
    (h1 : ∀ k, P * Ω 1 (LocalMonodromy.spec k) * P = Ω 0 (LocalMonodromy.spec k))
    (κ : K) (b : Fin m → K) (n : ℕ) :
    ((-1 : K) ^ n) • (P * McOf Ω κ b n * P) = McOf Ω κ b n := by
  rcases n with _ | n
  · simp only [McOf, pow_zero, one_smul, mul_smul_comm, smul_mul_assoc, h01]
  · simp only [McOf, Finset.mul_sum, Finset.sum_mul, Finset.smul_sum, mul_smul_comm,
      smul_mul_assoc, mul_sub, sub_mul, h0, h1]
    refine Finset.sum_congr rfl fun k _ => ?_
    have h := LocalMonodromy.neg_one_pow_mul_self (K := K) n
    rw [pow_succ]
    generalize (-1 : K) ^ n = σ at h ⊢
    simp only [smul_sub, smul_smul]
    match_scalars <;> first
      | ring1
      | linear_combination (-(2 * κ * b k ^ (n + 1))) * h

/-- Cluster residues have the exchange symmetry, so their coefficient series does. -/
theorem McOf_clus_sym {bl : ℕ} (ρ : Equiv.Perm (Fin (m + 2) × Fin bl) →* A) (c κ : K)
    (b : Fin m → K) (n : ℕ) :
    ((-1 : K) ^ n) • (Pc ρ * McOf (clus ρ c) κ b n * Pc ρ) = McOf (clus ρ c) κ b n :=
  McOf_sym (clus ρ c) (Pc ρ) (conj_clus01 ρ c) (conj_clus0 ρ c) (conj_clus1 ρ c) κ b n

/-- Non-vacuity: three clusters (one spectator) of two strands over `ℚ`, trivial `ρ`, `c = 0`,
so every strand residue is `1` and `clus 0 1 = 4`. -/
example (κ : ℚ) (n : ℕ) :
    ((-1 : ℚ) ^ n) • (Pc (1 : Equiv.Perm (Fin 3 × Fin 2) →* ℚ) *
      McOf (clus (1 : Equiv.Perm (Fin 3 × Fin 2) →* ℚ) (0 : ℚ)) κ (fun _ => (1 / 5 : ℚ)) n *
      Pc (1 : Equiv.Perm (Fin 3 × Fin 2) →* ℚ)) =
      McOf (clus (1 : Equiv.Perm (Fin 3 × Fin 2) →* ℚ) (0 : ℚ)) κ (fun _ => (1 / 5 : ℚ)) n :=
  McOf_clus_sym _ _ _ _ n

example : clus (1 : Equiv.Perm (Fin 3 × Fin 2) →* ℚ) (0 : ℚ) 0 1 = 4 := by
  simp [clus, sres]; norm_num

end Series

end KZHolonomy.Cluster
