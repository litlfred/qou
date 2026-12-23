import QOU.Transcendental.MathlibExt.SmallSingularChains

/-!
# Small singular chains are a deformation retract of all singular chains

Let `U` be a family of subsets of `X` whose interiors cover `X`. There are linear maps
`ρ : C_n(X) → C_n(X)` and `D : C_n(X) → C_{n+1}(X)` on singular chains such that

* `ρ` takes values in the `U`-small chains (`ρ_mem`) and is a chain map (`sbd_ρ`);
* `ρ` is the identity, and `D` is zero, on `U`-small chains (`ρ_of_mem`, `D_of_mem`);
* `y - ρ y = ∂ D y + D ∂ y` (`sub_ρ`).

So the inclusion of `U`-small chains is a chain homotopy equivalence with inverse `ρ`. This is
Hatcher, *Algebraic Topology*, Prop. 2.21, step (4).

**Why.** Let `m(σ)` be the least `r` for which `σ` satisfies the Lebesgue condition, so that
`S^{m(σ)} σ` is small, `m` is `0` on small simplices and does not grow on faces. Put
`D σ = Σ_{i < m(σ)} T S^i σ` and `ρ = 1 - ∂D - D∂`. With `m` fixed, `D_m = Σ_{i<m} T S^i` satisfies
`∂ D_m + D_m ∂ = 1 - S^m`, so `ρ σ = S^{m(σ)} σ + Σ_j ± (D_{m(σ)} - D_{m(σ_j)}) σ_j`, and each
`(D_{m(σ)} - D_{m(σ_j)}) σ_j = Σ_{m(σ_j) ≤ i < m(σ)} T S^i σ_j` is small because `S^{m(σ_j)} σ_j` is.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SmallChainsRetraction

open Finsupp Set MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains

variable {k : Type*} [CommRing k] {X : Type*} [TopologicalSpace X] {ι : Type*} {U : ι → Set X}
  (hU : ∀ x, ∃ α, U α ∈ nhds x)

/-- The least `r` with the Lebesgue condition. -/
def mσ (U : ι → Set X) {n : ℕ} (σ : Sing X n) : ℕ := sInf {r | Leb U σ r}

include hU in
theorem leb_mσ {n : ℕ} (σ : Sing X n) : Leb U σ (mσ U σ) := Nat.sInf_mem (exists_leb hU σ)

theorem mσ_le {n r : ℕ} {σ : Sing X n} (h : Leb U σ r) : mσ U σ ≤ r := Nat.sInf_le h

include hU in
theorem mσ_face_le {n : ℕ} (σ : Sing X (n + 1)) (i : Fin (n + 2)) :
    mσ U (σ.comp (faceMap n i)) ≤ mσ U σ :=
  mσ_le ((leb_mσ hU σ).face i)

theorem mσ_of_small {n : ℕ} {σ : Sing X n} (h : IsSmall U σ) : mσ U σ = 0 :=
  Nat.le_zero.1 (mσ_le (Leb.of_small h))

variable (U) in
/-- `D σ = Σ_{i < m(σ)} T S^i σ`. -/
def D (n : ℕ) : SC k X n →ₗ[k] SC k X (n + 1) :=
  linearCombination k fun σ => ∑ i ∈ Finset.range (mσ U σ), sT n (((sS n) ^ i) (single σ 1))

theorem D_single (n : ℕ) (σ : Sing X n) :
    D U n (single σ (1 : k)) = ∑ i ∈ Finset.range (mσ U σ), sT n (((sS n) ^ i) (single σ 1)) := by
  simp [D]

/-- `D_m = Σ_{i < m} T S^i` for a fixed `m`. -/
def Dm (m n : ℕ) : SC k X n →ₗ[k] SC k X (n + 1) := ∑ i ∈ Finset.range m, sT n ∘ₗ (sS n) ^ i

theorem sbd_sS_pow (n i : ℕ) (y : SC k X (n + 1)) :
    sbd n (((sS (n + 1)) ^ i) y) = ((sS n) ^ i) (sbd n y) := by
  induction i with
  | zero => simp
  | succ i ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, sbd_sS, ih]

/-- `∂ D_m + D_m ∂ = 1 - S^m` in positive degree. -/
theorem sbd_Dm_add (m n : ℕ) (y : SC k X (n + 1)) :
    sbd (n + 1) (Dm m (n + 1) y) + Dm m n (sbd n y) = y - ((sS (n + 1)) ^ m) y := by
  simp only [Dm, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply, map_sum,
    ← Finset.sum_add_distrib, ← sbd_sS_pow, sbd_sT_add_sT_sbd]
  have h : ∀ x : ℕ, sS (n + 1) (((sS (n + 1)) ^ x) y) = ((sS (k := k) (X := X) (n + 1)) ^ (x + 1)) y :=
    fun x => by rw [pow_succ', Module.End.mul_apply]
  simp only [h]
  rw [Finset.sum_range_sub' (fun i => ((sS (n + 1)) ^ i) y) m]
  simp

/-- `∂ D_m = 1 - S^m` in degree `0`. -/
theorem sbd_Dm_zero (m : ℕ) (y : SC k X 0) : sbd 0 (Dm m 0 y) = y - ((sS 0) ^ m) y := by
  simp only [Dm, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply, map_sum,
    sbd_sT_zero]
  have h : ∀ x : ℕ, sS 0 (((sS 0) ^ x) y) = ((sS (k := k) (X := X) 0) ^ (x + 1)) y :=
    fun x => by rw [pow_succ', Module.End.mul_apply]
  simp only [h]
  rw [Finset.sum_range_sub' (fun i => ((sS 0) ^ i) y) m]
  simp

theorem D_single_eq_Dm (n : ℕ) (σ : Sing X n) :
    D U n (single σ (1 : k)) = Dm (mσ U σ) n (single σ 1) := by
  simp [D_single, Dm, LinearMap.coeFn_sum, Finset.sum_apply]

variable (U) in
/-- The retraction onto small chains: `ρ = 1 - ∂D - D∂`. -/
def ρ : ∀ n : ℕ, SC k X n →ₗ[k] SC k X n
  | 0 => LinearMap.id - sbd 0 ∘ₗ D U 0
  | n + 1 => LinearMap.id - sbd (n + 1) ∘ₗ D U (n + 1) - D U n ∘ₗ sbd n

theorem ρ_zero_apply (y : SC k X 0) : ρ U 0 y = y - sbd 0 (D U 0 y) := rfl

theorem ρ_succ_apply (n : ℕ) (y : SC k X (n + 1)) :
    ρ U (n + 1) y = y - sbd (n + 1) (D U (n + 1) y) - D U n (sbd n y) := rfl

/-- `y - ρ y = ∂ D y + D ∂ y`. -/
theorem sub_ρ (n : ℕ) (y : SC k X (n + 1)) :
    y - ρ U (n + 1) y = sbd (n + 1) (D U (n + 1) y) + D U n (sbd n y) := by
  rw [ρ_succ_apply]; abel

theorem sub_ρ_zero (y : SC k X 0) : y - ρ U 0 y = sbd 0 (D U 0 y) := by
  rw [ρ_zero_apply]; abel

/-- `ρ` is a chain map. -/
theorem sbd_ρ (n : ℕ) (y : SC k X (n + 1)) : sbd n (ρ U (n + 1) y) = ρ U n (sbd n y) := by
  rcases n with _ | n
  · rw [ρ_succ_apply, ρ_zero_apply, map_sub, map_sub, sbd_sbd, sub_zero]
  · rw [ρ_succ_apply, ρ_succ_apply, map_sub, map_sub, sbd_sbd, sbd_sbd, map_zero, sub_zero,
      sub_zero]

/-- On small chains, `D = 0`. -/
theorem D_of_mem {n : ℕ} {y : SC k X n} (hy : y ∈ Csm U k n) : D U n y = 0 := by
  have : D U n y ∈ (⊥ : Submodule k (SC k X (n + 1))) :=
    map_mem_Csm _ (fun σ hσ => by rw [D_single, mσ_of_small hσ]; simp) hy
  simpa using this

/-- On small chains, `ρ` is the identity. -/
theorem ρ_of_mem {n : ℕ} {y : SC k X n} (hy : y ∈ Csm U k n) : ρ U n y = y := by
  rcases n with _ | n
  · rw [ρ_zero_apply, D_of_mem hy, map_zero, sub_zero]
  · rw [ρ_succ_apply, D_of_mem hy, D_of_mem (sbd_mem_Csm hy), map_zero, sub_zero, sub_zero]

include hU in
/-- `S^{m(σ)} σ` is small. -/
theorem sS_pow_mσ_mem {n : ℕ} (σ : Sing X n) : ((sS (k := k) n) ^ mσ U σ) (single σ 1) ∈ Csm U k n :=
  sS_pow_mem (leb_mσ hU σ)

include hU in
theorem Dm_sub_D_mem {n : ℕ} {m : ℕ} (σ : Sing X n) (hm : mσ U σ ≤ m) :
    Dm m n (single σ (1 : k)) - D U n (single σ 1) ∈ Csm U k (n + 1) := by
  rw [D_single_eq_Dm]
  simp only [Dm, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply]
  rw [← Finset.sum_range_add_sum_Ico _ hm, add_sub_cancel_left]
  refine Submodule.sum_mem _ fun i hi => sT_mem_Csm ?_
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (Finset.mem_Ico.1 hi).1
  rw [add_comm, pow_add, Module.End.mul_apply]
  exact sS_pow_mem_Csm j (sS_pow_mσ_mem hU σ)

include hU in
/-- `ρ` takes values in the small chains. -/
theorem ρ_mem (n : ℕ) (y : SC k X n) : ρ U n y ∈ Csm U k n := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | single σ c =>
    rw [← smul_single_one, map_smul]
    refine Submodule.smul_mem _ c ?_
    rcases n with _ | n
    · rw [ρ_zero_apply, D_single_eq_Dm, sbd_Dm_zero, sub_sub_cancel]
      exact sS_pow_mσ_mem hU σ
    · have h := sbd_Dm_add (k := k) (mσ U σ) n (single σ 1)
      have e : ρ U (n + 1) (single σ (1 : k)) = ((sS (n + 1)) ^ mσ U σ) (single σ 1) +
          (Dm (mσ U σ) n (sbd n (single σ 1)) - D U n (sbd n (single σ 1))) := by
        rw [ρ_succ_apply, D_single_eq_Dm, eq_sub_of_add_eq h]; abel
      rw [e]
      refine Submodule.add_mem _ (sS_pow_mσ_mem hU σ) ?_
      rw [← LinearMap.sub_apply, sbd_single, map_sum]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [map_smul, LinearMap.sub_apply]
      exact Submodule.smul_mem _ _ (Dm_sub_D_mem hU _ (mσ_face_le hU σ i))

end MathlibExt.SmallChainsRetraction

end
