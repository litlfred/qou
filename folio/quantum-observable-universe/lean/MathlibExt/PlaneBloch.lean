import MathlibExt.PlaneCrossRatio

/-!
# Chains on lines in a plane and the pre-Bloch group

Let `R` be a commutative ring with many units and `k` a `ℚ`-algebra. Let `Z_3` be the cycles in the alternating
chains on three lines in general position in `R²`.

* `PlaneBloch.toBloch`, `PlaneBloch.ofBloch`: the class of the cross-ratio gives an isomorphism
  `H_0(GL₂(R); Z_3) ≅ k ⊗ P(R)` with the pre-Bloch group.
-/

open TensorProduct AlternatingChains Config Submodule Module LineConfiguration CrossRatioAlternating
  PlaneCrossRatio MathlibExt.PlaneConfiguration MathlibExt.BlochSuslinAndGoncharovB3 groupHomology
open scoped Pointwise

universe u

namespace PlaneBloch

variable {R : Type u} [CommRing R]

local notation "X₂" => lines R (Fin 2 → R) 2

noncomputable section

/-- The vectors `(1, 0)`, `(0, 1)`, `(1, 1)`, `(1, u)`. -/
def stdVec (u : R) : Fin 4 → Fin 2 → R := ![![1, 0], ![0, 1], ![1, 1], ![1, u]]

theorem isBasis_of_area {u v : Fin 2 → R} (r : Rˣ) (h : area u v = r) : IsBasis u v := by
  rw [IsBasis, h]; exact r.isUnit

theorem areaUnit_eq {u v : Fin 2 → R} (h : IsBasis u v) (r : Rˣ) (hr : area u v = r) : areaUnit h = r :=
  Units.ext hr

theorem gen_std (u : AdmissibleUnit R) : Gen₄ (stdVec (u.u : R) 0) (stdVec (u.u : R) 1) (stdVec (u.u : R) 2)
    (stdVec (u.u : R) 3) where
  ab := isBasis_of_area 1 (by simp [stdVec, area])
  ac := isBasis_of_area 1 (by simp [stdVec, area])
  ad := isBasis_of_area u.u (by simp [stdVec, area])
  bc := isBasis_of_area (-1) (by simp [stdVec, area])
  bd := isBasis_of_area (-1) (by simp [stdVec, area])
  cd := isBasis_of_area (-u.oneSub) (by simp [stdVec, area, u.val_oneSub])

theorem pairwise_of_gen {v : Fin 4 → Fin 2 → R} (h : Gen₄ (v 0) (v 1) (v 2) (v 3)) :
    ∀ i j, i ≠ j → IsBasis (v i) (v j) := by
  intro i j hij
  have h₁ := isBasis_symm h.ab
  have h₂ := isBasis_symm h.ac
  have h₃ := isBasis_symm h.ad
  have h₄ := isBasis_symm h.bc
  have h₅ := isBasis_symm h.bd
  have h₆ := isBasis_symm h.cd
  have h₇ := h.ab
  have h₈ := h.ac
  have h₉ := h.ad
  have h₁₀ := h.bc
  have h₁₁ := h.bd
  have h₁₂ := h.cd
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | assumption

/-- The cross-ratio of four vectors. -/
abbrev cr {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : AdmissibleUnit R := crossRatio h.ab h.ac h.ad h.bc h.bd h.cd

theorem cr_congr {a b c d a' b' c' d' : Fin 2 → R} (h : Gen₄ a b c d) (h' : Gen₄ a' b' c' d') (ha : a = a')
    (hb : b = b') (hc : c = c') (hd : d = d') : cr h = cr h' := by
  subst ha; subst hb; subst hc; subst hd; rfl

theorem cr_std (u : AdmissibleUnit R) : cr (gen_std u) = u := AdmissibleUnit.ext_u (by
  change _ / _ = _
  rw [areaUnit_eq (gen_std u).ad u.u (by simp [stdVec, area]), areaUnit_eq (gen_std u).bc (-1) (by simp [stdVec, area]),
    areaUnit_eq (gen_std u).ac 1 (by simp [stdVec, area]), areaUnit_eq (gen_std u).bd (-1) (by simp [stdVec, area]),
    one_mul, mul_div_cancel_right])

variable (k : Type u) [CommRing k]

/-- The class of four lines with a given cross-ratio. -/
def stdClass (u : AdmissibleUnit R) : groupHomology ((lines R (Fin 2 → R) 2).Z k 3) 0 :=
  bdClass k X₂ (lines_mem (by norm_num) (pairwise_of_gen (gen_std u)))

theorem bdClass_congr {G V : Type u} [Group G] [MulAction G V] {X : Config G V} {n : ℕ} {x y : Fin (n + 1) → V}
    (h : x = y) (hx : x ∈ X.S (n + 1)) : bdClass k X hx = bdClass k X (h ▸ hx) := by subst h; rfl

/-- **The class of four lines depends only on the cross-ratio.** -/
theorem bdClass_eq_std {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) :
    bdClass k X₂ (lines_mem (by norm_num) hv) = stdClass k (cr (gen₄_of hv)) := by
  have hs : ∀ i j : Fin 3, i ≠ j → IsBasis ((![![1, 0], ![0, 1], ![1, 1]] : Fin 3 → Fin 2 → R) i)
      ((![![1, 0], ![0, 1], ![1, 1]] : Fin 3 → Fin 2 → R) j) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij |
      (refine isBasis_of_area 1 ?_; simp [area]; done) | (refine isBasis_of_area (-1) ?_; simp [area])
  obtain ⟨g, hg⟩ := exists_smul_eq_succ (N := 2) (lines_mem (n := 3) (by norm_num) (v := fun i => v i.castSucc)
    fun i j hij => hv _ _ fun h => hij (Fin.castSucc_injective _ h)) (lines_mem (by norm_num) hs)
  have hg' (i : Fin 3) : (R ∙ (g • v i.castSucc)) = R ∙ (![![1, 0], ![0, 1], ![1, 1]] : Fin 3 → Fin 2 → R) i := by
    rw [← smul_span_singleton]; exact congrFun hg i
  have hw : ∀ i j, i ≠ j → IsBasis (g • v i) (g • v j) := fun i j hij => (hv i j hij).smul g
  have hr (i : Fin 3) : ∃ r : Rˣ, (![![1, 0], ![0, 1], ![1, 1]] : Fin 3 → Fin 2 → R) i = r • g • v i.castSucc := by
    refine exists_unit_smul (hg' i) (w := g • v (Fin.last 3)) (hw _ _ (Fin.castSucc_lt_last i).ne)
  choose r hr using hr
  -- the last vector, scaled
  let w : Fin 2 → R := g • v 3
  have hr' : Gen₄ (r 0 • g • v 0) (r 1 • g • v 1) (r 2 • g • v 2) ((1 : Rˣ) • g • v 3) :=
    ⟨isBasis_smul (hw 0 1 (by decide)) _ _, isBasis_smul (hw 0 2 (by decide)) _ _,
      isBasis_smul (hw 0 3 (by decide)) _ _, isBasis_smul (hw 1 2 (by decide)) _ _,
      isBasis_smul (hw 1 3 (by decide)) _ _, isBasis_smul (hw 2 3 (by decide)) _ _⟩
  have e₀ : r 0 • g • v 0 = ![1, 0] := (hr 0).symm
  have e₁ : r 1 • g • v 1 = ![0, 1] := (hr 1).symm
  have e₂ : r 2 • g • v 2 = ![1, 1] := (hr 2).symm
  have hc : cr hr' = cr (gen₄_of hv) := (crossRatio_smul_smul (gen₄_of hw) (r 0) (r 1) (r 2) 1).trans
    (crossRatio_smul g (hv 0 1 (by decide)) (hv 0 2 (by decide)) (hv 0 3 (by decide)) (hv 1 2 (by decide))
      (hv 1 3 (by decide)) (hv 2 3 (by decide)))
  have hw' : Gen₄ ![1, 0] ![0, 1] ![1, 1] w := by
    have h := hr'
    rwa [e₀, e₁, e₂, one_smul] at h
  have hc' : cr hr' = cr hw' := cr_congr hr' hw' e₀ e₁ e₂ (one_smul _ _)
  let t := areaUnit hw'.ad
  let s := -areaUnit hw'.bd
  have ht : w 1 = t := by
    change w 1 = area ![1, 0] w
    simp [area]
  have hs' : w 0 = s := by
    change w 0 = ((-areaUnit hw'.bd : Rˣ) : R)
    rw [Units.val_neg, coe_areaUnit]
    simp [area]
  have hu : (cr (gen₄_of hv)).u = t / s := by
    rw [← hc, hc']
    change _ / _ = _
    rw [areaUnit_eq hw'.bc (-1) (by simp [area]), areaUnit_eq hw'.ac 1 (by simp [area]), one_mul,
      ← neg_div_neg_eq, mul_neg_one, neg_neg]
  have h₃ : (R ∙ w) = R ∙ (![1, ((cr (gen₄_of hv)).u : R)] : Fin 2 → R) := by
    have : w = s • (![1, ((cr (gen₄_of hv)).u : R)] : Fin 2 → R) := funext fun i => by
      fin_cases i
      · change w 0 = (s : R) * 1
        rw [mul_one, hs']
      · change w 1 = (s : R) * ((cr (gen₄_of hv)).u : R)
        rw [hu, ← Units.val_mul, mul_div_cancel, ht]
    rw [this]
    exact span_singleton_group_smul_eq R _ _
  have hx : g • (fun i => R ∙ v i) = fun i => R ∙ stdVec ((cr (gen₄_of hv)).u : R) i := funext fun i => by
    refine (smul_span_singleton g (v i)).trans ?_
    fin_cases i
    · exact hg' 0
    · exact hg' 1
    · exact hg' 2
    · exact h₃
  rw [← bdClass_smul k g (lines_mem (by norm_num) hv), bdClass_congr k hx]
  rfl

/-- The boundary of the boundary of five points is zero. -/
theorem sum_bdClass {G V : Type u} [Group G] [MulAction G V] {X : Config G V} {n : ℕ} {x : Fin (n + 2) → V}
    (hx : x ∈ X.S (n + 2)) : ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • bdClass k X (X.face_mem i hx) = 0 := by
  let F : X.chains k (n + 1) →ₗ[k] groupHomology (X.Z k n) 0 := (H0π (X.Z k n)).hom ∘ₗ (X.toZ k n).hom.toLinearMap
  have e : ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • (⟨wedge k (x ∘ i.succAbove), wedge_mem k (X.face_mem i hx)⟩ :
      X.chains k (n + 1)) = ⟨bd k (wedge k x), X.bd_mem k (n + 1) _ (wedge_mem k hx)⟩ := Subtype.ext (by
    rw [Submodule.coe_sum]; exact (bd_wedge k x).symm)
  have h := congrArg F e
  rw [map_sum] at h
  refine Eq.trans (Finset.sum_congr rfl fun i _ => (map_smul F _ _).symm) (h.trans ?_)
  refine Eq.trans (congrArg (H0π (X.Z k n)).hom (Subtype.ext ?_)) (map_zero (H0π (X.Z k n)).hom)
  exact bd_bd k (wedge k x)

/-- The vectors `(1, 0)`, `(0, 1)`, `(1, 1)`, `(1, x)`, `(1, y)`. -/
def fiveVec (x y : R) : Fin 5 → Fin 2 → R := ![![1, 0], ![0, 1], ![1, 1], ![1, x], ![1, y]]

theorem five_pairwise (p : RogersUnitPair R) (i j : Fin 5) (hij : i ≠ j) :
    IsBasis (fiveVec (p.x : R) p.y i) (fiveVec (p.x : R) p.y j) := by
  have hlt {i j : Fin 5} (hij : i < j) : IsBasis (fiveVec (p.x : R) p.y i) (fiveVec (p.x : R) p.y j) := by
    fin_cases i <;> fin_cases j <;> first
      | exact absurd hij (by decide)
      | (refine isBasis_of_area 1 ?_; simp [area, fiveVec]; done)
      | (refine isBasis_of_area (-1) ?_; simp [area, fiveVec]; done)
      | (refine isBasis_of_area p.x ?_; simp [area, fiveVec]; done)
      | (refine isBasis_of_area p.y ?_; simp [area, fiveVec]; done)
      | (refine isBasis_of_area (-p.oneSubX) ?_; simp [area, fiveVec, p.val_oneSubX]; done)
      | (refine isBasis_of_area (-p.oneSubY) ?_; simp [area, fiveVec, p.val_oneSubY]; done)
      | (refine isBasis_of_area (-p.xSubY) ?_; simp [area, fiveVec, p.val_xSubY])
  rcases lt_or_gt_of_ne hij with h | h
  · exact hlt h
  · exact isBasis_symm (hlt h)

/-- **The five-term relation for the classes of four lines.** -/
theorem stdClass_five (p : RogersUnitPair R) : stdClass k p.entry₁ - stdClass k p.entry₂ + stdClass k p.entry₃ -
    stdClass k p.entry₄ + stdClass k p.entry₅ = 0 := by
  have hv := five_pairwise p
  have hf (i : Fin 5) : ∀ a b, a ≠ b → IsBasis ((fiveVec (p.x : R) p.y ∘ i.succAbove) a)
      ((fiveVec (p.x : R) p.y ∘ i.succAbove) b) := fun a b hab =>
    hv _ _ fun h => hab (i.succAbove_right_injective h)
  have h := sum_bdClass k (X := X₂) (lines_mem (by norm_num) hv)
  have e (i : Fin 5) : bdClass k X₂ ((lines R (Fin 2 → R) 2).face_mem i (lines_mem (by norm_num) hv)) =
      stdClass k (cr (gen₄_of (hf i))) := bdClass_eq_std k (hf i)
  rw [Finset.sum_congr rfl fun i _ => congrArg _ (e i), Fin.sum_univ_five] at h
  have a₀₁ := areaUnit_eq (hv 0 1 (by decide)) 1 (by simp [area, fiveVec])
  have a₀₂ := areaUnit_eq (hv 0 2 (by decide)) 1 (by simp [area, fiveVec])
  have a₀₃ := areaUnit_eq (hv 0 3 (by decide)) p.x (by simp [area, fiveVec])
  have a₀₄ := areaUnit_eq (hv 0 4 (by decide)) p.y (by simp [area, fiveVec])
  have a₁₂ := areaUnit_eq (hv 1 2 (by decide)) (-1) (by simp [area, fiveVec])
  have a₁₃ := areaUnit_eq (hv 1 3 (by decide)) (-1) (by simp [area, fiveVec])
  have a₁₄ := areaUnit_eq (hv 1 4 (by decide)) (-1) (by simp [area, fiveVec])
  have a₂₃ := areaUnit_eq (hv 2 3 (by decide)) (-p.oneSubX) (by simp [area, fiveVec, p.val_oneSubX])
  have a₂₄ := areaUnit_eq (hv 2 4 (by decide)) (-p.oneSubY) (by simp [area, fiveVec, p.val_oneSubY])
  have h₁ : cr (gen₄_of (hf 4)) = p.entry₁ := AdmissibleUnit.ext_u (by
    change areaUnit (hv 0 3 (by decide)) * areaUnit (hv 1 2 (by decide)) / (areaUnit (hv 0 2 (by decide)) * areaUnit (hv 1 3 (by decide))) = p.x
    rw [a₀₃, a₁₂, a₀₂, a₁₃, one_mul, mul_div_cancel_right])
  have h₂ : cr (gen₄_of (hf 3)) = p.entry₂ := AdmissibleUnit.ext_u (by
    change areaUnit (hv 0 4 (by decide)) * areaUnit (hv 1 2 (by decide)) / (areaUnit (hv 0 2 (by decide)) * areaUnit (hv 1 4 (by decide))) = p.y
    rw [a₀₄, a₁₂, a₀₂, a₁₄, one_mul, mul_div_cancel_right])
  have h₃ : cr (gen₄_of (hf 2)) = p.entry₃ := AdmissibleUnit.ext_u (by
    change areaUnit (hv 0 4 (by decide)) * areaUnit (hv 1 3 (by decide)) / (areaUnit (hv 0 3 (by decide)) * areaUnit (hv 1 4 (by decide))) = p.y * p.x⁻¹
    rw [a₀₄, a₁₃, a₀₃, a₁₄, mul_div_mul_right_eq_div, div_eq_mul_inv])
  have h₄ : cr (gen₄_of (hf 1)) = p.entry₄ := AdmissibleUnit.ext_u (by
    change areaUnit (hv 0 4 (by decide)) * areaUnit (hv 2 3 (by decide)) / (areaUnit (hv 0 3 (by decide)) * areaUnit (hv 2 4 (by decide))) =
      p.y * p.oneSubX * (p.x * p.oneSubY)⁻¹
    rw [a₀₄, a₂₃, a₀₃, a₂₄, mul_neg, mul_neg, neg_div_neg_eq, div_eq_mul_inv])
  have h₅ : cr (gen₄_of (hf 0)) = p.entry₅ := AdmissibleUnit.ext_u (by
    change areaUnit (hv 1 4 (by decide)) * areaUnit (hv 2 3 (by decide)) / (areaUnit (hv 1 3 (by decide)) * areaUnit (hv 2 4 (by decide))) =
      p.oneSubX * p.oneSubY⁻¹
    rw [a₁₄, a₂₃, a₁₃, a₂₄, mul_div_mul_left_eq_div, neg_div_neg_eq, div_eq_mul_inv])
  rw [h₁, h₂, h₃, h₄, h₅] at h
  rw [← h]
  change _ = (-1 : k) ^ 0 • stdClass k p.entry₅ + (-1 : k) ^ 1 • stdClass k p.entry₄ +
    (-1 : k) ^ 2 • stdClass k p.entry₃ + (-1 : k) ^ 3 • stdClass k p.entry₂ + (-1 : k) ^ 4 • stdClass k p.entry₁
  simp only [pow_zero, pow_one, one_smul, neg_smul, even_two, Even.neg_pow, one_pow, show (-1 : k) ^ 3 = -1 by ring,
    show (-1 : k) ^ 4 = 1 by ring]
  abel

variable (R) in
/-- The map from the pre-Bloch group to the homology of the cycles. -/
def ofBlochZ : PreBlochGroup₂ R →+ groupHomology ((lines R (Fin 2 → R) 2).Z k 3) 0 :=
  QuotientAddGroup.lift _ (FreeAbelianGroup.lift (stdClass k)) ((AddSubgroup.closure_le _).2 (by
    rintro _ ⟨p, rfl⟩
    change FreeAbelianGroup.lift (stdClass k) (fiveTermRel p) = 0
    simp only [fiveTermRel, gen₂, map_add, map_sub, FreeAbelianGroup.lift_apply_of]
    exact stdClass_five k p))

variable (R) in
/-- **The map `k ⊗ P(R) → H_0(GL₂(R); Z_3)`.** -/
def ofBloch : k ⊗[ℤ] PreBlochGroup₂ R →ₗ[k] groupHomology ((lines R (Fin 2 → R) 2).Z k 3) 0 :=
  LinearMap.liftBaseChange k (ofBlochZ R k).toIntLinearMap

theorem ofBloch_tmul (u : AdmissibleUnit R) : ofBloch R k (1 ⊗ₜ preBlochClass u) = stdClass k u := by
  refine (LinearMap.liftBaseChange_tmul _ _ _ _).trans ((one_smul k _).trans ?_)
  exact FreeAbelianGroup.lift_apply_of _ _

variable [Algebra ℚ k] [ManyUnits R]

variable (R) in
/-- **The map `H_0(GL₂(R); Z_3) → k ⊗ P(R)`**, given by the cross-ratio of four lines. -/
def toBloch : groupHomology ((lines R (Fin 2 → R) 2).Z k 3) 0 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R :=
  value k (generalPosition (by norm_num)) (isCocycle_lineClass k)

theorem toBloch_bdClass {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) :
    toBloch R k (bdClass k X₂ (lines_mem (by norm_num) hv)) = 1 ⊗ₜ preBlochClass (cr (gen₄_of hv)) := by
  refine (value_bdClass k _ _ _).trans ((lineClass_apply k hv).trans (congrArg (1 ⊗ₜ ·) ?_))
  exact crossClass_apply _ _ _ _ _ _

theorem ofBloch_toBloch (y) : ofBloch R k (toBloch R k y) = y := by
  induction y using bdClass_induction k (generalPosition (R := R) (E := Fin 2 → R) (N := 2) (by norm_num)) with
  | h0 => rw [map_zero, map_zero]
  | hadd x y hx hy => rw [map_add, map_add, hx, hy]
  | hsmul c x hx => rw [map_smul, map_smul, hx]
  | h x hx =>
    obtain ⟨v, hv, h⟩ := exists_vectors hx
    obtain rfl : x = fun i => R ∙ v i := funext hv
    rw [toBloch_bdClass k h, ofBloch_tmul, bdClass_eq_std k h]

theorem toBloch_ofBloch (y) : toBloch R k (ofBloch R k y) = y := by
  let F : PreBlochGroup₂ R →+ k ⊗[ℤ] PreBlochGroup₂ R :=
    (TensorProduct.mk ℤ k (PreBlochGroup₂ R) 1).toAddMonoidHom
  let G : PreBlochGroup₂ R →+ k ⊗[ℤ] PreBlochGroup₂ R :=
    (toBloch R k ∘ₗ ofBloch R k).toAddMonoidHom.comp F
  have h : G = F := by
    refine QuotientAddGroup.addMonoidHom_ext _ (FreeAbelianGroup.lift.symm.injective (funext fun u => ?_))
    change toBloch R k (ofBloch R k (1 ⊗ₜ preBlochClass u)) = 1 ⊗ₜ preBlochClass u
    rw [ofBloch_tmul]
    refine (toBloch_bdClass k (pairwise_of_gen (gen_std u))).trans ?_
    rw [cr_std]
  induction y using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | tmul c x =>
    have e : c ⊗ₜ[ℤ] x = c • ((1 : k) ⊗ₜ[ℤ] x) := by rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [e, map_smul, map_smul]
    exact congrArg (c • ·) (DFunLike.congr_fun h x)

end

end PlaneBloch
