import MathlibExt.LocalLatticeIndex
import MathlibExt.FlagBasis
import Mathlib.RingTheory.LocalRing.ResidueField.Basic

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
def π : (Fin N → O) →ₗ[O] (Fin N → k) :=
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
def lat (U : Submodule k (Fin N → k)) : Submodule O (Fin N → K) :=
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

end LatticeFlags
