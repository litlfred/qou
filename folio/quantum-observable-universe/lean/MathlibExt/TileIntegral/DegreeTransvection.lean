import MathlibExt.TileIntegral.DegreeLocal
import MathlibExt.TileIntegral.Elimination

/-!
# A crossing of two pseudo-reflections: elimination gives a chain

`l`, `b = l + p ξ`, `t = l + m η` and `r = b + (m + c p) (η + d ξ)` with `c d = 0` are the maps of the four regions. For `c = 0` the first
strand goes over, and for `d = 0` the second one.
-/

set_option autoImplicit false

open MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

variable {R : Type*} [CommRing R]

/-- The coefficients of the linear maps at a crossing, in two covectors and two vectors. -/
structure Matrices (R : Type*) [CommRing R] (k : ℕ) where
  /-- The coefficients of the region on the left. -/
  g : ℕ → ℕ → R
  /-- The first covector. -/
  ξ : ℕ → R
  /-- The second covector. -/
  η : ℕ → R
  /-- The image of the first vector. -/
  p : ℕ → R
  /-- The image of the second vector. -/
  m : ℕ → R
  /-- The value of the first covector on the second vector, if the second strand goes over. -/
  c : R
  /-- The value of the second covector on the first vector, if the first strand goes over. -/
  d : R
  cd : c * d = 0

namespace Matrices

variable {k : ℕ} (M : Matrices R k)

/-- The coefficients of the region below. -/
def gb : ℕ → ℕ → R := plus M.g M.ξ M.p
/-- The coefficients of the region above. -/
def gt : ℕ → ℕ → R := plus M.g M.η M.m
/-- The coefficients of the region on the right. -/
def gr : ℕ → ℕ → R := plus M.gb (M.η + M.d • M.ξ) (M.m + M.c • M.p)

/-- **General position at the arcs**: the leading minors of the four regions and the coordinates of the arcs are units. -/
structure Good : Prop where
  l : ∀ a ≤ k, IsUnit (lead M.g a)
  b : ∀ a ≤ k, IsUnit (lead M.gb a)
  t : ∀ a ≤ k, IsUnit (lead M.gt a)
  r : ∀ a ≤ k, IsUnit (lead M.gr a)
  lb : ∀ a < k, IsUnit (cov M.g M.ξ a)
  lt : ∀ a < k, IsUnit (cov M.g M.η a)
  br : ∀ a < k, IsUnit (cov M.gb (M.η + M.d • M.ξ) a)
  tr : ∀ a < k, IsUnit (cov M.gt (M.ξ + M.c • M.η) a)

/-- The first mixed sequence. -/
noncomputable def μ (a : ℕ) : R := lead M.g a * (pair M.g M.ξ M.m a - M.c)

/-- The second mixed sequence. -/
noncomputable def κ (a : ℕ) : R := lead M.g a * (M.d - pair M.g M.η M.p a)

variable {M}

theorem lead_gr {a : ℕ} (hl : IsUnit (lead M.g a)) (hb : IsUnit (lead M.gb a)) :
    lead M.g a * lead M.gr a = lead M.gb a * lead M.gt a + M.μ a * M.κ a := by
  rw [gr, lead_add _ _ hb, gt, lead_add _ _ hl]
  have e : lead M.gb a = lead M.g a * (1 + pair M.g M.ξ M.p a) := lead_add _ _ hl
  have e' := pair_add M.ξ (M.η + M.d • M.ξ) M.p (M.m + M.c • M.p) hl hb
  rw [← gb] at e'
  simp only [pair_add_right (g := M.g), pair_smul_right (g := M.g), pair_add_left (g := M.g), pair_smul_left (g := M.g)] at e'
  rw [μ, κ, e]
  linear_combination (lead M.g a) ^ 2 * e' + (lead M.g a) ^ 2 * (1 + pair M.g M.ξ M.p a) * M.cd

/-- The coordinates of the covector between below and right. -/
theorem coord_br {a : ℕ} (hl : IsUnit (lead M.g a)) (hb : IsUnit (lead M.gb a)) :
    lead M.g a * (lead M.gb a * cov M.gb (M.η + M.d • M.ξ) a) =
      lead M.gb a * (lead M.g a * cov M.g M.η a) + M.κ a * (lead M.g a * cov M.g M.ξ a) := by
  have e := cov_add M.ξ (M.η + M.d • M.ξ) M.p hl hb
  rw [cov_add_left _ _ (g := M.g), cov_smul_left, pair_add_left, pair_smul_left] at e
  rw [κ, gb, lead_add _ _ hl]
  linear_combination (lead M.g a) ^ 2 * e

/-- The coordinates of the covector between above and right. -/
theorem coord_tr {a : ℕ} (hl : IsUnit (lead M.g a)) (ht : IsUnit (lead M.gt a)) :
    lead M.g a * (lead M.gt a * cov M.gt (M.ξ + M.c • M.η) a) =
      lead M.gt a * (lead M.g a * cov M.g M.ξ a) - M.μ a * (lead M.g a * cov M.g M.η a) := by
  have e := cov_add M.η (M.ξ + M.c • M.η) M.m hl ht
  rw [cov_add_left _ _ (g := M.g), cov_smul_left, pair_add_left, pair_smul_left] at e
  rw [μ, gt, lead_add _ _ hl]
  linear_combination (lead M.g a) ^ 2 * e

variable (h : M.Good)
include h

theorem step {a : ℕ} (ha : a < k) (x y : ℕ → R) : lead M.g a * (lead M.g (a + 1) * pair M.g x y (a + 1)) =
    lead M.g (a + 1) * (lead M.g a * pair M.g x y a) + (lead M.g a * cov M.g x a) * (lead M.g a * vec M.g y a) := by
  rw [lead_succ (h.l a ha.le)]
  linear_combination (lead M.g a) ^ 2 * pair_succ x y (h.l a ha.le) (h.l (a + 1) ha)

/-- **The chain of a crossing of two maps `1 + v x`.** -/
noncomputable def chain : Local R k where
  l a := toU (lead M.g a)
  b a := toU (lead M.gb a)
  r a := toU (lead M.gr a)
  t a := toU (lead M.gt a)
  μ := M.μ
  κ := M.κ
  P₁ a := lead M.g a * vec M.g M.p a
  P₂ a := lead M.g a * vec M.g M.m a
  lb a := toU (lead M.g a) * toU (cov M.g M.ξ a)
  lt a := toU (lead M.g a) * toU (cov M.g M.η a)
  br a := toU (lead M.gb a) * toU (cov M.gb (M.η + M.d • M.ξ) a)
  tr a := toU (lead M.gt a) * toU (cov M.gt (M.ξ + M.c • M.η) a)
  p a := lead M.gb a * vec M.gb (M.m + M.c • M.p) a
  q a := lead M.gt a * vec M.gt (M.p + M.d • M.m) a
  lr a ha := by
    rw [toU_val (h.l a ha), toU_val (h.b a ha), toU_val (h.r a ha), toU_val (h.t a ha)]; exact lead_gr (h.l a ha) (h.b a ha)
  eb a ha := by
    rw [Units.val_mul, toU_val (h.l a ha.le), toU_val (h.l _ ha), toU_val (h.b a ha.le), toU_val (h.b _ ha), toU_val (h.lb a ha), gb,
      lead_add _ _ (h.l a ha.le), lead_add _ _ (h.l _ ha)]
    linear_combination step h ha M.ξ M.p
  et a ha := by
    rw [Units.val_mul, toU_val (h.l a ha.le), toU_val (h.l _ ha), toU_val (h.t a ha.le), toU_val (h.t _ ha), toU_val (h.lt a ha), gt,
      lead_add _ _ (h.l a ha.le), lead_add _ _ (h.l _ ha)]
    linear_combination step h ha M.η M.m
  eμ a ha := by
    rw [Units.val_mul, toU_val (h.l a ha.le), toU_val (h.l _ ha), toU_val (h.lb a ha), μ, μ]
    linear_combination step h ha M.ξ M.m
  eκ a ha := by
    rw [Units.val_mul, toU_val (h.l a ha.le), toU_val (h.l _ ha), toU_val (h.lt a ha), κ, κ]
    linear_combination -step h ha M.η M.p
  hbr a ha := by
    simp only [Units.val_mul]
    rw [toU_val (h.l a ha.le), toU_val (h.b a ha.le), toU_val (h.lb a ha), toU_val (h.lt a ha), toU_val (h.br a ha)]
    exact coord_br (h.l a ha.le) (h.b a ha.le)
  htr a ha := by
    simp only [Units.val_mul]
    rw [toU_val (h.l a ha.le), toU_val (h.t a ha.le), toU_val (h.lb a ha), toU_val (h.lt a ha), toU_val (h.tr a ha)]
    exact coord_tr (h.l a ha.le) (h.t a ha.le)
  hp a ha := by
    rw [toU_val (h.l a ha.le), toU_val (h.b a ha.le), μ]
    have e := vec_add M.ξ M.p (M.m + M.c • M.p) (h.l a ha.le) (h.b a ha.le)
    rw [vec_add_right _ _ (g := M.g), vec_smul_right, pair_add_right, pair_smul_right] at e
    rw [gb, lead_add _ _ (h.l a ha.le)]
    linear_combination (lead M.g a) ^ 2 * e
  hq a ha := by
    rw [toU_val (h.l a ha.le), toU_val (h.t a ha.le), κ]
    have e := vec_add M.η M.m (M.p + M.d • M.m) (h.l a ha.le) (h.t a ha.le)
    rw [vec_add_right _ _ (g := M.g), vec_smul_right, pair_add_right, pair_smul_right] at e
    rw [gt, lead_add _ _ (h.l a ha.le)]
    linear_combination (lead M.g a) ^ 2 * e

end Matrices

/-! ## Diagrams -/

section Diagrams

/-- A linear map is known from its values at the standard vectors. -/
theorem lin_sum {k : ℕ} {W : Type*} [AddCommGroup W] [Module R W] (f : (Fin k → R) →ₗ[R] W) (v : Fin k → R) :
    f v = ∑ j, v j • f (Pi.single j 1) := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  exact Finset.sum_congr rfl fun j _ => by rw [← map_smul, ← Pi.single_smul, smul_eq_mul, mul_one]

theorem lin_ext {k : ℕ} {W : Type*} [AddCommGroup W] [Module R W] {f f' : (Fin k → R) →ₗ[R] W}
    (h : ∀ j, f (Pi.single j 1) = f' (Pi.single j 1)) : f = f' :=
  LinearMap.ext fun v => by rw [lin_sum f, lin_sum f']; exact Finset.sum_congr rfl fun j _ => by rw [h]

/-- The coefficients of a linear map of `Rᵏ` as a function of two natural numbers, with zeros outside. -/
def ofEnd {k : ℕ} (g : Module.End R (Fin k → R)) (i j : ℕ) : R := if h : i < k ∧ j < k then g (Pi.single ⟨j, h.2⟩ 1) ⟨i, h.1⟩ else 0

/-- A vector as a function of a natural number, with zeros outside. -/
def ofVec {k : ℕ} (v : Fin k → R) (i : ℕ) : R := if h : i < k then v ⟨i, h⟩ else 0

/-- The coefficients of a covector as a function of a natural number, with zeros outside. -/
def ofDual {k : ℕ} (x : Module.Dual R (Fin k → R)) : ℕ → R := ofVec fun j => x (Pi.single j 1)

/-- The map `1 + v x`, which is a transvection if `x v = 0` and a pseudo-reflection in general. -/
abbrev transv {k : ℕ} (v : Fin k → R) (x : Module.Dual R (Fin k → R)) : Module.End R (Fin k → R) := LinearMap.transvection x v

theorem ofEnd_transv {k : ℕ} (g : Module.End R (Fin k → R)) (v : Fin k → R) (x : Module.Dual R (Fin k → R)) :
    ofEnd (g * transv v x) = plus (ofEnd g) (ofDual x) (ofVec (g v)) := by
  ext i j
  simp only [ofEnd, ofDual, ofVec, plus, Module.End.mul_apply, LinearMap.transvection.apply, map_add, map_smul]
  by_cases hi : i < k <;> by_cases hj : j < k <;> simp [hi, hj, mul_comm]

theorem transv_apply {k : ℕ} (g : Module.End R (Fin k → R)) (v w : Fin k → R) (x : Module.Dual R (Fin k → R)) :
    (g * transv v x) w = g w + x w • g v := by
  rw [Module.End.mul_apply, LinearMap.transvection.apply, map_add, map_smul]

theorem ofVec_add {k : ℕ} (v w : Fin k → R) : ofVec (v + w) = ofVec v + ofVec w := by
  ext i; by_cases hi : i < k <;> simp [ofVec, hi]

theorem ofVec_smul {k : ℕ} (c : R) (v : Fin k → R) : ofVec (c • v) = c • ofVec v := by
  ext i; by_cases hi : i < k <;> simp [ofVec, hi]

theorem ofDual_add {k : ℕ} (x y : Module.Dual R (Fin k → R)) : ofDual (x + y) = ofDual x + ofDual y := ofVec_add _ _

theorem ofDual_smul {k : ℕ} (c : R) (x : Module.Dual R (Fin k → R)) : ofDual (c • x) = c • ofDual x := ofVec_smul _ _

theorem lead_ofEnd {k : ℕ} (g : Module.End R (Fin k → R)) : lead (ofEnd g) k = LinearMap.det g := by
  rw [lead_eq_det]; congr 1
  refine lin_ext fun j => ?_
  ext i; simp [blk_apply, ofEnd, Pi.single_apply]

variable {κ χ : Type*} {k : ℕ} {c : χ → Crossing κ}

/-- **A colouring of a diagram by pseudo-reflections.** Every region has an invertible linear map, and every arc a covector. At a crossing the arcs
act on the right by the maps `1 + v ξ` and `1 + u η`: the strand that goes over keeps its covector, the first one for the sign `1` and the
second one for the sign `-1`, and the other covector changes by this map. The covector of an arc is known up to a unit. -/
structure Colouring (k : ℕ) (c : χ → Crossing κ) (R : Type*) [CommRing R] where
  /-- The linear map of a region. -/
  g : κ → Module.End R (Fin k → R)
  /-- The covector of an arc. -/
  x : κ × κ → Module.Dual R (Fin k → R)
  /-- The vector of the first strand, before the crossing for the sign `-1`. -/
  v : χ → Fin k → R
  /-- The vector of the second strand, after the crossing for the sign `1`. -/
  u : χ → Fin k → R
  det : ∀ r, IsUnit (LinearMap.det (g r))
  bot : ∀ y, g (c y).bot = g (c y).lft * transv (v y) (x ((c y).lft, (c y).bot))
  top : ∀ y, g (c y).top = g (c y).lft * transv (u y) (x ((c y).lft, (c y).top))
  /-- The unit between the covectors of the first strand. -/
  z₁ : χ → Rˣ
  /-- The unit between the covectors of the second strand. -/
  z₂ : χ → Rˣ
  pos : ∀ y, (c y).s = 1 → g (c y).rgt = g (c y).top * transv (v y) (x ((c y).lft, (c y).bot)) ∧
    z₁ y • x ((c y).top, (c y).rgt) = x ((c y).lft, (c y).bot) ∧
    z₂ y • x ((c y).bot, (c y).rgt) = x ((c y).lft, (c y).top) + x ((c y).lft, (c y).top) (v y) • x ((c y).lft, (c y).bot)
  neg : ∀ y, (c y).s = -1 → g (c y).rgt = g (c y).bot * transv (u y) (x ((c y).lft, (c y).top)) ∧
    z₁ y • x ((c y).top, (c y).rgt) = x ((c y).lft, (c y).bot) + x ((c y).lft, (c y).bot) (u y) • x ((c y).lft, (c y).top) ∧
    z₂ y • x ((c y).bot, (c y).rgt) = x ((c y).lft, (c y).top)

namespace Colouring

variable (C : Colouring k c R)

/-- The coefficients at a crossing of a colouring. -/
def at' (y : χ) : Matrices R k where
  g := ofEnd (C.g (c y).lft)
  ξ := ofDual (C.x ((c y).lft, (c y).bot))
  η := ofDual (C.x ((c y).lft, (c y).top))
  p := ofVec (C.g (c y).lft (C.v y))
  m := ofVec (C.g (c y).lft (C.u y))
  c := if (c y).s = 1 then 0 else C.x ((c y).lft, (c y).bot) (C.u y)
  d := if (c y).s = 1 then C.x ((c y).lft, (c y).top) (C.v y) else 0
  cd := by split_ifs <;> simp

theorem at_gb (y : χ) : (C.at' y).gb = ofEnd (C.g (c y).bot) := by rw [C.bot, ofEnd_transv]; rfl

theorem at_gt (y : χ) : (C.at' y).gt = ofEnd (C.g (c y).top) := by rw [C.top, ofEnd_transv]; rfl

theorem neg_ne : ¬ ((-1 : ℤˣ) = 1) := by decide

theorem at_br (y : χ) : (C.at' y).η + (C.at' y).d • (C.at' y).ξ = (C.z₂ y : R) • ofDual (C.x ((c y).bot, (c y).rgt)) := by
  rw [← ofDual_smul]
  rcases Int.units_eq_one_or (c y).s with hs | hs
  · rw [show (C.z₂ y : R) • C.x ((c y).bot, (c y).rgt) = _ from (C.pos y hs).2.2, ofDual_add, ofDual_smul]; simp [at', hs]
  · rw [show (C.z₂ y : R) • C.x ((c y).bot, (c y).rgt) = _ from (C.neg y hs).2.2]; simp [at', hs]

theorem at_tr (y : χ) : (C.at' y).ξ + (C.at' y).c • (C.at' y).η = (C.z₁ y : R) • ofDual (C.x ((c y).top, (c y).rgt)) := by
  rw [← ofDual_smul]
  rcases Int.units_eq_one_or (c y).s with hs | hs
  · rw [show (C.z₁ y : R) • C.x ((c y).top, (c y).rgt) = _ from (C.pos y hs).2.1]; simp [at', hs]
  · rw [show (C.z₁ y : R) • C.x ((c y).top, (c y).rgt) = _ from (C.neg y hs).2.1, ofDual_add, ofDual_smul]; simp [at', hs]

theorem at_gr (y : χ) : (C.at' y).gr = ofEnd (C.g (c y).rgt) := by
  rcases Int.units_eq_one_or (c y).s with hs | hs
  · rw [(C.pos y hs).1, ofEnd_transv, C.top, ofEnd_transv, transv_apply, ofVec_add, ofVec_smul]
    ext i j
    simp only [Matrices.gr, Matrices.gb, at', plus, hs, ite_true, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  · rw [(C.neg y hs).1, ofEnd_transv, C.bot, ofEnd_transv, transv_apply, ofVec_add, ofVec_smul]
    ext i j
    simp only [Matrices.gr, Matrices.gb, at', plus, hs, neg_ne, ite_false, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

/-- The leading minors of a region. -/
noncomputable def minor (r : κ) (a : ℕ) : R := lead (ofEnd (C.g r)) a

/-- The coordinates of the covector of an arc after elimination, times the leading minor of the region on its left. -/
noncomputable def coord (e : κ × κ) (a : ℕ) : R := lead (ofEnd (C.g e.1)) a * cov (ofEnd (C.g e.1)) (ofDual (C.x e)) a

/-- **General position**: the leading minors, the coordinates at the arcs, and the values inside the triangle of every crossing are units. Two of the
coordinates of the vectors at a crossing, one for each strand, may be anything. -/
structure General : Prop where
  minor : ∀ r, ∀ a ≤ k, IsUnit (C.minor r a)
  lb : ∀ y, ∀ a < k, IsUnit (C.coord ((c y).lft, (c y).bot) a)
  br : ∀ y, ∀ a < k, IsUnit (C.coord ((c y).bot, (c y).rgt) a)
  lt : ∀ y, ∀ a < k, IsUnit (C.coord ((c y).lft, (c y).top) a)
  tr : ∀ y, ∀ a < k, IsUnit (C.coord ((c y).top, (c y).rgt) a)
  p : ∀ y, ∀ a < k, (if (c y).s = 1 then a + 1 < k else 0 < a) → IsUnit (vec (C.at' y).gb ((C.at' y).m + (C.at' y).c • (C.at' y).p) a)
  q : ∀ y, ∀ a < k, (if (c y).s = 1 then 0 < a else a + 1 < k) → IsUnit (vec (C.at' y).gt ((C.at' y).p + (C.at' y).d • (C.at' y).m) a)
  pos : ∀ y, (c y).s = 1 → Generic k (fun a => toU (C.minor (c y).bot a)) (fun a => toU (C.minor (c y).rgt a)) (fun a => toU (C.minor (c y).top a))
    (C.at' y).μ (C.at' y).κ
  neg : ∀ y, (c y).s = -1 → Generic k (rev k fun a => toU (C.minor (c y).bot a)) (rev k fun a => toU (C.minor (c y).rgt a))
    (rev k fun a => toU (C.minor (c y).top a)) (rev k (-(C.at' y).μ)) (rev k (-(C.at' y).κ))

variable {C} (h : C.General)
include h

theorem good (y : χ) : (C.at' y).Good where
  l := h.minor _
  b := by rw [at_gb]; exact h.minor _
  t := by rw [at_gt]; exact h.minor _
  r := by rw [at_gr]; exact h.minor _
  lb a ha := isUnit_of_mul_isUnit_right (h.lb y a ha)
  lt a ha := isUnit_of_mul_isUnit_right (h.lt y a ha)
  br a ha := by rw [at_br, at_gb, cov_smul_left]; exact (Units.isUnit _).mul (isUnit_of_mul_isUnit_right (h.br y a ha))
  tr a ha := by rw [at_tr, at_gt, cov_smul_left]; exact (Units.isUnit _).mul (isUnit_of_mul_isUnit_right (h.tr y a ha))

omit h in
theorem pair_end (r : κ) (x : Module.Dual R (Fin k → R)) (v : Fin k → R) : pair (ofEnd (C.g r)) (ofDual x) (ofVec (C.g r v)) k = x v := by
  have e : ofVec (C.g r v) = fun i => ∑ m ∈ Finset.range k, ofEnd (C.g r) i m * ofVec v m := by
    ext i
    by_cases hi : i < k
    · simp only [ofVec, hi, dite_true]
      rw [lin_sum (C.g r) v, Finset.sum_range, Finset.sum_apply]
      exact Finset.sum_congr rfl fun m _ => by simp [ofEnd, hi, mul_comm]
    · simp [ofVec, ofEnd, hi]
  rw [e, pair_full _ (by rw [lead_ofEnd]; exact C.det _), Finset.sum_range, lin_sum x v]
  exact Finset.sum_congr rfl fun m _ => by simp [ofDual, ofVec, mul_comm]

/-- The chain at a crossing of a colouring. -/
noncomputable def local' (y : χ) : Local R k := Matrices.chain (good h y)

theorem chain_b (y : χ) : (local' h y).b = fun a => toU (C.minor (c y).bot a) := by
  ext a; simp only [local', Matrices.chain, at_gb]; rfl
theorem chain_r (y : χ) : (local' h y).r = fun a => toU (C.minor (c y).rgt a) := by
  ext a; simp only [local', Matrices.chain, at_gr]; rfl
theorem chain_t (y : χ) : (local' h y).t = fun a => toU (C.minor (c y).top a) := by
  ext a; simp only [local', Matrices.chain, at_gt]; rfl

omit h in
theorem toU_mul {x y : R} (hx : IsUnit x) (hy : IsUnit y) : toU x * toU y = toU (x * y) :=
  Units.ext (by rw [Units.val_mul, toU_val hx, toU_val hy, toU_val (hx.mul hy)])

theorem chain_lb (y : χ) {a : ℕ} (ha : a < k) : (local' h y).lb a = toU (C.coord ((c y).lft, (c y).bot) a) :=
  toU_mul (h.minor _ a ha.le) ((good h y).lb a ha)
theorem chain_lt (y : χ) {a : ℕ} (ha : a < k) : (local' h y).lt a = toU (C.coord ((c y).lft, (c y).top) a) :=
  toU_mul (h.minor _ a ha.le) ((good h y).lt a ha)
theorem chain_br (y : χ) {a : ℕ} (ha : a < k) : (local' h y).br a = C.z₂ y * toU (C.coord ((c y).bot, (c y).rgt) a) := by
  refine Units.ext ?_
  have h1 := (good h y).b a ha.le
  have h2 := (good h y).br a ha
  simp only [local', Matrices.chain, Units.val_mul]
  rw [toU_val h1, toU_val h2, toU_val (h.br y a ha), at_br, at_gb, cov_smul_left, coord]; ring
theorem chain_tr (y : χ) {a : ℕ} (ha : a < k) : (local' h y).tr a = C.z₁ y * toU (C.coord ((c y).top, (c y).rgt) a) := by
  refine Units.ext ?_
  have h1 := (good h y).t a ha.le
  have h2 := (good h y).tr a ha
  simp only [local', Matrices.chain, Units.val_mul]
  rw [toU_val h1, toU_val h2, toU_val (h.tr y a ha), at_tr, at_gt, cov_smul_left, coord]; ring

/-- The cell at a crossing of a colouring. -/
noncomputable def cell (y : χ) : Cell R k :=
  if hs : (c y).s = 1 then
    (local' h y).cellPos (fun a ha => ((good h y).b a (by omega)).mul (h.p y a (by omega) (by rw [ite_eq_left hs]; exact ha)))
      (fun a h0 ha => ((good h y).t a ha.le).mul (h.q y a ha (by rw [ite_eq_left hs]; exact h0)))
      (by simp [local', Matrices.chain, Matrices.μ, at', hs])
      (by simp only [local', Matrices.chain, Matrices.κ, at', hs, ite_true, pair_end, sub_self, mul_zero])
      (by rw [chain_b, chain_r, chain_t]; exact h.pos y hs)
  else
    (local' h y).cellNeg (fun a h0 ha => ((good h y).b a ha.le).mul (h.p y a ha (by rw [ite_eq_right hs]; exact h0)))
      (fun a ha => ((good h y).t a (by omega)).mul (h.q y a (by omega) (by rw [ite_eq_right hs]; exact ha)))
      (by simp only [local', Matrices.chain, Matrices.μ, at', hs, ite_false, pair_end, sub_self, mul_zero])
      (by simp [local', Matrices.chain, Matrices.κ, at', hs])
      (by rw [chain_b, chain_r, chain_t]; exact h.neg y ((Int.units_eq_one_or _).resolve_left hs))

/-- **A colouring in general position gives a solution.** -/
noncomputable def solution : Solution k c R where
  D r a := toU (C.minor r a)
  Ξ e a := toU (C.coord e a)
  cell := cell h
  l y a := by unfold cell flip; split_ifs <;> rfl
  b y a := by unfold cell flip; split_ifs <;> exact congrFun (chain_b h y) _
  r y a := by unfold cell flip; split_ifs <;> exact congrFun (chain_r h y) _
  t y a := by unfold cell flip; split_ifs <;> exact congrFun (chain_t h y) _
  lb y := ⟨1, fun a ha => by
    rw [one_mul]; unfold cell lab; split_ifs
    · exact chain_lb h y ha
    · exact chain_lb h y (by omega)⟩
  lt y := ⟨1, fun a ha => by
    rw [one_mul]; unfold cell lab; split_ifs
    · exact chain_lt h y ha
    · exact chain_lt h y (by omega)⟩
  br y := by
    unfold cell lab; split_ifs
    · exact ⟨_, fun a ha => (congrArg _ (chain_br h y ha)).trans (mul_assoc _ _ _).symm⟩
    · exact ⟨_, fun a ha => (congrArg _ (chain_br h y (a := k - 1 - a) (by omega))).trans (mul_assoc _ _ _).symm⟩
  tr y := by
    unfold cell lab; split_ifs
    · exact ⟨_, fun a ha => (congrArg _ (chain_tr h y ha)).trans (mul_assoc _ _ _).symm⟩
    · exact ⟨_, fun a ha => (congrArg _ (chain_tr h y (a := k - 1 - a) (by omega))).trans (mul_assoc _ _ _).symm⟩

/-- **Every colouring by pseudo-reflections solves the equations of degree `k`.** Take a closed diagram and a colouring of it in general position, over
any commutative ring. Then the charges `Δ (a + 1) / Δ a`, for the leading minors `Δ` of the linear maps of the regions, are a point of the diagram, its
five tiles at every pass are good, and it solves the equation at `q = 1` of every shift that keeps the colours. -/
theorem colouring_peak [Fintype χ] (hc : Closed c) :
    (∀ r, ∀ a < k, ((solution h).states.1.1 r a).toMul * toU (C.minor r a) = toU (C.minor r (a + 1))) ∧
      ∀ m : States k c ℤ, KeepsColours m → DegreePeak (solution h).good m :=
  ⟨fun _ _ _ => div_mul_cancel _ _, fun _ hm => (solution h).peak hc hm⟩

end Colouring

end Diagrams

end MathlibExt.TileIntegral.Degree
