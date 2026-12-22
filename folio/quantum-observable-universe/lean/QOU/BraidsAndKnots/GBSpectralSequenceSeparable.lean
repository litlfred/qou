import QOU.BraidsAndKnots.GBSpectralSequenceDSquared

/-!
# Hochschild cohomology of a separable algebra vanishes in positive degree

LaTeX label: `prop:gb-spectral-sequence`, part (3), last sentence (bean `qou-ib8r`).

The block cites one fact from Weibel §9.2: the Hochschild cohomology of a separable algebra
vanishes in positive degree. This file proves it for the coordinate Hochschild complex the block
uses (`FirstPage.coordDiff`), over any commutative ring and any finite basis `W`, for an
associative structure-constant table `c` with a left unit `one`.

A *separability idempotent* is an element `e = Σ_{u,v} e(u,v) b_u ⊗ b_v` of `A ⊗ A` with
`μ(e) = 1` and `(b_w ⊗ 1) e = e (1 ⊗ b_w)` for every basis element. It gives the contracting
homotopy `(h f)(y₁, …, y_{k}) = Σ e(u,v) b_u f(b_v, y₁, …, y_k)`, and
`h (d f) + d (h f) = f` in every cochain degree `k + 1 ≥ 1` (`sepHomotopy_spec`). So every
cocycle of positive degree is a coboundary (`hochschild_separable_vanishing`). Ring-first, no
quotients, no division.
-/

namespace QOU.BraidKnot

namespace FirstPage

open LengthFiltration

section Separable

variable {R : Type*} [CommRing R] {W : Type*} [Fintype W] [DecidableEq W]

/-- `one = Σ_t one(t) b_t` is a left unit of the table: `1 · b_s = b_s`. -/
def IsLeftUnit (c : W → W → W → R) (one : W → R) : Prop :=
  ∀ s z, ∑ t, one t * c t s z = if s = z then 1 else 0

/-- `e = Σ e(u,v) b_u ⊗ b_v` multiplies out to the unit: `Σ e(u,v) b_u b_v = 1`. -/
def SepMulOne (c : W → W → W → R) (one : W → R) (e : W → W → R) : Prop :=
  ∀ t, ∑ u, ∑ v, e u v * c u v t = one t

/-- `e` is central in the bimodule sense: `(b_w ⊗ 1) e = e (1 ⊗ b_w)`, coefficient of
`b_a ⊗ b_b`. -/
def SepComm (c : W → W → W → R) (e : W → W → R) : Prop :=
  ∀ w a b, ∑ u, e u b * c w u a = ∑ v, e a v * c v w b

/-- The contracting homotopy `(h f)(y) = Σ_{u,v} e(u,v) b_u f(b_v, y)`, coefficient of `b_z`. -/
def sepHomotopy (c : W → W → W → R) (e : W → W → R) {k : ℕ}
    (f : (Fin (k + 1) → W) → W → R) : (Fin k → W) → W → R :=
  fun y z => ∑ u, ∑ v, e u v * ∑ t, c u t z * f (Fin.cons v y) t

/-- Bring the innermost of three sums outside. -/
theorem sum3_comm {M : Type*} [AddCommMonoid M] (g : W → W → W → M) :
    ∑ a, ∑ b, ∑ t, g a b t = ∑ t, ∑ a, ∑ b, g a b t := by
  rw [Finset.sum_congr rfl (fun a _ => Finset.sum_comm)]
  exact Finset.sum_comm

/-- Reorder four finite sums by any permutation of the index quadruple. -/
theorem sum4_equiv {M : Type*} [AddCommMonoid M] (g h : W → W → W → W → M)
    (σ : W × W × W × W ≃ W × W × W × W)
    (H : ∀ a b c' d, g a b c' d
      = h (σ (a, b, c', d)).1 (σ (a, b, c', d)).2.1 (σ (a, b, c', d)).2.2.1 (σ (a, b, c', d)).2.2.2) :
    ∑ a, ∑ b, ∑ c', ∑ d, g a b c' d = ∑ a, ∑ b, ∑ c', ∑ d, h a b c' d := by
  have e1 : ∀ k : W → W → W → W → M, ∑ a, ∑ b, ∑ c', ∑ d, k a b c' d
      = ∑ p : W × W × W × W, k p.1 p.2.1 p.2.2.1 p.2.2.2 := by
    intro k
    simp only [Fintype.sum_prod_type]
  rw [e1, e1]
  exact Fintype.sum_equiv σ _ _ (fun p => H p.1 p.2.1 p.2.2.1 p.2.2.2)

variable {c : W → W → W → R} {one : W → R} {e : W → W → R}

/-- `h δ₀ = id`. -/
theorem sepHomotopy_leftFace (hc : IsAssocTable c) (h1 : IsLeftUnit c one)
    (hm : SepMulOne c one e) {k : ℕ} (f : (Fin k → W) → W → R) :
    sepHomotopy c e (leftFace c f) = f := by
  funext y z
  simp only [sepHomotopy, leftFace, Fin.cons_zero, Fin.tail_cons]
  have key : ∀ u v, ∑ t, c u t z * ∑ s, c v s t * f y s
      = ∑ s, f y s * ∑ t, c u v t * c t s z := by
    intro u v
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun s _ => ?_)
    rw [← Finset.mul_sum, hc u v s z, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun t _ => by ring)
  simp_rw [key]
  have hm' : ∀ t, ∑ u, ∑ v, e u v * c u v t = one t := hm
  have hs : ∀ s, ∑ u, ∑ v, e u v * (f y s * ∑ t, c u v t * c t s z)
      = f y s * if s = z then 1 else 0 := by
    intro s
    rw [← h1 s z]
    simp_rw [← hm', Finset.mul_sum, Finset.sum_mul, Finset.mul_sum]
    rw [sum3_comm]
    exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl
      (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring)))
  calc ∑ u, ∑ v, e u v * ∑ s, f y s * ∑ t, c u v t * c t s z
      = ∑ u, ∑ v, ∑ s, e u v * (f y s * ∑ t, c u v t * c t s z) := by
        exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => Finset.mul_sum _ _ _))
    _ = ∑ s, ∑ u, ∑ v, e u v * (f y s * ∑ t, c u v t * c t s z) := sum3_comm _
    _ = f y z := by
        rw [Finset.sum_congr rfl (fun s _ => hs s)]
        simp

/-- The first inner face of `(v, y₀, y₁, …)` is `(v y₀, y₁, …)`. -/
theorem faceWith_zero_cons {k : ℕ} (a v : W) (y : Fin (k + 1) → W) :
    faceWith (fun _ _ => a) (0 : Fin (k + 1)) (Fin.cons v y : Fin (k + 2) → W)
      = Fin.cons a (Fin.tail y) := by
  funext j
  rw [faceWith_apply]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp
  · simp only [Fin.val_succ, Fin.val_zero, Fin.cons_succ, Fin.tail]
    rw [if_neg (by omega), if_neg (by omega)]

/-- The scalar core of `h δ₁ = δ₀ h`. -/
theorem sep_inner_zero_core (hc : IsAssocTable c) (hs : SepComm c e) (w z : W) (F : W → W → R) :
    ∑ u, ∑ v, e u v * ∑ t, c u t z * ∑ a, c v w a * F a t
      = ∑ s, c w s z * ∑ u, ∑ v, e u v * ∑ t, c u t s * F v t := by
  calc ∑ u, ∑ v, e u v * ∑ t, c u t z * ∑ a, c v w a * F a t
      = ∑ u, ∑ v, ∑ t, ∑ a, e u v * c v w a * (c u t z * F a t) := by
        simp only [Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ u, ∑ a, ∑ t, ∑ v, e u v * c v w a * (c u t z * F a t) :=
        sum4_equiv _ _ ⟨fun p => (p.1, p.2.2.2, p.2.2.1, p.2.1),
          fun p => (p.1, p.2.2.2, p.2.2.1, p.2.1), fun _ => rfl, fun _ => rfl⟩
          (fun _ _ _ _ => rfl)
    _ = ∑ u, ∑ a, ∑ t, ∑ u', e u' a * c w u' u * (c u t z * F a t) := by
        refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun a _ =>
          Finset.sum_congr rfl fun t _ => ?_
        rw [← Finset.sum_mul, ← Finset.sum_mul, hs w u a]
    _ = ∑ u', ∑ a, ∑ t, ∑ u, e u' a * c w u' u * (c u t z * F a t) :=
        sum4_equiv _ _ ⟨fun p => (p.2.2.2, p.2.1, p.2.2.1, p.1),
          fun p => (p.2.2.2, p.2.1, p.2.2.1, p.1), fun _ => rfl, fun _ => rfl⟩
          (fun _ _ _ _ => rfl)
    _ = ∑ u', ∑ a, ∑ t, ∑ s, e u' a * c u' t s * (c w s z * F a t) := by
        refine Finset.sum_congr rfl fun u' _ => Finset.sum_congr rfl fun a _ =>
          Finset.sum_congr rfl fun t _ => ?_
        have h := hc w u' t z
        calc ∑ u, e u' a * c w u' u * (c u t z * F a t)
            = e u' a * F a t * ∑ u, c w u' u * c u t z := by
              rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
          _ = e u' a * F a t * ∑ s, c u' t s * c w s z := by rw [h]
          _ = _ := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ s, ∑ u', ∑ a, ∑ t, e u' a * c u' t s * (c w s z * F a t) :=
        sum4_equiv _ _ ⟨fun p => (p.2.2.2, p.1, p.2.1, p.2.2.1),
          fun p => (p.2.1, p.2.2.1, p.2.2.2, p.1), fun _ => rfl, fun _ => rfl⟩
          (fun _ _ _ _ => rfl)
    _ = _ := by
        simp only [Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

/-- `h δ₁ = δ₀ h`, from the bimodule condition on `e` and associativity. -/
theorem sepHomotopy_innerFace_zero (hc : IsAssocTable c) (hs : SepComm c e) {k : ℕ}
    (f : (Fin (k + 1) → W) → W → R) :
    sepHomotopy c e (innerFace c (0 : Fin (k + 1)) f) = leftFace c (sepHomotopy c e f) := by
  funext y z
  simp only [sepHomotopy, innerFace, leftFace, faceWith_zero_cons]
  simp only [Fin.castSucc_zero, Fin.cons_zero, Fin.succ_zero_eq_one, Fin.cons_one]
  exact sep_inner_zero_core hc hs (y 0) z (fun a t => f (Fin.cons a (Fin.tail y)) t)

/-- An inner face past the first entry commutes with prepending. -/
theorem faceWith_succ_cons {k : ℕ} (a v : W) (m : Fin k) (y : Fin (k + 1) → W) :
    faceWith (fun _ _ => a) m.succ (Fin.cons v y : Fin (k + 2) → W)
      = Fin.cons v (faceWith (fun _ _ => a) m y) := by
  funext j
  rw [faceWith_apply]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp
  · simp only [Fin.val_succ, Fin.cons_succ, faceWith_apply]
    split_ifs <;> first | rfl | omega

/-- `h δ_{m+2} = δ_{m+1} h`: reindexing only. -/
theorem sepHomotopy_innerFace_succ {k : ℕ} (m : Fin k) (f : (Fin (k + 1) → W) → W → R) :
    sepHomotopy c e (innerFace c m.succ f) = innerFace c m (sepHomotopy c e f) := by
  funext y z
  simp only [sepHomotopy, innerFace, faceWith_succ_cons, Fin.cons_succ, Fin.succ_castSucc]
  simp only [← Fin.succ_castSucc, Fin.cons_succ]
  simp only [Finset.mul_sum]
  exact sum4_equiv _ _ ⟨fun p => (p.2.2.2, p.1, p.2.1, p.2.2.1),
    fun p => (p.2.1, p.2.2.1, p.2.2.2, p.1), fun _ => rfl, fun _ => rfl⟩
    (fun _ _ _ _ => by simp only [Equiv.coe_fn_mk]; ring)

/-- `init (v, y) = (v, init y)`. -/
theorem init_cons {k : ℕ} (v : W) (y : Fin (k + 1) → W) :
    Fin.init (Fin.cons v y : Fin (k + 2) → W) = Fin.cons v (Fin.init y) := by
  funext j
  refine Fin.cases ?_ (fun j => ?_) j
  · rfl
  · rfl

/-- The scalar core of `h δ_last = δ_last h`. -/
theorem sep_right_core (hc : IsAssocTable c) (w z : W) (G : W → W → R) :
    ∑ u, ∑ v, e u v * ∑ t, c u t z * ∑ s, G v s * c s w t
      = ∑ s, (∑ u, ∑ v, e u v * ∑ t, c u t s * G v t) * c s w z := by
  calc ∑ u, ∑ v, e u v * ∑ t, c u t z * ∑ s, G v s * c s w t
      = ∑ u, ∑ v, ∑ s, e u v * G v s * ∑ t, c s w t * c u t z := by
        simp only [Finset.mul_sum]
        refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => ?_
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = ∑ u, ∑ v, ∑ s, e u v * G v s * ∑ t, c u s t * c t w z := by
        refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ =>
          Finset.sum_congr rfl fun s _ => ?_
        rw [hc u s w z]
    _ = ∑ u, ∑ v, ∑ s, ∑ t, e u v * G v s * (c u s t * c t w z) := by
        simp only [Finset.mul_sum]
    _ = ∑ t, ∑ u, ∑ v, ∑ s, e u v * G v s * (c u s t * c t w z) :=
        sum4_equiv _ _ ⟨fun p => (p.2.2.2, p.1, p.2.1, p.2.2.1),
          fun p => (p.2.1, p.2.2.1, p.2.2.2, p.1), fun _ => rfl, fun _ => rfl⟩
          (fun _ _ _ _ => rfl)
    _ = _ := by
        simp only [Finset.mul_sum, Finset.sum_mul]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
          Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

/-- `h δ_last = δ_last h`, from associativity. -/
theorem sepHomotopy_rightFace (hc : IsAssocTable c) {k : ℕ} (f : (Fin (k + 1) → W) → W → R) :
    sepHomotopy c e (rightFace c f) = rightFace c (sepHomotopy c e f) := by
  funext y z
  have hl : ∀ v, (Fin.cons v y : Fin (k + 2) → W) (Fin.last (k + 1)) = y (Fin.last k) := by
    intro v; rw [← Fin.succ_last, Fin.cons_succ]
  simp only [sepHomotopy, rightFace, init_cons, hl]
  exact sep_right_core hc (y (Fin.last k)) z (fun v t => f (Fin.cons v (Fin.init y)) t)

/-- The coboundary as a signed sum of faces, as functions. -/
theorem coordDiff_eq_faces {k : ℕ} (f : (Fin k → W) → W → R) :
    coordDiff c f = leftFace c f + ∑ i : Fin k, ((-1 : R) ^ (i.val + 1)) • innerFace c i f
      + ((-1 : R) ^ (k + 1)) • rightFace c f := by
  funext x v
  simp only [coordDiff, leftFace, innerFace, rightFace, Pi.add_apply, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul]

/-- The homotopy as an additive map. -/
def sepHomotopyHom (c : W → W → W → R) (e : W → W → R) (k : ℕ) :
    ((Fin (k + 1) → W) → W → R) →+ ((Fin k → W) → W → R) where
  toFun := sepHomotopy c e
  map_zero' := by funext y z; simp [sepHomotopy]
  map_add' f g := by
    funext y z
    simp only [sepHomotopy, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem sepHomotopy_smul {k : ℕ} (r : R) (f : (Fin (k + 1) → W) → W → R) :
    sepHomotopy c e (r • f) = r • sepHomotopy c e f := by
  funext y z
  simp only [sepHomotopy, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    Finset.sum_congr rfl fun _ _ => by ring

/-- **The contracting homotopy.** In every cochain degree `k + 1 ≥ 1`,
`d (h f) + h (d f) = f`. -/
theorem sepHomotopy_spec (hc : IsAssocTable c) (h1 : IsLeftUnit c one) (hm : SepMulOne c one e)
    (hs : SepComm c e) {k : ℕ} (f : (Fin (k + 1) → W) → W → R) :
    coordDiff c (sepHomotopy c e f) + sepHomotopy c e (coordDiff c f) = f := by
  have hadd : ∀ g g' : (Fin (k + 2) → W) → W → R,
      sepHomotopy c e (g + g') = sepHomotopy c e g + sepHomotopy c e g' :=
    (sepHomotopyHom c e (k + 1)).map_add
  have hsum : ∀ g : Fin (k + 1) → (Fin (k + 2) → W) → W → R,
      sepHomotopy c e (∑ i, g i) = ∑ i, sepHomotopy c e (g i) :=
    fun g => map_sum (sepHomotopyHom c e (k + 1)) g Finset.univ
  rw [coordDiff_eq_faces (sepHomotopy c e f), coordDiff_eq_faces f, hadd, hadd, hsum,
    sepHomotopy_smul, sepHomotopy_leftFace hc h1 hm, sepHomotopy_rightFace hc,
    Fin.sum_univ_succ]
  simp only [sepHomotopy_smul, sepHomotopy_innerFace_zero hc hs, sepHomotopy_innerFace_succ]
  funext x v
  simp only [Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Fin.val_zero,
    Fin.val_succ]
  have hsplit : ∀ i : Fin k, (-1 : R) ^ (i.val + 1 + 1) = -(-1 : R) ^ (i.val + 1) := by
    intro i; ring
  simp only [hsplit, neg_mul, Finset.sum_neg_distrib]
  ring

/-- **Hochschild cohomology of a separable algebra vanishes in positive degree**
(`prop:gb-spectral-sequence`, part (3), cited from Weibel §9.2). For an associative table with
a left unit and a separability idempotent, every cocycle of degree `k + 1 ≥ 1` of the coordinate
Hochschild complex is a coboundary: `d f = 0 → f = d (h f)`. -/
theorem hochschild_separable_vanishing (hc : IsAssocTable c) (h1 : IsLeftUnit c one)
    (hm : SepMulOne c one e) (hs : SepComm c e) {k : ℕ}
    (f : (Fin (k + 1) → W) → W → R) (hf : coordDiff c f = 0) :
    ∃ g : (Fin k → W) → W → R, coordDiff c g = f :=
  ⟨sepHomotopy c e f, by
    have h := sepHomotopy_spec hc h1 hm hs f
    have h0 : sepHomotopy c e (0 : (Fin (k + 2) → W) → W → R) = 0 :=
      (sepHomotopyHom c e (k + 1)).map_zero
    rwa [hf, h0, add_zero] at h⟩

end Separable

end FirstPage

end QOU.BraidKnot
