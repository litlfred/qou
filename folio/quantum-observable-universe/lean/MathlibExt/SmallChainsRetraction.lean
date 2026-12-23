import MathlibExt.SmallSingularChains

/-!
# Small chains are a deformation retract of all chains

Let `A` be an affine simplicial set and `V` a sieve on it such that every simplex satisfies the
Lebesgue condition for some `r` (`hV`; for singular simplices and a family of subsets whose
interiors cover the space, this is the Lebesgue number lemma). There are linear maps
`ρ : C_n(A) → C_n(A)` and `D : C_n(A) → C_{n+1}(A)` such that

* `ρ` takes values in the `V`-small chains (`ρ_mem`) and is a chain map (`sbd_ρ`);
* `ρ` is the identity, and `D` is zero, on `V`-small chains (`ρ_of_mem`, `D_of_mem`);
* `y - ρ y = ∂ D y + D ∂ y` (`sub_ρ`).

So the inclusion of `V`-small chains is a chain homotopy equivalence with inverse `ρ`. This is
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

universe u

variable {k : Type*} [CommRing k] {A : AffineSimplicial.{u}} {V : Sieve A}
  (hV : ∀ {n : ℕ} (σ : A.S n), ∃ r, Leb V σ r)

/-- The least `r` with the Lebesgue condition. -/
def mσ (V : Sieve A) {n : ℕ} (σ : A.S n) : ℕ := sInf {r | Leb V σ r}

include hV in
theorem leb_mσ {n : ℕ} (σ : A.S n) : Leb V σ (mσ V σ) := Nat.sInf_mem (hV σ)

theorem mσ_le {n r : ℕ} {σ : A.S n} (h : Leb V σ r) : mσ V σ ≤ r := Nat.sInf_le h

include hV in
theorem mσ_face_le {n : ℕ} (σ : A.S (n + 1)) (i : Fin (n + 2)) :
    mσ V (A.act (fv n i) σ) ≤ mσ V σ :=
  mσ_le ((leb_mσ hV σ).face i)

theorem mσ_of_small {n : ℕ} {σ : A.S n} (h : V.P σ) : mσ V σ = 0 :=
  Nat.le_zero.1 (mσ_le (Leb.of_small h))

variable (V) in
/-- `D σ = Σ_{i < m(σ)} T S^i σ`. -/
def D (n : ℕ) : SC A k n →ₗ[k] SC A k (n + 1) :=
  linearCombination k fun σ => ∑ i ∈ Finset.range (mσ V σ), sT n (((sS n) ^ i) (single σ 1))

theorem D_single (n : ℕ) (σ : A.S n) :
    D V n (single σ (1 : k)) = ∑ i ∈ Finset.range (mσ V σ), sT n (((sS n) ^ i) (single σ 1)) := by
  simp [D]

/-- `D_m = Σ_{i < m} T S^i` for a fixed `m`. -/
def Dm (m n : ℕ) : SC A k n →ₗ[k] SC A k (n + 1) := ∑ i ∈ Finset.range m, sT n ∘ₗ (sS n) ^ i

theorem sbd_sS_pow (n i : ℕ) (y : SC A k (n + 1)) :
    sbd n (((sS (n + 1)) ^ i) y) = ((sS n) ^ i) (sbd n y) := by
  induction i with
  | zero => simp
  | succ i ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, sbd_sS, ih]

/-- `∂ D_m + D_m ∂ = 1 - S^m` in positive degree. -/
theorem sbd_Dm_add (m n : ℕ) (y : SC A k (n + 1)) :
    sbd (n + 1) (Dm m (n + 1) y) + Dm m n (sbd n y) = y - ((sS (n + 1)) ^ m) y := by
  simp only [Dm, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply, map_sum,
    ← Finset.sum_add_distrib, ← sbd_sS_pow, sbd_sT_add_sT_sbd]
  have h : ∀ x : ℕ, sS (n + 1) (((sS (n + 1)) ^ x) y) = ((sS (k := k) (A := A) (n + 1)) ^ (x + 1)) y :=
    fun x => by rw [pow_succ', Module.End.mul_apply]
  simp only [h]
  rw [Finset.sum_range_sub' (fun i => ((sS (n + 1)) ^ i) y) m]
  simp

/-- `∂ D_m = 1 - S^m` in degree `0`. -/
theorem sbd_Dm_zero (m : ℕ) (y : SC A k 0) : sbd 0 (Dm m 0 y) = y - ((sS 0) ^ m) y := by
  simp only [Dm, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply, map_sum,
    sbd_sT_zero]
  have h : ∀ x : ℕ, sS 0 (((sS 0) ^ x) y) = ((sS (k := k) (A := A) 0) ^ (x + 1)) y :=
    fun x => by rw [pow_succ', Module.End.mul_apply]
  simp only [h]
  rw [Finset.sum_range_sub' (fun i => ((sS 0) ^ i) y) m]
  simp

theorem D_single_eq_Dm (n : ℕ) (σ : A.S n) :
    D V n (single σ (1 : k)) = Dm (mσ V σ) n (single σ 1) := by
  simp [D_single, Dm, LinearMap.coeFn_sum, Finset.sum_apply]

variable (V) in
/-- The retraction onto small chains: `ρ = 1 - ∂D - D∂`. -/
def ρ : ∀ n : ℕ, SC A k n →ₗ[k] SC A k n
  | 0 => LinearMap.id - sbd 0 ∘ₗ D V 0
  | n + 1 => LinearMap.id - sbd (n + 1) ∘ₗ D V (n + 1) - D V n ∘ₗ sbd n

theorem ρ_zero_apply (y : SC A k 0) : ρ V 0 y = y - sbd 0 (D V 0 y) := rfl

theorem ρ_succ_apply (n : ℕ) (y : SC A k (n + 1)) :
    ρ V (n + 1) y = y - sbd (n + 1) (D V (n + 1) y) - D V n (sbd n y) := rfl

/-- `y - ρ y = ∂ D y + D ∂ y`. -/
theorem sub_ρ (n : ℕ) (y : SC A k (n + 1)) :
    y - ρ V (n + 1) y = sbd (n + 1) (D V (n + 1) y) + D V n (sbd n y) := by
  rw [ρ_succ_apply]; abel

theorem sub_ρ_zero (y : SC A k 0) : y - ρ V 0 y = sbd 0 (D V 0 y) := by
  rw [ρ_zero_apply]; abel

/-- `ρ` is a chain map. -/
theorem sbd_ρ (n : ℕ) (y : SC A k (n + 1)) : sbd n (ρ V (n + 1) y) = ρ V n (sbd n y) := by
  rcases n with _ | n
  · rw [ρ_succ_apply, ρ_zero_apply, map_sub, map_sub, sbd_sbd, sub_zero]
  · rw [ρ_succ_apply, ρ_succ_apply, map_sub, map_sub, sbd_sbd, sbd_sbd, map_zero, sub_zero,
      sub_zero]

/-- On small chains, `D = 0`. -/
theorem D_of_mem {n : ℕ} {y : SC A k n} (hy : y ∈ Csm V k n) : D V n y = 0 := by
  have : D V n y ∈ (⊥ : Submodule k (SC A k (n + 1))) :=
    map_mem_Csm _ (fun σ hσ => by rw [D_single, mσ_of_small hσ]; simp) hy
  simpa using this

/-- On small chains, `ρ` is the identity. -/
theorem ρ_of_mem {n : ℕ} {y : SC A k n} (hy : y ∈ Csm V k n) : ρ V n y = y := by
  rcases n with _ | n
  · rw [ρ_zero_apply, D_of_mem hy, map_zero, sub_zero]
  · rw [ρ_succ_apply, D_of_mem hy, D_of_mem (sbd_mem_Csm hy), map_zero, sub_zero, sub_zero]

include hV in
/-- `S^{m(σ)} σ` is small. -/
theorem sS_pow_mσ_mem {n : ℕ} (σ : A.S n) : ((sS (k := k) n) ^ mσ V σ) (single σ 1) ∈ Csm V k n :=
  sS_pow_mem (leb_mσ hV σ)

include hV in
theorem Dm_sub_D_mem {n : ℕ} {m : ℕ} (σ : A.S n) (hm : mσ V σ ≤ m) :
    Dm m n (single σ (1 : k)) - D V n (single σ 1) ∈ Csm V k (n + 1) := by
  rw [D_single_eq_Dm]
  simp only [Dm, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.comp_apply]
  rw [← Finset.sum_range_add_sum_Ico _ hm, add_sub_cancel_left]
  refine Submodule.sum_mem _ fun i hi => sT_mem_Csm ?_
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (Finset.mem_Ico.1 hi).1
  rw [add_comm, pow_add, Module.End.mul_apply]
  exact sS_pow_mem_Csm j (sS_pow_mσ_mem hV σ)

include hV in
/-- `ρ` takes values in the small chains. -/
theorem ρ_mem (n : ℕ) (y : SC A k n) : ρ V n y ∈ Csm V k n := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | single σ c =>
    rw [← smul_single_one, map_smul]
    refine Submodule.smul_mem _ c ?_
    rcases n with _ | n
    · rw [ρ_zero_apply, D_single_eq_Dm, sbd_Dm_zero, sub_sub_cancel]
      exact sS_pow_mσ_mem hV σ
    · have h := sbd_Dm_add (k := k) (mσ V σ) n (single σ 1)
      have e : ρ V (n + 1) (single σ (1 : k)) = ((sS (n + 1)) ^ mσ V σ) (single σ 1) +
          (Dm (mσ V σ) n (sbd n (single σ 1)) - D V n (sbd n (single σ 1))) := by
        rw [ρ_succ_apply, D_single_eq_Dm, eq_sub_of_add_eq h]; abel
      rw [e]
      refine Submodule.add_mem _ (sS_pow_mσ_mem hV σ) ?_
      rw [← LinearMap.sub_apply, sbd_single, map_sum]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [map_smul, LinearMap.sub_apply]
      exact Submodule.smul_mem _ _ (Dm_sub_D_mem hV _ (mσ_face_le hV σ i))

end MathlibExt.SmallChainsRetraction

end
