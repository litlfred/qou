import HeckeTemperleyLieb.DrinfeldKohnoThree

/-!
# Kohno's theorem on three strands: the associated graded ring of the group ring

`kohno_three`: for `I` the augmentation ideal of `R[P₃]`, over every commutative ring `R`, the elements of `I^n` are the
values at `t_{ij} = A_{ij} - 1` of the noncommutative polynomials `P` of degree `n`, modulo `I^(n+1)`, and `P(A - 1)`
lies in `I^(n+1)` exactly when `P = 0` in `U(𝔱₃)`.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.KohnoThree

open MathlibExt.DegreeFiltration HeckeTemperleyLieb.PureBraidThree
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy
open QOU.MathlibExt.Braid QOU.BraidsAndKnots.PureBraid QOU.QFTMath.InfPureBraid

universe u

noncomputable section

variable (R : Type u) [CommRing R]

/-! ## The Magnus map -/

/-- `1 + b` as a unit of the truncation. -/
def unitOf (m : ℕ) (b : B R) (hb : b ∈ degGE R deg 1) : (Trunc R deg m)ˣ := (isUnit_one_add (m := m) hb).unit

theorem unitOf_val (m : ℕ) (b : B R) (hb : b ∈ degGE R deg 1) :
    (unitOf R m b hb : Trunc R deg m) = 1 + toTrunc R deg m b := rfl

theorem trunc_surj (m : ℕ) : Function.Surjective (toTrunc R deg m) := Ideal.Quotient.mkₐ_surjective R _

/-- The Magnus map on `F₂ × ℤ`. -/
def magnusFree (m : ℕ) : FreeGroup (Fin 2) × Multiplicative ℤ →* (Trunc R deg m)ˣ :=
  (FreeGroup.lift fun i => unitOf R m (x R i) (homog_le (x_homog R i))).noncommCoprod
    (zpowersHom _ (unitOf R m (z R) (homog_le (z_homog R)))) fun w n => by
      refine Commute.zpow_right ?_ _
      refine Units.ext ?_
      obtain ⟨b, hb⟩ := trunc_surj R m ((FreeGroup.lift fun i => unitOf R m (x R i) (homog_le (x_homog R i))) w : _)
      show ((FreeGroup.lift fun i => unitOf R m (x R i) (homog_le (x_homog R i))) w : Trunc R deg m)
          * (1 + toTrunc R deg m (z R)) = (1 + toTrunc R deg m (z R)) * _
      rw [← hb, mul_add, add_mul, mul_one, one_mul, ← map_mul, ← map_mul, (z_comm R b).eq]

/-- The Magnus map on the group ring of `P₃`. -/
def magnus (m : ℕ) : MonoidAlgebra R P₃ →ₐ[R] Trunc R deg m :=
  MonoidAlgebra.lift R _ P₃ ((Units.coeHom _).comp ((magnusFree R m).comp freeProdEquiv.symm.toMonoidHom))

theorem magnus_two (m : ℕ) (i : Fin 2) : magnus R m (MonoidAlgebra.of R P₃ (twoP i)) = 1 + toTrunc R deg m (x R i) := by
  have e : freeProdEquiv.symm (twoP i) = (FreeGroup.of i, 1) := by
    rw [MulEquiv.symm_apply_eq]
    show twoP i = FreeGroup.lift twoP (FreeGroup.of i) * twistP ^ (0 : ℤ)
    rw [FreeGroup.lift_apply_of, zpow_zero, mul_one]
  rw [magnus, MonoidAlgebra.lift_of]
  show ((magnusFree R m (freeProdEquiv.symm (twoP i)) : (Trunc R deg m)ˣ) : Trunc R deg m) = _
  rw [e, magnusFree]
  erw [MonoidHom.noncommCoprod_apply]
  rw [FreeGroup.lift_apply_of, map_one, mul_one, unitOf_val]

theorem magnus_twist (m : ℕ) : magnus R m (MonoidAlgebra.of R P₃ twistP) = 1 + toTrunc R deg m (z R) := by
  have e : freeProdEquiv.symm twistP = (1, Multiplicative.ofAdd 1) := by
    rw [MulEquiv.symm_apply_eq]
    show twistP = FreeGroup.lift twoP 1 * twistP ^ (1 : ℤ)
    rw [map_one, one_mul, zpow_one]
  rw [magnus, MonoidAlgebra.lift_of]
  show ((magnusFree R m (freeProdEquiv.symm twistP) : (Trunc R deg m)ˣ) : Trunc R deg m) = _
  rw [e, magnusFree]
  erw [MonoidHom.noncommCoprod_apply]
  rw [map_one, one_mul, zpowersHom_apply, toAdd_ofAdd, zpow_one, unitOf_val]

/-- `y` is the class of an element of degree at least `k`. -/
def Low (m k : ℕ) (y : Trunc R deg m) : Prop := ∃ b ∈ degGE R deg k, toTrunc R deg m b = y

variable {R} in
theorem Low.mul {m j k : ℕ} {y y' : Trunc R deg m} (h : Low R m j y) (h' : Low R m k y') : Low R m (j + k) (y * y') := by
  obtain ⟨b, hb, rfl⟩ := h; obtain ⟨b', hb', rfl⟩ := h'
  exact ⟨b * b', mul_mem hb hb', map_mul _ _ _⟩

variable {R} in
theorem Low.add {m k : ℕ} {y y' : Trunc R deg m} (h : Low R m k y) (h' : Low R m k y') : Low R m k (y + y') := by
  obtain ⟨b, hb, rfl⟩ := h; obtain ⟨b', hb', rfl⟩ := h'
  exact ⟨b + b', Ideal.add_mem _ hb hb', map_add _ _ _⟩

variable {R} in
theorem Low.neg {m k : ℕ} {y : Trunc R deg m} (h : Low R m k y) : Low R m k (-y) := by
  obtain ⟨b, hb, rfl⟩ := h
  exact ⟨-b, neg_mem hb, map_neg _ _⟩

theorem low_zero (m : ℕ) (y : Trunc R deg m) : Low R m 0 y := by
  obtain ⟨b, rfl⟩ := trunc_surj R m y; exact ⟨b, mem_zero b, rfl⟩

/-- The pure braids sent to `1` plus terms of positive degree are all of `P₃`. -/
theorem magnus_of_sub_one (m : ℕ) (g : P₃) : Low R m 1 (magnus R m (MonoidAlgebra.of R P₃ g) - 1) := by
  have hx : ∀ b ∈ degGE R deg 1, Low R m 1 (1 + toTrunc R deg m b - 1) := fun b hb =>
    ⟨b, hb, by rw [add_sub_cancel_left]⟩
  have hg : g ∈ Subgroup.closure ({⟨A 2 0 0, mem_P₃ (by decide)⟩, ⟨A 2 1 0, mem_P₃ (by decide)⟩,
    ⟨fullTwist, fullTwist_mem⟩} : Set P₃) := closure_P₃ ▸ Subgroup.mem_top g
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    rcases hg with rfl | rfl | rfl
    · rw [show (⟨A 2 0 0, _⟩ : P₃) = twoP 0 from rfl, magnus_two]; exact hx _ (homog_le (x_homog R 0))
    · rw [show (⟨A 2 1 0, _⟩ : P₃) = twoP 1 from rfl, magnus_two]; exact hx _ (homog_le (x_homog R 1))
    · rw [show (⟨fullTwist, _⟩ : P₃) = twistP from rfl, magnus_twist]; exact hx _ (homog_le (z_homog R))
  | one => rw [map_one, map_one, sub_self]; exact ⟨0, Ideal.zero_mem _, map_zero _⟩
  | mul g h _ _ ih1 ih2 =>
    have e : magnus R m (MonoidAlgebra.of R P₃ (g * h)) - 1
        = (magnus R m (MonoidAlgebra.of R P₃ g) - 1) * magnus R m (MonoidAlgebra.of R P₃ h)
          + (magnus R m (MonoidAlgebra.of R P₃ h) - 1) := by rw [map_mul, map_mul]; noncomm_ring
    rw [e]; exact (ih1.mul (low_zero R m _)).add ih2
  | inv g _ ih =>
    have e : magnus R m (MonoidAlgebra.of R P₃ g⁻¹) - 1
        = -((magnus R m (MonoidAlgebra.of R P₃ g) - 1) * magnus R m (MonoidAlgebra.of R P₃ g⁻¹)) := by
      rw [sub_mul, ← map_mul, ← map_mul, mul_inv_cancel, map_one, map_one]; noncomm_ring
    rw [e]; exact (ih.mul (low_zero R m _)).neg

theorem magnus_augIdeal (m : ℕ) {f : MonoidAlgebra R P₃} (hf : f ∈ augIdeal R P₃) : Low R m 1 (magnus R m f) := by
  have h : f ∈ (augIdeal R P₃).restrictScalars R := hf
  rw [augIdeal_restrictScalars_eq_span] at h
  clear hf
  induction h using Submodule.span_induction with
  | mem y hy => obtain ⟨g, rfl⟩ := hy; rw [map_sub, map_one]; exact magnus_of_sub_one R m g
  | zero => rw [map_zero]; exact ⟨0, Ideal.zero_mem _, map_zero _⟩
  | add a b _ _ ha hb => rw [map_add]; exact ha.add hb
  | smul r a _ ha =>
    obtain ⟨b, hb, e⟩ := ha
    exact ⟨r • b, by rw [Algebra.smul_def]; exact Ideal.mul_mem_left _ _ hb, by rw [map_smul, map_smul, e]⟩

/-- The Magnus map sends `I^k` to terms of degree at least `k`. -/
theorem magnus_pow (m : ℕ) (k : ℕ) : ∀ f ∈ augIdeal R P₃ ^ k, Low R m k (magnus R m f) := by
  induction k with
  | zero => exact fun f _ => low_zero R m _
  | succ k ih =>
    intro f hf
    rw [Submodule.pow_succ] at hf
    refine Submodule.smul_induction_on hf (fun a ha b hb => ?_) fun a b ha hb => ?_
    · rw [smul_eq_mul, map_mul]; exact (ih a ha).mul (magnus_augIdeal R m hb)
    · rw [map_add]; exact ha.add hb

/-! ## Polynomials in `A_{ij} - 1` -/

/-- The pure braid `A_{ij}`, `i < j`. -/
def pureGen (g : Gen 3) : P₃ :=
  ⟨A 2 g.1.1 (g.1.2 - g.1.1 - 1), mem_P₃ (by have := g.2; have := g.1.2.2; rw [Fin.lt_def] at *; omega)⟩

/-- `P ↦ P(A - 1)`. -/
def ev : FreeAlgebra R (Gen 3) →ₐ[R] MonoidAlgebra R P₃ :=
  FreeAlgebra.lift R fun g => MonoidAlgebra.of R P₃ (pureGen g) - 1

/-- The noncommutative polynomials that are homogeneous of degree `n`. -/
def Poly (n : ℕ) : Submodule R (FreeAlgebra R (Gen 3)) := Submodule.span R (Set.range (FreeAlgebra.ι R)) ^ n

/-- The polynomial `P` in the model algebra. -/
def model : FreeAlgebra R (Gen 3) →ₐ[R] B R := (toModel R).comp (mk R 3)

/-- The three generators. -/
def g01 : Gen 3 := ⟨(0, 1), by decide⟩
def g12 : Gen 3 := ⟨(1, 2), by decide⟩
def g02 : Gen 3 := ⟨(0, 2), by decide⟩

theorem gen_cases (g : Gen 3) : g = g01 ∨ g = g12 ∨ g = g02 := by
  obtain ⟨⟨i, j⟩, h⟩ := g
  fin_cases i <;> fin_cases j <;> first
    | exact absurd h (by decide)
    | exact Or.inl rfl
    | exact Or.inr (Or.inl rfl)
    | exact Or.inr (Or.inr rfl)

theorem model_gen (g : Gen 3) : model R (FreeAlgebra.ι R g) = fam R g.1.1 g.1.2 := by
  have e : FreeAlgebra.ι R g = ft R 3 g.1.1 g.1.2 := by unfold ft; simp [g.2]; rfl
  show toModel R (mk R 3 _) = _
  rw [e]; exact lift_ut _ _ _ _ _

theorem model_01 : model R (FreeAlgebra.ι R g01) = x R 0 := (model_gen R _).trans (by simp [fam, g01])
theorem model_12 : model R (FreeAlgebra.ι R g12) = x R 1 := (model_gen R _).trans (by simp [fam, g12])
theorem model_02 : model R (FreeAlgebra.ι R g02) = z R - x R 0 - x R 1 := (model_gen R _).trans (by simp [fam, g02])

theorem model_homog_gen (g : Gen 3) : model R (FreeAlgebra.ι R g) ∈ Homog R deg 1 := by
  rcases gen_cases g with rfl | rfl | rfl
  · rw [model_01]; exact x_homog R 0
  · rw [model_12]; exact x_homog R 1
  · rw [model_02]; exact sub_mem (sub_mem (z_homog R) (x_homog R 0)) (x_homog R 1)

theorem model_eq_zero {P : FreeAlgebra R (Gen 3)} : model R P = 0 ↔ mk R 3 P = 0 :=
  (modelEquiv R).map_eq_zero_iff

theorem twist_eq : twistP = pureGen g02 * twoP 1 * twoP 0 := Subtype.ext fullTwist_eq

theorem ev_gen (g : Gen 3) : ev R (FreeAlgebra.ι R g) = MonoidAlgebra.of R P₃ (pureGen g) - 1 := by
  rw [ev, FreeAlgebra.lift_ι_apply]

/-- `T - 1 = (A₀₂ - 1) + (A₁₂ - 1) + (A₀₁ - 1)` modulo products of two or three factors. -/
theorem twist_expand {S : Type u} [Ring S] (a b c : S) :
    a * b * c - 1 - (c - 1) - (b - 1) - (a - 1)
      = (a - 1) * (b - 1) + (a - 1) * (c - 1) + (b - 1) * (c - 1) + (a - 1) * (b - 1) * (c - 1) := by
  noncomm_ring

/-- The Magnus image of a generator is the model generator plus terms of degree two and more. -/
theorem magnus_gen (m : ℕ) (g : Gen 3) :
    Low R m 2 (magnus R m (ev R (FreeAlgebra.ι R g)) - toTrunc R deg m (model R (FreeAlgebra.ι R g))) := by
  have h0 : Low R m 2 0 := ⟨0, Ideal.zero_mem _, map_zero _⟩
  rcases gen_cases g with rfl | rfl | rfl
  · rw [ev_gen, model_01, map_sub, map_one, show pureGen g01 = twoP 0 from rfl, magnus_two, add_sub_cancel_left,
      sub_self]; exact h0
  · rw [ev_gen, model_12, map_sub, map_one, show pureGen g12 = twoP 1 from rfl, magnus_two, add_sub_cancel_left,
      sub_self]; exact h0
  · have ha := magnus_of_sub_one R m (pureGen g02)
    have hb := magnus_of_sub_one R m (twoP 1)
    have hc := magnus_of_sub_one R m (twoP 0)
    have e := twist_expand (magnus R m (MonoidAlgebra.of R P₃ (pureGen g02)))
      (magnus R m (MonoidAlgebra.of R P₃ (twoP 1))) (magnus R m (MonoidAlgebra.of R P₃ (twoP 0)))
    rw [← map_mul, ← map_mul, ← map_mul, ← map_mul, ← twist_eq, magnus_twist, magnus_two, magnus_two] at e
    rw [magnus_two] at hb hc
    have hlow := (((ha.mul hb).add (ha.mul hc)).add (hb.mul hc)).add
      ((show Low R m 2 _ from (ha.mul hb)).mul (low_zero R m (1 + toTrunc R deg m (x R 0) - 1)))
    rw [← e] at hlow
    have e2 : magnus R m (ev R (FreeAlgebra.ι R g02)) - toTrunc R deg m (model R (FreeAlgebra.ι R g02))
        = -(1 + toTrunc R deg m (z R) - 1 - (1 + toTrunc R deg m (x R 0) - 1) - (1 + toTrunc R deg m (x R 1) - 1)
          - (magnus R m (MonoidAlgebra.of R P₃ (pureGen g02)) - 1)) := by
      rw [ev_gen, model_02, map_sub, map_one, map_sub, map_sub]; abel
    rw [e2]; exact hlow.neg

/-- The difference between the Magnus image of `P(A - 1)` and the model of `P`. -/
def diff (m : ℕ) (P : FreeAlgebra R (Gen 3)) : Trunc R deg m :=
  magnus R m (ev R P) - toTrunc R deg m (model R P)

theorem diff_add (m : ℕ) (a b : FreeAlgebra R (Gen 3)) : diff R m (a + b) = diff R m a + diff R m b := by
  simp only [diff, map_add]; abel

theorem diff_smul (m : ℕ) (r : R) (a : FreeAlgebra R (Gen 3)) : diff R m (r • a) = r • diff R m a := by
  simp only [diff, map_smul, smul_sub]

theorem diff_mul (m : ℕ) (p a : FreeAlgebra R (Gen 3)) :
    diff R m (p * a) = diff R m p * diff R m a + diff R m p * toTrunc R deg m (model R a)
      + toTrunc R deg m (model R p) * diff R m a := by
  simp only [diff, map_mul]
  generalize magnus R m (ev R p) = a₁
  generalize magnus R m (ev R a) = a₂
  generalize toTrunc R deg m (model R p) = a₃
  generalize toTrunc R deg m (model R a) = a₄
  noncomm_ring

theorem low_zero_mem (m k : ℕ) : Low R m k 0 := ⟨0, Ideal.zero_mem _, map_zero _⟩

variable {R} in
theorem Low.mono {m j k : ℕ} {y : Trunc R deg m} (h : j ≤ k) (hy : Low R m k y) : Low R m j y := by
  obtain ⟨b, hb, e⟩ := hy
  exact ⟨b, MathlibExt.DegreeFiltration.mono h hb, e⟩

variable {R} in
theorem Low.smul {m k : ℕ} (r : R) {y : Trunc R deg m} (hy : Low R m k y) : Low R m k (r • y) := by
  obtain ⟨b, hb, e⟩ := hy
  exact ⟨r • b, by rw [Algebra.smul_def]; exact Ideal.mul_mem_left _ _ hb, by rw [map_smul, e]⟩

theorem magnus_linear (m : ℕ) {p : FreeAlgebra R (Gen 3)} (hp : p ∈ Submodule.span R (Set.range (FreeAlgebra.ι R))) :
    model R p ∈ Homog R deg 1 ∧ Low R m 2 (diff R m p) := by
  induction hp using Submodule.span_induction with
  | mem p hp => obtain ⟨g, rfl⟩ := hp; exact ⟨model_homog_gen R g, magnus_gen R m g⟩
  | zero => simp only [diff, map_zero, sub_zero]; exact ⟨zero_mem _, low_zero_mem R m 2⟩
  | add a b _ _ ha hb => exact ⟨by rw [map_add]; exact add_mem ha.1 hb.1, by rw [diff_add]; exact ha.2.add hb.2⟩
  | smul r a _ ha =>
    exact ⟨by rw [map_smul]; exact Submodule.smul_mem _ _ ha.1, by rw [diff_smul]; exact ha.2.smul r⟩

/-- For `P` of degree `n`: the model of `P` is homogeneous of degree `n`, and the Magnus image of `P(A - 1)` is the model
plus terms of higher degree. -/
theorem magnus_poly (m : ℕ) {n : ℕ} {P : FreeAlgebra R (Gen 3)} (hP : P ∈ Poly R n) :
    model R P ∈ Homog R deg n ∧ Low R m (n + 1) (diff R m P) := by
  induction hP using Submodule.pow_induction_on_left' with
  | algebraMap r =>
    refine ⟨?_, ?_⟩
    · rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]
      exact Submodule.smul_mem _ _ (by
        rw [MonoidAlgebra.one_def]; exact of_mem_homog (R := R) (deg := deg) (w := 1) (by simp))
    · rw [diff, AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, sub_self]
      exact low_zero_mem R m _
  | add a b n _ _ ha hb =>
    exact ⟨by rw [map_add]; exact add_mem ha.1 hb.1, by rw [diff_add]; exact ha.2.add hb.2⟩
  | mem_mul p hp n a _ ha =>
    have hp' := magnus_linear R m hp
    refine ⟨by rw [map_mul, Nat.succ_eq_one_add]; exact homog_mul_mem hp'.1 ha.1, ?_⟩
    rw [diff_mul]
    have q1 : Low R m 1 (toTrunc R deg m (model R p)) := ⟨_, homog_le hp'.1, rfl⟩
    have q2 : Low R m n (toTrunc R deg m (model R a)) := ⟨_, homog_le ha.1, rfl⟩
    exact ((Low.mono (by omega) (hp'.2.mul ha.2)).add (Low.mono (by omega) (hp'.2.mul q2))).add
      (Low.mono (by omega) (q1.mul ha.2))

/-- If `P(A - 1)` lies in `I^(n+1)`, then `P = 0` in `U(𝔱₃)`. -/
theorem mk_eq_zero {n : ℕ} {P : FreeAlgebra R (Gen 3)} (hP : P ∈ Poly R n)
    (h : ev R P ∈ augIdeal R P₃ ^ (n + 1)) : mk R 3 P = 0 := by
  obtain ⟨h1, b, hb, e⟩ := magnus_poly R (n + 1) hP
  obtain ⟨b', hb', e'⟩ := magnus_pow R (n + 1) (n + 1) _ h
  rw [← model_eq_zero]
  refine homog_eq_zero h1 ?_
  have h2 : toTrunc R deg (n + 1) (model R P - (b' - b)) = 0 := by rw [map_sub, map_sub, e, e', diff]; abel
  rw [toTrunc_eq_zero] at h2
  have h3 := Ideal.add_mem _ (mono (by omega) h2) (Ideal.sub_mem _ hb' hb)
  rwa [sub_add_cancel] at h3

/-! ## The other direction, and generation -/

/-- `P(T - 1, A - 1)` from the model algebra back to the group ring. -/
def back : B R →ₐ[R] MonoidAlgebra R P₃ :=
  out (fun i => MonoidAlgebra.of R P₃ (twoP i) - 1) (MonoidAlgebra.of R P₃ twistP - 1) fun i => by
    have h : Commute (MonoidAlgebra.of R P₃ (twoP i)) (MonoidAlgebra.of R P₃ twistP) := by
      show _ * _ = _ * _
      rw [← map_mul, ← map_mul, twistP_comm]
    exact (h.sub_left (Commute.one_left _)).sub_right (Commute.one_right _)

variable {R} in
theorem mul_mem_pow {j k : ℕ} {a b : MonoidAlgebra R P₃} (ha : a ∈ augIdeal R P₃ ^ j) (hb : b ∈ augIdeal R P₃ ^ k) :
    a * b ∈ augIdeal R P₃ ^ (j + k) := by
  haveI : (augIdeal R P₃).IsTwoSided := inferInstanceAs (RingHom.ker _).IsTwoSided
  rw [Ideal.IsTwoSided.pow_add]; exact Ideal.mul_mem_mul ha hb

variable {R} in
theorem of_mem_one (g : P₃) : MonoidAlgebra.of R P₃ g - 1 ∈ augIdeal R P₃ ^ 1 := by
  rw [Submodule.pow_one]; exact of_sub_one_mem_augIdeal R P₃ g

theorem back_gen (g : Gen 3) :
    ev R (FreeAlgebra.ι R g) - back R (model R (FreeAlgebra.ι R g)) ∈ augIdeal R P₃ ^ 2 := by
  have k0 : back R (x R 0) = MonoidAlgebra.of R P₃ (twoP 0) - 1 := out_x _ _ _ 0
  have k1 : back R (x R 1) = MonoidAlgebra.of R P₃ (twoP 1) - 1 := out_x _ _ _ 1
  have k2 : back R (z R) = MonoidAlgebra.of R P₃ twistP - 1 := out_z _ _ _
  rcases gen_cases g with rfl | rfl | rfl
  · rw [ev_gen, model_01, k0, show pureGen g01 = twoP 0 from rfl, sub_self]; exact Ideal.zero_mem _
  · rw [ev_gen, model_12, k1, show pureGen g12 = twoP 1 from rfl, sub_self]; exact Ideal.zero_mem _
  · have e := twist_expand (MonoidAlgebra.of R P₃ (pureGen g02)) (MonoidAlgebra.of R P₃ (twoP 1))
      (MonoidAlgebra.of R P₃ (twoP 0))
    rw [← map_mul, ← map_mul, ← twist_eq] at e
    have ha := of_mem_one (R := R) (pureGen g02)
    have hb := of_mem_one (R := R) (twoP 1)
    have hc := of_mem_one (R := R) (twoP 0)
    have h := Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (mul_mem_pow ha hb) (mul_mem_pow ha hc))
      (mul_mem_pow hb hc)) (Ideal.pow_le_pow_right (by omega : 2 ≤ 1 + 1 + 1) (mul_mem_pow (mul_mem_pow ha hb) hc))
    rw [← e] at h
    have e2 : ev R (FreeAlgebra.ι R g02) - back R (model R (FreeAlgebra.ι R g02))
        = -(MonoidAlgebra.of R P₃ twistP - 1 - (MonoidAlgebra.of R P₃ (twoP 0) - 1)
          - (MonoidAlgebra.of R P₃ (twoP 1) - 1) - (MonoidAlgebra.of R P₃ (pureGen g02) - 1)) := by
      rw [ev_gen, model_02, map_sub, map_sub, k0, k1, k2]; abel
    rw [e2]; exact neg_mem h

/-- For `P` of degree `n`, `P(A - 1)` lies in `I^n` and agrees with the value of the model modulo `I^(n+1)`. -/
theorem back_poly {n : ℕ} {P : FreeAlgebra R (Gen 3)} (hP : P ∈ Poly R n) :
    ev R P ∈ augIdeal R P₃ ^ n ∧ ev R P - back R (model R P) ∈ augIdeal R P₃ ^ (n + 1) := by
  haveI : (augIdeal R P₃).IsTwoSided := inferInstanceAs (RingHom.ker _).IsTwoSided
  induction hP using Submodule.pow_induction_on_left' with
  | algebraMap r =>
    refine ⟨by rw [Submodule.pow_zero, Ideal.one_eq_top]; exact Submodule.mem_top, ?_⟩
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, sub_self]; exact Ideal.zero_mem _
  | add a b n _ _ ha hb =>
    refine ⟨by rw [map_add]; exact Ideal.add_mem _ ha.1 hb.1, ?_⟩
    have h := Ideal.add_mem _ ha.2 hb.2
    rwa [show ev R a - back R (model R a) + (ev R b - back R (model R b))
      = ev R (a + b) - back R (model R (a + b)) by simp only [map_add]; abel] at h
  | mem_mul p hp n a _ ha =>
    have hp' : ev R p ∈ augIdeal R P₃ ^ 1 ∧ ev R p - back R (model R p) ∈ augIdeal R P₃ ^ 2 := by
      induction hp using Submodule.span_induction with
      | mem p hp => obtain ⟨g, rfl⟩ := hp; exact ⟨by rw [ev_gen]; exact of_mem_one _, back_gen R g⟩
      | zero => simp only [map_zero, sub_zero]; exact ⟨Ideal.zero_mem _, Ideal.zero_mem _⟩
      | add a b _ _ ha hb =>
        refine ⟨by rw [map_add]; exact Ideal.add_mem _ ha.1 hb.1, ?_⟩
        have h := Ideal.add_mem _ ha.2 hb.2
        rwa [show ev R a - back R (model R a) + (ev R b - back R (model R b))
          = ev R (a + b) - back R (model R (a + b)) by simp only [map_add]; abel] at h
      | smul r a _ ha =>
        rw [map_smul, map_smul, map_smul, ← smul_sub, Algebra.smul_def, Algebra.smul_def]
        exact ⟨Ideal.mul_mem_left _ _ ha.1, Ideal.mul_mem_left _ _ ha.2⟩
    have hq : back R (model R p) ∈ augIdeal R P₃ ^ 1 := by
      have h := Ideal.sub_mem _ hp'.1 (Ideal.pow_le_pow_right (by omega : 1 ≤ 2) hp'.2)
      rwa [sub_sub_cancel] at h
    have h1 : ev R (p * a) ∈ augIdeal R P₃ ^ (1 + n) := by rw [map_mul]; exact mul_mem_pow hp'.1 ha.1
    refine ⟨by rwa [Nat.succ_eq_one_add], ?_⟩
    have e : ev R (p * a) - back R (model R (p * a))
        = (ev R p - back R (model R p)) * ev R a + back R (model R p) * (ev R a - back R (model R a)) := by
      simp only [map_mul]; noncomm_ring
    rw [e, Nat.succ_eq_one_add]
    refine Ideal.add_mem _ (Ideal.pow_le_pow_right ?_ (mul_mem_pow hp'.2 ha.1))
      (Ideal.pow_le_pow_right ?_ (mul_mem_pow hq ha.2)) <;> omega

theorem poly_mul {j k : ℕ} {P Q : FreeAlgebra R (Gen 3)} (hP : P ∈ Poly R j) (hQ : Q ∈ Poly R k) :
    P * Q ∈ Poly R (j + k) := by
  rw [Poly, pow_add]; exact Submodule.mul_mem_mul hP hQ

/-- `I` is spanned by the `A_{ij} - 1` modulo `I²`. -/
theorem gen_one {f : MonoidAlgebra R P₃} (hf : f ∈ augIdeal R P₃) : ∃ P ∈ Poly R 1, f - ev R P ∈ augIdeal R P₃ ^ 2 := by
  let S : Submodule R (MonoidAlgebra R P₃) :=
    Submodule.map (ev R).toLinearMap (Poly R 1)
      ⊔ Submodule.restrictScalars R (augIdeal R P₃ ^ 2 : Ideal (MonoidAlgebra R P₃))
  have hS : ∀ {f}, f ∈ S ↔ ∃ P ∈ Poly R 1, f - ev R P ∈ augIdeal R P₃ ^ 2 := by
    intro f
    rw [Submodule.mem_sup]
    constructor
    · rintro ⟨_, ⟨P, hP, rfl⟩, b, hb, rfl⟩
      refine ⟨P, hP, ?_⟩
      show ev R P + b - ev R P ∈ _
      rw [add_sub_cancel_left]; exact hb
    · rintro ⟨P, hP, h⟩
      exact ⟨ev R P, ⟨P, hP, rfl⟩, _, h, by abel⟩
  have h2 : ∀ {f}, f ∈ augIdeal R P₃ ^ 2 → f ∈ S := fun h => Submodule.mem_sup_right h
  have hgen : ∀ g, MonoidAlgebra.of R P₃ (pureGen g) - 1 ∈ S := fun g => by
    refine hS.2 ⟨FreeAlgebra.ι R g, ?_, by rw [ev_gen, sub_self]; exact Ideal.zero_mem _⟩
    rw [Poly, pow_one]; exact Submodule.subset_span ⟨g, rfl⟩
  let G : Subgroup P₃ :=
    { carrier := {g | MonoidAlgebra.of R P₃ g - 1 ∈ S}
      one_mem' := by rw [Set.mem_setOf_eq, map_one, sub_self]; exact S.zero_mem
      mul_mem' := fun {g h} hg hh => by
        have e : MonoidAlgebra.of R P₃ (g * h) - 1 = (MonoidAlgebra.of R P₃ g - 1) + (MonoidAlgebra.of R P₃ h - 1)
            + (MonoidAlgebra.of R P₃ g - 1) * (MonoidAlgebra.of R P₃ h - 1) := by rw [map_mul]; noncomm_ring
        rw [Set.mem_setOf_eq, e]
        exact S.add_mem (S.add_mem hg hh) (h2 (mul_mem_pow (of_mem_one g) (of_mem_one h)))
      inv_mem' := fun {g} hg => by
        have e : MonoidAlgebra.of R P₃ g⁻¹ - 1 = -(MonoidAlgebra.of R P₃ g - 1)
            - (MonoidAlgebra.of R P₃ g - 1) * (MonoidAlgebra.of R P₃ g⁻¹ - 1) := by
          have h1 : MonoidAlgebra.of R P₃ g * MonoidAlgebra.of R P₃ g⁻¹ = 1 := by
            rw [← map_mul, mul_inv_cancel, map_one]
          rw [mul_sub, sub_mul, h1]; noncomm_ring
        rw [Set.mem_setOf_eq, e]
        exact S.sub_mem (S.neg_mem hg) (h2 (mul_mem_pow (of_mem_one g) (of_mem_one g⁻¹))) }
  have hG : ∀ g : P₃, g ∈ G := fun g => by
    have h0 : twoP 0 ∈ G := hgen g01
    have h1 : twoP 1 ∈ G := hgen g12
    have h3 : pureGen g02 ∈ G := hgen g02
    have hT : twistP ∈ G := by rw [twist_eq]; exact G.mul_mem (G.mul_mem h3 h1) h0
    have : Subgroup.closure ({⟨A 2 0 0, mem_P₃ (by decide)⟩, ⟨A 2 1 0, mem_P₃ (by decide)⟩,
        ⟨fullTwist, fullTwist_mem⟩} : Set P₃) ≤ G := by
      rw [Subgroup.closure_le]
      rintro _ (rfl | rfl | rfl)
      exacts [h0, h1, hT]
    exact this (closure_P₃ ▸ Subgroup.mem_top g)
  have hf' : f ∈ (augIdeal R P₃).restrictScalars R := hf
  rw [augIdeal_restrictScalars_eq_span] at hf'
  refine hS.1 (Submodule.span_le.2 ?_ hf')
  rintro _ ⟨g, rfl⟩
  exact hG g

/-- Every element of `I^n` is `P(A - 1)` modulo `I^(n+1)`, with `P` of degree `n`. -/
theorem gen_pow (n : ℕ) : ∀ f ∈ augIdeal R P₃ ^ n, ∃ P ∈ Poly R n, f - ev R P ∈ augIdeal R P₃ ^ (n + 1) := by
  haveI : (augIdeal R P₃).IsTwoSided := inferInstanceAs (RingHom.ker _).IsTwoSided
  induction n with
  | zero =>
    intro f _
    refine ⟨algebraMap R _ (aug R P₃ f), by rw [Poly, pow_zero]; exact Submodule.algebraMap_mem _, ?_⟩
    rw [zero_add, Submodule.pow_one, mem_augIdeal, map_sub, AlgHom.commutes, AlgHom.commutes]
    exact sub_self _
  | succ n ih =>
    intro f hf
    rw [Submodule.pow_succ] at hf
    refine Submodule.smul_induction_on hf (fun a ha b hb => ?_) ?_
    · obtain ⟨P, hP, h1⟩ := ih a ha
      obtain ⟨Q, hQ, h2⟩ := gen_one R hb
      refine ⟨P * Q, poly_mul R hP hQ, ?_⟩
      have hb' : b ∈ augIdeal R P₃ ^ 1 := by rwa [Submodule.pow_one]
      have e : a • b - ev R (P * Q) = (a - ev R P) * b + ev R P * (b - ev R Q) := by
        rw [smul_eq_mul, map_mul]; noncomm_ring
      rw [e]
      exact Ideal.add_mem _ (mul_mem_pow h1 hb') (mul_mem_pow (j := n) (k := 2) (back_poly R hP).1 h2)
    · rintro a b ⟨P, hP, h1⟩ ⟨Q, hQ, h2⟩
      refine ⟨P + Q, Submodule.add_mem _ hP hQ, ?_⟩
      have h := Ideal.add_mem _ h1 h2
      rwa [show a - ev R P + (b - ev R Q) = a + b - ev R (P + Q) by rw [map_add]; abel] at h

/-- **Kohno's theorem on three strands.** For every commutative ring `R` and `n`: `P ↦ P(A - 1)` maps the
noncommutative polynomials of degree `n` in `t₀₁`, `t₀₂`, `t₁₂` into `I^n`, onto `I^n / I^(n+1)`, and the kernel is the set of
polynomials that vanish in `U(𝔱₃)`. So the graded ring of the powers of `I` is `U(𝔱₃)`. -/
theorem kohno_three (n : ℕ) :
    (∀ P ∈ Poly R n, ev R P ∈ augIdeal R P₃ ^ n) ∧
    (∀ f ∈ augIdeal R P₃ ^ n, ∃ P ∈ Poly R n, f - ev R P ∈ augIdeal R P₃ ^ (n + 1)) ∧
    ∀ P ∈ Poly R n, ev R P ∈ augIdeal R P₃ ^ (n + 1) ↔ mk R 3 P = 0 := by
  refine ⟨fun P hP => (back_poly R hP).1, gen_pow R n, fun P hP => ⟨mk_eq_zero R hP, fun h => ?_⟩⟩
  have h1 := (back_poly R hP).2
  rwa [(model_eq_zero R).2 h, map_zero, sub_zero] at h1

end

end HeckeTemperleyLieb.KohnoThree
