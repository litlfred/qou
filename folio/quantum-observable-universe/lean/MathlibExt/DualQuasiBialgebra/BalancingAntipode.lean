import MathlibExt.DualQuasiBialgebra.CharacterBalancing

/-!
# A balancing and the antipode

`H` is a Hopf algebra over a commutative ring with a dual quasitriangular form, and `θ` is a balancing.

* `balancing_antipode`: if `θ(S(a)) = θ(a)` on the coefficients of one corepresentation that generates the algebra, this
  holds for every `a`. Both sides obey the same rule on products, because `r(S(a), S(b)) = r(a, b)`.
* `coact_shift`: for an invariant pairing `e` of two comodules, `e(x₀, y) x₁ = e(x, y₀) S(y₁)`.
* `twist_moves`: if `θ(S(a)) = θ(a)`, the twist can be moved across every pairing of comodules,
  `e(T x, y) = e(x, T y)`. In particular the twist of a dual is the dual of the twist.

The argument is the one of `CompactQuantumMetrics.OqSU2TimeSymmetricHaar` and `CompactQuantumMetrics.OqSU2StrandUniverse`
for degree two.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory

namespace DualQuasiBialgebra.CharacterBalancing

universe u
variable {R H : Type u} [CommRing R] [Ring H] [HopfAlgebra R H]

local notation "S" => HopfAlgebra.antipode R (A := H)

section Antipode

variable (u : (Functional R (H ⊗[R] H))ˣ)

local notation "r" => form u

variable
  (h_left : ∀ a b c, u.1 ((a * b) ⊗ₜ c) = TensorProduct.lid R R (TensorProduct.map (u.1.lin ∘ₗ TensorProduct.mk R H H a)
    (u.1.lin ∘ₗ TensorProduct.mk R H H b) (Coalgebra.comul (R := R) c)))
  (h_right : ∀ a b c, u.1 (a ⊗ₜ (b * c)) = TensorProduct.lid R R (TensorProduct.map
    (u.1.lin ∘ₗ (TensorProduct.mk R H H).flip c) (u.1.lin ∘ₗ (TensorProduct.mk R H H).flip b) (Coalgebra.comul (R := R) a)))
  (h_comm : ∀ t, mulHom R H (swap R H H (actR u.1 t)) = mulHom R H (actL u.1 t))
  (hS : DualComodule.IsAntipode R (HopfAlgebra.antipode R (A := H)))
  (Θ : Balancing (Quasitriangular.ofBialgebra u h_left h_right h_comm))

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H} {D : κ → κ → H}

/-- The double braiding, as a functional. -/
noncomputable def double : Functional R (H ⊗[R] H) := pull (swap R H H) u.1 * u.1

theorem double_corep (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    double u (C i j ⊗ₜ D k l) = ∑ a, ∑ b, r (D k b) (C i a) * r (C a j) (D b l) := conv_corep hC hD _ _ i j k l

/-- A balancing on a product. -/
theorem balancing_mul (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    Θ.θ.1 (C i j * D k l) = ∑ p, ∑ m, (Θ.θ.1 (C i p) * Θ.θ.1 (D k m)) * ∑ a, ∑ b, r (D m b) (C p a) * r (C a j) (D b l) := by
  have h := congrArg (fun f : Functional R (H ⊗[R] H) => f (C i j ⊗ₜ D k l)) Θ.mul
  refine h.trans ((conv_corep hC hD _ _ i j k l).trans ?_)
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
  exact congrArg₂ (· * ·) (drop_corep hC hD _ _ i p k m) (double_corep u hC hD p j m l)

/-- A balancing on a product, with the double braiding first. -/
theorem balancing_mul' (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    Θ.θ.1 (C i j * D k l) = ∑ p, ∑ m, (Θ.θ.1 (C p j) * Θ.θ.1 (D m l)) * ∑ a, ∑ b, r (D k b) (C i a) * r (C a p) (D b m) := by
  have hc : actL Θ.θ.1 = actR Θ.θ.1 := LinearMap.ext Θ.central
  have hR : ∀ v : Functional R (H ⊗[R] H), pull (dropR R H H) Θ.θ.1 * v = v * pull (dropR R H H) Θ.θ.1 := fun v =>
    Convolution.ext fun x => by rw [mul_eq_actL, mul_eq_actR, actL_dropR, actR_dropR, hc]
  have hL : ∀ v : Functional R (H ⊗[R] H), pull (dropL R H H) Θ.θ.1 * v = v * pull (dropL R H H) Θ.θ.1 := fun v =>
    Convolution.ext fun x => by rw [mul_eq_actL, mul_eq_actR, actL_dropL, actR_dropL, hc]
  have h0 : pull (mulHom R H) Θ.θ.1 = pull (dropR R H H) Θ.θ.1 * pull (dropL R H H) Θ.θ.1 * double u := Θ.mul
  rw [mul_assoc, hL, ← mul_assoc, hR, mul_assoc] at h0
  refine (congrArg (fun f : Functional R (H ⊗[R] H) => f (C i j ⊗ₜ D k l)) h0).trans ?_
  refine (conv_corep hC hD _ _ i j k l).trans ?_
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
  rw [drop_corep hC hD, double_corep u hC hD, mul_comm]

include hS in
/-- The rule on products for the composite with the antipode. -/
theorem balancing_antipode_mul (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    Θ.θ.1 (S (C i j * D k l)) = ∑ p, ∑ m, (Θ.θ.1 (S (C p j)) * Θ.θ.1 (S (D m l))) *
      ∑ a, ∑ b, r (D k b) (C i a) * r (C a p) (D b m) := by
  rw [HopfAlgebra.antipode_mul_antidistrib]
  refine (balancing_mul u h_left h_right h_comm Θ (isCorep_antipode hS hD) (isCorep_antipode hS hC) l k j i).trans ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun m _ => ?_
  rw [mul_comm (Θ.θ.1 (S (D m l)))]
  refine congrArg _ ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [r_antipode_antipode u h_left h_right hS hC hD, r_antipode_antipode u h_left h_right hS hD hC, mul_comm]

include hS in
/-- **A balancing is invariant under the antipode**, if it is on a corepresentation that generates the algebra. -/
theorem balancing_antipode {n : ℕ} {X : Fin n → Fin n → H} (hX : Corep (R := R) X)
    (hs : Algebra.adjoin R (Set.range fun p : Fin n × Fin n => X p.1 p.2) = ⊤)
    (h : ∀ i j, Θ.θ.1 (S (X i j)) = Θ.θ.1 (X i j)) (x : H) : Θ.θ.1 (S x) = Θ.θ.1 x := by
  let W : Submodule R H := Submodule.span R {y | ∃ (m : ℕ) (C : Fin m → Fin m → H), Corep (R := R) C ∧
    (∀ i j, Θ.θ.1 (S (C i j)) = Θ.θ.1 (C i j)) ∧ ∃ i j, y = C i j}
  have h1 : (1 : H) ∈ W := Submodule.subset_span ⟨1, fun _ _ => 1, isCorep_reindex isCorep_one (Equiv.ofUnique (Fin 1) Unit),
    fun _ _ => congrArg _ HopfAlgebra.antipode_one, 0, 0, rfl⟩
  have hx : x ∈ W := by
    have hx : x ∈ Algebra.adjoin R (Set.range fun p : Fin n × Fin n => X p.1 p.2) := hs ▸ Algebra.mem_top
    induction hx using Algebra.adjoin_induction with
    | mem x hx => obtain ⟨p, rfl⟩ := hx; exact Submodule.subset_span ⟨n, X, hX, h, p.1, p.2, rfl⟩
    | algebraMap c => rw [Algebra.algebraMap_eq_smul_one]; exact Submodule.smul_mem _ c h1
    | add a b _ _ ha hb => exact Submodule.add_mem _ ha hb
    | mul a b _ _ ha hb =>
      refine Submodule.span_induction₂ (p := fun a b _ _ => a * b ∈ W) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ha hb
      · rintro _ _ ⟨m, D, hD, hD', i, j, rfl⟩ ⟨m', E, hE, hE', k, l, rfl⟩
        refine Submodule.subset_span ⟨m * m', _, isCorep_reindex (isCorep_mul hD hE) finProdFinEquiv.symm, fun i j => ?_,
          finProdFinEquiv (i, k), finProdFinEquiv (j, l), by simp⟩
        refine (balancing_antipode_mul u h_left h_right h_comm hS Θ hD hE _ _ _ _).trans
          (Eq.trans ?_ (balancing_mul' u h_left h_right h_comm Θ hD hE _ _ _ _).symm)
        simp only [hD', hE']
      · intro b _; rw [zero_mul]; exact Submodule.zero_mem _
      · intro a _; rw [mul_zero]; exact Submodule.zero_mem _
      · intro a b c _ _ _ h h'; rw [add_mul]; exact Submodule.add_mem _ h h'
      · intro a b c _ _ _ h h'; rw [mul_add]; exact Submodule.add_mem _ h h'
      · intro c a b _ _ h; rw [smul_mul_assoc]; exact Submodule.smul_mem _ c h
      · intro c a b _ _ h; rw [mul_smul_comm]; exact Submodule.smul_mem _ c h
  change Θ.θ.1.lin (S x) = Θ.θ.1.lin x
  induction hx using Submodule.span_induction with
  | mem x hx => obtain ⟨m, C, hC, hC', i, j, rfl⟩ := hx; exact hC' i j
  | zero => simp
  | add a b _ _ ha hb => rw [map_add, map_add, map_add, ha, hb]
  | smul c a _ ha => rw [map_smul, map_smul, map_smul, ha]

end Antipode

/-! ### Pairings of comodules -/

/-- `x ⊗ (y ⊗ a) ↦ e(x₀, y) x₁ a`. -/
noncomputable def pairL {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (x : X.carrier) :
    Y.carrier ⊗[R] H →ₗ[R] H :=
  TensorProduct.lid R (H) ∘ₗ TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (H)) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R X.carrier (H) Y.carrier (H)).toLinearMap ∘ₗ
      TensorProduct.mk R _ _ (X.coaction.ρ x)

/-- `y ⊗ a ↦ y₀ ⊗ y₁ a`. -/
noncomputable def coactMul (Y : Comod (ofBialgebra R H)) : Y.carrier ⊗[R] H →ₗ[R] Y.carrier ⊗[R] H :=
  TensorProduct.map .id (LinearMap.mul' R (H)) ∘ₗ (TensorProduct.assoc R Y.carrier (H) (H)).toLinearMap ∘ₗ
    TensorProduct.map Y.coaction.ρ .id

theorem pairL_mul {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (x : X.carrier) (t : Y.carrier ⊗[R] H) (b : H) :
    pairL e x (TensorProduct.map .id (LinearMap.mulRight R b) t) = pairL e x t * b := by
  induction t with
  | add t u ht hu => simp only [map_add, ht, hu, _root_.add_mul]
  | tmul y a =>
    suffices h : ∀ z : X.carrier ⊗[R] H,
        TensorProduct.lid R (H) (TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (H))
          (TensorProduct.tensorTensorTensorComm R X.carrier (H) Y.carrier (H) (z ⊗ₜ (y ⊗ₜ (a * b))))) =
        TensorProduct.lid R (H) (TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (H))
          (TensorProduct.tensorTensorTensorComm R X.carrier (H) Y.carrier (H) (z ⊗ₜ (y ⊗ₜ a)))) * b from
      h (X.coaction.ρ x)
    intro z
    induction z with
    | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw, _root_.add_mul]
    | tmul x' c =>
      change e.lin (x' ⊗ₜ y) • (c * (a * b)) = (e.lin (x' ⊗ₜ y) • (c * a)) * b
      rw [smul_mul_assoc, _root_.mul_assoc]

/-- The pairing is a map of comodules. -/
theorem pairL_coact {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (x : X.carrier) (y : Y.carrier) :
    pairL e x (Y.coaction.ρ y) = (e.lin (x ⊗ₜ[R] y) : R) • (1 : H) := by
  have h : (e.lin (x ⊗ₜ[R] y) : R) ⊗ₜ[R] (1 : H) = TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) .id
      (TensorProduct.map .id (LinearMap.mul' R (H)) (TensorProduct.tensorTensorTensorComm R X.carrier (H)
        Y.carrier (H) (X.coaction.ρ x ⊗ₜ[R] Y.coaction.ρ y))) := e.covariant (x ⊗ₜ[R] y)
  rw [← LinearMap.comp_apply (TensorProduct.map _ _), ← TensorProduct.map_comp, LinearMap.comp_id, LinearMap.id_comp] at h
  exact (congrArg (TensorProduct.lid R (H)) h).symm

theorem pairL_coactMul {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (x : X.carrier) (t : Y.carrier ⊗[R] H) :
    pairL e x (coactMul Y t) = TensorProduct.lid R (H)
      (TensorProduct.map ((e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) ∘ₗ TensorProduct.mk R _ _ x) .id t) := by
  induction t with
  | add t u ht hu => simp only [map_add, ht, hu]
  | tmul y b =>
    have h : coactMul Y (y ⊗ₜ[R] b) = TensorProduct.map .id (LinearMap.mulRight R b) (Y.coaction.ρ y) := by
      change TensorProduct.map .id (LinearMap.mul' R (H)) (TensorProduct.assoc R Y.carrier (H) (H)
        (Y.coaction.ρ y ⊗ₜ[R] b)) = _
      generalize Y.coaction.ρ y = z
      induction z with
      | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw]
      | tmul y' c => rfl
    rw [h, pairL_mul, pairL_coact]
    change (e.lin (x ⊗ₜ[R] y) • (1 : H)) * b = e.lin (x ⊗ₜ[R] y) • b
    rw [smul_mul_assoc, _root_.one_mul]

theorem mul_antipode_apply (b : H) : LinearMap.mul' R H (TensorProduct.map .id S (Coalgebra.comul (R := R) b)) =
    Coalgebra.counit (R := R) b • (1 : H) :=
  (HopfAlgebra.mul_antipode_lTensor_comul_apply b).trans (Algebra.algebraMap_eq_smul_one _)

/-- `y₀ ⊗ y₁ S(y₂) = y ⊗ 1`. -/
theorem coactMul_antipode (Y : Comod (ofBialgebra R H)) (y : Y.carrier) :
    coactMul Y (TensorProduct.map .id S (Y.coaction.ρ y)) = y ⊗ₜ[R] (1 : H) := by
  have h1 : ∀ t : Y.carrier ⊗[R] H, coactMul Y (TensorProduct.map .id S t) =
      TensorProduct.map .id (LinearMap.mul' R (H) ∘ₗ TensorProduct.map .id S)
        (TensorProduct.assoc R Y.carrier (H) (H) (TensorProduct.map Y.coaction.ρ .id t)) := fun t => by
    induction t with
    | add t u ht hu => simp only [map_add, ht, hu]
    | tmul y b =>
      change TensorProduct.map .id (LinearMap.mul' R (H)) (TensorProduct.assoc R Y.carrier (H) (H)
        (Y.coaction.ρ y ⊗ₜ[R] S b)) = TensorProduct.map .id (LinearMap.mul' R (H) ∘ₗ TensorProduct.map .id S)
          (TensorProduct.assoc R Y.carrier (H) (H) (Y.coaction.ρ y ⊗ₜ[R] b))
      generalize Y.coaction.ρ y = z
      induction z with
      | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw]
      | tmul y' c => rfl
  rw [h1, Y.coaction.coassoc]
  have h2 : ∀ t : Y.carrier ⊗[R] H, TensorProduct.map .id (LinearMap.mul' R (H) ∘ₗ TensorProduct.map .id S)
      (TensorProduct.map .id Coalgebra.comul t) =
        TensorProduct.rid R Y.carrier (TensorProduct.map .id Coalgebra.counit t) ⊗ₜ[R] (1 : H) := fun t => by
    induction t with
    | add t u ht hu => simp only [map_add, ht, hu, TensorProduct.add_tmul]
    | tmul y b =>
      change y ⊗ₜ[R] LinearMap.mul' R (H) (TensorProduct.map .id S (Coalgebra.comul (R := R) b)) =
        (Coalgebra.counit (R := R) b • y) ⊗ₜ[R] (1 : H)
      rw [mul_antipode_apply, TensorProduct.tmul_smul, TensorProduct.smul_tmul']
  rw [h2, Y.coaction.rid_counit]

/-- **Invariance, one factor at a time**: `e(x₀, y) x₁ = e(x, y₀) S(y₁)`. -/
theorem coact_shift {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (x : X.carrier) (y : Y.carrier) :
    pairL e x (y ⊗ₜ[R] (1 : H)) = S (TensorProduct.lid R (H)
      (TensorProduct.map ((e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) ∘ₗ TensorProduct.mk R _ _ x) .id (Y.coaction.ρ y))) := by
  rw [← coactMul_antipode, pairL_coactMul]
  generalize Y.coaction.ρ y = z
  induction z with
  | add z w hz hw => simp only [map_add, hz, hw]
  | tmul y' c => exact (map_smul S _ _).symm

theorem act_left {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (f : H →ₗ[R] R) (y : Y.carrier) (z : X.carrier ⊗[R] H) :
    f (TensorProduct.lid R (H) (TensorProduct.map (e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) (LinearMap.mul' R (H))
      (TensorProduct.tensorTensorTensorComm R X.carrier (H) Y.carrier (H) (z ⊗ₜ (y ⊗ₜ (1 : H)))))) =
      e.lin (TensorProduct.rid R _ (TensorProduct.map .id f z) ⊗ₜ[R] y) := by
  induction z with
  | add z w hz hw => simp only [TensorProduct.add_tmul, map_add, hz, hw]
  | tmul x' c =>
    change f ((e.lin (x' ⊗ₜ y) : R) • (c * 1)) = e.lin ((f c • x') ⊗ₜ[R] y)
    rw [_root_.mul_one, map_smul, ← TensorProduct.smul_tmul', map_smul]
    exact mul_comm _ _

theorem act_right {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) (f : H →ₗ[R] R) (x : X.carrier) (z : Y.carrier ⊗[R] H) :
    f (TensorProduct.lid R (H) (TensorProduct.map ((e.lin : X.carrier ⊗[R] Y.carrier →ₗ[R] R) ∘ₗ
      TensorProduct.mk R _ _ x) .id z)) = e.lin (x ⊗ₜ[R] TensorProduct.rid R _ (TensorProduct.map .id f z)) := by
  induction z with
  | add z w hz hw => simp only [TensorProduct.tmul_add, map_add, hz, hw]
  | tmul y' c =>
    change f ((e.lin (x ⊗ₜ y') : R) • c) = e.lin (x ⊗ₜ[R] (f c • y'))
    rw [map_smul, TensorProduct.tmul_smul, map_smul]
    exact mul_comm _ _

/-- **The twist can be moved across every pairing**, if the balancing is invariant under the antipode. -/
theorem twist_moves {T : Quasitriangular (ofBialgebra R H)} (Θ : Balancing T) (h : ∀ a, Θ.θ.1 (S a) = Θ.θ.1 a)
    {X Y : Comod (ofBialgebra R H)} (e : X ⊗ Y ⟶ 𝟙_ (Comod (ofBialgebra R H))) :
    Comod.twistHom Θ X ▷ Y ≫ e = X ◁ Comod.twistHom Θ Y ≫ e :=
  Comod.Hom.ext (TensorProduct.ext' fun x y =>
    (act_left e Θ.θ.1.lin y (X.coaction.ρ x)).symm.trans ((congrArg Θ.θ.1.lin (coact_shift e x y)).trans
      ((h _).trans (act_right e Θ.θ.1.lin x (Y.coaction.ρ y)))))

end DualQuasiBialgebra.CharacterBalancing
