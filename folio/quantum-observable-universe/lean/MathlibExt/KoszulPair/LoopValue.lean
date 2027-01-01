import MathlibExt.KoszulPair.OneState

/-!
# The loop of a quantum strand, and N1

Let the braiding of `Y`, seen through a monoidal functor `F`, be the crossing of quantum `SU(k)` in a basis, with unit
parameter `q` and unit scale `r`, and let `D` be a dual of `Y`.

* `curl`: the loop state next to a strand, with one inverse crossing, is no curl at all.
* `loop_value`: the loop has the value `r (q + q³ + … + q^(2k-1))`, a unit times the `q`-integer `[k]`.
* `evaluation_not_mono`: for `k ≥ 2` the closing map is no monomorphism.
* `hiddenFree_iff_of_crossing`: if `q² - 1` is no zero divisor and `k ≥ 2`, then N1 (no hidden symmetry) holds
  exactly if `q + q³ + … + q^(2k-1)` is no zero divisor.
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.KoszulPair

open Finset

variable {R : Type*} [CommRing R] {k : ℕ} (q r : Rˣ)

/-- The quadratic relation of the crossing. -/
theorem crossing_quadratic (i j a b : Fin k) : ∑ s, ∑ t, crossing q r i j s t * crossing q r s t a b =
    (r * (q - (q⁻¹ : Rˣ)) : R) * crossing q r i j a b + if a = i ∧ b = j then (r : R) ^ 2 else 0 := by
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  rw [sum_crossing]
  rcases lt_trichotomy i j with h | rfl | h
  · simp only [crossing, h.ne, h.ne', h, h.not_gt, ite_true, ite_false, and_false, and_true, add_zero]
    split_ifs <;> ring
  · simp only [crossing, lt_irrefl, ite_true, ite_false, and_false, add_zero]
    split_ifs <;> first | ring1 | linear_combination (r : R) ^ 2 * hq
  · simp only [crossing, h.ne, h.ne', h, h.not_gt, ite_false, and_false, and_true, add_zero]
    split_ifs <;> ring

/-- The relation of the curl, solved for one letter. -/
theorem recursion_of_curl (u : Fin k → R) (i : Fin k)
    (h : (q : R) * u i - (q - (q⁻¹ : Rˣ)) * (∑ j, u j - ∑ j with i < j, u j) = r) :
    u i = q * (r + (q - (q⁻¹ : Rˣ)) * ∑ j with j < i, u j) := by
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  have hs : ∑ j, u j = ∑ j with j < i, u j + u i + ∑ j with i < j, u j := by
    rw [sum_filter, sum_filter, ← Fintype.sum_ite_eq i u, ← sum_add_distrib, ← sum_add_distrib]
    refine sum_congr rfl fun j _ => ?_
    rcases lt_trichotomy i j with h | rfl | h
    · simp [h, h.ne, h.not_gt]
    · simp
    · simp [h, h.ne', h.not_gt]
  rw [hs] at h
  linear_combination (q : R) * h - u i * hq

/-- The sum of a sequence with the recursion of the loop. -/
theorem sum_of_recursion {u : ℕ → R} (n : ℕ)
    (h : ∀ i < n, u i = q * (r + (q - (q⁻¹ : Rˣ)) * ∑ j ∈ range i, u j)) :
    ∑ j ∈ range n, u j = r * ∑ j ∈ range n, (q : R) ^ (2 * j + 1) := by
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  induction n with
  | zero => simp
  | succ n ih =>
    have e : ∀ n, ∑ j ∈ range (n + 1), (q : R) ^ (2 * j + 1) = q ^ 2 * ∑ j ∈ range n, (q : R) ^ (2 * j + 1) + q := by
      intro n
      rw [sum_range_succ', mul_sum]
      congr 1
      · exact sum_congr rfl fun j _ => by ring
      · simp
    rw [sum_range_succ, h n (Nat.lt_succ_self n), ih fun i hi => h i (Nat.lt_succ_of_lt hi), e]
    linear_combination (-(r : R) * ∑ j ∈ range n, (q : R) ^ (2 * j + 1)) * hq

end MathlibExt.KoszulPair

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct Module KoszulPair

section Linear

variable {R : Type w} [CommRing R] {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] {k : ℕ}
  (x : Basis (Fin k) R M)

include x in
theorem exists_sum (T : M ⊗[R] N) : ∃ ξ : Fin k → N, T = ∑ j, x j ⊗ₜ[R] ξ j := by
  induction T using TensorProduct.inductionOn with
  | tmul m n =>
    refine ⟨fun j => x.repr m j • n, ?_⟩
    conv_lhs => rw [← x.sum_repr m, sum_tmul]
    exact Finset.sum_congr rfl fun j _ => by rw [smul_tmul]
  | add s t hs ht =>
    obtain ⟨ξ, rfl⟩ := hs
    obtain ⟨ζ, rfl⟩ := ht
    exact ⟨ξ + ζ, by simp [tmul_add, Finset.sum_add_distrib]⟩

/-- The recursion for a state `∑ x j ⊗ ξ j` that an inverse crossing uncurls. -/
theorem loop_recursion {q r : Rˣ} {B B' : M ⊗[R] M →ₗ[R] M ⊗[R] M}
    (hB : ∀ i j, B (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b)) (hBB : B' ∘ₗ B = LinearMap.id)
    {e : M ⊗[R] N →ₗ[R] R} {ξ : Fin k → N}
    (h : ∀ m, e.lTensor M (TensorProduct.assoc R M M N (B'.rTensor N ((TensorProduct.assoc R M M N).symm
      (m ⊗ₜ ∑ j, x j ⊗ₜ[R] ξ j)))) = m ⊗ₜ 1) (i : Fin k) :
    (q : R) * e (x i ⊗ₜ ξ i) - (q - (q⁻¹ : Rˣ)) * (∑ j, e (x j ⊗ₜ ξ j) -
      ∑ j with i < j, e (x j ⊗ₜ ξ j)) = r := by
  have hr : (r : R) * (r⁻¹ : Rˣ) = 1 := Units.mul_inv r
  have h2 : B ∘ₗ B = (r * (q - (q⁻¹ : Rˣ)) : R) • B + ((r : R) ^ 2) • LinearMap.id := by
    refine (x.tensorProduct x).ext fun ⟨i, j⟩ => (x.tensorProduct x).repr.injective (Finsupp.ext fun ⟨a, b⟩ => ?_)
    have := crossing_quadratic q r i j a b
    simp only [Basis.tensorProduct_apply, LinearMap.comp_apply, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.id_apply, hB, map_add, map_sum, map_smul, Finsupp.add_apply, Finsupp.coe_finsetSum, Finset.sum_apply,
      Finsupp.smul_apply, Basis.tensorProduct_repr_tmul_apply, Basis.repr_self, Finsupp.single_apply, smul_eq_mul]
    simpa [Finset.mul_sum, mul_ite, ite_and, eq_comm] using this
  have h3 : ((r : R) ^ 2) • B' = B - (r * (q - (q⁻¹ : Rˣ)) : R) • LinearMap.id := by
    have h4 := congrArg (B' ∘ₗ ·) h2
    simp only [← LinearMap.comp_assoc, hBB, LinearMap.id_comp, LinearMap.comp_add, LinearMap.comp_smul,
      LinearMap.comp_id] at h4
    rw [h4]; abel
  have h5 := congrArg (fun z => (r : R) ^ 2 * x.repr (TensorProduct.rid R M z) i) (h (x i))
  have h6 : ∀ z, (r : R) ^ 2 * x.repr (TensorProduct.rid R M (e.lTensor M (TensorProduct.assoc R M M N
      (B'.rTensor N z)))) i = x.repr (TensorProduct.rid R M (e.lTensor M (TensorProduct.assoc R M M N
        ((((r : R) ^ 2) • B').rTensor N z)))) i := fun z => by
    simp only [LinearMap.rTensor_smul, LinearMap.smul_apply, map_smul, Finsupp.smul_apply, smul_eq_mul]
  simp only [h6, h3] at h5
  simp only [tmul_sum, map_sum, TensorProduct.assoc_symm_tmul, LinearMap.rTensor_tmul, LinearMap.sub_apply,
    LinearMap.smul_apply, LinearMap.id_apply, hB, sub_tmul, sum_tmul, ← smul_tmul', map_sub, map_smul,
    TensorProduct.assoc_tmul, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, Finsupp.coe_finsetSum, Finset.sum_apply,
    Finsupp.sub_apply, Finsupp.smul_apply, Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
    Finset.sum_sub_distrib] at h5
  have h7 : ∑ j, ∑ a, ∑ b, crossing q r i j a b * (if a = i then e (x b ⊗ₜ[R] ξ j) else 0) =
      r * q * e (x i ⊗ₜ ξ i) + r * (q - (q⁻¹ : Rˣ)) * ∑ j with i < j, e (x j ⊗ₜ ξ j) := by
    rw [Finset.sum_congr rfl fun j _ => sum_crossing q r i j fun a b => if a = i then e (x b ⊗ₜ[R] ξ j) else 0,
      Finset.sum_add_distrib, Finset.sum_eq_single i (fun j _ hj => by rw [ite_eq_right hj, mul_zero]) (by simp)]
    simp only [Finset.mul_sum, Finset.sum_filter, ite_true, mul_ite, mul_zero]
  have h8 : (r : R) * (q * e (x i ⊗ₜ ξ i)) + r * (q - (q⁻¹ : Rˣ)) * ∑ j with i < j, e (x j ⊗ₜ ξ j) -
      r * (q - (q⁻¹ : Rˣ)) * ∑ j, e (x j ⊗ₜ ξ j) = r ^ 2 := by
    rw [← mul_assoc, ← h7]
    simpa [Finset.mul_sum, mul_ite] using h5
  linear_combination ((r⁻¹ : Rˣ) : R) * h8 - ((q : R) * e (x i ⊗ₜ ξ i) - (q - (q⁻¹ : Rˣ)) * (∑ j, e (x j ⊗ₜ ξ j) -
      ∑ j with i < j, e (x j ⊗ₜ ξ j)) - r) * hr

end Linear

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {Y D : C}

/-- **The inverse crossing uncurls the loop state.** -/
theorem curl (p : ExactPairing D Y) : Y ◁ loopState p ≫ (α_ Y Y D).inv ≫ (β_ Y Y).inv ▷ D ≫
    (α_ Y Y D).hom ≫ Y ◁ p.evaluation = 𝟙 _ := by
  have h := BraidedCategory.braiding_naturality_right Y p.evaluation
  rw [BraidedCategory.braiding_tensor_right_hom, braiding_tensorUnit_right] at h
  have h1 : Y ◁ (β_ Y D).inv ≫ (α_ Y Y D).inv ≫ (β_ Y Y).inv ▷ D ≫ (α_ Y Y D).hom ≫ Y ◁ p.evaluation =
      (α_ Y D Y).inv ≫ p.evaluation ▷ Y ≫ (λ_ Y).hom ≫ (ρ_ Y).inv := by
    have h2 := congrArg (fun f => Y ◁ (β_ Y D).inv ≫ (α_ Y Y D).inv ≫ (β_ Y Y).inv ▷ D ≫ (α_ Y Y D).hom ≫ f ≫
      (λ_ Y).hom ≫ (ρ_ Y).inv) h
    simpa using h2
  rw [loopState, whiskerLeft_comp, Category.assoc, h1]
  simp

variable (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

/-- A state of `Y ⊗ D` on the fibres. -/
noncomputable def fibreState (s : 𝟙_ C ⟶ Y ⊗ D) : 𝟙_ (ModuleCat.{w} R) ⟶ F.obj Y ⊗ F.obj D :=
  Functor.LaxMonoidal.ε F ≫ F.map s ≫ Functor.OplaxMonoidal.δ F Y D

/-- A closing map of `Y ⊗ D` on the fibres. -/
noncomputable def fibreClosing (e : Y ⊗ D ⟶ 𝟙_ C) : F.obj Y ⊗ F.obj D ⟶ 𝟙_ (ModuleCat.{w} R) :=
  Functor.LaxMonoidal.μ F Y D ≫ F.map e ≫ Functor.OplaxMonoidal.η F

/-- The inverse braiding on the fibres. -/
noncomputable def fibreCrossingInv (Y : C) : F.obj Y ⊗ F.obj Y ⟶ F.obj Y ⊗ F.obj Y :=
  Functor.LaxMonoidal.μ F Y Y ≫ F.map (β_ Y Y).inv ≫ Functor.OplaxMonoidal.δ F Y Y

theorem fibreCrossing_inv (Y : C) : fibreCrossing F Y ≫ fibreCrossingInv F Y = 𝟙 _ := by
  simp only [fibreCrossing, fibreCrossingInv, Category.assoc, Functor.Monoidal.δ_μ_assoc]
  rw [← F.map_comp_assoc, Iso.hom_inv_id, F.map_id, Category.id_comp, Functor.Monoidal.μ_δ]

theorem curl_fibre (p : ExactPairing D Y) : F.obj Y ◁ fibreState F (loopState p) ≫ (α_ _ _ _).inv ≫
    fibreCrossingInv F Y ▷ F.obj D ≫ (α_ _ _ _).hom ≫ F.obj Y ◁ fibreClosing F p.evaluation = 𝟙 _ := by
  have h := congrArg (fun f => F.obj Y ◁ Functor.LaxMonoidal.ε F ≫ Functor.LaxMonoidal.μ F Y (𝟙_ C) ≫ F.map f ≫
    Functor.OplaxMonoidal.δ F Y (𝟙_ C) ≫ F.obj Y ◁ Functor.OplaxMonoidal.η F) (curl p)
  simp only [F.map_comp, F.map_id, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight,
    Functor.Monoidal.map_associator, Functor.Monoidal.map_associator_inv, Category.assoc, Category.id_comp,
    Functor.Monoidal.μ_δ_assoc, Functor.Monoidal.whiskerLeft_ε_η] at h
  simp only [fibreState, fibreClosing, fibreCrossingInv, whiskerLeft_comp, comp_whiskerRight, Category.assoc]
  exact h

variable {k : ℕ} (x : Basis (Fin k) R (F.obj Y)) {q r : Rˣ}

/-- The loop state in letters: its closed letters follow the recursion of the loop. -/
theorem loop_letters
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) : ∃ ξ : Fin k → F.obj D, (fibreState F (loopState p)).hom (1 : R) = ∑ j, x j ⊗ₜ[R] ξ j ∧
      ∀ i, (fibreClosing F p.evaluation).hom (x i ⊗ₜ[R] ξ i) = (q * (r + (q - (q⁻¹ : Rˣ)) *
        ∑ j with j < i, (fibreClosing F p.evaluation).hom (x j ⊗ₜ[R] ξ j)) : R) := by
  obtain ⟨ξ, hξ⟩ := exists_sum x ((fibreState F (loopState p)).hom (1 : R))
  refine ⟨ξ, hξ, fun i => ?_⟩
  have h := loop_recursion x (B := (fibreCrossing F Y).hom) (B' := (fibreCrossingInv F Y).hom) hB
    (congrArg ModuleCat.Hom.hom (fibreCrossing_inv F Y)) (e := (fibreClosing F p.evaluation).hom) (ξ := ξ)
    (fun m => by rw [← hξ]; exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (curl_fibre F p)) (m ⊗ₜ[R] (1 : R))) i
  exact recursion_of_curl q r (fun j => (fibreClosing F p.evaluation).hom (x j ⊗ₜ[R] ξ j)) i h

/-- **The value of the loop.** -/
theorem loop_value
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) : (fibreClosing F p.evaluation).hom ((fibreState F (loopState p)).hom (1 : R)) =
      (r * ∑ j ∈ Finset.range k, (q : R) ^ (2 * j + 1) : R) := by
  obtain ⟨ξ, hξ, h⟩ := loop_letters F x hB p
  rw [hξ, map_sum]
  let u : ℕ → R := fun n => if hn : n < k then (fibreClosing F p.evaluation).hom (x ⟨n, hn⟩ ⊗ₜ[R] ξ ⟨n, hn⟩) else 0
  have hu : ∀ j : Fin k, ((fibreClosing F p.evaluation).hom (x j ⊗ₜ[R] ξ j) : R) = u j := fun j => by simp [u]
  refine (Finset.sum_congr rfl fun j _ => hu j).trans ?_
  rw [Fin.sum_univ_eq_sum_range u k]
  refine sum_of_recursion q r k fun i hi => ?_
  have h1 := h ⟨i, hi⟩
  simp only [hu] at h1
  rw [h1]
  congr 3
  rw [Finset.sum_filter]
  refine (Fin.sum_univ_eq_sum_range (fun j => if j < i then u j else 0) k).trans ?_
  rw [← Finset.sum_filter]
  refine Finset.sum_congr (Finset.ext fun j => ?_) fun _ _ => rfl
  simp only [Finset.mem_filter, Finset.mem_range]
  omega

variable [Preadditive C] [Linear R C] [F.Additive] [F.Linear R] [F.Faithful]

omit [BraidedCategory C] [F.Additive] in
/-- An endomorphism of the unit is the scalar that is seen on the fibres. -/
theorem unit_scalar (s : 𝟙_ C ⟶ Y ⊗ D) (e : Y ⊗ D ⟶ 𝟙_ C) {d : R}
    (h : (fibreClosing F e).hom ((fibreState F s).hom (1 : R)) = d) : s ≫ e = d • 𝟙 (𝟙_ C) := by
  have h1 : fibreState F s ≫ fibreClosing F e = d • 𝟙 (𝟙_ (ModuleCat.{w} R)) :=
    ModuleCat.hom_ext (LinearMap.ext_ring (h.trans (mul_one d).symm))
  have h2 : Functor.LaxMonoidal.ε F ≫ F.map (s ≫ e) ≫ Functor.OplaxMonoidal.η F = d • 𝟙 _ := by
    rw [← h1]
    simp only [fibreState, fibreClosing, F.map_comp, Category.assoc, Functor.Monoidal.δ_μ_assoc]
  refine F.map_injective ?_
  have h3 := congrArg (fun f => Functor.OplaxMonoidal.η F ≫ f ≫ Functor.LaxMonoidal.ε F) h2
  simp only [Category.assoc, Functor.Monoidal.η_ε, Functor.Monoidal.η_ε_assoc, Category.comp_id, Linear.smul_comp,
    Linear.comp_smul, Category.id_comp] at h3
  rw [h3, F.map_smul, F.map_id]

omit [F.Additive] in
/-- **The loop** is a unit times a `q`-integer: `r (q + q³ + … + q^(2k-1))`. -/
theorem loop_eq
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) :
    loopState p ≫ p.evaluation = (r * ∑ j ∈ Finset.range k, (q : R) ^ (2 * j + 1) : R) • 𝟙 (𝟙_ C) :=
  unit_scalar F _ _ (loop_value F x hB p)

/-- **The closing map is no monomorphism**, for two letters or more. -/
theorem evaluation_not_mono [Nontrivial R] (hk : 2 ≤ k)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) : ¬ Mono p.evaluation := by
  intro hm
  generalize hd : (r * ∑ j ∈ Finset.range k, (q : R) ^ (2 * j + 1) : R) = d
  have h1 : p.evaluation ≫ loopState p = d • 𝟙 (Y ⊗ D) := by
    rw [← cancel_mono p.evaluation, Category.assoc, loop_eq F x hB p, hd, Linear.comp_smul, Linear.smul_comp,
      Category.comp_id, Category.id_comp]
  have h2 : fibreClosing F p.evaluation ≫ fibreState F (loopState p) = d • 𝟙 _ := by
    simp only [fibreState, fibreClosing, Category.assoc, Functor.Monoidal.η_ε_assoc]
    rw [← F.map_comp_assoc, h1, F.map_smul, F.map_id, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
      Functor.Monoidal.μ_δ]
  obtain ⟨ξ, hξ, hl⟩ := loop_letters F x hB p
  let a : Fin k := ⟨0, by omega⟩
  let b : Fin k := ⟨1, by omega⟩
  have hab : a ≠ b := by simp [a, b]
  have ha : (fibreClosing F p.evaluation).hom (x a ⊗ₜ[R] ξ a) = (q * r : R) := by
    have : ({j | j < a} : Finset (Fin k)) = ∅ := Finset.filter_eq_empty_iff.2 fun j _ => by simp [a, Fin.lt_def]
    rw [hl a, this, Finset.sum_empty, mul_zero, add_zero]
  have hb : (fibreClosing F p.evaluation).hom (x b ⊗ₜ[R] ξ b) = (r * q ^ 3 : R) := by
    have : ({j | j < b} : Finset (Fin k)) = {a} := by
      ext j; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, a, b, Fin.lt_def, Fin.ext_iff]
      omega
    rw [hl b, this, Finset.sum_singleton, ha]
    linear_combination (-(q : R) * r) * Units.mul_inv q
  let P : F.obj Y ⊗[R] F.obj D →ₗ[R] R := (fibreClosing F p.evaluation).hom ∘ₗ
    (LinearMap.toSpanSingleton R (F.obj Y) (x b) ∘ₗ x.coord b).rTensor (F.obj D)
  have hP : ∀ j (ζ : F.obj D), P (x j ⊗ₜ[R] ζ) =
      if j = b then (fibreClosing F p.evaluation).hom (x b ⊗ₜ[R] ζ) else (0 : R) := fun j ζ => by
    change (fibreClosing F p.evaluation).hom ((x.repr (x j) b • x b) ⊗ₜ[R] ζ) = _
    rw [Basis.repr_self, Finsupp.single_apply]
    split_ifs
    · rw [one_smul]
    · rw [zero_smul, zero_tmul, map_zero]
  have h3 : (fibreState F (loopState p)).hom ((fibreClosing F p.evaluation).hom (x a ⊗ₜ[R] ξ a)) =
      d • (x a ⊗ₜ[R] ξ a) := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h2) (x a ⊗ₜ[R] ξ a)
  have h4 : (fibreState F (loopState p)).hom (q * r : R) = (q * r : R) • ∑ j, x j ⊗ₜ[R] ξ j := by
    rw [← hξ]
    exact (congrArg _ (mul_one (q * r : R)).symm).trans
      ((fibreState F (loopState p)).hom.map_smul (q * r : R) (1 : R))
  have h5 : P ((q * r : R) • ∑ j, x j ⊗ₜ[R] ξ j) = P (d • (x a ⊗ₜ[R] ξ a)) := by rw [← h4, ← h3, ha]
  rw [map_smul, map_smul, map_sum, hP a, ite_eq_right hab, smul_zero] at h5
  simp only [hP, Finset.sum_ite_eq', Finset.mem_univ, ite_true] at h5
  rw [hb] at h5
  have hu : IsUnit ((q * r : R) * (r * q ^ 3)) :=
    (q.isUnit.mul r.isUnit).mul (r.isUnit.mul (q.isUnit.pow 3))
  exact not_isUnit_zero (M₀ := R) (h5 ▸ hu)

/-- **No hidden symmetry (N1)** for a quantum strand with two letters or more, `q² - 1` no zero divisor: it holds
exactly if the `q`-integer `q + q³ + … + q^(2k-1)` is no zero divisor. -/
theorem hiddenFree_iff_of_crossing [Nontrivial R] [MonoidalPreadditive C] [MonoidalLinear R C] (hk : 2 ≤ k)
    (hq : ∀ c : R, ((q : R) ^ 2 - 1) * c = 0 → c = 0)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) :
    HiddenFree Y ↔ ∀ c : R, c * ∑ j ∈ Finset.range k, (q : R) ^ (2 * j + 1) = 0 → c = 0 := by
  rw [hiddenFree_iff F x (by omega) hq hB p (evaluation_not_mono F x hk hB p) (loop_eq F x hB p)]
  refine forall_congr' fun c => imp_congr_left ?_
  rw [mul_left_comm]
  exact r.isUnit.mul_right_eq_zero

end MathlibExt.Noether
