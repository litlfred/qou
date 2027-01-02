import MathlibExt.TileIntegral.DegreeTransvection

/-!
# General position by determinants

The units that `MathlibExt.TileIntegral.Degree.Colouring.General` asks for are determinants of the linear maps of the regions, some of them with the last
row or the last column replaced. So they can be computed in the ring of the entries, and then mapped to any other ring. `Colouring.Dets C P` says that all
these determinants have the property `P`; it is decidable for a finite diagram.
-/

set_option autoImplicit false

open MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)

/-- The leading minor with the last row replaced by `x`. -/
def rowDet (g : ℕ → ℕ → R) (x : ℕ → R) (a : ℕ) : R := lead (fun i j => if i = a then x j else g i j) (a + 1)

/-- The leading minor with the last column replaced by `y`. -/
def colDet (g : ℕ → ℕ → R) (y : ℕ → R) (a : ℕ) : R := lead (fun i j => if j = a then y i else g i j) (a + 1)

/-- The leading minor with the last row and the last column replaced, and a zero in the corner. -/
def bothDet (g : ℕ → ℕ → R) (x y : ℕ → R) (a : ℕ) : R :=
  lead (fun i j => if i = a then (if j = a then 0 else x j) else if j = a then y i else g i j) (a + 1)

theorem lead_map (g : ℕ → ℕ → R) (a : ℕ) : lead (fun i j => φ (g i j)) a = φ (lead g a) := by
  simp only [lead, map_sum, Units.smul_def, map_zsmul, map_prod]

theorem rowDet_map (g : ℕ → ℕ → R) (x : ℕ → R) (a : ℕ) : rowDet (fun i j => φ (g i j)) (φ ∘ x) a = φ (rowDet g x a) := by
  rw [rowDet, rowDet, ← lead_map]; congr 1; ext i j; split_ifs <;> rfl

theorem colDet_map (g : ℕ → ℕ → R) (x : ℕ → R) (a : ℕ) : colDet (fun i j => φ (g i j)) (φ ∘ x) a = φ (colDet g x a) := by
  rw [colDet, colDet, ← lead_map]; congr 1; ext i j; split_ifs <;> rfl

theorem bothDet_map (g : ℕ → ℕ → R) (x y : ℕ → R) (a : ℕ) : bothDet (fun i j => φ (g i j)) (φ ∘ x) (φ ∘ y) a = φ (bothDet g x y a) := by
  rw [bothDet, bothDet, ← lead_map]; congr 1; ext i j; split_ifs <;> simp

/-- The values inside the triangle of a crossing and their differences have the property `P`. -/
def TriP (k : ℕ) (b r t μ κ : ℕ → R) (P : R → Prop) : Prop :=
  (∀ j ≤ k, ∀ i < j, P (b i * t j + μ i * κ j)) ∧
    (∀ j < k, ∀ i < j, P (r (j + 1) * (b i * t j + μ i * κ j) - r j * (b i * t (j + 1) + μ i * κ (j + 1)))) ∧
    ∀ j ≤ k, ∀ i < j, P (r (i + 1) * (b i * t j + μ i * κ j) - r i * (b (i + 1) * t j + μ (i + 1) * κ j))

instance (k : ℕ) (b r t μ κ : ℕ → R) (P : R → Prop) [DecidablePred P] : Decidable (TriP k b r t μ κ P) := by unfold TriP; infer_instance

theorem TriP.generic {k : ℕ} {b r t μ κ : ℕ → R} (h : TriP k b r t μ κ fun x => IsUnit (φ x)) {b' r' t' : ℕ → Sˣ} {μ' κ' : ℕ → S}
    (hb : ∀ a ≤ k, (b' a : S) = φ (b a)) (hr : ∀ a ≤ k, (r' a : S) = φ (r a)) (ht : ∀ a ≤ k, (t' a : S) = φ (t a))
    (hμ : ∀ a ≤ k, μ' a = φ (μ a)) (hκ : ∀ a ≤ k, κ' a = φ (κ a)) : Generic k b' r' t' μ' κ' where
  Y i j hij hj := by
    have := h.1 j hj i hij
    rw [tri, hb i (by omega), ht j hj, hμ i (by omega), hκ j hj]; simpa using this
  W i j hij hj := by
    have := h.2.1 j hj i hij
    rw [tri, tri, hb i (by omega), ht j hj.le, hμ i (by omega), hκ j hj.le, ht _ hj, hκ _ hj, hr _ hj, hr _ hj.le]; simpa using this
  Z i j hij _ hj := by
    have := h.2.2 j hj i hij
    rw [tri, tri, hb i (by omega), ht j hj, hμ i (by omega), hκ j hj, hb (i + 1) (by omega), hμ (i + 1) (by omega), hr _ (by omega), hr _ (by omega)]
    simpa using this

/-- The coefficients at a crossing after a ring homomorphism. -/
def Matrices.map {k : ℕ} (M : Matrices R k) : Matrices S k where
  g i j := φ (M.g i j)
  ξ := φ ∘ M.ξ
  η := φ ∘ M.η
  p := φ ∘ M.p
  m := φ ∘ M.m
  c := φ M.c
  d := φ M.d
  cd := by rw [← map_mul, M.cd, map_zero]

/-- The first mixed sequence, by determinants. -/
def Matrices.μD {k : ℕ} (M : Matrices R k) (a : ℕ) : R := -bothDet M.g M.ξ M.m a - lead M.g a * M.c

/-- The second mixed sequence, by determinants. -/
def Matrices.κD {k : ℕ} (M : Matrices R k) (a : ℕ) : R := lead M.g a * M.d + bothDet M.g M.η M.p a

theorem Matrices.μ_map {k : ℕ} (M : Matrices R k) {a : ℕ} (h : IsUnit (φ (lead M.g a))) : (M.map φ).μ a = φ (M.μD a) := by
  rw [μ, mul_sub, lead_mul_pair _ _ (by rw [Matrices.map, lead_map]; exact h)]
  change -bothDet (fun i j => φ (M.g i j)) (φ ∘ M.ξ) (φ ∘ M.m) a - lead (fun i j => φ (M.g i j)) a * φ M.c = _
  rw [bothDet_map, lead_map, μD]; simp

theorem Matrices.κ_map {k : ℕ} (M : Matrices R k) {a : ℕ} (h : IsUnit (φ (lead M.g a))) : (M.map φ).κ a = φ (M.κD a) := by
  rw [κ, mul_sub, lead_mul_pair _ _ (by rw [Matrices.map, lead_map]; exact h)]
  change lead (fun i j => φ (M.g i j)) a * φ M.d - -bothDet (fun i j => φ (M.g i j)) (φ ∘ M.η) (φ ∘ M.p) a = _
  rw [bothDet_map, lead_map, κD]; simp

namespace Colouring

variable {κ χ : Type*} {k : ℕ} {c : χ → Crossing κ} (C : Colouring k c R)

/-- A linear map of `Rᵏ` after a ring homomorphism: its coefficients are mapped. -/
def mapEnd (g : Module.End R (Fin k → R)) : Module.End S (Fin k → S) where
  toFun w i := ∑ j, φ (g (Pi.single j 1) i) * w j
  map_add' s t := by ext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c s := by ext i; simp [Finset.mul_sum, mul_left_comm]

/-- A covector after a ring homomorphism. -/
def mapDual (x : Module.Dual R (Fin k → R)) : Module.Dual S (Fin k → S) where
  toFun w := ∑ j, φ (x (Pi.single j 1)) * w j
  map_add' s t := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' c s := by simp [Finset.mul_sum, mul_left_comm]

theorem mapDual_comp (x : Module.Dual R (Fin k → R)) (v : Fin k → R) : mapDual φ x (φ ∘ v) = φ (x v) := by
  rw [lin_sum x v]; simp [mapDual, mul_comm]

theorem mapEnd_comp (g : Module.End R (Fin k → R)) (v : Fin k → R) : mapEnd φ g (φ ∘ v) = φ ∘ g v := by
  ext i; rw [lin_sum g v]; simp [mapEnd, mul_comm]

theorem single_comp (j : Fin k) : (Pi.single j 1 : Fin k → S) = φ ∘ Pi.single j 1 := by
  ext i; by_cases h : i = j <;> simp [Pi.single_apply, h]

theorem mapEnd_transv (g : Module.End R (Fin k → R)) (v : Fin k → R) (x : Module.Dual R (Fin k → R)) :
    mapEnd φ (g * transv v x) = mapEnd φ g * transv (φ ∘ v) (mapDual φ x) := by
  refine lin_ext fun j => ?_
  rw [transv_apply, single_comp φ, mapEnd_comp, mapEnd_comp, mapEnd_comp, mapDual_comp, transv_apply]
  ext i; simp

theorem map_smul' (z : Rˣ) (x : Module.Dual R (Fin k → R)) : Units.map (φ : R →* S) z • mapDual φ x = mapDual φ (z • x) := by
  refine lin_ext fun j => ?_
  rw [single_comp φ, LinearMap.smul_apply, mapDual_comp, mapDual_comp]; simp [Units.smul_def]

theorem map_add_smul (x y : Module.Dual R (Fin k → R)) (z : R) : mapDual φ (x + z • y) = mapDual φ x + φ z • mapDual φ y := by
  refine lin_ext fun j => ?_
  rw [single_comp φ, LinearMap.add_apply, LinearMap.smul_apply, mapDual_comp, mapDual_comp, mapDual_comp]; simp

theorem ofEnd_map (g : Module.End R (Fin k → R)) : ofEnd (mapEnd φ g) = fun i j => φ (ofEnd g i j) := by
  ext i j; simp only [ofEnd]; split_ifs
  · rw [single_comp φ, mapEnd_comp]; rfl
  · simp

theorem ofVec_map (v : Fin k → R) : ofVec (φ ∘ v) = φ ∘ ofVec v := by
  ext i; simp only [ofVec, Function.comp]; split_ifs <;> simp

theorem ofDual_map (x : Module.Dual R (Fin k → R)) : ofDual (mapDual φ x) = φ ∘ ofDual x := by
  rw [ofDual, ofDual, ← ofVec_map]; congr 1; ext j; rw [single_comp φ, mapDual_comp]; rfl

/-- A colouring after a ring homomorphism. -/
def map : Colouring k c S where
  g r := mapEnd φ (C.g r)
  x e := mapDual φ (C.x e)
  v y := φ ∘ C.v y
  u y := φ ∘ C.u y
  det r := by rw [← lead_ofEnd, ofEnd_map, lead_map, lead_ofEnd]; exact (C.det r).map φ
  bot y := by rw [C.bot, mapEnd_transv]
  top y := by rw [C.top, mapEnd_transv]
  z₁ y := Units.map (φ : R →* S) (C.z₁ y)
  z₂ y := Units.map (φ : R →* S) (C.z₂ y)
  pos y hs := by
    obtain ⟨h1, h2, h3⟩ := C.pos y hs
    rw [h1, mapEnd_transv, map_smul', h2, map_smul', h3, map_add_smul, mapDual_comp]; exact ⟨rfl, rfl, rfl⟩
  neg y hs := by
    obtain ⟨h1, h2, h3⟩ := C.neg y hs
    rw [h1, mapEnd_transv, map_smul', h2, map_smul', h3, map_add_smul, mapDual_comp]; exact ⟨rfl, rfl, rfl⟩

/-- **The determinants of a colouring** have the property `P`. -/
def Dets (P : R → Prop) : Prop :=
  (∀ r, ∀ a ≤ k, P (lead (ofEnd (C.g r)) a)) ∧
  (∀ y, ∀ a < k, P (rowDet (ofEnd (C.g (c y).lft)) (ofDual (C.x ((c y).lft, (c y).bot))) a) ∧
    P (rowDet (ofEnd (C.g (c y).bot)) (ofDual (C.x ((c y).bot, (c y).rgt))) a) ∧
    P (rowDet (ofEnd (C.g (c y).lft)) (ofDual (C.x ((c y).lft, (c y).top))) a) ∧
    P (rowDet (ofEnd (C.g (c y).top)) (ofDual (C.x ((c y).top, (c y).rgt))) a) ∧
    P (colDet (ofEnd (C.g (c y).bot)) ((C.at' y).m + (C.at' y).c • (C.at' y).p) a) ∧
    P (colDet (ofEnd (C.g (c y).top)) ((C.at' y).p + (C.at' y).d • (C.at' y).m) a)) ∧
  (∀ y, (c y).s = 1 → TriP k (lead (ofEnd (C.g (c y).bot))) (lead (ofEnd (C.g (c y).rgt))) (lead (ofEnd (C.g (c y).top))) (C.at' y).μD (C.at' y).κD P) ∧
  ∀ y, (c y).s = -1 → TriP k (rev k (lead (ofEnd (C.g (c y).bot)))) (rev k (lead (ofEnd (C.g (c y).rgt)))) (rev k (lead (ofEnd (C.g (c y).top))))
    (rev k (-(C.at' y).μD)) (rev k (-(C.at' y).κD)) P

instance [Fintype κ] [Fintype χ] (P : R → Prop) [DecidablePred P] : Decidable (C.Dets P) := by unfold Dets; infer_instance

theorem at_map (y : χ) : (C.map φ).at' y = (C.at' y).map φ := by
  simp only [at', map, Matrices.map, ofEnd_map, ofVec_map, ofDual_map, mapEnd_comp, mapDual_comp, Matrices.mk.injEq, true_and]
  constructor <;> split_ifs <;> simp

theorem comp_add_smul (x y : ℕ → R) (z : R) : φ ∘ x + φ z • (φ ∘ y) = φ ∘ (x + z • y) := by ext i; simp

/-- **General position by determinants.** If a ring homomorphism maps the determinants of a colouring to units, then the image of the colouring is in
general position. -/
theorem Dets.general {C : Colouring k c R} (h : C.Dets fun x => IsUnit (φ x)) : (C.map φ).General := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have m : ∀ r a, (C.map φ).minor r a = φ (lead (ofEnd (C.g r)) a) := fun r a => by rw [minor, map, ofEnd_map, lead_map]
  have hm : ∀ r, ∀ a ≤ k, IsUnit ((C.map φ).minor r a) := fun r a ha => by rw [m]; exact h1 r a ha
  have hc : ∀ e, ∀ a < k, (C.map φ).coord e a = φ (rowDet (ofEnd (C.g e.1)) (ofDual (C.x e)) a) := fun e a ha => by
    rw [coord, lead_mul_cov _ (hm e.1 a ha.le), ← rowDet_map, ← ofEnd_map, ← ofDual_map]; rfl
  have hv : ∀ r, ∀ a < k, ∀ y : ℕ → R, IsUnit (φ (colDet (ofEnd (C.g r)) y a)) → IsUnit (vec (ofEnd ((C.map φ).g r)) (φ ∘ y) a) := fun r a ha y hy => by
    refine isUnit_of_mul_isUnit_right (x := lead (ofEnd ((C.map φ).g r)) a) ?_
    rw [lead_mul_vec _ (hm r a ha.le)]
    rw [← colDet_map, ← ofEnd_map] at hy; exact hy
  have tv : ∀ r, ∀ a ≤ k, (toU ((C.map φ).minor r a) : S) = φ (lead (ofEnd (C.g r)) a) := fun r a ha => by rw [toU_val (hm r a ha), m]
  have hμ : ∀ y, ∀ a ≤ k, ((C.map φ).at' y).μ a = φ ((C.at' y).μD a) := fun y a ha => by rw [at_map]; exact Matrices.μ_map φ _ (h1 _ a ha)
  have hκ : ∀ y, ∀ a ≤ k, ((C.map φ).at' y).κ a = φ ((C.at' y).κD a) := fun y a ha => by rw [at_map]; exact Matrices.κ_map φ _ (h1 _ a ha)
  exact
    { minor := hm
      lb := fun y a ha => by rw [hc _ a ha]; exact (h2 y a ha).1
      br := fun y a ha => by rw [hc _ a ha]; exact (h2 y a ha).2.1
      lt := fun y a ha => by rw [hc _ a ha]; exact (h2 y a ha).2.2.1
      tr := fun y a ha => by rw [hc _ a ha]; exact (h2 y a ha).2.2.2.1
      p := fun y a ha _ => by
        rw [at_gb, at_map]
        exact (comp_add_smul φ _ _ _).symm ▸ hv _ a ha _ (h2 y a ha).2.2.2.2.1
      q := fun y a ha _ => by
        rw [at_gt, at_map]
        exact (comp_add_smul φ _ _ _).symm ▸ hv _ a ha _ (h2 y a ha).2.2.2.2.2
      pos := fun y hs => (h3 y hs).generic φ (tv _) (tv _) (tv _) (hμ y) (hκ y)
      neg := fun y hs => (h4 y hs).generic φ (fun a _ => tv _ _ (by omega)) (fun a _ => tv _ _ (by omega)) (fun a _ => tv _ _ (by omega))
        (fun a _ => by simp only [rev, Pi.neg_apply, map_neg]; rw [hμ y _ (by omega)])
        (fun a _ => by simp only [rev, Pi.neg_apply, map_neg]; rw [hκ y _ (by omega)]) }

end Colouring

end MathlibExt.TileIntegral.Degree
