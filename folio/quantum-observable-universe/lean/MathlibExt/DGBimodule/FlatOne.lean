import Mathlib.RingTheory.Flat.EquationalCriterion
import MathlibExt.DGBimodule.Local

/-!
# Flatness at `t = 1`

* `IsDehom.flat`: if `X` is flat over `R`, then so is `X` at `s = 1`, `t = 1`.
* `exists_pow_tensor_eq_zero`: the kernel of a tensor product of two maps whose kernels consist of torsion elements consists
  of torsion elements.
-/

set_option autoImplicit false

open DirectSum TensorProduct

noncomputable section

namespace MathlibExt.DGBimodule

universe u

section Tensor

variable {R : Type*} [CommRing R] {V W Y Y' F F' : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  [AddCommGroup Y] [Module R Y] [AddCommGroup Y'] [Module R Y'] [AddCommGroup F] [Module R F] [AddCommGroup F'] [Module R F']

/-- A linear map whose powers are raised kills more. -/
theorem pow_eq_zero_of_le {τ : F →ₗ[R] F} {x : F} {k l : ℕ} (h : k ≤ l) (hx : (τ ^ k) x = 0) : (τ ^ l) x = 0 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' h
  rw [pow_add, Module.End.mul_apply, hx, map_zero]

/-- An element of the image of `K ⊗ M`, where every element of `K` is torsion, is torsion. -/
theorem exists_pow_rTensor_eq_zero {ι : V →ₗ[R] F} {τ : F →ₗ[R] F} {K : Submodule R V}
    (h : ∀ x ∈ K, ∃ k : ℕ, (τ ^ k) (ι x) = 0) (z : K ⊗[R] W) :
    ∃ k₀ : ℕ, ∀ k ≥ k₀, ((τ ^ k) ∘ₗ ι).rTensor W (K.subtype.rTensor W z) = 0 := by
  refine TensorProduct.induction_on
    (motive := fun z => ∃ k₀ : ℕ, ∀ k ≥ k₀, ((τ ^ k) ∘ₗ ι).rTensor W (K.subtype.rTensor W z) = 0)
    z ⟨0, fun k _ => by rw [map_zero, map_zero]⟩ (fun x y => ?_) ?_
  · obtain ⟨k₀, hk⟩ := h x.1 x.2
    refine ⟨k₀, fun k hk' => ?_⟩
    rw [LinearMap.rTensor_tmul, LinearMap.rTensor_tmul]
    exact (congrArg (· ⊗ₜ[R] y) (pow_eq_zero_of_le hk' hk)).trans (TensorProduct.zero_tmul _ y)
  · rintro x y ⟨k, hk⟩ ⟨l, hl⟩
    refine ⟨max k l, fun m hm => ?_⟩
    rw [map_add, map_add, hk m (le_trans (le_max_left _ _) hm), hl m (le_trans (le_max_right _ _) hm), add_zero]

theorem exists_pow_rTensor [Module.Flat R W] {f : V →ₗ[R] Y} {ι : V →ₗ[R] F} {τ : F →ₗ[R] F}
    (h : ∀ x, f x = 0 → ∃ k : ℕ, (τ ^ k) (ι x) = 0) (z : V ⊗[R] W) (hz : f.rTensor W z = 0) :
    ∃ k₀ : ℕ, ∀ k ≥ k₀, ((τ ^ k) ∘ₗ ι).rTensor W z = 0 := by
  obtain ⟨w, rfl⟩ := (Module.Flat.rTensor_exact W (f := (LinearMap.ker f).subtype) (g := f)
    (LinearMap.exact_subtype_ker_map f) z).1 hz
  exact exists_pow_rTensor_eq_zero (K := LinearMap.ker f) (fun x hx => h x hx) w

/-- **The kernel of a tensor product of two maps with torsion kernels is torsion.** -/
theorem exists_pow_tensor_eq_zero [Module.Flat R Y] [Module.Flat R F'] {f : V →ₗ[R] Y} {f' : W →ₗ[R] Y'} {ι : V →ₗ[R] F}
    {ι' : W →ₗ[R] F'} {τ : F →ₗ[R] F} {τ' : F' →ₗ[R] F'} (h : ∀ x, f x = 0 → ∃ k : ℕ, (τ ^ k) (ι x) = 0)
    (h' : ∀ x, f' x = 0 → ∃ k : ℕ, (τ' ^ k) (ι' x) = 0) (z : V ⊗[R] W) (hz : TensorProduct.map f f' z = 0) :
    ∃ k₀ : ℕ, ∀ k ≥ k₀, TensorProduct.map ((τ ^ k) ∘ₗ ι) ((τ' ^ k) ∘ₗ ι') z = 0 := by
  obtain ⟨k₁, h1⟩ := exists_pow_rTensor (W := Y) (f := f') h' (TensorProduct.comm R Y W (f.rTensor W z)) (by
    have : ∀ z : V ⊗[R] W, f'.rTensor Y (TensorProduct.comm R Y W (f.rTensor W z)) =
        TensorProduct.comm R Y Y' (TensorProduct.map f f' z) := fun z => by
      induction z using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | tmul x y => rfl
      | add x y hx hy => simp only [map_add, hx, hy]
    rw [this, hz, map_zero])
  have h2 : f.rTensor F' (((τ' ^ k₁) ∘ₗ ι').lTensor V z) = 0 := by
    have : ∀ z : V ⊗[R] W, TensorProduct.comm R Y F' (f.rTensor F' (((τ' ^ k₁) ∘ₗ ι').lTensor V z)) =
        ((τ' ^ k₁) ∘ₗ ι').rTensor Y (TensorProduct.comm R Y W (f.rTensor W z)) := fun z => by
      induction z using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | tmul x y => rfl
      | add x y hx hy => simp only [map_add, hx, hy]
    exact (TensorProduct.comm R Y F').injective (by rw [this, h1 k₁ le_rfl, map_zero])
  obtain ⟨k₂, h3⟩ := exists_pow_rTensor (W := F') (f := f) h _ h2
  refine ⟨k₁ + k₂, fun k hk => ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (show k₁ ≤ k by omega)
  have : ∀ z : V ⊗[R] W, TensorProduct.map ((τ ^ (j + k₁)) ∘ₗ ι) ((τ' ^ (j + k₁)) ∘ₗ ι') z =
      (τ' ^ j).lTensor F (((τ ^ (j + k₁)) ∘ₗ ι).rTensor F' (((τ' ^ k₁) ∘ₗ ι').lTensor V z)) := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | tmul x y => rw [pow_add τ' j]; rfl
    | add x y hx hy => simp only [map_add, hx, hy]
  rw [this, h3 _ (by omega), map_zero]

end Tensor

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- The part of internal degree `g`, in all cohomological degrees. -/
def BiCpx.intGr (X : BiCpx 𝒮 𝒯) (g : ℤ) : Submodule R X.X := ⨆ p : ℤ, X.gr (p, g)

theorem BiCpx.intGr_induction (X : BiCpx 𝒮 𝒯) {g : ℤ} {p : X.X → Prop} (h0 : p 0) (ha : ∀ x y, p x → p y → p (x + y))
    (h : ∀ q, ∀ x ∈ X.gr (q, g), p x) {x : X.X} (hx : x ∈ X.intGr g) : p x :=
  Submodule.iSup_induction _ (motive := p) hx h h0 ha

theorem BiCpx.mem_intGr {X : BiCpx 𝒮 𝒯} {p g : ℤ} {x : X.X} (hx : x ∈ X.gr (p, g)) : x ∈ X.intGr g :=
  Submodule.mem_iSup_of_mem p hx

theorem unit_proj {ι M : Type*} [DecidableEq ι] [AddCommGroup M] [Module R M] {gr : ι → Submodule R M} (h : IsInternal gr)
    {i j : ι} {x : M} (hx : x ∈ gr j) : proj h i x = if j = i then x else 0 := by
  split_ifs with e
  · subst e; exact proj_same h hx
  · exact proj_ne h e hx

namespace IsDehom

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : X.X →ₗ[R] Y.X}
  (h : IsDehom hS hT X Y δ)
include h

/-- An element of the kernel of `kap`, in one internal degree, is torsion. -/
theorem kap_zero_int {m g : ℤ} {x : X.X} (hx : x ∈ X.intGr g) (h0 : kap s t δ (2 * m) x = 0) :
    ∃ k : ℕ, (Dehom.st X s t ^ k) x = 0 := by
  have hp : ∀ p, kap s t δ (2 * m) (proj X.internal (p, g) x) = 0 := fun p => by
    have : kap s t δ (2 * m) (proj X.internal (p, g) x) = proj Y.internal (p, ()) (kap s t δ (2 * m) x) := by
      refine X.intGr_induction (p := fun x => kap s t δ (2 * m) (proj X.internal (p, g) x) =
        proj Y.internal (p, ()) (kap s t δ (2 * m) x)) (by simp only [map_zero]) (fun x y hx hy => by
        simp only [map_add, hx, hy]) (fun q x hx => ?_) hx
      beta_reduce
      rw [unit_proj _ hx, unit_proj _ (h.kap_mem hx)]
      by_cases hq : q = p
      · subst hq; rw [if_pos rfl, if_pos rfl]
      · rw [if_neg (fun e => hq (Prod.ext_iff.1 e).1), if_neg (fun e => hq (Prod.ext_iff.1 e).1), map_zero]
    rw [this, h0, map_zero]
  have hz : ∀ i, ∃ k : ℕ, (Dehom.st X s t ^ k) (proj X.internal i x) = 0 := fun ⟨p, g'⟩ => by
    by_cases hg : g' = g
    · subst hg
      obtain ⟨k, hk⟩ := h.kap_zero (proj_mem X.internal (p, g') x) (hp p)
      exact ⟨k, by rw [st_pow_eq, hk]⟩
    · refine ⟨0, ?_⟩
      have : proj X.internal (p, g') x = 0 := X.intGr_induction (p := fun x => proj X.internal (p, g') x = 0) (map_zero _)
        (fun x y hx hy => by simp only [map_add, hx, hy, add_zero])
        (fun q x hx => proj_ne _ (fun e => hg (Prod.ext_iff.1 e).2.symm) hx) hx
      rw [this, map_zero]
  choose k hk using hz
  obtain ⟨σ, hσ⟩ := exists_sum X.internal x
  refine ⟨σ.sup k, ?_⟩
  rw [hσ, map_sum]
  exact Finset.sum_eq_zero fun i hi => pow_eq_zero_of_le (Finset.le_sup hi) (hk i)

/-- Every element is the value of `kap` at an element of large internal degree. -/
theorem kap_surj_int (y : Y.X) : ∃ N₀ : ℤ, ∀ N n : ℤ, N₀ ≤ N → N₀ ≤ n + N → ∃ x ∈ X.intGr (n + 2 * N), kap s t δ (2 * N) x = y := by
  refine induction Y.internal (p := fun y => ∃ N₀ : ℤ, ∀ N n : ℤ, N₀ ≤ N → N₀ ≤ n + N →
    ∃ x ∈ X.intGr (n + 2 * N), kap s t δ (2 * N) x = y) ⟨0, fun N n _ _ => ⟨0, zero_mem _, map_zero _⟩⟩ ?_ ?_ y
  · rintro y y' ⟨N₁, h1⟩ ⟨N₂, h2⟩
    refine ⟨max N₁ N₂, fun N n hN hn => ?_⟩
    obtain ⟨x, hx, rfl⟩ := h1 N n (le_trans (le_max_left _ _) hN) (le_trans (le_max_left _ _) hn)
    obtain ⟨x', hx', rfl⟩ := h2 N n (le_trans (le_max_right _ _) hN) (le_trans (le_max_right _ _) hn)
    exact ⟨x + x', add_mem hx hx', map_add _ _ _⟩
  · rintro ⟨p, ⟨⟩⟩ y hy
    obtain ⟨N₀, h1⟩ := h.kap_surj hy
    exact ⟨N₀, fun N n hN hn => by
      obtain ⟨x, hx, rfl⟩ := h1 N n hN hn; exact ⟨x, BiCpx.mem_intGr hx, rfl⟩⟩

theorem kap_st_pow {m : ℤ} (k : ℕ) (x : X.X) : kap s t δ (2 * (m + k)) ((Dehom.st X s t ^ k) x) = kap s t δ (2 * m) x := by
  rw [st_pow_eq, mul_add]; exact h.kap_st _ k x

/-- **Flatness over `R` passes to `s = 1`, `t = 1`.** -/
theorem flat [Module.Flat R X.X] : Module.Flat R Y.X := by
  refine Module.Flat.of_forall_isTrivialRelation fun {l f y} hy => ?_
  choose N₀ hN using fun i => h.kap_surj_int (y i)
  let N : ℤ := ∑ i, |N₀ i|
  have hNi : ∀ i, N₀ i ≤ N := fun i => le_trans (le_abs_self _)
    (Finset.single_le_sum (f := fun i => |N₀ i|) (fun i _ => abs_nonneg _) (Finset.mem_univ i))
  choose x hx hxy using fun i => hN i N 0 (hNi i) (by rw [zero_add]; exact hNi i)
  have h1 : kap s t δ (2 * N) (∑ i, f i • x i) = 0 := by
    rw [map_sum, ← hy]; exact Finset.sum_congr rfl fun i _ => by rw [map_smul, hxy]
  obtain ⟨k, hk⟩ := h.kap_zero_int (Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ (f i) (hx i)) h1
  rw [map_sum] at hk
  simp only [map_smul] at hk
  obtain ⟨m, a, z, h2, h3⟩ := Module.Flat.isTrivialRelation_of_sum_smul_eq_zero hk
  refine ⟨m, a, fun j => kap s t δ (2 * (N + k)) (z j), fun i => ?_, h3⟩
  rw [← hxy, ← h.kap_st_pow k, show (Dehom.st X s t ^ k) (x i) = ∑ j, a i j • z j from h2 i, map_sum]
  exact Finset.sum_congr rfl fun j _ => map_smul _ _ _

end IsDehom

end MathlibExt.DGBimodule
