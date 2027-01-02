import BraidKnotOctonion.QuantumSl2NotRootOfUnity
import BraidKnotOctonion.SchurWeylSeparatedRing
import Mathlib.Algebra.Colimit.Module

/-!
# The tensor tower and its direct limit

`V = R^d` with a fixed vector `v₀`, and the maps `V^{⊗(i+1)} → V^{⊗(j+1)}`,
`x ↦ x ⊗ v₀ ⊗ ⋯ ⊗ v₀` (`towerMap`). Their direct limit is `towerLimit`.

* `rhoGL_heckeIncl_append`: one step intertwines `H_n(q)` with its restriction from
  `H_{n+1}(q)`, over any commutative ring with `q · qi = 1`.
* `append_injective`: each step is injective when no nonzero scalar kills `v₀`.
* `append_not_cartan_equivariant`: with `d = 2`, `v₀ ≠ 0` and `q - 1` a unit, no step commutes with the
  Cartan element `K` of `U_q(sl₂)`; `eq_zero_of_cartan_fixed` is the reason, that `V` has no
  nonzero vector fixed by `K`.
* `iSup_map_block_eq_top`: `V = R²` over a commutative ring in which `q` and `q^{2k} - 1`,
  `k ≥ 1`, are units (over a field: `q ≠ 0` is not a root of unity). The isotypic blocks
  `M_λ ⊗ S_λ` with `λ` of at most two rows, at all levels, span the limit.
  `exists_level_eq_sum_block`: each vector is a finite sum of block components from one level.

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
  refine (endOf_apply (strandBraid q qi a.castSucc) (append v₀ m x) c).trans (Eq.trans ?_
    (congrArg (· * v₀ (c (Fin.last _))) (endOf_apply (strandBraid q qi a) x fun k => c k.castSucc)).symm)
  rw [← (Fin.snocEquiv fun _ : Fin (m + 2) => Fin d).sum_comp, Fintype.sum_prod_type,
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

/-- Each step is injective when no nonzero scalar kills `v₀` (over a domain: when `v₀ ≠ 0`). -/
theorem append_injective (hv : ∀ r : R, r • v₀ = 0 → r = 0) (m : ℕ) :
    Function.Injective (append v₀ m) := by
  refine (injective_iff_map_eq_zero _).mpr fun x hx => funext fun b => hv _ (funext fun y => ?_)
  have h := congrFun hx (Fin.snoc b y)
  rw [append_apply] at h
  simp only [Fin.snoc_castSucc, Fin.snoc_last] at h
  exact h

/-- `V` has no nonzero vector fixed by `K`, when `q - 1` is a unit. -/
theorem eq_zero_of_cartan_fixed {q qi : R} (hqi : q * qi = 1) (h1 : IsUnit (q - 1))
    {w : Fin 2 → R} (hw : ∀ y, kSl2 q qi y * w y = w y) : w = 0 := by
  have hk : ∀ y, IsUnit (kSl2 q qi y - 1) := by
    intro y
    unfold kSl2
    split_ifs
    · exact h1
    · have e : qi - 1 = -qi * (q - 1) := by linear_combination hqi
      rw [e]
      exact (IsUnit.of_mul_eq_one (a := qi) q (by rw [mul_comm, hqi])).neg.mul h1
  funext y
  have h2 : (kSl2 q qi y - 1) * w y = 0 := by rw [sub_mul, hw y, one_mul, sub_self]
  exact ((hk y).mul_right_eq_zero).1 h2

/-- **No step is equivariant** for the Cartan element `K` of `U_q(sl₂)`. -/
theorem append_not_cartan_equivariant {q qi : R}
    (hqi : q * qi = 1) (h1 : IsUnit (q - 1)) {w : Fin 2 → R} (hw : w ≠ 0) (m : ℕ) :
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

open QOU.Mathlib QOU.SchurWeyl.SeparatedRing QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- Every tensor is the sum of its components in the blocks with at most two rows. -/
theorem exists_eq_sum_block {m : ℕ} (h : QIntUnits q (m + 1)) (x : Tensor R 2 (m + 1)) :
    ∃ y : Nat.Partition (m + 1) → Tensor R 2 (m + 1),
      (∀ lam, y lam ∈ block 2 h lam) ∧
      (∀ lam, 2 < (partitionShape lam).colLen 0 → y lam = 0) ∧ x = ∑ lam, y lam := by
  refine ⟨fun lam => act 2 m q (idem h lam) x, fun lam => ⟨x, rfl⟩, fun lam hlam => ?_,
    (sum_block h x).symm⟩
  exact (Submodule.eq_bot_iff _).mp (block_eq_bot h lam hlam) _ ⟨x, rfl⟩

variable (hq : ∀ n, QIntUnits q n) (v₀ : Fin 2 → R)

/-- **Finite sums suffice.** Each vector of the limit comes from one level, and there it is a
finite sum of components in the blocks of at most two rows. -/
theorem exists_level_eq_sum_block (z : towerLimit v₀) :
    ∃ (m : ℕ) (y : Nat.Partition (m + 1) → Tensor R 2 (m + 1)),
      (∀ lam, y lam ∈ block 2 (hq (m + 1)) lam) ∧
      (∀ lam, 2 < (partitionShape lam).colLen 0 → y lam = 0) ∧
      z = ∑ lam, toLimit v₀ m (y lam) := by
  obtain ⟨m, x, rfl⟩ := Module.DirectLimit.exists_of z
  obtain ⟨y, h1, h2, h3⟩ := exists_eq_sum_block (hq (m + 1)) x
  exact ⟨m, y, h1, h2, by rw [← map_sum, ← h3]⟩

/-- **The two-row blocks span the physical state space.** -/
theorem iSup_map_block_eq_top :
    ⨆ (m : ℕ) (lam : {lam : Nat.Partition (m + 1) // (partitionShape lam).colLen 0 ≤ 2}),
      (block 2 (hq (m + 1)) lam.1).map (toLimit v₀ m) = ⊤ := by
  refine eq_top_iff.mpr fun z _ => ?_
  obtain ⟨m, y, h1, h2, rfl⟩ := exists_level_eq_sum_block hq v₀ z
  refine Submodule.sum_mem _ fun lam _ => ?_
  rcases le_or_gt ((partitionShape lam).colLen 0) 2 with h | h
  · exact Submodule.mem_iSup_of_mem m (Submodule.mem_iSup_of_mem ⟨lam, h⟩ ⟨_, h1 lam, rfl⟩)
  · rw [h2 lam h, map_zero]; exact zero_mem _

/-- **The tensor tower.** `R` is a nonzero commutative ring, `V = R²`, `q` a unit such that
`q^{2k} - 1` is a unit for every `k ≥ 1`, and `v₀ ∈ V` is killed by no nonzero scalar. (1) Each step
`x ↦ x ⊗ v₀` is injective, intertwines `H_n(q)` with its restriction from `H_{n+1}(q)`, and does
not commute with the Cartan element of `U_q(sl₂)`. (2) The blocks `M_λ ⊗ S_λ` with at most two
rows span the direct limit, and each vector is a finite sum of components from one level.
`SeparatedRing.block_eq_range` gives the form `M_λ ⊗ S_λ` of a block. -/
theorem tensor_tower_spans [Nontrivial R]
    (hu : ∀ k : ℕ, 0 < k → IsUnit ((q : R) ^ (2 * k) - 1)) (hv : ∀ r : R, r • v₀ = 0 → r = 0) :
    (∀ m, Function.Injective (append v₀ m) ∧
      (∀ (h : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (x : Tensor R 2 (m + 1)),
        act 2 (m + 1) q (heckeIncl R (q : R) ((q⁻¹ : Rˣ) : R) m h) (append v₀ m x)
          = append v₀ m (act 2 m q h x)) ∧
      ¬ ∀ x, cartanEnd (kSl2 (q : R) ((q⁻¹ : Rˣ) : R)) (append v₀ m x)
          = append v₀ m (cartanEnd (kSl2 (q : R) ((q⁻¹ : Rˣ) : R)) x)) ∧
    (⨆ (m : ℕ) (lam : {lam : Nat.Partition (m + 1) // (partitionShape lam).colLen 0 ≤ 2}),
      (block 2 (qIntUnits_of_units hu (m + 1)) lam.1).map (toLimit v₀ m) = ⊤) ∧
    ∀ z : towerLimit v₀, ∃ (m : ℕ) (y : Nat.Partition (m + 1) → Tensor R 2 (m + 1)),
      (∀ lam, y lam ∈ block 2 (qIntUnits_of_units hu (m + 1)) lam) ∧
      (∀ lam, 2 < (partitionShape lam).colLen 0 → y lam = 0) ∧
      z = ∑ lam, toLimit v₀ m (y lam) := by
  have h1 : IsUnit ((q : R) - 1) := by
    have h := hu 1 one_pos
    rw [show (q : R) ^ (2 * 1) - 1 = ((q : R) - 1) * ((q : R) + 1) by ring] at h
    exact isUnit_of_mul_isUnit_left h
  have h0 : v₀ ≠ 0 := by
    rintro rfl
    exact one_ne_zero (hv 1 (smul_zero _))
  exact ⟨fun m => ⟨append_injective v₀ hv m,
      fun h x => rhoGL_heckeIncl_append v₀ _ _ (Units.mul_inv q) m h x,
      append_not_cartan_equivariant (Units.mul_inv q) h1 h0 m⟩,
    iSup_map_block_eq_top (qIntUnits_of_units hu) v₀,
    exists_level_eq_sum_block (qIntUnits_of_units hu) v₀⟩

/-- Over a field the hypotheses are: `q ≠ 0` is not a root of unity, and `v₀ ≠ 0`. -/
theorem units_of_notRootOfUnity {K : Type*} [Field K] {q : Kˣ}
    (hq : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (q : K)) (k : ℕ) (hk : 0 < k) :
    IsUnit ((q : K) ^ (2 * k) - 1) :=
  (sub_ne_zero.2 (hq (2 * k) (by omega))).isUnit

end Span

end QOU.SchurWeyl.TensorTower
