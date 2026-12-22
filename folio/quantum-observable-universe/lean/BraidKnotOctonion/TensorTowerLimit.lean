import BraidKnotOctonion.QuantumSl2NotRootOfUnity
import Mathlib.Algebra.Colimit.Module

/-!
# The tensor tower and its direct limit

`V = R^d` with a fixed vector `v₀`, and the maps `V^{⊗(i+1)} → V^{⊗(j+1)}`,
`x ↦ x ⊗ v₀ ⊗ ⋯ ⊗ v₀` (`towerMap`). Their direct limit is `towerLimit`.

* `rhoGL_heckeIncl_append`: one step intertwines `H_n(q)` with its restriction from
  `H_{n+1}(q)`, over any commutative ring with `q · qi = 1`.
* `append_injective`: over a domain with `v₀ ≠ 0` each step is injective.
* `append_not_cartan_equivariant`: with `d = 2`, `v₀ ≠ 0` and `q ≠ 1`, no step commutes with the
  Cartan element `K` of `U_q(sl₂)`; `eq_zero_of_cartan_fixed` is the reason, that `V` has no
  nonzero vector fixed by `K`.
* `iSup_map_block_eq_top`: `V = K²` over a field, `q ≠ 0` not a root of unity. The isotypic blocks
  `M_λ ⊗ S_λ` with `λ` of at most two rows, at all levels, span the limit.
  `exists_level_eq_sum_block`: each vector is a finite sum of block components from one level.

The span statement is over a field because the block decomposition is.

LaTeX label: `prop:knot-eigenbasis-spanning`
-/

namespace QOU.SchurWeyl.TensorTower

open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.QuantumGLRing (Tensor endOf endOf_apply braidEnd rhoGL rhoGL_σ cartanEnd
  cartanEnd_apply kSl2)

section Ring

variable {R : Type*} [CommRing R] {d : ℕ} (v₀ : Fin d → R)

/-- `x ↦ x ⊗ v₀`. -/
def append (m : ℕ) : Tensor R d (m + 1) →ₗ[R] Tensor R d (m + 2) where
  toFun x c := x (fun k => c k.castSucc) * v₀ (c (Fin.last _))
  map_add' x y := funext fun c => by simp [add_mul]
  map_smul' r x := funext fun c => by simp [mul_assoc]

theorem append_apply (m : ℕ) (x : Tensor R d (m + 1)) (c : Fin (m + 2) → Fin d) :
    append v₀ m x c = x (fun k => c k.castSucc) * v₀ (c (Fin.last _)) := rfl

theorem strandBraid_eq (q qi : R) {m : ℕ} (a : Fin m) (c b : Fin (m + 1) → Fin d) :
    strandBraid (d := d) q qi a c b
      = if (∀ k, k ≠ a.castSucc → k ≠ a.succ → c k = b k) then
          rCheckN (d := d) q qi (c a.castSucc, c a.succ) (b a.castSucc, b a.succ) else 0 := rfl

/-- `Ř_a` on the first `m + 1` strands does not see the last one. -/
theorem strandBraid_castSucc_snoc (q qi : R) {m : ℕ} (a : Fin m) (c : Fin (m + 2) → Fin d)
    (b : Fin (m + 1) → Fin d) (y : Fin d) :
    strandBraid (d := d) q qi a.castSucc c (Fin.snoc b y)
      = if y = c (Fin.last _) then strandBraid (d := d) q qi a (fun k => c k.castSucc) b
        else 0 := by
  have h1 : Fin.last (m + 1) ≠ a.castSucc.castSucc := (Fin.castSucc_lt_last _).ne'
  have h2 : Fin.last (m + 1) ≠ a.castSucc.succ := by
    rw [Fin.succ_castSucc]; exact (Fin.castSucc_lt_last _).ne'
  rw [strandBraid_eq, strandBraid_eq]
  by_cases hy : y = c (Fin.last _)
  · subst hy
    simp only [if_true, Fin.succ_castSucc, Fin.snoc_castSucc]
    refine if_congr ⟨fun h k hk hk' => ?_, fun h k hk hk' => ?_⟩ rfl rfl
    · have := h k.castSucc (by simpa using hk) (fun e => hk' (Fin.castSucc_injective _ e))
      simpa using this
    · induction k using Fin.lastCases with
      | last => simp
      | cast k => simpa using h k (by simpa using hk) fun e => hk' (by rw [e])
  · rw [if_neg hy, if_neg fun h => hy ?_]
    have := h (Fin.last _) h1 h2
    simpa using this.symm

/-- **One step of the tower intertwines the generators.** -/
theorem braidEnd_castSucc_append (q qi : R) {m : ℕ} (a : Fin m) (x : Tensor R d (m + 1)) :
    braidEnd (d := d) q qi a.castSucc (append v₀ m x) = append v₀ m (braidEnd q qi a x) := by
  funext c
  rw [append_apply, braidEnd, braidEnd, endOf_apply, endOf_apply,
    ← (Fin.snocEquiv fun _ : Fin (m + 2) => Fin d).sum_comp, Fintype.sum_prod_type,
    Finset.sum_mul, Finset.sum_eq_single (c (Fin.last _))]
  · refine Finset.sum_congr rfl fun b _ => ?_
    show strandBraid (d := d) q qi a.castSucc c (Fin.snoc b (c (Fin.last _)))
      * append v₀ m x (Fin.snoc b (c (Fin.last _))) = _
    rw [strandBraid_castSucc_snoc, if_pos rfl, append_apply]
    simp [mul_assoc]
  · intro y _ hy
    refine Finset.sum_eq_zero fun b _ => ?_
    show strandBraid (d := d) q qi a.castSucc c (Fin.snoc b y) * _ = 0
    rw [strandBraid_castSucc_snoc, if_neg hy, zero_mul]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- **`x ↦ x ⊗ v₀` intertwines `H_n(q)` with its restriction from `H_{n+1}(q)`.** -/
theorem rhoGL_heckeIncl_append (q qi : R) (hqi : q * qi = 1) (m : ℕ) (h : Hecke R q qi m)
    (x : Tensor R d (m + 1)) :
    rhoGL q qi hqi (m + 1) (heckeIncl R q qi m h) (append v₀ m x)
      = append v₀ m (rhoGL q qi hqi m h x) := by
  have hh : h ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top R q qi m]; trivial
  induction hh using Algebra.adjoin_induction generalizing x with
  | mem y hy =>
    obtain ⟨a, rfl⟩ := hy
    rw [heckeIncl_σ, rhoGL_σ, rhoGL_σ, braidEnd_castSucc_append]
  | algebraMap r => simp [Module.algebraMap_end_apply]
  | add y z _ _ hy hz => simp only [map_add, LinearMap.add_apply, hy, hz]
  | mul y z _ _ hy hz => simp only [map_mul, Module.End.mul_apply, hy, hz]

/-- Each step is injective when `v₀ ≠ 0`. -/
theorem append_injective [NoZeroDivisors R] (hv : v₀ ≠ 0) (m : ℕ) :
    Function.Injective (append v₀ m) := by
  obtain ⟨y, hy⟩ := Function.ne_iff.mp hv
  refine (injective_iff_map_eq_zero _).mpr fun x hx => funext fun b => ?_
  have h := congrFun hx (Fin.snoc b y)
  rw [append_apply] at h
  simp only [Fin.snoc_castSucc, Fin.snoc_last] at h
  exact (mul_eq_zero.mp h).resolve_right hy

/-- `V` has no nonzero vector fixed by `K`. -/
theorem eq_zero_of_cartan_fixed [NoZeroDivisors R] {q qi : R} (hqi : q * qi = 1) (h1 : q ≠ 1)
    {w : Fin 2 → R} (hw : ∀ y, kSl2 q qi y * w y = w y) : w = 0 := by
  have hk : ∀ y, kSl2 q qi y ≠ 1 := by
    intro y h
    apply h1
    unfold kSl2 at h
    split_ifs at h
    · exact h
    · rw [← hqi, h, mul_one]
  funext y
  have h2 : (kSl2 q qi y - 1) * w y = 0 := by rw [sub_mul, hw y, one_mul, sub_self]
  exact (mul_eq_zero.mp h2).resolve_left (sub_ne_zero.mpr (hk y))

/-- **No step is equivariant** for the Cartan element `K` of `U_q(sl₂)`. -/
theorem append_not_cartan_equivariant [NoZeroDivisors R] {q qi : R}
    (hqi : q * qi = 1) (h1 : q ≠ 1) {w : Fin 2 → R} (hw : w ≠ 0) (m : ℕ) :
    ¬ ∀ x, cartanEnd (kSl2 q qi) (append w m x) = append w m (cartanEnd (kSl2 q qi) x) := by
  intro h
  refine hw (eq_zero_of_cartan_fixed hqi h1 fun y => ?_)
  have hu : ∀ z, IsUnit (kSl2 q qi z) := fun z => by
    unfold kSl2
    split_ifs
    · exact ⟨⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩, rfl⟩
    · exact ⟨⟨qi, q, by rw [mul_comm]; exact hqi, hqi⟩, rfl⟩
  have h2 := congrFun (h fun _ => 1) (Fin.snoc (fun _ => 0) y)
  rw [cartanEnd_apply, append_apply, append_apply, cartanEnd_apply, Fin.prod_univ_castSucc] at h2
  simp only [Fin.snoc_castSucc, Fin.snoc_last, one_mul, mul_one, mul_assoc] at h2
  exact ((IsUnit.prod_univ_iff.mpr fun _ => hu 0).mul_right_inj).mp h2

/-- `x ↦ x ⊗ v₀ ⊗ ⋯ ⊗ v₀`, from `i + 1` factors to `j + 1`. -/
def towerMap (i j : ℕ) (h : i ≤ j) : Tensor R d (i + 1) →ₗ[R] Tensor R d (j + 1) :=
  Nat.leRec (motive := fun j _ => Tensor R d (i + 1) →ₗ[R] Tensor R d (j + 1))
    LinearMap.id (fun j _ f => (append v₀ j).comp f) h

@[simp] theorem towerMap_self (i : ℕ) : towerMap v₀ i i le_rfl = LinearMap.id :=
  Nat.leRec_self _ _

theorem towerMap_succ {i j : ℕ} (h : i ≤ j) :
    towerMap v₀ i (j + 1) (Nat.le_succ_of_le h) = (append v₀ j).comp (towerMap v₀ i j h) :=
  Nat.leRec_succ _ _ h

instance towerMap_directedSystem :
    DirectedSystem (fun m => Tensor R d (m + 1)) fun i j h => towerMap v₀ i j h where
  map_self i x := by simp
  map_map k j i hij hjk x := by
    induction k, hjk using Nat.le_induction with
    | base => simp
    | succ k hjk ih =>
      rw [towerMap_succ v₀ hjk, towerMap_succ v₀ (hij.trans hjk), LinearMap.comp_apply,
        LinearMap.comp_apply, ih]

/-- **The physical state space** `lim V^{⊗n}` along `x ↦ x ⊗ v₀`. -/
abbrev towerLimit : Type _ :=
  Module.DirectLimit (fun m => Tensor R d (m + 1)) fun i j h => towerMap v₀ i j h

/-- The canonical map `V^{⊗(m+1)} → lim`. -/
noncomputable abbrev toLimit (m : ℕ) : Tensor R d (m + 1) →ₗ[R] towerLimit v₀ :=
  Module.DirectLimit.of R ℕ (fun m => Tensor R d (m + 1)) (fun i j h => towerMap v₀ i j h) m

end Ring

section Span

open QOU.SchurWeyl.QuantumGL QOU.Mathlib

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (v₀ : Fin 2 → K)

/-- The isotypic block `M_λ ⊗ S_λ` of `V^{⊗(m+1)}`: the image of the `λ` component under the
decomposition `isotypicDecomp`. -/
noncomputable def block (m : ℕ) (lam : Nat.Partition (m + 1)) :
    Submodule K (Tensor K 2 (m + 1)) :=
  LinearMap.range ((isotypicDecomp 2 q hq hq2 m).toLinearMap.comp (LinearMap.single K _ lam))

/-- Every tensor is the sum of its components in the blocks with at most two rows. -/
theorem exists_eq_sum_block (m : ℕ) (x : Tensor K 2 (m + 1)) :
    ∃ y : Nat.Partition (m + 1) → Tensor K 2 (m + 1),
      (∀ lam, y lam ∈ block q hq hq2 m lam) ∧
      (∀ lam, 2 < (partitionShape lam).colLen 0 → y lam = 0) ∧ x = ∑ lam, y lam := by
  set f := (isotypicDecomp 2 q hq hq2 m).symm x with hf
  refine ⟨fun lam => isotypicDecomp 2 q hq hq2 m (LinearMap.single K _ lam (f lam)),
    fun lam => ⟨_, rfl⟩, fun lam hlam => ?_, ?_⟩
  · have hbot := ((quantum_schur_weyl_duality_sl2 q hq hq2 m).2.1 lam).mpr hlam
    have h0 : f lam = 0 := funext fun k =>
      Subtype.ext ((Submodule.eq_bot_iff _).mp hbot _ (f lam k).2)
    show isotypicDecomp 2 q hq hq2 m (LinearMap.single K _ lam (f lam)) = 0
    rw [h0, map_zero, map_zero]
  · show x = ∑ lam, isotypicDecomp 2 q hq hq2 m (LinearMap.single K _ lam (f lam))
    rw [← map_sum]
    have : ∑ lam, LinearMap.single K _ lam (f lam) = f := by
      simpa using Finset.univ_sum_single f
    rw [this, hf, LinearEquiv.apply_symm_apply]

/-- **Finite sums suffice.** Each vector of the limit comes from one level, and there it is a
finite sum of components in the blocks of at most two rows. -/
theorem exists_level_eq_sum_block (z : towerLimit v₀) :
    ∃ (m : ℕ) (y : Nat.Partition (m + 1) → Tensor K 2 (m + 1)),
      (∀ lam, y lam ∈ block q hq hq2 m lam) ∧
      (∀ lam, 2 < (partitionShape lam).colLen 0 → y lam = 0) ∧
      z = ∑ lam, toLimit v₀ m (y lam) := by
  obtain ⟨m, x, rfl⟩ := Module.DirectLimit.exists_of z
  obtain ⟨y, h1, h2, h3⟩ := exists_eq_sum_block q hq hq2 m x
  exact ⟨m, y, h1, h2, by rw [← map_sum, ← h3]⟩

/-- **The two-row blocks span the physical state space.** -/
theorem iSup_map_block_eq_top :
    ⨆ (m : ℕ) (lam : {lam : Nat.Partition (m + 1) // (partitionShape lam).colLen 0 ≤ 2}),
      (block q hq hq2 m lam.1).map (toLimit v₀ m) = ⊤ := by
  refine eq_top_iff.mpr fun z _ => ?_
  obtain ⟨m, y, h1, h2, rfl⟩ := exists_level_eq_sum_block q hq hq2 v₀ z
  refine Submodule.sum_mem _ fun lam _ => ?_
  rcases le_or_gt ((partitionShape lam).colLen 0) 2 with h | h
  · exact Submodule.mem_iSup_of_mem m (Submodule.mem_iSup_of_mem ⟨lam, h⟩ ⟨_, h1 lam, rfl⟩)
  · rw [h2 lam h, map_zero]; exact zero_mem _

/-- **The tensor tower.** `V = K²`, `q ≠ 0` not a root of unity, `v₀ ≠ 0`. (1) Each step
`x ↦ x ⊗ v₀` is injective, intertwines `H_n(q)` with its restriction from `H_{n+1}(q)`, and does
not commute with the Cartan element of `U_q(sl₂)`. (2) The blocks `M_λ ⊗ S_λ` with at most two
rows span the direct limit, and each vector is a finite sum of components from one level. -/
theorem tensor_tower_spans (hv : v₀ ≠ 0) :
    (∀ m, Function.Injective (append v₀ m) ∧
      (∀ (h : Hecke K q q⁻¹ m) (x : Tensor K 2 (m + 1)),
        rho 2 q hq (m + 1) (heckeIncl K q q⁻¹ m h) (append v₀ m x)
          = append v₀ m (rho 2 q hq m h x)) ∧
      ¬ ∀ x, cartanEnd (kSl2 q q⁻¹) (append v₀ m x)
          = append v₀ m (cartanEnd (kSl2 q q⁻¹) x)) ∧
    (⨆ (m : ℕ) (lam : {lam : Nat.Partition (m + 1) // (partitionShape lam).colLen 0 ≤ 2}),
      (block q hq hq2 m lam.1).map (toLimit v₀ m) = ⊤) ∧
    ∀ z : towerLimit v₀, ∃ (m : ℕ) (y : Nat.Partition (m + 1) → Tensor K 2 (m + 1)),
      (∀ lam, y lam ∈ block q hq hq2 m lam) ∧
      (∀ lam, 2 < (partitionShape lam).colLen 0 → y lam = 0) ∧
      z = ∑ lam, toLimit v₀ m (y lam) :=
  ⟨fun m => ⟨append_injective v₀ hv m,
      fun h x => rhoGL_heckeIncl_append v₀ q q⁻¹ (mul_inv_cancel₀ hq) m h x,
      append_not_cartan_equivariant (mul_inv_cancel₀ hq)
        (fun h1 => hq2 1 one_pos (by rw [h1, one_pow])) hv m⟩,
    iSup_map_block_eq_top q hq hq2 v₀, exists_level_eq_sum_block q hq hq2 v₀⟩

end Span

end QOU.SchurWeyl.TensorTower
