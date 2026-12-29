import MathlibExt.LocalLatticeIndex
import MathlibExt.FlagBasis
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Lattices between `ϖ L₀` and `L₀`, and subspaces of the residue space

Let `O` be a local ring, `K = O[1/ϖ]` and `k` the residue field.  The lattices `M` with
`𝔪 • L₀ ≤ M ≤ L₀` correspond to the subspaces of `k^N`:

* `LatticeFlags.lat U`: the lattice of the `ι y` with `π y ∈ U`, where `ι : O^N → K^N` and
  `π : O^N → k^N`;
* `LatticeFlags.lat_sub`: every lattice between `𝔪 • L₀` and `L₀` is `lat U` for its image `U`;
* `LatticeFlags.lat_top`: `lat ⊤ = L₀`;
* `LatticeFlags.mem_span_single_image`: the span of coordinate vectors `Pi.single i 1`, `i ∈ T`,
  is the set of vectors vanishing off `T`.
-/

namespace LatticeFlags

open LocalLattice Submodule

variable {O : Type*} [CommRing O] [IsLocalRing O] {K : Type*} [CommRing K] [Algebra O K] {N : ℕ}

local notation "k" => IsLocalRing.ResidueField O
local notation "𝔪" => IsLocalRing.maximalIdeal O

variable (O K N) in
/-- `O^N` inside `K^N`. -/
def ι : (Fin N → O) →ₗ[O] (Fin N → K) :=
  LinearMap.pi fun i => (Algebra.linearMap O K).comp (LinearMap.proj i)

omit [IsLocalRing O] in
theorem ι_apply (y : Fin N → O) (i : Fin N) : ι O K N y i = algebraMap O K (y i) := rfl

variable (O N) in
/-- Reduction modulo the maximal ideal. -/
noncomputable def π : (Fin N → O) →ₗ[O] (Fin N → k) :=
  LinearMap.pi fun i => (IsScalarTower.toAlgHom O O k).toLinearMap.comp (LinearMap.proj i)

theorem π_apply (y : Fin N → O) (i : Fin N) : π O N y i = IsLocalRing.residue O (y i) := rfl

theorem π_surjective : Function.Surjective (π O N) := fun z =>
  ⟨fun i => Function.surjInv IsLocalRing.residue_surjective (z i), funext fun i =>
    Function.surjInv_eq IsLocalRing.residue_surjective (z i)⟩

omit [IsLocalRing O] in
theorem mem_L₀_iff {x : Fin N → K} : x ∈ L₀ O K N ↔ ∃ y, ι O K N y = x := by
  rw [mem_L₀]
  constructor
  · intro h
    exact ⟨fun i => (h i).choose, funext fun i => (h i).choose_spec⟩
  · rintro ⟨y, rfl⟩ i
    exact ⟨y i, rfl⟩

omit [IsLocalRing O] in
theorem ι_mem_L₀ (y : Fin N → O) : ι O K N y ∈ L₀ O K N := mem_L₀_iff.2 ⟨y, rfl⟩

variable (K) in
/-- The lattice of a subspace of the residue space. -/
noncomputable def lat (U : Submodule k (Fin N → k)) : Submodule O (Fin N → K) :=
  ((U.restrictScalars O).comap (π O N)).map (ι O K N)

theorem mem_lat {U : Submodule k (Fin N → k)} {x : Fin N → K} :
    x ∈ lat K U ↔ ∃ y, π O N y ∈ U ∧ ι O K N y = x := Iff.rfl

theorem lat_mono {U U' : Submodule k (Fin N → k)} (h : U ≤ U') : lat K U ≤ lat K U' :=
  Submodule.map_mono (Submodule.comap_mono h)

theorem lat_top : lat K (⊤ : Submodule k (Fin N → k)) = L₀ O K N := by
  ext x; rw [mem_L₀_iff]; simp [mem_lat]

theorem ι_mem_smul_L₀ {y : Fin N → O} (hy : ∀ i, y i ∈ 𝔪) : ι O K N y ∈ 𝔪 • L₀ O K N := by
  have : y = ∑ i, y i • (Pi.single i 1 : Fin N → O) := by
    conv_lhs => rw [← Finset.univ_sum_single y]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Pi.single_smul, smul_eq_mul, mul_one]
  rw [this, map_sum]
  exact Submodule.sum_mem _ fun i _ => by
    rw [map_smul]; exact Submodule.smul_mem_smul (hy i) (ι_mem_L₀ _)

variable (K) in
/-- The image in the residue space of a lattice between `𝔪 • L₀` and `L₀`. -/
def sub (M : Submodule O (Fin N → K)) : Submodule k (Fin N → k) where
  carrier := (π O N) '' ((ι O K N) ⁻¹' M)
  add_mem' := by
    rintro _ _ ⟨y, hy, rfl⟩ ⟨y', hy', rfl⟩
    exact ⟨y + y', by simpa using M.add_mem hy hy', map_add _ _ _⟩
  zero_mem' := ⟨0, by simp, map_zero _⟩
  smul_mem' := by
    rintro c _ ⟨y, hy, rfl⟩
    obtain ⟨o, rfl⟩ := IsLocalRing.residue_surjective c
    refine ⟨o • y, by simpa using M.smul_mem o hy, ?_⟩
    funext i
    simp [π_apply, Algebra.smul_def]

theorem lat_sub {M : Submodule O (Fin N → K)} (hlo : 𝔪 • L₀ O K N ≤ M) (hhi : M ≤ L₀ O K N) :
    lat K (sub K M) = M := by
  ext x
  constructor
  · rintro ⟨y, ⟨y', hy', hyy'⟩, rfl⟩
    have hd : ∀ i, (y - y') i ∈ 𝔪 := fun i => by
      rw [← IsLocalRing.residue_eq_zero_iff, Pi.sub_apply, map_sub]
      have := congrFun hyy' i
      simp only [π_apply] at this
      rw [this, sub_self]
    have := M.add_mem hy' (hlo (ι_mem_smul_L₀ hd))
    rwa [← map_add, add_sub_cancel] at this
  · intro hx
    obtain ⟨y, rfl⟩ := mem_L₀_iff.1 (hhi hx)
    exact ⟨y, ⟨y, hx, rfl⟩, rfl⟩

theorem sub_mono {M M' : Submodule O (Fin N → K)} (h : M ≤ M') : sub K M ≤ sub K M' := by
  rintro _ ⟨y, hy, rfl⟩; exact ⟨y, h hy, rfl⟩

omit [IsLocalRing O] in
/-- The span of the coordinate vectors indexed by `T`. -/
theorem mem_span_single_image {R : Type*} [CommRing R] (T : Set (Fin N)) (z : Fin N → R) :
    z ∈ span R ((fun i => (Pi.single i 1 : Fin N → R)) '' T) ↔ ∀ i, i ∉ T → z i = 0 := by
  constructor
  · intro hz
    let P : Submodule R (Fin N → R) :=
      { carrier := {z | ∀ i, i ∉ T → z i = 0}
        add_mem' := fun ha hb i hi => by simp [ha i hi, hb i hi]
        zero_mem' := fun _ _ => rfl
        smul_mem' := fun c z hz i hi => by simp [hz i hi] }
    have : span R ((fun i => (Pi.single i 1 : Fin N → R)) '' T) ≤ P := by
      rw [span_le]
      rintro _ ⟨j, hj, rfl⟩ i hi
      exact Pi.single_eq_of_ne (by rintro rfl; exact hi hj) 1
    exact this hz
  · intro hz
    have : z = ∑ i, z i • (Pi.single i 1 : Fin N → R) := by
      conv_lhs => rw [← Finset.univ_sum_single z]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Pi.single_smul, smul_eq_mul, mul_one]
    rw [this]
    refine Submodule.sum_mem _ fun i _ => ?_
    by_cases hi : i ∈ T
    · exact Submodule.smul_mem _ _ (subset_span ⟨i, hi, rfl⟩)
    · rw [hz i hi, zero_smul]; exact zero_mem _

/-! ## Lifting transvections from the residue space -/

open CoordTransvection

variable (K) in
/-- `h` preserves `O^N` and reduces to `e` on the residue space. -/
def Lifts (h : (Fin N → K) ≃ₗ[K] (Fin N → K)) (e : (Fin N → k) ≃ₗ[k] (Fin N → k)) : Prop :=
  ∃ h₀ : (Fin N → O) ≃ₗ[O] (Fin N → O), (∀ y, h (ι O K N y) = ι O K N (h₀ y)) ∧
    ∀ y, π O N (h₀ y) = e (π O N y)

theorem Lifts.mul {h h' : (Fin N → K) ≃ₗ[K] (Fin N → K)} {e e' : (Fin N → k) ≃ₗ[k] (Fin N → k)}
    (hl : Lifts K h e) (hl' : Lifts K h' e') : Lifts K (h * h') (e * e') := by
  obtain ⟨h₀, h1, h2⟩ := hl
  obtain ⟨h₀', h1', h2'⟩ := hl'
  exact ⟨h₀ * h₀', fun y => by simp [h1, h1'], fun y => by simp [h2, h2']⟩

theorem lifts_one : Lifts K (1 : (Fin N → K) ≃ₗ[K] (Fin N → K)) (1 : (Fin N → k) ≃ₗ[k] (Fin N → k)) :=
  ⟨1, fun _ => rfl, fun _ => rfl⟩

theorem Lifts.map_lat {h : (Fin N → K) ≃ₗ[K] (Fin N → K)} {e : (Fin N → k) ≃ₗ[k] (Fin N → k)}
    (hl : Lifts K h e) (U : Submodule k (Fin N → k)) :
    (lat K U).map ((h : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars O) =
      lat K (U.map (e : (Fin N → k) →ₗ[k] (Fin N → k))) := by
  obtain ⟨h₀, h1, h2⟩ := hl
  ext x
  constructor
  · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    refine ⟨h₀ y, ?_, (h1 y).symm⟩
    show π O N (h₀ y) ∈ U.map (e : (Fin N → k) →ₗ[k] (Fin N → k))
    rw [h2]
    exact ⟨π O N y, hy, rfl⟩
  · rintro ⟨z, ⟨w, hw, hwz⟩, rfl⟩
    refine ⟨ι O K N (h₀.symm z), ⟨h₀.symm z, ?_, rfl⟩, by simp [h1]⟩
    have : e (π O N (h₀.symm z)) = e w := by
      rw [← h2, LinearEquiv.apply_symm_apply]; exact hwz.symm
    change π O N (h₀.symm z) ∈ U
    rw [e.injective this]; exact hw

omit [IsLocalRing O] in
theorem τ_congr {R : Type*} [CommRing R] {j : Fin N} {w w' : Fin N → R} (hw : w j = 0)
    (h : w = w') : τ j w hw = τ j w' (h ▸ hw) := by subst h; rfl

omit [IsLocalRing O] in
theorem τ_inv {R : Type*} [CommRing R] (j : Fin N) (w : Fin N → R) (hw : w j = 0) :
    (τ j w hw)⁻¹ = τ j (-w) (by simp [hw]) := by
  rw [inv_eq_iff_mul_eq_one]
  ext x i
  simp [τ_apply, hw]

theorem lifts_τ (j : Fin N) (w : Fin N → O) (hw : w j = 0) :
    Lifts K (τ j (ι O K N w) (by simp [ι_apply, hw])) (τ j (π O N w) (by simp [π_apply, hw])) :=
  ⟨τ j w hw, fun y => by ext i; simp [τ_apply, ι_apply, Algebra.smul_def], fun y => by
    ext i; simp [τ_apply, π_apply]⟩

variable (ϖ : O) [IsLocalization.Away ϖ K]

omit [IsLocalRing O] in
theorem u_zpow_mul_sq {δ : ℤ} (hδ : -2 ≤ δ) :
    ((u K ϖ ^ δ : Kˣ) : K) * algebraMap O K (ϖ ^ 2) = algebraMap O K (ϖ ^ (δ + 2).toNat) := by
  have e : ∀ m : ℕ, algebraMap O K (ϖ ^ m) = ((u K ϖ ^ (m : ℤ) : Kˣ) : K) := fun m => by
    rw [zpow_natCast, Units.val_pow_eq_pow_val, coe_u, map_pow]
  rw [e, e, ← Units.val_mul, ← zpow_add, Int.toNat_of_nonneg (by omega)]
  rfl

omit [IsLocalRing O] [Algebra O K] [IsLocalization.Away ϖ K] in
theorem ex_sub_ge (a : ℤ) (i j : Fin N) : -1 ≤ ex N a i - ex N a j := by
  unfold ex; split_ifs <;> omega

omit [IsLocalRing O] in
theorem u_mul_neg (a : ℤ) : ((u K ϖ ^ a : Kˣ) : K) * ((u K ϖ ^ (-a) : Kˣ) : K) = 1 := by
  rw [← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]

/-- **Lifting one transvection.**  If `G` contains transvections `ϖ²`-close to any given one,
then every coordinate transvection of the residue space is the reduction of `D⁻¹ g D` for some
`g ∈ G`, where `D = D b` carries `O^N` onto `std b`. -/
theorem exists_lift_τ (hmax : 𝔪 = Ideal.span {ϖ}) (G : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K)))
    (hG : ∀ (j : Fin N) (v : Fin N → K), v j = 0 → ∃ (v' : Fin N → K) (hv' : v' j = 0),
      τ j v' hv' ∈ G ∧ ∀ i, ∃ c : O, v' i - v i = algebraMap O K (ϖ ^ 2 * c))
    (b : ℤ) (j : Fin N) (wb : Fin N → k) (hwb : wb j = 0) :
    ∃ g ∈ G, Lifts K ((D K N ϖ b)⁻¹ * g * D K N ϖ b) (τ j wb hwb) := by
  have hϖm : ϖ ∈ 𝔪 := hmax ▸ Ideal.subset_span rfl
  let w : Fin N → O := fun i =>
    if i = j then 0 else Function.surjInv IsLocalRing.residue_surjective (wb i)
  let v : Fin N → K := fun i =>
    ((u K ϖ ^ (ex N b j - ex N b i) : Kˣ) : K) * algebraMap O K (w i)
  have hv : v j = 0 := by simp [v, w]
  obtain ⟨v', hv', hmem, hc⟩ := hG j v hv
  let c : Fin N → O := fun i => (hc i).choose
  have hcs : ∀ i, v' i - v i = algebraMap O K (ϖ ^ 2 * c i) := fun i => (hc i).choose_spec
  let w' : Fin N → O := fun i =>
    if i = j then 0 else w i + ϖ ^ (ex N b i - ex N b j + 2).toNat * c i
  have hw' : w' j = 0 := by simp [w']
  have hz : ∀ i, ((u K ϖ ^ ex N b i : Kˣ) : K) * (((u K ϖ ^ (-ex N b j) : Kˣ) : K) * v' i) =
      algebraMap O K (w' i) := by
    intro i
    by_cases hij : i = j
    · subst hij; simp [hv', w']
    · have hv'i : v' i = v i + algebraMap O K (ϖ ^ 2 * c i) := by rw [← hcs]; ring
      have h1 := u_zpow_mul_sq (K := K) ϖ (δ := ex N b i - ex N b j) (by
        have := ex_sub_ge b i j; omega)
      have h2 := u_mul_neg (K := K) ϖ (ex N b i - ex N b j)
      simp only [w', hij, if_false, hv'i, v, map_add, map_mul]
      rw [← h1]
      have e3 : ((u K ϖ ^ ex N b i : Kˣ) : K) * ((u K ϖ ^ (-ex N b j) : Kˣ) : K) =
          ((u K ϖ ^ (ex N b i - ex N b j) : Kˣ) : K) := by
        rw [← Units.val_mul, ← zpow_add, sub_eq_add_neg]
      have e4 : ((u K ϖ ^ (ex N b j - ex N b i) : Kˣ) : K) =
          ((u K ϖ ^ (-(ex N b i - ex N b j)) : Kˣ) : K) := by rw [neg_sub]
      rw [e4]
      linear_combination (((u K ϖ ^ (-(ex N b i - ex N b j)) : Kˣ) : K) * algebraMap O K (w i) +
        algebraMap O K (ϖ ^ 2) * algebraMap O K (c i)) * e3 + algebraMap O K (w i) * h2
  have hιw' : (ι O K N w') j = 0 := by simp [ι_apply, hw']
  have hconj : (D K N ϖ b)⁻¹ * τ j v' hv' * D K N ϖ b = τ j (ι O K N w') hιw' := by
    ext x i
    change (D K N ϖ b).symm (τ j v' hv' (D K N ϖ b x)) i = _
    rw [D_symm_apply, τ_apply, Pi.add_apply, Pi.smul_apply, D_apply, D_apply, smul_eq_mul,
      τ_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, ι_apply, ← hz i]
    linear_combination x i * u_mul_neg (K := K) ϖ (ex N b i)
  have hπw' : π O N w' = wb := by
    funext i
    rw [π_apply]
    by_cases hij : i = j
    · subst hij; simp [w', hwb]
    · have hm : 1 ≤ (ex N b i - ex N b j + 2).toNat := by
        have := ex_sub_ge b i j; omega
      simp only [w', w, hij, if_false, map_add, map_mul]
      rw [Function.surjInv_eq IsLocalRing.residue_surjective,
        (IsLocalRing.residue_eq_zero_iff _).2 (Ideal.pow_mem_of_mem _ hϖm _ (by omega)), zero_mul,
        add_zero]
  refine ⟨_, hmem, ?_⟩
  rw [hconj, τ_congr hwb hπw'.symm]
  exact lifts_τ j w' hw'

/-- **Lifting the elementary group.**  Every product of coordinate transvections of the residue
space is the reduction of `D⁻¹ g D` for some `g ∈ G`. -/
theorem exists_lift (hmax : 𝔪 = Ideal.span {ϖ}) (G : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K)))
    (hG : ∀ (j : Fin N) (v : Fin N → K), v j = 0 → ∃ (v' : Fin N → K) (hv' : v' j = 0),
      τ j v' hv' ∈ G ∧ ∀ i, ∃ c : O, v' i - v i = algebraMap O K (ϖ ^ 2 * c))
    (b : ℤ) {e : (Fin N → k) ≃ₗ[k] (Fin N → k)} (he : e ∈ elem k N) :
    ∃ g ∈ G, Lifts K ((D K N ϖ b)⁻¹ * g * D K N ϖ b) e := by
  induction he using Subgroup.closure_induction'' with
  | mem x hx =>
    obtain ⟨j, wb, hwb, rfl⟩ := hx
    exact exists_lift_τ ϖ hmax G hG b j wb hwb
  | inv_mem x hx =>
    obtain ⟨j, wb, hwb, rfl⟩ := hx
    rw [τ_inv]
    exact exists_lift_τ ϖ hmax G hG b j _ _
  | one => exact ⟨1, one_mem _, by simpa using lifts_one⟩
  | mul x y _ _ hx hy =>
    obtain ⟨g, hg, hl⟩ := hx
    obtain ⟨g', hg', hl'⟩ := hy
    refine ⟨g * g', mul_mem hg hg', ?_⟩
    have := hl.mul hl'
    convert this using 1
    simp [mul_assoc]

/-! ## The standard lattices between `ϖ • std b` and `std b` -/

omit [IsLocalRing O] [Algebra O K] [IsLocalization.Away ϖ K] in
theorem mod_rot {N r i : ℕ} (hr : r < N) (hi : i < N) :
    (i + (N - r)) % N = if r ≤ i then i - r else i + N - r := by
  split_ifs with h
  · rw [show i + (N - r) = (i - r) + N by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
  · rw [Nat.mod_eq_of_lt (by omega)]; omega

omit [IsLocalRing O] [Algebra O K] [IsLocalization.Away ϖ K] in
/-- Passing from `std b` down to `std (b - N + d)` divides by `ϖ` exactly the coordinates
outside a cyclic interval of length `d` starting at `b % N`. -/
theorem ex_sub (hN : 0 < N) (b : ℤ) {d : ℕ} (hd : d ≤ N) (i : Fin N) :
    ex N (b - N + d) i =
      ex N b i - if ((i : ℕ) + (N - (b % N).toNat)) % N < d then 0 else 1 := by
  have hr0 : 0 ≤ b % N := Int.emod_nonneg b (by omega)
  have hrN : b % N < N := Int.emod_lt_of_pos b (by omega)
  set r := (b % N).toNat with hrdef
  have hr : b % N = r := (Int.toNat_of_nonneg hr0).symm
  have hrN' : r < N := by omega
  set q := b / N
  have hb : b = r + N * q := by rw [← hr]; exact (Int.emod_add_mul_ediv b N).symm
  rw [mod_rot hrN' i.2]
  have hi := i.2
  by_cases hrd : r + d < N
  · obtain ⟨h1, h2⟩ := (Int.ediv_emod_unique (a := b - N + d) (b := (N : ℤ)) (r := (r : ℤ) + d) (q := q - 1)
      (by omega)).2 ⟨by rw [hb]; ring, by omega, by omega⟩
    simp only [ex, h1, h2, hr]
    split_ifs <;> omega
  · obtain ⟨h1, h2⟩ := (Int.ediv_emod_unique (a := b - N + d) (b := (N : ℤ)) (r := (r : ℤ) + d - N) (q := q)
      (by omega)).2 ⟨by rw [hb]; ring, by omega, by omega⟩
    simp only [ex, h1, h2, hr]
    split_ifs <;> omega

omit [IsLocalRing O] in
theorem map_D_L₀ (b : ℤ) :
    (L₀ O K N).map ((D K N ϖ b : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars O) =
      std K N ϖ b := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩; exact D_mem_std ϖ b hy
  · intro hx
    exact ⟨(D K N ϖ b).symm x, D_symm_mem_L₀ ϖ b hx, (D K N ϖ b).apply_symm_apply x⟩

omit [IsLocalRing O] in
theorem u_sub_one_mul (a : ℤ) :
    ((u K ϖ ^ (a - 1) : Kˣ) : K) * algebraMap O K ϖ = ((u K ϖ ^ a : Kˣ) : K) := by
  rw [← coe_u, ← Units.val_mul, ← zpow_add_one, sub_add_cancel]

variable (N) in
/-- The coordinates kept by `std (b - N + d)` inside `std b`: a cyclic interval of length `d`
starting at `b % N`. -/
def kept (b : ℤ) (d : ℕ) : Set (Fin N) := {i | ((i : ℕ) + (N - (b % N).toNat)) % N < d}

/-- The standard lattices between `ϖ • std b` and `std b` are the images of coordinate
subspaces. -/
theorem map_D_lat (hmax : 𝔪 = Ideal.span {ϖ}) (hN : 0 < N) (b : ℤ) {d : ℕ} (hd : d ≤ N) :
    (lat K (span k ((fun i => (Pi.single i 1 : Fin N → k)) '' kept N b d))).map
      ((D K N ϖ b : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars O) =
      std K N ϖ (b - N + d) := by
  ext x
  change x ∈ (lat K _).map (((D K N ϖ b).restrictScalars O : (Fin N → K) ≃ₗ[O] _) :
    (Fin N → K) →ₗ[O] _) ↔ _
  rw [Submodule.mem_map_equiv, mem_std, mem_lat]
  simp only [mem_span_single_image]
  constructor
  · rintro ⟨y, hy, hyx⟩ i
    have hyi := congrFun hyx i
    change algebraMap O K (y i) = (D K N ϖ b).symm x i at hyi
    rw [D_symm_apply] at hyi
    rw [ex_sub hN b hd i]
    by_cases hi : i ∈ kept N b d
    · rw [if_pos (show ((i : ℕ) + (N - (b % N).toNat)) % N < d from hi), sub_zero, ← hyi]; exact ⟨y i, rfl⟩
    · rw [if_neg (show ¬ (((i : ℕ) + (N - (b % N).toNat)) % N < d) from hi)]
      have h0 := hy i hi
      rw [π_apply, IsLocalRing.residue_eq_zero_iff, hmax, Ideal.mem_span_singleton'] at h0
      obtain ⟨z, hz⟩ := h0
      refine ⟨z, ?_⟩
      have := u_sub_one_mul (K := K) ϖ (ex N b i)
      refine (IsLocalization.Away.algebraMap_isUnit (S := K) ϖ).mul_left_inj.1 ?_
      change algebraMap O K z * algebraMap O K ϖ = _
      rw [← map_mul, hz, hyi, ← this]
      ring
  · intro hx
    have hx' : ∀ i, ∃ c : O, algebraMap O K c = ((u K ϖ ^ ex N b i : Kˣ) : K) * x i ∧
        (i ∉ kept N b d → c ∈ 𝔪) := by
      intro i
      obtain ⟨c, hc⟩ := hx i
      rw [ex_sub hN b hd i] at hc
      by_cases hi : i ∈ kept N b d
      · rw [if_pos (show ((i : ℕ) + (N - (b % N).toNat)) % N < d from hi), sub_zero] at hc
        exact ⟨c, hc, fun h => absurd hi h⟩
      · rw [if_neg (show ¬ (((i : ℕ) + (N - (b % N).toNat)) % N < d) from hi)] at hc
        refine ⟨c * ϖ, ?_, fun _ => Ideal.mul_mem_left _ _ (hmax ▸ Ideal.subset_span rfl)⟩
        change algebraMap O K c = _ at hc
        rw [map_mul, hc, mul_assoc, mul_comm (x i), ← mul_assoc, u_sub_one_mul]
    refine ⟨fun i => (hx' i).choose, fun i hi => ?_, funext fun i => (hx' i).choose_spec.1⟩
    rw [π_apply, IsLocalRing.residue_eq_zero_iff]
    exact (hx' i).choose_spec.2 hi

/-! ## Every chain below `std b` is a translate of a standard chain -/

variable (O) in
/-- The action of automorphisms of `K^N` on `O`-lattices. -/
def act (g : (Fin N → K) ≃ₗ[K] (Fin N → K)) (L : Submodule O (Fin N → K)) :
    Submodule O (Fin N → K) :=
  L.map ((g : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars O)

omit [IsLocalRing O] [IsLocalization.Away ϖ K] in
theorem act_mul (g g' : (Fin N → K) ≃ₗ[K] (Fin N → K)) (L : Submodule O (Fin N → K)) :
    act O (g * g') L = act O g (act O g' L) := by
  rw [act, act, act, ← Submodule.map_comp]; rfl

omit [IsLocalRing O] [IsLocalization.Away ϖ K] in
theorem act_one (L : Submodule O (Fin N → K)) : act O 1 L = L := by
  rw [act]; exact Submodule.map_id L

omit [IsLocalRing O] [IsLocalization.Away ϖ K] in
theorem act_inv_act (g : (Fin N → K) ≃ₗ[K] (Fin N → K)) (L : Submodule O (Fin N → K)) :
    act O g⁻¹ (act O g L) = L := by rw [← act_mul, inv_mul_cancel, act_one]

theorem Lifts.act_lat {h : (Fin N → K) ≃ₗ[K] (Fin N → K)} {e : (Fin N → k) ≃ₗ[k] (Fin N → k)}
    (hl : Lifts K h e) (U : Submodule k (Fin N → k)) :
    act O h (lat K U) = lat K (U.map (e : (Fin N → k) →ₗ[k] (Fin N → k))) := hl.map_lat U

omit [IsLocalRing O] [Algebra O K] [IsLocalization.Away ϖ K] in
theorem image_rot (hN : 0 < N) (b : ℤ) (d : ℕ) :
    haveI : NeZero N := ⟨by omega⟩
    (Equiv.addRight (⟨(b % N).toNat, by have := Int.emod_lt_of_pos b (by omega : (0 : ℤ) < N); omega⟩ : Fin N)) ''
      {t | (t : ℕ) < d} = kept N b d := by
  haveI : NeZero N := ⟨by omega⟩
  ext i
  rw [Set.mem_image_equiv]
  simp only [Equiv.addRight_symm, Equiv.coe_addRight, Set.mem_setOf_eq, kept]
  rw [← sub_eq_add_neg, Fin.coe_sub, add_comm]

/-- **Chains below a standard lattice.**  If `G` contains transvections `ϖ²`-close to any given
one, every chain of lattices between `𝔪 • std b` and `std b` is the image under some `g ∈ G`
fixing `std b` of a chain of standard lattices `std (b - N + d)`, `d ≤ N`. -/
theorem exists_act_chain (hmax : 𝔪 = Ideal.span {ϖ}) (hN : 0 < N)
    (G : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K)))
    (hG : ∀ (j : Fin N) (v : Fin N → K), v j = 0 → ∃ (v' : Fin N → K) (hv' : v' j = 0),
      τ j v' hv' ∈ G ∧ ∀ i, ∃ c : O, v' i - v i = algebraMap O K (ϖ ^ 2 * c))
    (b : ℤ) (cs : List (Submodule O (Fin N → K))) (hcs : cs.Pairwise (· ≤ ·))
    (hlo : ∀ L ∈ cs, 𝔪 • std K N ϖ b ≤ L) (hhi : ∀ L ∈ cs, L ≤ std K N ϖ b) :
    ∃ g ∈ G, act O g (std K N ϖ b) = std K N ϖ b ∧
      ∀ L ∈ cs, ∃ d ≤ N, act O g (std K N ϖ (b - N + d)) = L := by
  haveI : NeZero N := ⟨by omega⟩
  have hD0 : act O (D K N ϖ b) (L₀ O K N) = std K N ϖ b := map_D_L₀ ϖ b
  have hD0' : act O (D K N ϖ b)⁻¹ (std K N ϖ b) = L₀ O K N := by rw [← hD0, act_inv_act]
  let M : Submodule O (Fin N → K) → Submodule O (Fin N → K) := fun L => act O (D K N ϖ b)⁻¹ L
  have hMlo : ∀ L ∈ cs, 𝔪 • L₀ O K N ≤ M L := fun L hL => by
    rw [← hD0']
    exact (Submodule.map_smul'' _ _ _).symm.le.trans (Submodule.map_mono (hlo L hL))
  have hMhi : ∀ L ∈ cs, M L ≤ L₀ O K N := fun L hL => by
    rw [← hD0']; exact Submodule.map_mono (hhi L hL)
  let Us := cs.map fun L => sub K (M L)
  have hUs : Us.reverse.Pairwise (· ≥ ·) := by
    rw [List.pairwise_reverse, List.pairwise_map]
    exact hcs.imp fun h => sub_mono (Submodule.map_mono h)
  set r' : Fin N := ⟨(b % N).toNat, by have := Int.emod_lt_of_pos b (by omega : (0 : ℤ) < N); omega⟩
  obtain ⟨e, he, hce⟩ := FlagBasis.exists_elem_map_chain (Equiv.addRight r') Us.reverse hUs
  obtain ⟨g₁, hg₁, hl⟩ := exists_lift ϖ hmax G hG b he
  have hconj : ∀ L, act O g₁ L = act O (D K N ϖ b) (act O ((D K N ϖ b)⁻¹ * g₁ * (D K N ϖ b)) (M L)) := fun L => by
    simp only [M, ← act_mul]; congr 1; group
  refine ⟨g₁⁻¹, inv_mem hg₁, ?_, fun L hL => ?_⟩
  · have : act O g₁ (std K N ϖ b) = std K N ϖ b := by
      rw [hconj, show M (std K N ϖ b) = L₀ O K N from hD0', ← lat_top (K := K) (N := N) (O := O),
        hl.act_lat, Submodule.map_top, LinearEquiv.range, lat_top]
      exact hD0
    rw [← this, act_inv_act, this]
  · obtain ⟨d, hd, hed⟩ := hce (sub K (M L)) (List.mem_reverse.2 (List.mem_map_of_mem hL))
    refine ⟨d, hd, ?_⟩
    have : act O g₁ L = std K N ϖ (b - N + d) := by
      rw [hconj, ← lat_sub (hMlo L hL) (hMhi L hL), hl.act_lat, hed,
        show (fun t => (Pi.single ((Equiv.addRight r') t) 1 : Fin N → k)) =
          (fun i => (Pi.single i 1 : Fin N → k)) ∘ (Equiv.addRight r') from rfl,
        Set.image_comp, image_rot hN b d]
      exact map_D_lat ϖ hmax hN b hd
    rw [← this, act_inv_act]

end LatticeFlags
