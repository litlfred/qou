import MathlibExt.TileIntegral.DegreePositions

/-!
# General position can be reached

Over a local ring with infinite residue field, for example over an infinite field, a colouring of a diagram by pseudo-reflections can be moved to
general position by two fixed linear maps, one on the left and one on the right, exactly if every vector and every covector at a crossing has a
coordinate that is a unit (`Colouring.general_iff`). So each of them gives a solution.
-/

set_option autoImplicit false

open Finset MathlibExt.Elimination MathlibExt.GenericPoints

namespace MathlibExt.TileIntegral.Degree

/-! ## What has to be shown at a crossing -/

namespace Matrices

variable {R : Type*} [CommRing R] {k : ℕ} (M : Matrices R k)

/-- The first covector after elimination, times the leading minor. -/
noncomputable def A (a : ℕ) : R := lead M.g a * cov M.g M.ξ a
/-- The second covector after elimination, times the leading minor. -/
noncomputable def B (a : ℕ) : R := lead M.g a * cov M.g M.η a
/-- The first vector after elimination, times the leading minor. -/
noncomputable def P (a : ℕ) : R := lead M.g a * vec M.g M.p a
/-- The second vector after elimination, times the leading minor. -/
noncomputable def Q (a : ℕ) : R := lead M.g a * vec M.g M.m a
/-- The covector between below and right. -/
noncomputable def C (a : ℕ) : R := lead M.gb a * M.B a + M.κ a * M.A a
/-- The covector between above and right. -/
noncomputable def D (a : ℕ) : R := lead M.gt a * M.A a - M.μ a * M.B a
/-- The values in the triangle. -/
noncomputable def Y (i j : ℕ) : R := lead M.gb i * lead M.gt j + M.μ i * M.κ j

/-- The list of the numbers that have to be units. Here `s` says that the sign is `1`. -/
structure Pos (s : Prop) : Prop where
  l : ∀ a ≤ k, IsUnit (lead M.g a)
  b : ∀ a ≤ k, IsUnit (lead M.gb a)
  t : ∀ a ≤ k, IsUnit (lead M.gt a)
  A : ∀ a < k, IsUnit (M.A a)
  B : ∀ a < k, IsUnit (M.B a)
  C : ∀ a < k, IsUnit (M.C a)
  D : ∀ a < k, IsUnit (M.D a)
  Y : ∀ i ≤ k, ∀ j ≤ k, (s → i ≤ j) → (¬ s → j ≤ i) → IsUnit (M.Y i j)
  E : ∀ i ≤ k, ∀ a < k, (s → i ≤ a) → (¬ s → a < i) → IsUnit (lead M.gb i * M.D a + M.μ i * M.C a)
  F : ∀ j ≤ k, ∀ a < k, (s → a < j) → (¬ s → j ≤ a) → IsUnit (lead M.gt j * M.C a - M.κ j * M.D a)
  p : ∀ a < k, (s → a + 1 < k) → (¬ s → 0 < a) → IsUnit (lead M.gb a * M.Q a - M.μ a * M.P a)
  q : ∀ a < k, (s → 0 < a) → (¬ s → a + 1 < k) → IsUnit (lead M.gt a * M.P a + M.κ a * M.Q a)

variable {M} {s : Prop} (h : M.Pos s)
include h

theorem Pos.good : M.Good where
  l a ha := h.l a ha
  b a ha := h.b a ha
  t a ha := h.t a ha
  r a ha := by
    have := h.Y a ha a ha (fun _ => le_rfl) (fun _ => le_rfl)
    rw [Matrices.Y, ← lead_gr (h.l a ha) (h.b a ha)] at this
    exact isUnit_of_mul_isUnit_right this
  lb a ha := isUnit_of_mul_isUnit_right (h.A a ha)
  lt a ha := isUnit_of_mul_isUnit_right (h.B a ha)
  br a ha := by
    have := h.C a ha
    rw [Matrices.C, Matrices.A, Matrices.B, ← coord_br (h.l a ha.le) (h.b a ha.le)] at this
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_right this)
  tr a ha := by
    have := h.D a ha
    rw [Matrices.D, Matrices.A, Matrices.B, ← coord_tr (h.l a ha.le) (h.t a ha.le)] at this
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_right this)

theorem Pos.chain_l {a : ℕ} (ha : a ≤ k) : ((chain h.good).l a : R) = lead M.g a := toU_val (h.good.l a ha)
theorem Pos.chain_b {a : ℕ} (ha : a ≤ k) : ((chain h.good).b a : R) = lead M.gb a := toU_val (h.good.b a ha)
theorem Pos.chain_t {a : ℕ} (ha : a ≤ k) : ((chain h.good).t a : R) = lead M.gt a := toU_val (h.good.t a ha)

theorem Pos.chain_lb {a : ℕ} (ha : a < k) : ((chain h.good).lb a : R) = M.A a := by
  rw [Matrices.A, ← toU_val (h.good.l a ha.le), ← toU_val (h.good.lb a ha)]; rfl
theorem Pos.chain_lt {a : ℕ} (ha : a < k) : ((chain h.good).lt a : R) = M.B a := by
  rw [Matrices.B, ← toU_val (h.good.l a ha.le), ← toU_val (h.good.lt a ha)]; rfl

theorem Pos.chain_br {a : ℕ} (ha : a < k) : ((chain h.good).l a * (chain h.good).br a : R) = M.C a := by
  rw [(chain h.good).hbr a ha, h.chain_b ha.le, h.chain_lt ha, h.chain_lb ha]; rfl
theorem Pos.chain_tr {a : ℕ} (ha : a < k) : ((chain h.good).l a * (chain h.good).tr a : R) = M.D a := by
  rw [(chain h.good).htr a ha, h.chain_t ha.le, h.chain_lt ha, h.chain_lb ha]; rfl

theorem Pos.chain_p {a : ℕ} (ha : a < k) (h1 : s → a + 1 < k) (h2 : ¬ s → 0 < a) : IsUnit ((chain h.good).p a) := by
  have := (chain h.good).hp a ha
  rw [h.chain_b ha.le] at this
  exact isUnit_of_mul_isUnit_right (by rw [this]; exact h.p a ha h1 h2)
theorem Pos.chain_q {a : ℕ} (ha : a < k) (h1 : s → 0 < a) (h2 : ¬ s → a + 1 < k) : IsUnit ((chain h.good).q a) := by
  have := (chain h.good).hq a ha
  rw [h.chain_t ha.le] at this
  exact isUnit_of_mul_isUnit_right (by rw [this]; exact h.q a ha h1 h2)

theorem Pos.chain_Y {i j : ℕ} (hi : i ≤ k) (hj : j ≤ k) : tri (chain h.good).b (chain h.good).t (chain h.good).μ (chain h.good).κ i j = M.Y i j := by
  rw [tri, h.chain_b hi, h.chain_t hj]; rfl

/-- The difference of two neighbours in a row of the triangle. -/
theorem Pos.chain_W {i a : ℕ} (hi : i ≤ k) (ha : a < k) (h1 : s → i ≤ a) (h2 : ¬ s → a < i) (h3 : s → 0 < a) (h4 : ¬ s → a + 1 < k) :
    IsUnit ((chain h.good).r (a + 1) * M.Y i a - (chain h.good).r a * M.Y i (a + 1)) := by
  have e : (chain h.good).l a * ((chain h.good).r (a + 1) * M.Y i a - (chain h.good).r a * M.Y i (a + 1)) =
      (chain h.good).q a * (lead M.gb i * M.D a + M.μ i * M.C a) := by
    rw [← h.chain_Y hi ha.le, ← h.chain_Y hi ha, ← h.chain_br ha, ← h.chain_tr ha, ← h.chain_b hi]
    have h1 := (chain h.good).facW ha
    have h2 := (chain h.good).facκ ha
    change _ = (chain h.good).q a * ((chain h.good).b i * _ + (chain h.good).μ i * _)
    simp only [tri]
    linear_combination ((chain h.good).l a * (chain h.good).b i : R) * h1 + (chain h.good).l a * (chain h.good).μ i * h2
  exact isUnit_of_mul_isUnit_right (e ▸ (h.chain_q ha h3 h4).mul (h.E i hi a ha h1 h2))

/-- The difference of two neighbours in a column of the triangle. -/
theorem Pos.chain_Z {j a : ℕ} (hj : j ≤ k) (ha : a < k) (h1 : s → a < j) (h2 : ¬ s → j ≤ a) (h3 : s → a + 1 < k) (h4 : ¬ s → 0 < a) :
    IsUnit ((chain h.good).r (a + 1) * M.Y a j - (chain h.good).r a * M.Y (a + 1) j) := by
  have e : (chain h.good).l a * ((chain h.good).r (a + 1) * M.Y a j - (chain h.good).r a * M.Y (a + 1) j) =
      (chain h.good).p a * (lead M.gt j * M.C a - M.κ j * M.D a) := by
    rw [← h.chain_Y ha.le hj, ← h.chain_Y ha hj, ← h.chain_br ha, ← h.chain_tr ha, ← h.chain_t hj]
    have h1 := (chain h.good).facZ ha
    have h2 := (chain h.good).facμ ha
    change _ = (chain h.good).p a * ((chain h.good).t j * _ - (chain h.good).κ j * _)
    simp only [tri]
    linear_combination ((chain h.good).l a * (chain h.good).t j : R) * h1 + (chain h.good).l a * (chain h.good).κ j * h2
  exact isUnit_of_mul_isUnit_right (e ▸ (h.chain_p ha h3 h4).mul (h.F j hj a ha h1 h2))

theorem Pos.generic_pos (hs : s) : Generic k (chain h.good).b (chain h.good).r (chain h.good).t M.μ M.κ where
  Y i j hij hj := by
    have := h.chain_Y (hij.le.trans hj) hj
    exact (this ▸ h.Y i (hij.le.trans hj) j hj (fun _ => hij.le) (fun n => absurd hs n))
  W i j hij hj := by
    have := h.chain_W (i := i) (by omega) hj (fun _ => hij.le) (fun n => absurd hs n) (fun _ => by omega) (fun n => absurd hs n)
    rw [← h.chain_Y (by omega) hj.le, ← h.chain_Y (by omega) hj] at this
    exact this
  Z i j hij hi hj := by
    have := h.chain_Z (j := j) hj (a := i) (by omega) (fun _ => hij) (fun n => absurd hs n) (fun _ => hi) (fun n => absurd hs n)
    rw [← h.chain_Y (by omega) hj, ← h.chain_Y hi.le hj] at this
    exact this

theorem Pos.generic_neg (hs : ¬ s) :
    Generic k (rev k (chain h.good).b) (rev k (chain h.good).r) (rev k (chain h.good).t) (rev k (-M.μ)) (rev k (-M.κ)) := by
  have e : ∀ i j, tri (rev k (chain h.good).b) (rev k (chain h.good).t) (rev k (-M.μ)) (rev k (-M.κ)) i j = M.Y (k - i) (k - j) := fun i j => by
    rw [← h.chain_Y (by omega) (by omega)]
    simp only [tri, rev, Pi.neg_apply, neg_mul_neg]; rfl
  refine ⟨fun i j hij hj => ?_, fun i j hij hj => ?_, fun i j hij hi hj => ?_⟩
  · rw [e]; exact (h.Y _ (by omega) _ (by omega) (fun n => absurd n hs) (fun _ => by omega))
  · have := h.chain_W (i := k - i) (by omega) (a := k - (j + 1)) (by omega) (fun n => absurd n hs) (fun _ => by omega) (fun n => absurd n hs)
      (fun _ => by omega)
    rw [show k - (j + 1) + 1 = k - j by omega] at this
    rw [e, e, ← neg_sub]; exact this.neg
  · have := h.chain_Z (j := k - j) (by omega) (a := k - (i + 1)) (by omega) (fun n => absurd n hs) (fun _ => by omega) (fun n => absurd n hs)
      (fun _ => by omega)
    rw [show k - (i + 1) + 1 = k - i by omega] at this
    rw [e, e, ← neg_sub]; exact this.neg

omit h in
/-- The numbers at a crossing if the linear map of the region on the left is `1`. -/
theorem at_one (hg : M.g = ofEnd (k := k) 1) {a : ℕ} (ha : a ≤ k) :
    lead M.g a = 1 ∧ lead M.gb a = 1 + ∑ i ∈ range a, M.ξ i * M.p i ∧ lead M.gt a = 1 + ∑ i ∈ range a, M.η i * M.m i ∧
      M.μ a = ∑ i ∈ range a, M.ξ i * M.m i - M.c ∧ M.κ a = M.d - ∑ i ∈ range a, M.η i * M.p i ∧
      (a < k → M.A a = M.ξ a ∧ M.B a = M.η a ∧ M.P a = M.p a ∧ M.Q a = M.m a) := by
  have g1 : ∀ i j, M.g i j = if i = j ∧ i < k then 1 else 0 := fun i j => by
    rw [hg, ofEnd]
    by_cases hi : i < k <;> by_cases hj : j < k <;> by_cases e : i = j <;> simp [hi, hj, e]
  have b1 : blk M.g a = 1 := LinearMap.ext fun v => by
    ext i
    rw [blk_apply, sum_eq_single i (fun j _ hj => by rw [g1, ite_eq_right (fun e => hj (Fin.ext e.1.symm)), zero_mul]) (by simp),
      g1, ite_eq_left ⟨rfl, by omega⟩, one_mul]; rfl
  have l1 : lead M.g a = 1 := by rw [lead_eq_det, b1, map_one]
  have hl : IsUnit (lead M.g a) := l1 ▸ isUnit_one
  have pr : ∀ x y, pair M.g x y a = ∑ i ∈ range a, x i * y i := fun x y => by
    rw [pair_eq x hl (s := cut a y) (by rw [b1]; rfl), dot_apply, sum_range]; rfl
  refine ⟨l1, ?_, ?_, ?_, ?_, fun h => ⟨?_, ?_, ?_, ?_⟩⟩
  · rw [gb, lead_add _ _ hl, l1, one_mul, pr]
  · rw [gt, lead_add _ _ hl, l1, one_mul, pr]
  · rw [μ, l1, one_mul, pr]
  · rw [κ, l1, one_mul, pr]
  · rw [A, l1, one_mul, cov, pr, sum_eq_zero, sub_zero]
    exact fun i hi => by rw [g1, ite_eq_right (fun e => by have := mem_range.1 hi; omega), mul_zero]
  · rw [B, l1, one_mul, cov, pr, sum_eq_zero, sub_zero]
    exact fun i hi => by rw [g1, ite_eq_right (fun e => by have := mem_range.1 hi; omega), mul_zero]
  · rw [P, l1, one_mul, vec, pr, sum_eq_zero, sub_zero]
    exact fun i hi => by rw [g1, ite_eq_right (fun e => by have := mem_range.1 hi; omega), zero_mul]
  · rw [Q, l1, one_mul, vec, pr, sum_eq_zero, sub_zero]
    exact fun i hi => by rw [g1, ite_eq_right (fun e => by have := mem_range.1 hi; omega), zero_mul]

end Matrices

/-! ## Two linear maps as a point -/

section Points

variable {R : Type*} [CommRing R] {k : ℕ}

/-- The coefficients of two linear maps. -/
abbrev Two (k : ℕ) : Type := (Fin k × Fin k) ⊕ (Fin k × Fin k)

/-- The linear map with the coefficients `f i j`. -/
def endo (f : Fin k → Fin k → R) : Module.End R (Fin k → R) where
  toFun v i := ∑ j, f i j * v j
  map_add' s t := by ext i; simp [mul_add, sum_add_distrib]
  map_smul' c s := by ext i; simp only [mul_sum, Pi.smul_apply, smul_eq_mul, mul_left_comm, RingHom.id_apply]

/-- The linear map on the left. -/
def leftMap (ω : Two k → R) : Module.End R (Fin k → R) := endo fun i j => ω (Sum.inl (i, j))
/-- The linear map on the right. -/
def rightMap (ω : Two k → R) : Module.End R (Fin k → R) := endo fun i j => ω (Sum.inr (i, j))

theorem endo_coef (f : Module.End R (Fin k → R)) : endo (fun i j => f (Pi.single j 1) i) = f :=
  lin_ext fun j => by ext i; simp [endo, Pi.single_apply]

theorem exists_point (f f' : Module.End R (Fin k → R)) : ∃ ω : Two k → R, leftMap ω = f ∧ rightMap ω = f' :=
  ⟨Sum.elim (fun p => f (Pi.single p.2 1) p.1) (fun p => f' (Pi.single p.2 1) p.1), endo_coef f, endo_coef f'⟩

variable {S : Set (Two k → R)}

theorem poly_apply (g : Module.End R (Fin k → R)) {v : (Two k → R) → Fin k → R} (hv : ∀ i, PolyOn S fun ω => v ω i) (i : Fin k) :
    PolyOn S fun ω => g (v ω) i :=
  (PolyOn.sum univ fun j _ => (hv j).mul (PolyOn.const (g (Pi.single j 1) i))).congr fun ω _ => by
    rw [lin_sum g (v ω), Finset.sum_apply]; rfl

theorem poly_dual (x : Module.Dual R (Fin k → R)) {v : (Two k → R) → Fin k → R} (hv : ∀ i, PolyOn S fun ω => v ω i) :
    PolyOn S fun ω => x (v ω) :=
  (PolyOn.sum univ fun j _ => (hv j).mul (PolyOn.const (x (Pi.single j 1)))).congr fun ω _ => by
    rw [lin_sum x (v ω)]; rfl

theorem poly_left {v : (Two k → R) → Fin k → R} (hv : ∀ i, PolyOn S fun ω => v ω i) (i : Fin k) : PolyOn S fun ω => leftMap ω (v ω) i :=
  PolyOn.sum univ fun j _ => (PolyOn.coord (Sum.inl (i, j))).mul (hv j)

theorem poly_right (j i : Fin k) : PolyOn S fun ω => rightMap ω (Pi.single j 1) i :=
  (PolyOn.coord (Sum.inr (i, j))).congr fun ω _ => by simp [rightMap, endo, Pi.single_apply]

/-- The leading minors of a region are generically units. -/
theorem minor_unit [IsLocalRing R] (g : Module.End R (Fin k → R)) (hg : IsUnit (LinearMap.det g)) :
    ∀ᶠ ω in generic (Two k) R, ∀ a ≤ k, IsUnit (lead (ofEnd (leftMap ω * g * rightMap ω)) a) := by
  refine (Set.finite_le_nat k).eventually_all.2 fun a ha => ?_
  have hp : PolyOn Set.univ fun ω : Two k → R => lead (ofEnd (leftMap ω * g * rightMap ω)) a := by
    refine PolyOn.lead fun i hi j hj => ?_
    have h1 : i < k := lt_of_lt_of_le hi ha
    have h2 : j < k := lt_of_lt_of_le hj ha
    refine (poly_left (poly_apply g (poly_right ⟨j, h2⟩)) ⟨i, h1⟩).congr fun ω _ => ?_
    simp [ofEnd, h1, h2, Module.End.mul_apply]
  have hu : IsUnit g := (LinearMap.isUnit_iff_isUnit_det _).2 hg
  obtain ⟨ω, h1, h2⟩ := exists_point (Ring.inverse g) (1 : Module.End R (Fin k → R))
  refine hp.eventually_unit Filter.univ_mem (x := ω) trivial ?_
  rw [h1, h2, mul_one, Ring.inverse_mul_cancel _ hu]
  let M : Matrices R k := ⟨ofEnd (k := k) 1, 0, 0, 0, 0, 0, 0, mul_zero _⟩
  rw [(Matrices.at_one (M := M) rfl ha).1]; exact isUnit_one

/-- The numbers at a crossing with the linear map `g` on the left, the vectors `x`, `y` and the covectors `ξ`, `η`. -/
def mat (g : Module.End R (Fin k → R)) (x y : Fin k → R) (ξ η : Module.Dual R (Fin k → R)) (c d : R) (cd : c * d = 0) (ω : Two k → R) :
    Matrices R k where
  g := ofEnd (leftMap ω * g * rightMap ω)
  ξ := ofDual (ξ ∘ₗ rightMap ω)
  η := ofDual (η ∘ₗ rightMap ω)
  p := ofVec (leftMap ω (g x))
  m := ofVec (leftMap ω (g y))
  c := c
  d := d
  cd := cd

/-- **At one crossing every number is generically a unit.** -/
theorem mat_pos [IsLocalRing R] (hk : 2 ≤ k) {g : Module.End R (Fin k → R)} (hg : IsUnit (LinearMap.det g)) {x y : Fin k → R} {ξ η : Module.Dual R (Fin k → R)}
    {c d : R} (cd : c * d = 0) (hx : ∃ θ : Module.Dual R (Fin k → R), IsUnit (θ x)) (hy : ∃ θ : Module.Dual R (Fin k → R), IsUnit (θ y))
    (hξ : ∃ v, IsUnit (ξ v)) (hη : ∃ v, IsUnit (η v)) (h1 : IsUnit (1 + ξ x)) (h2 : IsUnit (1 + η y)) {s : Prop}
    (hc : s → c = 0) (hc' : ¬ s → c = ξ y) (hd : s → d = η x) (hd' : ¬ s → d = 0) :
    ∀ᶠ ω in generic (Two k) R, (mat g x y ξ η c d cd ω).Pos s := by
  set M := mat g x y ξ η c d cd with hM
  let S : Set (Two k → R) := {ω | ∀ a ≤ k, IsUnit (lead (M ω).g a)}
  have hS : S ∈ generic (Two k) R := minor_unit g hg
  have hu : ∀ {ω}, ω ∈ S → ∀ {a}, a ≤ k → IsUnit (lead (M ω).g a) := fun h a ha => h a ha
  -- the polynomials
  have pg : ∀ i j, PolyOn S fun ω => (M ω).g i j := fun i j => by
    by_cases h : i < k ∧ j < k
    · refine (poly_left (poly_apply g (poly_right ⟨j, h.2⟩)) ⟨i, h.1⟩).congr fun ω _ => ?_
      simp [hM, mat, ofEnd, h.1, h.2, Module.End.mul_apply]
    · exact (PolyOn.const 0).congr fun ω _ => by simp only [hM, mat, ofEnd, h, dite_false]
  have pd : ∀ (θ : Module.Dual R (Fin k → R)) j, PolyOn S fun ω => ofDual (θ ∘ₗ rightMap ω) j := fun θ j => by
    by_cases h : j < k
    · exact (poly_dual θ (poly_right ⟨j, h⟩)).congr fun ω _ => by simp [ofDual, ofVec, h]
    · exact (PolyOn.const 0).congr fun ω _ => by simp [ofDual, ofVec, h]
  have pv : ∀ (v : Fin k → R) j, PolyOn S fun ω => ofVec (leftMap ω v) j := fun v j => by
    by_cases h : j < k
    · exact (poly_left (v := fun _ => v) (fun i => PolyOn.const (v i)) ⟨j, h⟩).congr fun ω _ => by simp [ofVec, h]
    · exact (PolyOn.const 0).congr fun ω _ => by simp [ofVec, h]
  have pξ : ∀ j, PolyOn S fun ω => (M ω).ξ j := pd ξ
  have pη : ∀ j, PolyOn S fun ω => (M ω).η j := pd η
  have pp : ∀ j, PolyOn S fun ω => (M ω).p j := pv (g x)
  have pm : ∀ j, PolyOn S fun ω => (M ω).m j := pv (g y)
  have pl : ∀ a, PolyOn S fun ω => lead (M ω).g a := fun a => PolyOn.lead fun i _ j _ => pg i j
  have pb : ∀ a, PolyOn S fun ω => lead (M ω).gb a := fun a => PolyOn.lead fun i _ j _ => (pg i j).add ((pp i).mul (pξ j))
  have pt : ∀ a, PolyOn S fun ω => lead (M ω).gt a := fun a => PolyOn.lead fun i _ j _ => (pg i j).add ((pm i).mul (pη j))
  have row : ∀ {z : (Two k → R) → ℕ → R}, (∀ j, PolyOn S fun ω => z ω j) → ∀ a < k, PolyOn S fun ω => lead (M ω).g a * cov (M ω).g (z ω) a :=
    fun {z} hz a ha => (PolyOn.lead (g := fun ω i j => if i = a then z ω j else (M ω).g i j) fun i _ j _ => by
      by_cases h : i = a <;> simp only [h, ite_true, ite_false]
      · exact hz j
      · exact pg i j).congr fun ω h => (lead_mul_cov _ (hu h ha.le)).symm
  have col : ∀ {z : (Two k → R) → ℕ → R}, (∀ j, PolyOn S fun ω => z ω j) → ∀ a < k, PolyOn S fun ω => lead (M ω).g a * vec (M ω).g (z ω) a :=
    fun {z} hz a ha => (PolyOn.lead (g := fun ω i j => if j = a then z ω i else (M ω).g i j) fun i _ j _ => by
      by_cases h : j = a <;> simp only [h, ite_true, ite_false]
      · exact hz i
      · exact pg i j).congr fun ω h => (lead_mul_vec _ (hu h ha.le)).symm
  have both : ∀ {z w : (Two k → R) → ℕ → R}, (∀ j, PolyOn S fun ω => z ω j) → (∀ j, PolyOn S fun ω => w ω j) → ∀ a ≤ k,
      PolyOn S fun ω => lead (M ω).g a * pair (M ω).g (z ω) (w ω) a :=
    fun {z w} hz hw a ha => (PolyOn.lead (a := a + 1)
      (g := fun ω i j => if i = a then (if j = a then 0 else z ω j) else if j = a then w ω i else (M ω).g i j) fun i _ j _ => by
      by_cases h : i = a <;> by_cases h' : j = a <;> simp only [h, h', ite_true, ite_false]
      · exact PolyOn.const 0
      · exact hz j
      · exact hw i
      · exact pg i j).neg.congr fun ω h => (lead_mul_pair _ _ (hu h ha)).symm
  have pA : ∀ a < k, PolyOn S fun ω => (M ω).A a := row pξ
  have pB : ∀ a < k, PolyOn S fun ω => (M ω).B a := row pη
  have pP : ∀ a < k, PolyOn S fun ω => (M ω).P a := col pp
  have pQ : ∀ a < k, PolyOn S fun ω => (M ω).Q a := col pm
  have pμ : ∀ a ≤ k, PolyOn S fun ω => (M ω).μ a := fun a ha =>
    ((both pξ pm a ha).sub ((pl a).mul (PolyOn.const c))).congr fun ω _ => (mul_sub _ _ _).symm
  have pκ : ∀ a ≤ k, PolyOn S fun ω => (M ω).κ a := fun a ha =>
    (((pl a).mul (PolyOn.const d)).sub (both pη pp a ha)).congr fun ω _ => (mul_sub _ _ _).symm
  have pC : ∀ a < k, PolyOn S fun ω => (M ω).C a := fun a ha => ((pb a).mul (pB a ha)).add ((pκ a ha.le).mul (pA a ha))
  have pD : ∀ a < k, PolyOn S fun ω => (M ω).D a := fun a ha => ((pt a).mul (pA a ha)).sub ((pμ a ha.le).mul (pB a ha))
  -- the special points
  have hgu : IsUnit g := (LinearMap.isUnit_iff_isUnit_det _).2 hg
  have point : ∀ f : (Fin k → R) ≃ₗ[R] (Fin k → R), ∃ ω, (M ω).g = ofEnd (k := k) 1 ∧ (M ω).ξ = ofDual (ξ ∘ₗ f.toLinearMap) ∧
      (M ω).η = ofDual (η ∘ₗ f.toLinearMap) ∧ (M ω).p = ofVec (f.symm x) ∧ (M ω).m = ofVec (f.symm y) := fun f => by
    obtain ⟨ω, e1, e2⟩ := exists_point (f.symm.toLinearMap * Ring.inverse g) f.toLinearMap
    have e3 : f.symm.toLinearMap * Ring.inverse g * g = f.symm.toLinearMap := by rw [mul_assoc, Ring.inverse_mul_cancel _ hgu, mul_one]
    have e4 : ∀ v, leftMap ω (g v) = f.symm v := fun v => by rw [e1, ← Module.End.mul_apply, e3]; rfl
    refine ⟨ω, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [hM, mat]; rw [e1, e2, e3]; congr 1; ext v; simp
    · simp only [hM, mat]; rw [e2]
    · simp only [hM, mat]; rw [e2]
    · simp only [hM, mat]; rw [e4]
    · simp only [hM, mat]; rw [e4]
  have tot : ∀ (f : (Fin k → R) ≃ₗ[R] (Fin k → R)) (θ : Module.Dual R (Fin k → R)) (v : Fin k → R),
      ∑ i ∈ range k, ofDual (θ ∘ₗ f.toLinearMap) i * ofVec (f.symm v) i = θ v := fun f θ v => by
    have := lin_sum (θ ∘ₗ f.toLinearMap) (f.symm v)
    rw [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this
    rw [this, sum_range]; exact sum_congr rfl fun i _ => by simp [ofDual, ofVec, mul_comm]
  have mem : ∀ {ω}, (M ω).g = ofEnd (k := k) 1 → ω ∈ S := fun h a ha => by rw [(Matrices.at_one h ha).1]; exact isUnit_one
  have sgl : ∀ (f : (Fin k → R) ≃ₗ[R] (Fin k → R)) (m : Fin k) (v : Fin k → R), f (Pi.single m 1) = v →
      (∀ i < k, i ≠ m → ofVec (f.symm v) i = 0) ∧ ofVec (f.symm v) m = 1 := fun f m v h => by
    rw [← h, LinearEquiv.symm_apply_apply]
    exact ⟨fun i hi hne => by simp [ofVec, hi, Fin.ext_iff, hne], by simp [ofVec]⟩
  have sgl' : ∀ (f : (Fin k → R) ≃ₗ[R] (Fin k → R)) (m a : Fin k) (e : R) (v : Fin k → R), f (Pi.single m 1 + e • Pi.single a 1) = v →
      ∀ i < k, ofVec (f.symm v) i = (if i = m then 1 else 0) + if i = a then e else 0 := fun f m a e v h i hi => by
    rw [← h, LinearEquiv.symm_apply_apply]
    simp [ofVec, hi, Pi.single_apply, Fin.ext_iff]
  have cof : ∀ (f : (Fin k → R) ≃ₗ[R] (Fin k → R)) (θ : Module.Dual R (Fin k → R)) (i : ℕ) (hi : i < k),
      ofDual (θ ∘ₗ f.toLinearMap) i = θ (f (Pi.single ⟨i, hi⟩ 1)) := fun f θ i hi => by simp [ofDual, ofVec, hi]
  have w₁ : ∀ a < k, ∃ ω ∈ S, (∀ j ≤ k, IsUnit (lead (M ω).gb j)) ∧ (∀ j ≤ k, IsUnit (lead (M ω).gt j)) ∧
      (∀ j ≤ k, (s → j ≤ a) → (¬ s → a < j) → (M ω).μ j = 0) ∧ IsUnit ((M ω).D a) ∧ IsUnit ((M ω).A a) := fun a ha => by
    obtain ⟨f, m, e, f1, fe, fm, f2, f3⟩ := exists_basis hk hy hξ ⟨a, ha⟩
    obtain ⟨ω, e0, e1, e2, e3, e4⟩ := point f
    obtain ⟨r1, r2, r3, r4⟩ := flat₁ (Ξ := (M ω).ξ) (H := (M ω).η) (X := (M ω).p) (Y := (M ω).m) (c := c) (P := s) ha m.2
      (fun i hi hne => by rw [e1, cof f ξ i hi]; exact f2 _ fun e => hne (congrArg Fin.val e))
      (by rw [e4]; exact sgl' f m ⟨a, ha⟩ e y f1) fe (by rw [e1, e3, tot]; exact h1) (by rw [e2, e4, tot]; exact h2)
      (by rw [e1, cof f ξ a ha]; exact f3) hc (by rw [e1, e4, tot]; exact hc')
    refine ⟨ω, mem e0, fun j hj => ?_, fun j hj => ?_, fun j hj q q' => ?_, ?_, ?_⟩
    · rw [(Matrices.at_one e0 hj).2.1]; exact r1 j hj
    · rw [(Matrices.at_one e0 hj).2.2.1]; exact r2 j hj
    · rw [(Matrices.at_one e0 hj).2.2.2.1]; exact r3 j hj q q'
    · obtain ⟨_, _, o3, o4, _, o6⟩ := Matrices.at_one e0 ha.le
      rw [Matrices.D, o3, o4, (o6 ha).1, (o6 ha).2.1]; exact r4
    · rw [((Matrices.at_one e0 ha.le).2.2.2.2.2 ha).1, e1, cof f ξ a ha]; exact f3
  have w₁' : ∀ a < k, ∃ ω ∈ S, (∀ j ≤ k, IsUnit (lead (M ω).gb j)) ∧ (∀ j ≤ k, IsUnit (lead (M ω).gt j)) ∧
      (∀ j ≤ k, (s → a < j) → (¬ s → j ≤ a) → (M ω).κ j = 0) ∧ IsUnit ((M ω).C a) ∧ IsUnit ((M ω).B a) := fun a ha => by
    obtain ⟨f, m, e, f1, fe, fm, f2, f3⟩ := exists_basis hk hx hη ⟨a, ha⟩
    obtain ⟨ω, e0, e1, e2, e3, e4⟩ := point f
    obtain ⟨r1, r2, r3, r4⟩ := flat₁ (Ξ := (M ω).η) (H := (M ω).ξ) (X := (M ω).m) (Y := (M ω).p) (c := d) (P := ¬ s) ha m.2
      (fun i hi hne => by rw [e2, cof f η i hi]; exact f2 _ fun e => hne (congrArg Fin.val e))
      (by rw [e3]; exact sgl' f m ⟨a, ha⟩ e x f1) fe (by rw [e2, e4, tot]; exact h2) (by rw [e1, e3, tot]; exact h1)
      (by rw [e2, cof f η a ha]; exact f3) hd' (fun n => by rw [e2, e3, tot]; exact hd (not_not.1 n))
    refine ⟨ω, mem e0, fun j hj => ?_, fun j hj => ?_, fun j hj q q' => ?_, ?_, ?_⟩
    · rw [(Matrices.at_one e0 hj).2.1]; exact r2 j hj
    · rw [(Matrices.at_one e0 hj).2.2.1]; exact r1 j hj
    · rw [(Matrices.at_one e0 hj).2.2.2.2.1, ← neg_sub]; exact neg_eq_zero.2 (r3 j hj q' fun n => q (not_not.1 n))
    · obtain ⟨_, o2, _, _, o5, o6⟩ := Matrices.at_one e0 ha.le
      rw [Matrices.C, o2, o5, (o6 ha).1, (o6 ha).2.1, ← neg_sub, neg_mul, ← sub_eq_add_neg]; exact r4
    · rw [((Matrices.at_one e0 ha.le).2.2.2.2.2 ha).2.1, e2, cof f η a ha]; exact f3
  have w₂ : ∀ a < k, (s → a + 1 < k) → (¬ s → 0 < a) → ∃ ω ∈ S, IsUnit (lead (M ω).gb a * (M ω).Q a - (M ω).μ a * (M ω).P a) := fun a ha q q' => by
    obtain ⟨n, hn, hn1, hn2⟩ : ∃ n, n < k ∧ (s → a < n) ∧ (¬ s → n < a) := by
      by_cases hs : s
      · exact ⟨k - 1, by omega, fun _ => by have := q hs; omega, fun h => absurd hs h⟩
      · exact ⟨0, by omega, fun h => absurd h hs, q'⟩
    have hne : (⟨n, hn⟩ : Fin k) ≠ ⟨a, ha⟩ := fun e => by
      have e := congrArg Fin.val e
      by_cases hs : s
      · exact absurd e (hn1 hs).ne'
      · exact absurd e (hn2 hs).ne
    obtain ⟨f, f1, f2⟩ := exists_basis' hy hξ hne
    obtain ⟨ω, e0, e1, e2, e3, e4⟩ := point f
    have r := flat₂ (Ξ := (M ω).ξ) (X := (M ω).p) (Y := (M ω).m) (c := c) (P := s) (n := n) ha
      (by rw [e4]; exact (sgl f _ y f1).1) (by rw [e4]; exact (sgl f _ y f1).2)
      (fun i hi i1 i2 => by rw [e1, cof f ξ i hi]; exact f2 _ (fun e => i1 (congrArg Fin.val e)) fun e => i2 (congrArg Fin.val e))
      hn1 hn2 (by rw [e1, e3, tot]; exact h1) hc (by rw [e1, e4, tot]; exact hc')
    obtain ⟨_, o2, _, o4, _, o6⟩ := Matrices.at_one e0 ha.le
    exact ⟨ω, mem e0, by rw [o2, o4, (o6 ha).2.2.1, (o6 ha).2.2.2]; exact r⟩
  have w₂' : ∀ a < k, (s → 0 < a) → (¬ s → a + 1 < k) → ∃ ω ∈ S, IsUnit (lead (M ω).gt a * (M ω).P a + (M ω).κ a * (M ω).Q a) := fun a ha q q' => by
    obtain ⟨n, hn, hn1, hn2⟩ : ∃ n, n < k ∧ (¬ s → a < n) ∧ (¬ ¬ s → n < a) := by
      by_cases hs : s
      · exact ⟨0, by omega, fun h => absurd hs h, fun _ => q hs⟩
      · exact ⟨k - 1, by omega, fun _ => by have := q' hs; omega, fun h => absurd hs h⟩
    have hne : (⟨n, hn⟩ : Fin k) ≠ ⟨a, ha⟩ := fun e => by
      have e := congrArg Fin.val e
      by_cases hs : ¬ s
      · exact absurd e (hn1 hs).ne'
      · exact absurd e (hn2 hs).ne
    obtain ⟨f, f1, f2⟩ := exists_basis' hx hη hne
    obtain ⟨ω, e0, e1, e2, e3, e4⟩ := point f
    have r := flat₂ (Ξ := (M ω).η) (X := (M ω).m) (Y := (M ω).p) (c := d) (P := ¬ s) (n := n) ha
      (by rw [e3]; exact (sgl f _ x f1).1) (by rw [e3]; exact (sgl f _ x f1).2)
      (fun i hi i1 i2 => by rw [e2, cof f η i hi]; exact f2 _ (fun e => i1 (congrArg Fin.val e)) fun e => i2 (congrArg Fin.val e))
      hn1 hn2 (by rw [e2, e4, tot]; exact h2) hd' (fun n => by rw [e2, e3, tot]; exact hd (not_not.1 n))
    obtain ⟨_, _, o3, _, o5, o6⟩ := Matrices.at_one e0 ha.le
    exact ⟨ω, mem e0, by rw [o3, o5, (o6 ha).2.2.1, (o6 ha).2.2.2, ← neg_sub, neg_mul, ← sub_eq_add_neg]; exact r⟩
  -- all numbers together
  have le : ∀ {p : ℕ → (Two k → R) → Prop}, (∀ a ≤ k, ∀ᶠ ω in generic (Two k) R, p a ω) → ∀ᶠ ω in generic (Two k) R, ∀ a ≤ k, p a ω :=
    fun h => (Set.finite_le_nat k).eventually_all.2 h
  have lt : ∀ {p : ℕ → (Two k → R) → Prop}, (∀ a < k, ∀ᶠ ω in generic (Two k) R, p a ω) → ∀ᶠ ω in generic (Two k) R, ∀ a < k, p a ω :=
    fun h => (Set.finite_lt_nat k).eventually_all.2 h
  have cond : ∀ {q q' : Prop} {p : (Two k → R) → Prop}, (q → q' → ∀ᶠ ω in generic (Two k) R, p ω) → ∀ᶠ ω in generic (Two k) R, q → q' → p ω :=
    fun h => Filter.eventually_imp_distrib_left.2 fun h1 => Filter.eventually_imp_distrib_left.2 fun h2 => h h1 h2
  have v1 := le fun a ha => by
    obtain ⟨ω, h, r, _⟩ := w₁ 0 (by omega)
    exact (pb a).eventually_unit hS h (r a ha)
  have v2 := le fun a ha => by
    obtain ⟨ω, h, _, r, _⟩ := w₁ 0 (by omega)
    exact (pt a).eventually_unit hS h (r a ha)
  have v3 := lt fun a ha => by
    obtain ⟨ω, h, _, _, _, _, r⟩ := w₁ a ha
    exact (pA a ha).eventually_unit hS h r
  have v4 := lt fun a ha => by
    obtain ⟨ω, h, _, _, _, _, r⟩ := w₁' a ha
    exact (pB a ha).eventually_unit hS h r
  have v5 := lt fun a ha => by
    obtain ⟨ω, h, _, _, _, r, _⟩ := w₁' a ha
    exact (pC a ha).eventually_unit hS h r
  have v6 := lt fun a ha => by
    obtain ⟨ω, h, _, _, _, r, _⟩ := w₁ a ha
    exact (pD a ha).eventually_unit hS h r
  have v7 := le fun i hi => le fun j hj => cond (q := s → i ≤ j) (q' := ¬ s → j ≤ i) fun q q' => by
    have pY : PolyOn S fun ω => (M ω).Y i j := ((pb i).mul (pt j)).add ((pμ i hi).mul (pκ j hj))
    by_cases e : ∃ a < k, (s → i ≤ a) ∧ (¬ s → a < i)
    · obtain ⟨a, ha, a1, a2⟩ := e
      obtain ⟨ω, h, r1, r2, r3, _⟩ := w₁ a ha
      refine pY.eventually_unit hS h ?_
      change IsUnit (lead (M ω).gb i * lead (M ω).gt j + (M ω).μ i * (M ω).κ j)
      rw [r3 i hi a1 a2, zero_mul, add_zero]; exact (r1 i hi).mul (r2 j hj)
    · obtain ⟨ω, h, r1, r2, r3, _⟩ := w₁' 0 (by omega)
      have h3 : (s → 0 < j) ∧ (¬ s → j ≤ 0) := by
        by_cases hs : s
        · have : ¬ i < k := fun h => e ⟨i, h, fun _ => le_rfl, fun n => absurd hs n⟩
          exact ⟨fun _ => by have := q hs; omega, fun n => absurd hs n⟩
        · have : ¬ 0 < i := fun h => e ⟨i - 1, by omega, fun n => absurd n hs, fun _ => by omega⟩
          exact ⟨fun n => absurd n hs, fun _ => by have := q' hs; omega⟩
      refine pY.eventually_unit hS h ?_
      change IsUnit (lead (M ω).gb i * lead (M ω).gt j + (M ω).μ i * (M ω).κ j)
      rw [r3 j hj h3.1 h3.2, mul_zero, add_zero]; exact (r1 i hi).mul (r2 j hj)
  have v8 := le fun i hi => lt fun a ha => cond (q := s → i ≤ a) (q' := ¬ s → a < i) fun q q' => by
    obtain ⟨ω, h, r1, _, r3, r4, _⟩ := w₁ a ha
    refine (((pb i).mul (pD a ha)).add ((pμ i hi).mul (pC a ha))).eventually_unit hS h ?_
    rw [r3 i hi q q', zero_mul, add_zero]; exact (r1 i hi).mul r4
  have v9 := le fun j hj => lt fun a ha => cond (q := s → a < j) (q' := ¬ s → j ≤ a) fun q q' => by
    obtain ⟨ω, h, _, r2, r3, r4, _⟩ := w₁' a ha
    refine (((pt j).mul (pC a ha)).sub ((pκ j hj).mul (pD a ha))).eventually_unit hS h ?_
    rw [r3 j hj q q', zero_mul, sub_zero]; exact (r2 j hj).mul r4
  have v10 := lt fun a ha => cond (q := s → a + 1 < k) (q' := ¬ s → 0 < a) fun q q' => by
    obtain ⟨ω, h, r⟩ := w₂ a ha q q'
    exact (((pb a).mul (pQ a ha)).sub ((pμ a ha.le).mul (pP a ha))).eventually_unit hS h r
  have v11 := lt fun a ha => cond (q := s → 0 < a) (q' := ¬ s → a + 1 < k) fun q q' => by
    obtain ⟨ω, h, r⟩ := w₂' a ha q q'
    exact (((pt a).mul (pP a ha)).add ((pκ a ha.le).mul (pQ a ha))).eventually_unit hS h r
  filter_upwards [hS, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11] with ω u0 u1 u2 u3 u4 u5 u6 u7 u8 u9 u10 u11
  exact ⟨u0, u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11⟩

end Points

/-! ## Diagrams -/

namespace Colouring

section Move

variable {κ χ R : Type*} [CommRing R] {k : ℕ} {c : χ → Crossing κ} (C : Colouring k c R)

/-- A colouring followed by two fixed invertible maps: `g` becomes `h g h'`, a covector `x` becomes `x h'`, and a vector `v` becomes `h'⁻¹ v`. -/
def move (h h' : (Fin k → R) ≃ₗ[R] (Fin k → R)) : Colouring k c R where
  g r := h.toLinearMap * C.g r * h'.toLinearMap
  x e := C.x e ∘ₗ h'.toLinearMap
  v y := h'.symm (C.v y)
  u y := h'.symm (C.u y)
  det r := by rw [map_mul, map_mul]; exact (h.isUnit_det'.mul (C.det r)).mul h'.isUnit_det'
  bot y := by refine LinearMap.ext fun w => ?_; simp [C.bot, Module.End.mul_apply, LinearMap.transvection.apply]
  top y := by refine LinearMap.ext fun w => ?_; simp [C.top, Module.End.mul_apply, LinearMap.transvection.apply]
  z₁ := C.z₁
  z₂ := C.z₂
  pos y hs := by
    obtain ⟨h1, h2, h3⟩ := C.pos y hs
    refine ⟨by rw [h1]; refine LinearMap.ext fun w => ?_; simp [Module.End.mul_apply, LinearMap.transvection.apply], by rw [← h2]; rfl, ?_⟩
    exact (congrArg (· ∘ₗ h'.toLinearMap) h3).trans (LinearMap.ext fun w => by simp)
  neg y hs := by
    obtain ⟨h1, h2, h3⟩ := C.neg y hs
    refine ⟨by rw [h1]; refine LinearMap.ext fun w => ?_; simp [Module.End.mul_apply, LinearMap.transvection.apply], ?_, by rw [← h3]; rfl⟩
    exact (congrArg (· ∘ₗ h'.toLinearMap) h2).trans (LinearMap.ext fun w => by simp)

end Move

variable {κ χ R : Type*} [CommRing R] {k : ℕ} {c : χ → Crossing κ} (C : Colouring k c R)

/-- Every vector and every covector at a crossing has a coordinate that is a unit, which is said without coordinates. Over a field: none of them is
zero, so no meridian is trivial. -/
def Unimodular : Prop := ∀ y, (∃ w, IsUnit (C.x ((c y).lft, (c y).bot) w)) ∧ (∃ w, IsUnit (C.x ((c y).lft, (c y).top) w)) ∧
  (∃ θ : Module.Dual R (Fin k → R), IsUnit (θ (C.v y))) ∧ ∃ θ : Module.Dual R (Fin k → R), IsUnit (θ (C.u y))

variable {C}

/-- The list of numbers that are units gives general position. -/
theorem general_of_pos (hm : ∀ r, ∀ a ≤ k, IsUnit (C.minor r a)) (h : ∀ y, (C.at' y).Pos ((c y).s = 1)) : C.General where
  minor r a ha := hm r a ha
  lb y a ha := (h y).A a ha
  lt y a ha := (h y).B a ha
  br y a ha := by
    have e := (h y).good.br a ha
    rw [at_br, at_gb, cov_smul_left] at e
    exact (hm _ a ha.le).mul (isUnit_of_mul_isUnit_right e)
  tr y a ha := by
    have e := (h y).good.tr a ha
    rw [at_tr, at_gt, cov_smul_left] at e
    exact (hm _ a ha.le).mul (isUnit_of_mul_isUnit_right e)
  p y a ha q := by
    have e := (h y).chain_p ha (fun hs => by rwa [ite_eq_left hs] at q) (fun hs => by rwa [ite_eq_right hs] at q)
    exact isUnit_of_mul_isUnit_right e
  q y a ha q := by
    have e := (h y).chain_q ha (fun hs => by rwa [ite_eq_left hs] at q) (fun hs => by rwa [ite_eq_right hs] at q)
    exact isUnit_of_mul_isUnit_right e
  pos y hs := by
    have e := (h y).generic_pos hs
    simp only [Matrices.chain, at_gb, at_gr, at_gt] at e
    exact e
  neg y hs := by
    have e := (h y).generic_neg (by rw [hs]; exact neg_ne)
    simp only [Matrices.chain, at_gb, at_gr, at_gt] at e
    exact e

/-- **General position can be reached.** Over a local ring with infinite residue field two linear maps, one on the left and one on the right, move a
colouring to general position, if its vectors and covectors have a unit as a coordinate. -/
theorem exists_general [IsLocalRing R] [Infinite (IsLocalRing.ResidueField R)] [Finite κ] [Finite χ] (hk : 2 ≤ k) (h0 : C.Unimodular) :
    ∃ h h' : (Fin k → R) ≃ₗ[R] (Fin k → R), (C.move h h').General := by
  have one : ∀ (r : κ) (v : Fin k → R) (x : Module.Dual R (Fin k → R)) r', C.g r' = C.g r * transv v x → IsUnit (1 + x v) := fun r v x r' e => by
    have := C.det r'
    rw [e, map_mul, LinearMap.transvection.det] at this
    exact isUnit_of_mul_isUnit_right this
  have e1 : ∀ᶠ ω in generic (Two k) R, ∀ r, ∀ a ≤ k, IsUnit (lead (ofEnd (leftMap ω * C.g r * rightMap ω)) a) :=
    Filter.eventually_all.2 fun r => minor_unit (C.g r) (C.det r)
  have e2 : ∀ᶠ ω in generic (Two k) R, ∀ y, (mat (C.g (c y).lft) (C.v y) (C.u y) (C.x ((c y).lft, (c y).bot)) (C.x ((c y).lft, (c y).top))
      (C.at' y).c (C.at' y).d (C.at' y).cd ω).Pos ((c y).s = 1) :=
    Filter.eventually_all.2 fun y => mat_pos hk (C.det _) _ (h0 y).2.2.1 (h0 y).2.2.2 (h0 y).1 (h0 y).2.1 (one _ _ _ _ (C.bot y)) (one _ _ _ _ (C.top y))
      (fun hs => by simp [at', hs]) (fun hs => by simp [at', hs]) (fun hs => by simp [at', hs]) (fun hs => by simp [at', hs])
  have e3 := minor_unit (1 : Module.End R (Fin k → R)) (by rw [map_one]; exact isUnit_one)
  obtain ⟨ω, h1, h2, h3⟩ := (e1.and (e2.and e3)).exists
  have h4 := h3 k le_rfl
  rw [lead_ofEnd, mul_one, map_mul] at h4
  have u1 : IsUnit (leftMap ω) := (LinearMap.isUnit_iff_isUnit_det _).2 (isUnit_of_mul_isUnit_left h4)
  have u2 : IsUnit (rightMap ω) := (LinearMap.isUnit_iff_isUnit_det _).2 (isUnit_of_mul_isUnit_right h4)
  let h : (Fin k → R) ≃ₗ[R] (Fin k → R) := LinearEquiv.ofLinearMap (leftMap ω) (Ring.inverse (leftMap ω)) (Ring.mul_inverse_cancel _ u1) (Ring.inverse_mul_cancel _ u1)
  let h' : (Fin k → R) ≃ₗ[R] (Fin k → R) := LinearEquiv.ofLinearMap (rightMap ω) (Ring.inverse (rightMap ω)) (Ring.mul_inverse_cancel _ u2) (Ring.inverse_mul_cancel _ u2)
  have l : h.toLinearMap = leftMap ω := rfl
  have l' : h'.toLinearMap = rightMap ω := rfl
  refine ⟨h, h', general_of_pos (fun r a ha => ?_) fun y => ?_⟩
  · change IsUnit (lead (ofEnd (h.toLinearMap * C.g r * h'.toLinearMap)) a)
    rw [l, l']; exact h1 r a ha
  · have e : ∀ v, h'.toLinearMap (h'.symm v) = v := fun v => h'.apply_symm_apply v
    have : (C.move h h').at' y = mat (C.g (c y).lft) (C.v y) (C.u y) (C.x ((c y).lft, (c y).bot)) (C.x ((c y).lft, (c y).top))
        (C.at' y).c (C.at' y).d (C.at' y).cd ω := by
      simp only [at', mat, move, ← l, ← l', LinearMap.comp_apply, Module.End.mul_apply, e]
    rw [this]; exact h2 y

/-- A coordinate of a covector after elimination is the value of the covector on a vector. -/
theorem exists_cov (g : ℕ → ℕ → R) {a : ℕ} (ha : a < k) : ∃ w : Fin k → R, ∀ x : Module.Dual R (Fin k → R), cov g (ofDual x) a = x w := by
  let s := Ring.inverse (blk g a) (cut a fun i => g i a)
  refine ⟨Pi.single ⟨a, ha⟩ 1 - ∑ i : Fin a, s i • Pi.single ⟨i, by omega⟩ 1, fun x => ?_⟩
  rw [map_sub, map_sum, cov, pair, dot_apply]
  congr 1
  · simp [ofDual, ofVec, ha]
  · exact sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm]; simp [ofDual, ofVec, show (i : ℕ) < k by omega, s]

/-- **Exactly the colourings with unimodular vectors and covectors reach general position**, over a local ring with infinite residue field. Over an
infinite field these are the colourings without trivial meridians. -/
theorem general_iff [IsLocalRing R] [Infinite (IsLocalRing.ResidueField R)] [Finite κ] [Finite χ] (hk : 2 ≤ k) :
    (∃ h h' : (Fin k → R) ≃ₗ[R] (Fin k → R), (C.move h h').General) ↔ C.Unimodular := by
  refine ⟨fun ⟨h, h', H⟩ y => ?_, exists_general hk⟩
  have z : ∀ {x : Module.Dual R (Fin k → R)} {g : ℕ → ℕ → R} {u : R}, IsUnit (u * cov g (ofDual (x ∘ₗ h'.toLinearMap)) 0) → ∃ w, IsUnit (x w) :=
    fun {x g u} hu => by
      obtain ⟨w, hw⟩ := exists_cov (R := R) g (a := 0) (by omega : 0 < k)
      rw [hw] at hu
      exact ⟨h' w, isUnit_of_mul_isUnit_right hu⟩
  have ze : ∀ (g : ℕ → ℕ → R) (a : ℕ) (f : Module.End R (Fin k → R)) (θ : Module.Dual R (Fin k → R)) (w : ℕ → R), ∃ φ : Module.Dual R (Fin k → R),
      ∀ v, φ v = vec g (ofVec (f v) + θ v • w) a := fun g a f θ w => ⟨
    { toFun := fun v => vec g (ofVec (f v) + θ v • w) a
      map_add' := fun v v' => by
        rw [map_add, map_add, ofVec_add, add_smul, show ∀ p q r s : ℕ → R, p + q + (r + s) = (p + r) + (q + s) from fun p q r s => by abel, vec_add_right]
      map_smul' := fun t v => by
        rw [map_smul, map_smul, ofVec_smul, smul_eq_mul, mul_smul, ← smul_add, vec_smul_right]; rfl }, fun _ => rfl⟩
  refine ⟨z (H.lb y 0 (by omega)), z (H.lt y 0 (by omega)), ?_, ?_⟩
  · obtain ⟨a, ha, hc⟩ : ∃ a < k, if (c y).s = 1 then 0 < a else a + 1 < k := by
      by_cases hs : (c y).s = 1
      · exact ⟨1, by omega, by rw [ite_eq_left hs]; omega⟩
      · exact ⟨0, by omega, by rw [ite_eq_right hs]; omega⟩
    have hu := H.q y a ha hc
    obtain ⟨φ, hφ⟩ := ze ((C.move h h').at' y).gt a (h.toLinearMap * C.g (c y).lft) (if (c y).s = 1 then C.x ((c y).lft, (c y).top) else 0)
      ((C.move h h').at' y).m
    refine ⟨φ, ?_⟩
    rw [hφ]; convert hu using 3
    · simp [at', move, Module.End.mul_apply]
    · by_cases hs : (c y).s = 1 <;> simp [at', move, hs]
  · obtain ⟨a, ha, hc⟩ : ∃ a < k, if (c y).s = 1 then a + 1 < k else 0 < a := by
      by_cases hs : (c y).s = 1
      · exact ⟨0, by omega, by rw [ite_eq_left hs]; omega⟩
      · exact ⟨1, by omega, by rw [ite_eq_right hs]; omega⟩
    have hu := H.p y a ha hc
    obtain ⟨φ, hφ⟩ := ze ((C.move h h').at' y).gb a (h.toLinearMap * C.g (c y).lft) (if (c y).s = 1 then 0 else C.x ((c y).lft, (c y).bot))
      ((C.move h h').at' y).p
    refine ⟨φ, ?_⟩
    rw [hφ]; convert hu using 3
    · simp [at', move, Module.End.mul_apply]
    · by_cases hs : (c y).s = 1 <;> simp [at', move, hs]

/-- **Every colouring with unimodular vectors and covectors gives a solution.** Take a closed diagram, strands of degree `k ≥ 2` and a local ring with
infinite residue field. Then after two fixed linear maps, one on the left and one on the right, the leading minors of the regions are a point of the
diagram with good tiles that solves the equation at `q = 1` of every shift that keeps the colours. -/
theorem every_colouring_solves [IsLocalRing R] [Infinite (IsLocalRing.ResidueField R)] [Finite κ] [Fintype χ] (hk : 2 ≤ k) (hc : Closed c)
    (h0 : C.Unimodular) : ∃ (h h' : (Fin k → R) ≃ₗ[R] (Fin k → R)) (S : Solution k c R),
      (∀ r, ∀ a ≤ k, (S.D r a : R) = lead (ofEnd (h.toLinearMap * C.g r * h'.toLinearMap)) a) ∧
      ∀ m : States k c ℤ, KeepsColours m → DegreePeak S.good m := by
  obtain ⟨h, h', H⟩ := exists_general hk h0
  exact ⟨h, h', solution H, fun r a ha => toU_val (H.minor r a ha), fun m hm => (solution H).peak hc hm⟩

end Colouring

end MathlibExt.TileIntegral.Degree
