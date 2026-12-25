import MathlibExt.FibreRank

/-!
# Partial points of the algebra of isomorphisms

Let `F`, `G` be exact symmetric fibre functors over a field `R`. Let `p` be a functional on `Iso F G` that
is multiplicative on a subalgebra `D`. An object `X` is *good* for `D` if its symbols and the symbols of
its dual lie in `D`; on good objects `p` is a monoidal isomorphism `θ : G X → F X`. The main result is
`sum_mul_ne_one`: symbols of good objects on which `p` vanishes do not generate the unit ideal of
`Iso F G`. So a partial point always extends to a quotient that is not zero. The proof compares ranks: the
linear maps `y ↦ G q (x ⊗ y)` and `y ↦ F q (θ x ⊗ y)` have the same rank for every morphism
`q : X ⊗ Y ⟶ Q`, by `map_rk_eq_zero_iff`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits TensorProduct Module FibreCoend

universe w v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {R : Type w} [CommRing R]
  {F G : FibreFunctor.{w, v, u} R C} [RightRigidCategory C]

/-! ## The inverse coefficients -/

/-- `ic` as a bilinear map. -/
noncomputable def icl (X : C) : Dual R (G.obj X) →ₗ[R] F.obj X →ₗ[R] Iso F G :=
  ((tc Xᘁ).flip ∘ₗ rep X Xᘁ).compl₂ (FibreCoend.pair X Xᘁ).flip

theorem icl_apply (X : C) (φ : Dual R (G.obj X)) (y : F.obj X) : icl X φ y = ic X φ y := rfl

theorem sum_dual_basis_mul_tc {X : C} {κ : Type*} [Fintype κ] (c : κ → F.obj X)
    (c' : κ → Dual R (F.obj X)) (hc : ∀ y, ∑ k, c' k y • c k = y) (b : F.obj X →ₗ[R] Iso F G)
    (φ : Dual R (G.obj X)) (h : ∀ x, ∑ k, b (c k) * tc X (c' k) x = φ x • (1 : Iso F G))
    (y : F.obj X) : b y = ic X φ y := by
  have h1 : ic X φ y = ∑ j, φ (G.e X j) • (ic X (G.e' X j) y : Iso F G) := by
    rw [← icl_apply]
    conv_lhs => rw [← G.sum_e' X φ]
    simp [icl_apply]
  have h2 : b y = ∑ k, b (c k) * (c' k y • (1 : Iso F G)) := by
    conv_lhs => rw [← hc y]
    simp
  rw [h1, h2]
  simp only [← sum_tc_mul_ic, Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Finset.sum_mul, h, smul_mul_assoc, one_mul]

theorem ic_nat {X Y : C} (f : X ⟶ Y) (φ : Dual R (G.obj Y)) (y : F.obj X) :
    (ic X (φ ∘ₗ G.map f) y : Iso F G) = ic Y φ (F.map f y) := by
  rw [ic, ic, ← map_mate_rep, ← tc_dinat]
  congr 2
  exact LinearMap.ext fun ξ => pair_mate f ξ y

/-! ## Good objects -/

variable (D : Subalgebra R (Iso F G))

/-- All symbols of `X` and of its dual lie in `D`. -/
def Good (X : C) : Prop :=
  (∀ (ψ : Dual R (F.obj X)) (x : G.obj X), tc X ψ x ∈ D) ∧
    ∀ (φ : Dual R (G.obj X)) (y : F.obj X), ic X φ y ∈ D

variable {D}

theorem good_unit : Good D (𝟙_ C) := by
  constructor
  · intro ψ x
    obtain ⟨r, rfl⟩ := G.unit.surjective x
    rw [tc_unit]
    exact D.smul_mem D.one_mem _
  · intro φ y
    have h := sum_dual_basis_mul_tc (F := F) (G := G) (F.e (𝟙_ C)) (F.e' _) (F.sum_e _)
      (φ (G.unit 1) • F.unit.symm.toLinearMap.smulRight (1 : Iso F G)) φ (fun x => by
        obtain ⟨r, rfl⟩ := G.unit.surjective x
        have h1 : ∑ i, F.unit.symm (F.e (𝟙_ C) i) • tc (F := F) (𝟙_ C) (F.e' _ i) (G.unit r) =
            r • (1 : Iso F G) := by
          have h2 := F.sum_e' (𝟙_ C) F.unit.symm.toLinearMap
          have h3 := congrArg (fun ψ => tc (F := F) (𝟙_ C) ψ (G.unit r)) h2
          simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply] at h3
          rw [tc_unit] at h3
          simpa using h3
        simp only [LinearMap.smul_apply, LinearMap.smulRight_apply, smul_mul_assoc, one_mul,
          LinearEquiv.coe_coe]
        rw [← Finset.smul_sum, h1, smul_smul]
        congr 1
        conv_rhs => rw [FibreFunctor.unit_eq, map_smul, smul_eq_mul, mul_comm]) y
    rw [← h]
    exact D.smul_mem (D.smul_mem D.one_mem _) _

theorem Good.tensor (hc : ∀ a b : Iso F G, a * b = b * a) {X Y : C} (hX : Good D X) (hY : Good D Y) :
    Good D (X ⊗ Y) := by
  constructor
  · intro χ z
    obtain ⟨z, rfl⟩ := (G.mu X Y).surjective z
    induction z with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add]; exact D.add_mem ha hb
    | tmul x y =>
      rw [dual_eq_sum χ]
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, ← tc_mul_tc]
      exact D.sum_mem fun i _ => D.sum_mem fun j _ => D.smul_mem (D.mul_mem (hX.1 _ _) (hY.1 _ _)) _
  · intro φ z
    have key : ∀ (a : Dual R (G.obj X)) (b : Dual R (G.obj Y)) (z : F.obj X ⊗[R] F.obj Y),
        LinearMap.mul' R (Iso F G) (TensorProduct.map (icl X a) (icl Y b) z) =
          ic (X ⊗ Y) (dtens X Y a b) (F.mu X Y z) := fun a b z => by
      have h := sum_dual_basis_mul_tc (F := F) (G := G)
        (fun p : F.idx X × F.idx Y => F.mu X Y (F.e X p.1 ⊗ₜ F.e Y p.2))
        (fun p => dtens X Y (F.e' X p.1) (F.e' Y p.2)) (fun z => by
          obtain ⟨z, rfl⟩ := (F.mu X Y).surjective z
          induction z with
          | zero => simp
          | add u v hu hv => simp only [map_add, add_smul, Finset.sum_add_distrib, hu, hv]
          | tmul x y =>
            simp only [dtens_mu, ← map_smul, ← map_sum]
            congr 1
            conv_rhs => rw [← F.sum_e X x, ← F.sum_e Y y]
            simp only [Fintype.sum_prod_type, TensorProduct.sum_tmul, TensorProduct.tmul_sum,
              TensorProduct.smul_tmul_smul]
            exact Finset.sum_comm)
        (LinearMap.mul' R (Iso F G) ∘ₗ TensorProduct.map (icl X a) (icl Y b) ∘ₗ
          (F.mu X Y).symm.toLinearMap) (dtens X Y a b) (fun x => by
          obtain ⟨x, rfl⟩ := (G.mu X Y).surjective x
          induction x with
          | zero => simp
          | add u v hu hv => simp only [map_add, mul_add, add_smul, Finset.sum_add_distrib, hu, hv]
          | tmul x y =>
            simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply,
              TensorProduct.map_tmul, LinearMap.mul'_apply, icl_apply, ← tc_mul_tc, dtens_mu,
              Fintype.sum_prod_type]
            have h4 : ∀ i j, (ic X a (F.e X i) * ic Y b (F.e Y j)) *
                (tc X (F.e' X i) x * tc Y (F.e' Y j) y : Iso F G) =
                (ic X a (F.e X i) * tc X (F.e' X i) x) * (ic Y b (F.e Y j) * tc Y (F.e' Y j) y) :=
              fun i j => by
                rw [mul_assoc, ← mul_assoc (ic Y b _), hc (ic Y b _), mul_assoc, ← mul_assoc]
            simp only [h4, ← Finset.mul_sum, ← Finset.sum_mul, sum_ic_mul_tc]
            rw [smul_mul_smul_comm, one_mul]) (F.mu X Y z)
      simpa using h
    obtain ⟨z, rfl⟩ := (F.mu X Y).surjective z
    rw [← icl_apply, dual_eq_sum φ]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, icl_apply, ← key]
    refine D.sum_mem fun i _ => D.sum_mem fun j _ => D.smul_mem ?_ _
    induction z with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add]; exact D.add_mem ha hb
    | tmul x y => exact D.mul_mem (hX.2 _ _) (hY.2 _ _)

theorem Good.pow (hc : ∀ a b : Iso F G, a * b = b * a) {X : C} (hX : Good D X) (m : ℕ) :
    Good D (pow X m) := by
  induction m with
  | zero => exact good_unit
  | succ m ih => exact hX.tensor hc ih

/-- The dual of a good object is good. -/
theorem Good.dual (hc : ∀ a b : Iso F G, a * b = b * a) {X : C} (hX : Good D X) : Good D Xᘁ := by
  constructor
  · intro ψ ξ
    have h1 : ψ = (FibreCoend.pair X Xᘁ).flip (TensorProduct.rid R _ ((ψ ∘ₗ LinearMap.id).lTensor _
        (cop X Xᘁ))) := by
      refine LinearMap.ext fun ζ => ?_
      have key : ∀ k : F.obj X ⊗[R] F.obj Xᘁ,
          (FibreCoend.pair X Xᘁ ζ) (TensorProduct.rid R _ (ψ.lTensor _ k)) =
            ψ (TensorProduct.lid R _ ((FibreCoend.pair X Xᘁ ζ).rTensor _ k)) := fun k => by
        induction k with
        | zero => simp
        | add a b ha hb => simp only [map_add, ha, hb]
        | tmul a b => simp [mul_comm]
      rw [LinearMap.flip_apply, LinearMap.comp_id, key, zigzag_right]
    rw [h1, ← rep_pair X Xᘁ ξ]
    exact hX.2 _ _
  · intro φ ξ
    let x₀ : G.obj X := TensorProduct.rid R _ (φ.lTensor _ (cop X Xᘁ))
    have hφ : ∀ ζ, φ ζ = FibreCoend.pair X Xᘁ ζ x₀ := fun ζ => by
      have key : ∀ k : G.obj X ⊗[R] G.obj Xᘁ,
          (FibreCoend.pair X Xᘁ ζ) (TensorProduct.rid R _ (φ.lTensor _ k)) =
            φ (TensorProduct.lid R _ ((FibreCoend.pair X Xᘁ ζ).rTensor _ k)) := fun k => by
        induction k with
        | zero => simp
        | add a b ha hb => simp only [map_add, ha, hb]
        | tmul a b => simp [mul_comm]
      rw [key, zigzag_right]
    have h := sum_dual_basis_mul_tc (F := F) (G := G) (X := Xᘁ) (fun i => rep X Xᘁ (F.e' X i))
      (fun i => (FibreCoend.pair X Xᘁ).flip (F.e X i)) (fun ζ => by
        have h2 := F.sum_e' X (FibreCoend.pair X Xᘁ ζ)
        have h3 := congrArg (rep X Xᘁ) h2
        simp only [map_sum, map_smul, rep_pair] at h3
        exact h3)
      ((tc X).flip x₀ ∘ₗ FibreCoend.pair X Xᘁ) φ (fun ζ => by
        have h4 := sum_ic_mul_tc (F := F) X (FibreCoend.pair X Xᘁ ζ) x₀
        rw [hφ, ← h4]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [hc, ic, rep_pair]
        congr 1
        change tc X (FibreCoend.pair X Xᘁ (rep X Xᘁ (F.e' X i))) x₀ = _
        congr 2
        exact LinearMap.ext fun y => pair_rep X Xᘁ _ y) ξ
    rw [← h]
    exact hX.1 _ _

section abelian

variable [Abelian C] [Linear R C]

/-- A direct sum of good objects is good. -/
theorem Good.biprod (hF : F.IsExact) (hG : G.IsExact) {X Y : C} (hX : Good D X) (hY : Good D Y) :
    Good D (X ⊞ Y) := by
  have tot : ∀ {H : FibreFunctor.{w, v, u} R C} (_ : H.IsExact) (z : H.obj (X ⊞ Y)),
      z = H.map biprod.inl (H.map biprod.fst z) + H.map biprod.inr (H.map biprod.snd z) :=
    fun {H} hH z => by
      rw [← H.map_comp, ← H.map_comp, ← hH.map_add, biprod.total, H.map_id]
  constructor
  · intro ψ x
    have h1 := tc_dinat (F := F) (G := G) (biprod.inl : X ⟶ X ⊞ Y) ψ (G.map biprod.fst x)
    have h2 := tc_dinat (F := F) (G := G) (biprod.inr : Y ⟶ X ⊞ Y) ψ (G.map biprod.snd x)
    rw [tot hG x, map_add, ← h1, ← h2]
    exact D.add_mem (hX.1 _ _) (hY.1 _ _)
  · intro φ y
    have h1 := ic_nat (F := F) (G := G) (biprod.inl : X ⟶ X ⊞ Y) φ (F.map biprod.fst y)
    have h2 := ic_nat (F := F) (G := G) (biprod.inr : Y ⟶ X ⊞ Y) φ (F.map biprod.snd y)
    rw [tot hF y, ← icl_apply, map_add, icl_apply, icl_apply, ← h1, ← h2]
    exact D.add_mem (hX.2 _ _) (hY.2 _ _)

/-- A quotient of a good object is good. -/
theorem Good.of_epi (hF : F.IsExact) (hG : G.IsExact) {X Y : C} (hX : Good D X) (f : X ⟶ Y) [Epi f] :
    Good D Y := by
  constructor
  · intro ψ x
    obtain ⟨x, rfl⟩ := hG.surjective f x
    rw [← tc_dinat]; exact hX.1 _ _
  · intro φ y
    obtain ⟨y, rfl⟩ := hF.surjective f y
    rw [← ic_nat]; exact hX.2 _ _

end abelian

/-! ## The isomorphism on good objects -/

variable (p : Iso F G →ₗ[R] R)

/-- The map `θ : G X → F X` with `ψ (θ x) = p (t_X(ψ, x))`. -/
noncomputable def th (X : C) : G.obj X →ₗ[R] F.obj X :=
  ∑ i, (p ∘ₗ tc X (F.e' X i)).smulRight (F.e X i)

theorem dual_th (X : C) (ψ : Dual R (F.obj X)) (x : G.obj X) : ψ (th p X x) = p (tc X ψ x) := by
  conv_rhs => rw [← F.sum_e' X ψ]
  simp [th, mul_comm]

theorem ext_dual' {X : C} {a b : F.obj X} (h : ∀ ψ : Dual R (F.obj X), ψ a = ψ b) : a = b := by
  rw [← F.sum_e X a, ← F.sum_e X b]; simp only [h]

theorem th_nat {X Y : C} (f : X ⟶ Y) (x : G.obj X) : th p Y (G.map f x) = F.map f (th p X x) :=
  ext_dual' fun ψ => by rw [dual_th, ← tc_dinat, ← dual_th]; rfl

variable {p}

theorem th_unit (h1 : p 1 = 1) : th p (𝟙_ C) (G.unit 1) = F.unit 1 :=
  ext_dual' fun ψ => by rw [dual_th, tc_unit, map_smul, h1]; simp

variable (hm : ∀ a ∈ D, ∀ b ∈ D, p (a * b) = p a * p b)

include hm

theorem th_mu {X Y : C} (hX : Good D X) (hY : Good D Y) (x : G.obj X) (y : G.obj Y) :
    th p (X ⊗ Y) (G.mu X Y (x ⊗ₜ y)) = F.mu X Y (th p X x ⊗ₜ th p Y y) :=
  ext_dual' fun ψ => by
    rw [dual_th, dual_eq_sum ψ]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, ← tc_mul_tc, dtens_mu]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [hm _ (hX.1 _ _) _ (hY.1 _ _), dual_th, dual_th]

theorem th_injective (h1 : p 1 = 1) {X : C} (hX : Good D X) : Function.Injective (th p X) := by
  refine (injective_iff_map_eq_zero _).2 fun x hx => ext_dual' fun φ => ?_
  have h := congrArg p (sum_ic_mul_tc (F := F) X φ x)
  rw [map_sum, map_smul, h1, smul_eq_mul, mul_one] at h
  rw [← h, map_zero]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [hm _ (hX.2 _ _) _ (hX.1 _ _), ← dual_th, hx, map_zero, mul_zero]

theorem th_pv (hc : ∀ a b : Iso F G, a * b = b * a) (h1 : p 1 = 1) {X : C} (hX : Good D X) (m : ℕ)
    (v : Fin m → G.obj X) : th p (pow X m) (pv G X m v) = pv F X m fun i => th p X (v i) := by
  induction m with
  | zero => exact th_unit h1
  | succ m ih =>
    rw [pv_succ, pv_succ]
    refine (th_mu hm hX (hX.pow hc m) _ _).trans ?_
    rw [ih]; rfl

variable [Abelian C] [Linear R C]

/-- `θ` detects the vanishing of morphisms out of a good object. -/
theorem map_eq_zero_iff_th (hF : F.IsExact) (hG : G.IsExact) (h1 : p 1 = 1) {S I : C} (hS : Good D S)
    (g : S ⟶ I) (s : G.obj S) : G.map g s = 0 ↔ F.map g (th p S s) = 0 := by
  have hJ : Good D (image g) := hS.of_epi hF hG (factorThruImage g)
  have a1 : ∀ {H : FibreFunctor.{w, v, u} R C} (_ : H.IsExact) (s : H.obj S),
      H.map g s = 0 ↔ H.map (factorThruImage g) s = 0 := fun {H} hH s => by
    conv_lhs => rw [← image.fac g, H.map_comp]
    exact map_eq_zero_iff (H.map (image.ι g)) (hH.injective _)
  rw [a1 hG, a1 hF, ← th_nat, map_eq_zero_iff _ (th_injective hm h1 hJ)]

variable [BraidedCategory C]

/-- **`θ` preserves ranks.** -/
theorem finrank_range_eq (hR : IsField R) (hF : F.IsExact) (hG : G.IsExact) (sF : IsSymm F)
    (sG : IsSymm G) (h1 : p 1 = 1) {X Y Q : C} (hX : Good D X) (q : X ⊗ Y ⟶ Q) (x : G.obj X) :
    finrank R (LinearMap.range (G.map q ∘ₗ mu₂ X Y x)) =
      finrank R (LinearMap.range (F.map q ∘ₗ mu₂ X Y (th p X x))) := by
  have hc : ∀ a b : Iso F G, a * b = b * a := mul_comm' sF sG
  refine eq_of_forall_gt_iff fun m => ?_
  rw [← map_rk_eq_zero_iff hR hG sG q m x, ← map_rk_eq_zero_iff hR hF sF q m (th p X x),
    map_eq_zero_iff_th hm hF hG h1 (hX.pow hc m), th_pv hm hc h1 hX]

omit hm in
omit [MonoidalCategory C] [RightRigidCategory C] [Abelian C] [Linear R C] [BraidedCategory C] in
/-- Over a field, `r ∘ A` and `A` have the same rank exactly when they have the same kernel. -/
theorem finrank_range_comp_eq_iff (hR : IsField R) {M N P : Type w} [AddCommGroup M] [Module R M]
    [Module.Finite R M] [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]
    (A : M →ₗ[R] N) (r : N →ₗ[R] P) :
    finrank R (LinearMap.range (r ∘ₗ A)) = finrank R (LinearMap.range A) ↔
      ∀ y, r (A y) = 0 → A y = 0 := by
  letI := hR.toField
  have h1 := LinearMap.finrank_range_add_finrank_ker A
  have h2 := LinearMap.finrank_range_add_finrank_ker (r ∘ₗ A)
  have hle : LinearMap.ker A ≤ LinearMap.ker (r ∘ₗ A) := fun y hy => by
    rw [LinearMap.mem_ker] at hy ⊢
    rw [LinearMap.comp_apply, hy, map_zero]
  constructor
  · intro h y hy
    have h3 := Submodule.eq_of_le_of_finrank_eq hle (by omega)
    have h4 : y ∈ LinearMap.ker (r ∘ₗ A) := hy
    rw [← h3] at h4
    exact h4
  · intro h
    have h3 : LinearMap.ker (r ∘ₗ A) = LinearMap.ker A := le_antisymm (fun y hy => h y hy) hle
    rw [h3] at h2
    omega

/-- **Symbols of good objects at which `p` vanishes do not generate the unit ideal.** -/
theorem sum_mul_ne_one (hR : IsField R) (hF : F.IsExact) (hG : G.IsExact) (sF : IsSymm F)
    (sG : IsSymm G) (h1 : p 1 = 1) {X : C} (hX : Good D X) (x : G.obj X) {n : ℕ}
    (ψ : Fin n → Dual R (F.obj X)) (hψ : ∀ i, ψ i (th p X x) = 0) (b : Fin n → Iso F G) :
    ∑ i, tc X (ψ i) x * b i ≠ 1 := by
  intro hsum
  letI := hR.toField
  have h10 : (1 : Iso F G) ≠ 0 := fun h => by
    rw [h, map_zero] at h1
    exact zero_ne_one h1
  obtain ⟨Y, φ, y, hb⟩ := exists_tc_family (F := F) hG b
  let Ψ : Dual R (F.obj (X ⊗ Y)) := ∑ i, dtens X Y (ψ i) (φ i)
  have hΨ : ∀ y', Ψ (F.mu X Y (th p X x ⊗ₜ y')) = 0 := fun y' => by
    simp only [Ψ, LinearMap.sum_apply, dtens_mu, hψ, zero_mul, Finset.sum_const_zero]
  have hone : tc (F := F) (𝟙_ C) F.unit.symm.toLinearMap (G.unit 1) = 1 := by rw [tc_unit]; simp
  have hΨ1 : tc (X ⊗ Y) Ψ (G.mu X Y (x ⊗ₜ y)) = 1 := by
    rw [← hsum]
    simp only [Ψ, map_sum, LinearMap.sum_apply, ← tc_mul_tc, hb]
  obtain ⟨z, hz1, hz2⟩ := hG.exists_biprod (G.unit 1) (G.mu X Y (x ⊗ₜ y))
  have h0 : tc (F := F) (𝟙_ C ⊞ X ⊗ Y)
      (F.unit.symm.toLinearMap ∘ₗ F.map biprod.fst - Ψ ∘ₗ F.map biprod.snd) z = 0 := by
    rw [map_sub, LinearMap.sub_apply, tc_dinat, tc_dinat, hz1, hz2, hone, hΨ1, sub_self]
  obtain ⟨Z, pz, w, hw, hpz⟩ := (tc_eq_zero_iff hF hG).1 h0
  let p1 : Z ⟶ 𝟙_ C := pz ≫ biprod.fst
  let p2 : Z ⟶ X ⊗ Y := pz ≫ biprod.snd
  have w1 : G.map p1 w = G.unit 1 := by rw [G.map_comp, hw, hz1]
  have w2 : G.map p2 w = G.mu X Y (x ⊗ₜ y) := by rw [G.map_comp, hw, hz2]
  have hF12 : ∀ ζ, F.unit.symm (F.map p1 ζ) = Ψ (F.map p2 ζ) := fun ζ => by
    have h := LinearMap.congr_fun hpz ζ
    rw [F.map_comp, F.map_comp]
    exact sub_eq_zero.1 h
  let j : kernel p1 ⟶ X ⊗ Y := kernel.ι p1 ≫ p2
  let q : X ⊗ Y ⟶ cokernel p2 := cokernel.π p2
  let q0 : X ⊗ Y ⟶ cokernel j := cokernel.π j
  let r : cokernel j ⟶ cokernel p2 := cokernel.desc j q (by simp [j, q])
  have hr : q0 ≫ r = q := cokernel.π_desc _ _ _
  have ex : ∀ {H : FibreFunctor.{w, v, u} R C} (_ : H.IsExact) {A B : C} (f : A ⟶ B) (t : H.obj B),
      H.map (cokernel.π f) t = 0 → ∃ s, H.map f s = t := fun {H} hH A B f t ht =>
    (hH.exact (ShortComplex.mk f (cokernel.π f) (cokernel.condition f))
      (ShortComplex.exact_of_g_is_cokernel _ (cokernelIsCokernel f)) t).1 ht
  have ez : ∀ {H : FibreFunctor.{w, v, u} R C} (_ : H.IsExact) {A B : C} (f : A ⟶ B) (s : H.obj A),
      H.map (cokernel.π f) (H.map f s) = 0 := fun {H} hH A B f s => by
    rw [← H.map_comp, cokernel.condition, hH.map_zero]
  -- on `G`, the vector `y` is in the kernel for `q` but not for `q0`
  have hq : G.map q (G.mu X Y (x ⊗ₜ y)) = 0 := by rw [← w2]; exact ez hG p2 w
  have hq0 : G.map q0 (G.mu X Y (x ⊗ₜ y)) ≠ 0 := fun h => by
    obtain ⟨k, hk⟩ := ex hG j _ h
    have h3 : G.map p2 (w - G.map (kernel.ι p1) k) = 0 := by
      rw [LinearMap.map_sub, w2, ← G.map_comp, hk, sub_self]
    obtain ⟨k', hk'⟩ := hG.exists_kernel p2 h3
    have h4 : G.map (kernel.ι p2 ≫ p1) k' = G.unit 1 := by
      rw [G.map_comp, hk', LinearMap.map_sub, w1, ← G.map_comp, kernel.condition, hG.map_zero,
        sub_zero]
    have h5 : F.unit.symm.toLinearMap ∘ₗ F.map (kernel.ι p2 ≫ p1) = 0 := LinearMap.ext fun ζ => by
      rw [LinearMap.comp_apply, F.map_comp]
      refine (hF12 _).trans ?_
      rw [← F.map_comp, kernel.condition, hF.map_zero, map_zero, LinearMap.zero_apply]
    refine h10 ?_
    rw [← hone, ← h4, ← tc_dinat, h5, map_zero, LinearMap.zero_apply]
  have comp : ∀ (H : FibreFunctor.{w, v, u} R C) (t : H.obj X),
      H.map q ∘ₗ mu₂ X Y t = H.map r ∘ₗ (H.map q0 ∘ₗ mu₂ X Y t) := fun H t =>
    LinearMap.ext fun s => by
      change H.map q _ = H.map r (H.map q0 _)
      rw [← H.map_comp, hr]
  haveI : ∀ H : FibreFunctor.{w, v, u} R C, Module.Finite R (H.obj Y) :=
    fun H => (fibreComodule H Y).finite
  have g1 := finrank_range_comp_eq_iff hR (G.map q0 ∘ₗ mu₂ X Y x) (G.map r)
  have f1 := finrank_range_comp_eq_iff hR (F.map q0 ∘ₗ mu₂ X Y (th p X x)) (F.map r)
  rw [← comp, finrank_range_eq hm hR hF hG sF sG h1 hX q x,
    finrank_range_eq hm hR hF hG sF sG h1 hX q0 x] at g1
  rw [← comp, g1] at f1
  refine hq0 (f1.2 ?_ y ?_)
  · intro y' hy'
    have h6 : F.map q (F.mu X Y (th p X x ⊗ₜ y')) = 0 :=
      (LinearMap.congr_fun (comp F (th p X x)) y').trans hy'
    obtain ⟨ζ, hζ⟩ := ex hF p2 _ h6
    have h7 : F.map p1 ζ = 0 := by
      have h8 := hF12 ζ
      rw [hζ, hΨ] at h8
      exact F.unit.symm.injective (h8.trans (map_zero _).symm)
    obtain ⟨k, hk⟩ := hF.exists_kernel p1 h7
    change F.map q0 (F.mu X Y (th p X x ⊗ₜ y')) = 0
    have h9 : F.map p2 ζ = F.map j k := by rw [← hk, ← F.map_comp]
    rw [← hζ, h9]
    exact ez hF j k
  · exact (LinearMap.congr_fun (comp G x) y).symm.trans hq

end MathlibExt.FibreIsom
