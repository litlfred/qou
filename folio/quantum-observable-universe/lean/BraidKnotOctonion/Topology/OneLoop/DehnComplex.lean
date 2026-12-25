import BraidKnotOctonion.Topology.OneLoop.Holonomy
import MathlibExt.OneLoopTorsion.Torsion

/-!
# The adjoint complex of Dehn's presentation of a 2-bridge knot

Let `r` label the regions of the diagram of a word by elements of `SL₂(A)`, with the label `1` for the
first outer region. A tangent vector of `r` gives a trace-free endomorphism `X g = r'(g) r(g)⁻¹` for each other
region `g`, the generators of Dehn's presentation. The relation `a⁻¹ b c⁻¹ d = 1` of a crossing holds to
first order exactly if

`(X b - X a) - Ad (a d⁻¹) (X c - X d) = 0`,

and the closing relation if the two regions have the same tangent vector. This is the map `d₁`
(`Word.dOne`), and conjugation gives `d₀ v = (v - Ad (r g) v)_g` (`Word.dZero`).

* `Word.dOne_tanVec`: `d₁` is the derivative of the relations, over the dual numbers.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open OneLoopTorsion DualNumber

namespace Word

variable {n : ℕ} {A : Type*} [CommRing A]

/-- **The generators** of Dehn's presentation: the outer region `true`, the regions below and beside the
crossing `0`, and the region below each other crossing. -/
abbrev Gen (n : ℕ) := Fin 3 ⊕ Fin n

/-- **The relations** of Dehn's presentation: the closing relation, the one of the crossing `0`, and one for each
other crossing. -/
abbrev Rel (n : ℕ) := Fin 2 ⊕ Fin n

/-- The label of a generator. -/
def genLabel {Γ : Type*} (r : RegionLabels n Γ) : Gen n → Γ
  | .inl 0 => r.outer true
  | .inl 1 => r.top false
  | .inl 2 => r.top true
  | .inr i => r.reg i.succ

/-- The tangent vectors of all regions, from those of the generators. -/
def tanLabels (X : Gen n × Fin 3 → A) : RegionLabels n (Fin 3 → A) where
  outer b := if b then fun k => X (.inl 0, k) else 0
  top b := if b then fun k => X (.inl 2, k) else fun k => X (.inl 1, k)
  reg := Fin.cases 0 fun i k => X (.inr i, k)

/-- The first order of the relation of a crossing with the regions `a, b, c, d`. -/
def crossDefect (a d : SL2 A) (Xa Xb Xc Xd : Fin 3 → A) : Fin 3 → A :=
  (Xb - Xa) - Ad (a * d⁻¹) (Xc - Xd)

/-- **The first order of the relations.** -/
def defect (w : Word n) (r : RegionLabels n (SL2 A)) (X : RegionLabels n (Fin 3 → A)) :
    Rel n → Fin 3 → A
  | .inl 0 => X.reg (Fin.last n) - X.outer (!w.letter (Fin.last n))
  | .inl 1 => crossDefect (r.outer true) (r.top true) (X.outer true) (X.outer false) (X.top false)
      (X.top true)
  | .inr i => crossDefect (r.above w (w.letter i.succ) i.succ) (r.above w (!w.letter i.succ) i.succ)
      (X.above w (w.letter i.succ) i.succ) (X.outer (w.letter i.succ)) (X.reg i.succ)
      (X.above w (!w.letter i.succ) i.succ)

theorem crossDefect_add (a d : SL2 A) (Xa Xb Xc Xd Ya Yb Yc Yd : Fin 3 → A) :
    crossDefect a d (Xa + Ya) (Xb + Yb) (Xc + Yc) (Xd + Yd) =
      crossDefect a d Xa Xb Xc Xd + crossDefect a d Ya Yb Yc Yd := by
  unfold crossDefect
  rw [add_sub_add_comm Xc, map_add]; abel

theorem crossDefect_smul (a d : SL2 A) (c : A) (Xa Xb Xc Xd : Fin 3 → A) :
    crossDefect a d (c • Xa) (c • Xb) (c • Xc) (c • Xd) = c • crossDefect a d Xa Xb Xc Xd := by
  unfold crossDefect
  rw [← smul_sub, ← smul_sub, map_smul, ← smul_sub]

theorem above_apply {Γ Δ : Type*} (w : Word n) (F : Γ → Δ) (r : RegionLabels n Γ)
    (r' : RegionLabels n Δ) (ht : ∀ b, r'.top b = F (r.top b)) (hr : ∀ i, 0 < i → r'.reg i = F (r.reg i))
    (b : Bool) (i : Fin (n + 1)) : r'.above w b i = F (r.above w b i) := by
  unfold RegionLabels.above
  split_ifs with h
  · exact ht b
  · exact hr _ (Fin.pos_of_ne_zero h)

theorem above_tanLabels (w : Word n) (X : Gen n × Fin 3 → A) (b : Bool) (i : Fin (n + 1)) :
    (tanLabels X).above w b i = if w.before b i = 0 then
      (if b then fun k => X (.inl 2, k) else fun k => X (.inl 1, k)) else (tanLabels X).reg (w.before b i) :=
  rfl

theorem tanLabels_add (X Y : Gen n × Fin 3 → A) :
    (tanLabels (X + Y)).outer = (tanLabels X).outer + (tanLabels Y).outer ∧
      (tanLabels (X + Y)).top = (tanLabels X).top + (tanLabels Y).top ∧
      (tanLabels (X + Y)).reg = (tanLabels X).reg + (tanLabels Y).reg := by
  refine ⟨?_, ?_, ?_⟩
  · ext b k; cases b <;> simp [tanLabels]
  · ext b k; cases b <;> simp [tanLabels]
  · ext i k; cases i using Fin.cases <;> simp [tanLabels]

theorem tanLabels_smul (c : A) (X : Gen n × Fin 3 → A) :
    (tanLabels (c • X)).outer = c • (tanLabels X).outer ∧
      (tanLabels (c • X)).top = c • (tanLabels X).top ∧
      (tanLabels (c • X)).reg = c • (tanLabels X).reg := by
  refine ⟨?_, ?_, ?_⟩
  · ext b k; cases b <;> simp [tanLabels]
  · ext b k; cases b <;> simp [tanLabels]
  · ext i k; cases i using Fin.cases <;> simp [tanLabels]

/-- **The map `d₁`** of the complex. -/
def dOne (w : Word n) (r : RegionLabels n (SL2 A)) :
    (Gen n × Fin 3 → A) →ₗ[A] Rel n × Fin 3 → A where
  toFun X p := w.defect r (tanLabels X) p.1 p.2
  map_add' X Y := by
    obtain ⟨h1, h2, h3⟩ := tanLabels_add X Y
    have ha : ∀ b i, (tanLabels (X + Y)).above w b i =
        (tanLabels X).above w b i + (tanLabels Y).above w b i := fun b i => by
      unfold RegionLabels.above
      rw [h2, h3]; split_ifs <;> rfl
    ext ⟨ρ, k⟩
    rw [Pi.add_apply, ← Pi.add_apply]
    refine congrFun ?_ k
    rcases ρ with ρ | i
    · fin_cases ρ
      · change _ - _ = _ - _ + (_ - _)
        rw [h1, h3, Pi.add_apply, Pi.add_apply]; abel
      · change crossDefect _ _ _ _ _ _ = _
        rw [h1, h2]; exact crossDefect_add _ _ _ _ _ _ _ _ _ _
    · change crossDefect _ _ _ _ _ _ = _
      rw [h1, h3, ha, ha]; exact crossDefect_add _ _ _ _ _ _ _ _ _ _
  map_smul' c X := by
    obtain ⟨h1, h2, h3⟩ := tanLabels_smul c X
    have ha : ∀ b i, (tanLabels (c • X)).above w b i = c • (tanLabels X).above w b i := fun b i => by
      unfold RegionLabels.above
      rw [h2, h3]; split_ifs <;> rfl
    ext ⟨ρ, k⟩
    rw [Pi.smul_apply, ← Pi.smul_apply]
    refine congrFun ?_ k
    rcases ρ with ρ | i
    · fin_cases ρ
      · change _ - _ = c • (_ - _)
        rw [h1, h3, Pi.smul_apply, Pi.smul_apply, smul_sub]
      · change crossDefect _ _ _ _ _ _ = _
        rw [h1, h2]; exact crossDefect_smul _ _ _ _ _ _ _
    · change crossDefect _ _ _ _ _ _ = _
      rw [h1, h3, ha, ha]; exact crossDefect_smul _ _ _ _ _ _ _

/-- **The map `d₀`** of the complex: the tangent vectors of conjugation. -/
def dZero (r : RegionLabels n (SL2 A)) : (Fin 3 → A) →ₗ[A] Gen n × Fin 3 → A where
  toFun v p := (v - Ad (genLabel r p.1) v) p.2
  map_add' v v' := by
    ext p; simp only [map_add, Pi.sub_apply, Pi.add_apply]; ring
  map_smul' c v := by
    ext p; simp only [map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-! ## The derivative of the relations -/

/-- A relation of a crossing over the dual numbers, to first order. -/
theorem crossDefect_tan {a b c d : SL2 A[ε]} (h : a⁻¹ * b * (c⁻¹ * d) = 1) :
    crossDefect (base a) (base d) (tan a) (tan b) (tan c) (tan d) = 0 := by
  have hb : b = a * d⁻¹ * c := by
    rw [mul_eq_one_iff_eq_inv, _root_.mul_inv_rev, inv_inv, inv_mul_eq_iff_eq_mul] at h
    rw [h]; group
  have h1 : tan b = tan a + Ad (base a * (base d)⁻¹) (tan c - tan d) := by
    rw [hb, tan_mul, tan_mul, tan_inv, map_mul base, map_inv base, map_neg, map_sub, map_mul Ad,
      Module.End.mul_apply, Module.End.mul_apply]
    abel
  unfold crossDefect
  rw [h1]; abel

/-- The tangent vector of a labelling over the dual numbers. -/
def tanVec (r : RegionLabels n (SL2 A[ε])) (p : Gen n × Fin 3) : A := tan (genLabel r p.1) p.2

theorem tanLabels_tanVec {r : RegionLabels n (SL2 A[ε])} (h : r.outer false = 1) :
    (∀ b, (tanLabels (tanVec r)).outer b = tan (r.outer b)) ∧
      (∀ b, (tanLabels (tanVec r)).top b = tan (r.top b)) ∧
      ∀ i, 0 < i → (tanLabels (tanVec r)).reg i = tan (r.reg i) := by
  refine ⟨fun b => ?_, fun b => ?_, fun i hi => ?_⟩
  · cases b
    · rw [h, tan_one]; rfl
    · rfl
  · cases b <;> rfl
  · cases i using Fin.cases with
    | zero => exact absurd hi (lt_irrefl _)
    | succ i => rfl

/-- **`d₁` is the derivative of the relations.** For labels over the dual numbers that satisfy the
relations of the crossings, only the closing relation can fail to first order. -/
theorem dOne_tanVec (w : Word n) {r : RegionLabels n (SL2 A[ε])} {r₀ : RegionLabels n (SL2 A)}
    (h : r.outer false = 1)
    (first : (r.outer true)⁻¹ * r.outer false * ((r.top false)⁻¹ * r.top true) = 1)
    (cross : ∀ i, 0 < i → (r.above w (w.letter i) i)⁻¹ * r.outer (w.letter i) *
      ((r.reg i)⁻¹ * r.above w (!w.letter i) i) = 1)
    (ho : r₀.outer true = base (r.outer true)) (ht : ∀ b, r₀.top b = base (r.top b))
    (hr : ∀ i, 0 < i → r₀.reg i = base (r.reg i)) (p : Rel n × Fin 3) :
    w.dOne r₀ (tanVec r) p = if p.1 = .inl 0 then
      (tan (r.reg (Fin.last n)) - tan (r.outer (!w.letter (Fin.last n)))) p.2 else 0 := by
  obtain ⟨h1, h2, h3⟩ := tanLabels_tanVec h
  have ha := w.above_apply (fun g => tan g) r (tanLabels (tanVec r)) h2 h3
  have ha' := w.above_apply (fun g => base g) r r₀ ht hr
  obtain ⟨ρ, k⟩ := p
  rcases ρ with ρ | i
  · fin_cases ρ
    · change ((tanLabels (tanVec r)).reg _ - (tanLabels (tanVec r)).outer _) k = _
      rw [h1, h3 _ (Fin.pos_of_ne_zero fun e => ?_)]
      · simp
      · obtain ⟨i, hi⟩ := w.both
        have h0 : i = 0 := Fin.le_zero_iff.1 (e ▸ Fin.le_last i)
        rw [h0, w.first] at hi; exact absurd hi (by decide)
    · change crossDefect _ _ _ _ _ _ k = _
      rw [h1, h1, h2, h2, ho, ht, crossDefect_tan first]; simp
  · change crossDefect _ _ _ _ _ _ k = _
    rw [h1, h3 _ (Fin.succ_pos i), ha, ha, ha', ha', crossDefect_tan (cross _ (Fin.succ_pos i))]
    simp

end Word

end QOU.Core.OctahedralGluing
