/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.ContinuousDataOf
import QOU.Transcendental.BraidKnotOctonion.Markov.NearOfContinuous
import BraidKnotOctonion.Topology.PL.Markov.Graded
import BraidKnotOctonion.Topology.PL.Braiding.Reads
import BraidKnotOctonion.Topology.PL.GeneralPosition

set_option autoImplicit false

/-!
# Angular closed braids with data in general position

An angular closed braid is cut by half-planes through the axis. In a sector between two of them the
data `(Y, Z)` of a strand run straight, from `D p k` to `angDataNext M σ D p k`. The data are **in
general position** (`InGeneral`) when the `Y` of two strands differ on every half-plane, two strands
never have the same `Y` and `Z` inside a sector, and two different pairs of strands do not have
equal `Y` at the same place of a sector. Each condition says that a polynomial in the data is not
zero, so close to any data there are data in general position (`exists_general`), and an angular
closed braid is isotopic to one with data in general position (`exists_general_good`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink MvPolynomial Topology

variable {m : ℕ}

section general
variable (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) {𝕜 : Type*} [CommRing 𝕜]
  (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)

/-- **Data in general position.** -/
structure InGeneral : Prop where
  start : ∀ k, k < M → ∀ p q, p ≠ q → (D p k).1 - (D q k).1 ≠ 0
  height : ∀ k, k < M → ∀ p q, p ≠ q →
    det2 (D p k - D q k) (angDataNext M σ D p k - angDataNext M σ D q k) ≠ 0
  pairs : ∀ k, k < M → ∀ p q p' q', p ≠ q → p' ≠ q' → p ≠ p' → p ≠ q' →
    ((D p k).1 - (D q k).1) * ((angDataNext M σ D p' k).1 - (angDataNext M σ D q' k).1) -
      ((angDataNext M σ D p k).1 - (angDataNext M σ D q k).1) * ((D p' k).1 - (D q' k).1) ≠ 0

end general

section
variable (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ) (D : Fin (m + 1) → ℕ → ℝ × ℝ)

/-! ## General position of the data -/

/-- The place of the data after half-plane `k`. -/
def nextPos (hM : 0 < M) (p : Fin (m + 1)) (k : Fin M) : Fin (m + 1) × Fin M :=
  if h : k.val + 1 < M then (p, ⟨k + 1, h⟩) else (σ p, ⟨0, hM⟩)

variable {M σ D}

lemma nextPos_ne (hM : 3 ≤ M) (p : Fin (m + 1)) (k : Fin M) : (nextPos M σ (by omega) p k).2 ≠ k := by
  unfold nextPos
  split_ifs with h
  · intro e; have := congrArg Fin.val e; simp at this
  · intro e; have := congrArg Fin.val e; simp at this; omega

lemma nextPos_inj (hM : 0 < M) {p q : Fin (m + 1)} {k : Fin M} (h : nextPos M σ hM p k = nextPos M σ hM q k) :
    p = q := by
  unfold nextPos at h
  split_ifs at h with h1
  · exact congrArg Prod.fst h
  · exact σ.injective (congrArg Prod.fst h)

lemma dataOf_next (hM : 0 < M) (x : Coord m M → ℝ) (p : Fin (m + 1)) (k : Fin M) :
    angDataNext M σ (dataOf x) p k = (x (nextPos M σ hM p k, true), x (nextPos M σ hM p k, false)) := by
  unfold angDataNext nextPos dataOf
  split_ifs with h
  · simp
  · simp

/-- **Close to any data there are data in general position.** -/
theorem exists_general (hM : 3 ≤ M) (x₀ : Coord m M → ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ x : Coord m M → ℝ, (∀ i, |x i - x₀ i| < ε) ∧
      InGeneral M σ (dataOf x) := by
  have hM0 : 0 < M := by omega
  let s (p : Fin (m + 1)) (k : Fin M) (b : Bool) : Coord m M := ((p, k), b)
  let n (p : Fin (m + 1)) (k : Fin M) (b : Bool) : Coord m M := (nextPos M σ hM0 p k, b)
  have hsn : ∀ p k b q b', s p k b ≠ n q k b' := fun p k b q b' h =>
    nextPos_ne hM q k (congrArg (fun z : Coord m M => z.1.2) h).symm
  let P₁ : Fin M × Fin (m + 1) × Fin (m + 1) → MvPolynomial (Coord m M) ℝ := fun i =>
    X (s i.2.1 i.1 true) - X (s i.2.2 i.1 true)
  let P₂ : Fin M × Fin (m + 1) × Fin (m + 1) → MvPolynomial (Coord m M) ℝ := fun i =>
    (X (s i.2.1 i.1 true) - X (s i.2.2 i.1 true)) * (X (n i.2.1 i.1 false) - X (n i.2.2 i.1 false)) -
    (X (s i.2.1 i.1 false) - X (s i.2.2 i.1 false)) * (X (n i.2.1 i.1 true) - X (n i.2.2 i.1 true))
  let P₃ : Fin M × (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1) × Fin (m + 1) → MvPolynomial (Coord m M) ℝ :=
    fun i =>
    (X (s i.2.1.1 i.1 true) - X (s i.2.1.2 i.1 true)) *
      (X (n i.2.2.1 i.1 true) - X (n i.2.2.2 i.1 true)) -
    (X (n i.2.1.1 i.1 true) - X (n i.2.1.2 i.1 true)) *
      (X (s i.2.2.1 i.1 true) - X (s i.2.2.2 i.1 true))
  -- each polynomial is not zero at a point with two coordinates `1` and the others `0`
  have h₁ : ∀ i, i.2.1 ≠ i.2.2 → P₁ i ≠ 0 := by
    rintro ⟨k, p, q⟩ hpq e
    simp only at hpq
    have := congrArg (eval fun v : Coord m M => if v = s p k true then (1 : ℝ) else 0) e
    simp [P₁, s, hpq.symm] at this
  have h₂ : ∀ i, i.2.1 ≠ i.2.2 → P₂ i ≠ 0 := by
    rintro ⟨k, p, q⟩ hpq e
    simp only at hpq
    have hn : nextPos M σ hM0 q k ≠ nextPos M σ hM0 p k := fun h => hpq (nextPos_inj hM0 h).symm
    have a1 : ∀ r, nextPos M σ hM0 r k ≠ (p, k) := fun r h => nextPos_ne hM r k (congrArg Prod.snd h)
    have a2 : ∀ r, (r, k) ≠ nextPos M σ hM0 p k := fun r h => nextPos_ne hM p k (congrArg Prod.snd h).symm
    have := congrArg (eval fun v : Coord m M => if v = s p k true ∨ v = n p k false then (1 : ℝ) else 0) e
    simp [P₂, s, n, hpq.symm, hn, a1, a2] at this
  have h₃ : ∀ i, (i.2.1.1 ≠ i.2.1.2 ∧ i.2.2.1 ≠ i.2.2.2 ∧ i.2.1.1 ≠ i.2.2.1 ∧ i.2.1.1 ≠ i.2.2.2) →
      P₃ i ≠ 0 := by
    rintro ⟨k, ⟨p, q⟩, p', q'⟩ ⟨hpq, hpq', h1, h2⟩ e
    simp only at hpq hpq' h1 h2
    have hn : nextPos M σ hM0 q' k ≠ nextPos M σ hM0 p' k := fun h => hpq' (nextPos_inj hM0 h).symm
    have a1 : ∀ r, nextPos M σ hM0 r k ≠ (p, k) := fun r h => nextPos_ne hM r k (congrArg Prod.snd h)
    have a2 : ∀ r, (r, k) ≠ nextPos M σ hM0 p' k := fun r h => nextPos_ne hM p' k (congrArg Prod.snd h).symm
    have := congrArg (eval fun v : Coord m M => if v = s p k true ∨ v = n p' k true then (1 : ℝ) else 0) e
    simp [P₃, s, n, hpq.symm, hn, a1, a2, h1.symm, h2.symm] at this
  set Q : MvPolynomial (Coord m M) ℝ :=
    (∏ i ∈ Finset.univ.filter fun i => i.2.1 ≠ i.2.2, P₁ i) *
    (∏ i ∈ Finset.univ.filter fun i => i.2.1 ≠ i.2.2, P₂ i) *
    ∏ i ∈ Finset.univ.filter fun i : Fin M × (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1) × Fin (m + 1) =>
      (i.2.1.1 ≠ i.2.1.2 ∧ i.2.2.1 ≠ i.2.2.2 ∧ i.2.1.1 ≠ i.2.2.1 ∧ i.2.1.1 ≠ i.2.2.2), P₃ i with hQ
  have hQ0 : Q ≠ 0 := by
    refine mul_ne_zero (mul_ne_zero ?_ ?_) ?_ <;>
      refine Finset.prod_ne_zero_iff.2 fun i hi => ?_
    · exact h₁ i (Finset.mem_filter.1 hi).2
    · exact h₂ i (Finset.mem_filter.1 hi).2
    · exact h₃ i (Finset.mem_filter.1 hi).2
  obtain ⟨x, hx, hne⟩ := exists_eval_ne_zero_near_field hQ0 x₀ hε
  refine ⟨x, hx, ?_⟩
  rw [hQ, map_mul, map_mul, map_prod, map_prod, map_prod] at hne
  have e₁ := Finset.prod_ne_zero_iff.1 (left_ne_zero_of_mul (left_ne_zero_of_mul hne))
  have e₂ := Finset.prod_ne_zero_iff.1 (right_ne_zero_of_mul (left_ne_zero_of_mul hne))
  have e₃ := Finset.prod_ne_zero_iff.1 (right_ne_zero_of_mul hne)
  have hd : ∀ p (k : Fin M), dataOf x p k = (x (s p k true), x (s p k false)) := fun p k => by
    simp [dataOf, s]
  have hn : ∀ p (k : Fin M), angDataNext M σ (dataOf x) p k = (x (n p k true), x (n p k false)) :=
    fun p k => dataOf_next hM0 x p k
  constructor
  · intro k hk p q hpq
    have := e₁ ⟨⟨k, hk⟩, p, q⟩ (Finset.mem_filter.2 ⟨Finset.mem_univ _, hpq⟩)
    rw [hd p ⟨k, hk⟩, hd q ⟨k, hk⟩]
    simpa [P₁] using this
  · intro k hk p q hpq
    have := e₂ ⟨⟨k, hk⟩, p, q⟩ (Finset.mem_filter.2 ⟨Finset.mem_univ _, hpq⟩)
    rw [hd p ⟨k, hk⟩, hd q ⟨k, hk⟩, hn p ⟨k, hk⟩, hn q ⟨k, hk⟩]
    simpa [P₂, det2] using this
  · intro k hk p q p' q' h1 h2 h3 h4
    have := e₃ ⟨⟨k, hk⟩, ⟨p, q⟩, p', q'⟩ (Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, h2, h3, h4⟩)
    rw [hd p ⟨k, hk⟩, hd q ⟨k, hk⟩, hn p ⟨k, hk⟩, hn q ⟨k, hk⟩, hd p' ⟨k, hk⟩, hd q' ⟨k, hk⟩,
      hn p' ⟨k, hk⟩, hn q' ⟨k, hk⟩]
    simpa [P₃] using this

/-- Data in general position are slab-distinct. -/
lemma InGeneral.slabDistinct {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜} (h : InGeneral M σ D) : SlabDistinct M σ D := by
  intro k hk t _ p p' e
  by_contra hne
  refine h.height k hk p p' hne ?_
  have e1 := congrArg Prod.fst e
  have e2 := congrArg Prod.snd e
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e1 e2
  by_contra hd
  have := eq_zero_of_det2 hd (s := 1 - t) (t := t)
    (by simp only [Prod.fst_sub]; linarith) (by simp only [Prod.snd_sub]; linarith)
  linarith [this.1, this.2]

/-! ## Places of a sector -/

variable (M σ D)

/-- The direction at the place `t` of sector `i`. -/
def dirAt (i : ℕ) (t : ℝ) : ℝ × ℝ := (1 - t) • d i + t • angDirNext M d i

/-- The data of strand `p` at the place `t` of sector `i`. -/
def datAt (p : Fin (m + 1)) (i : ℕ) (t : ℝ) : ℝ × ℝ :=
  (1 - t) • D p i + t • angDataNext M σ D p i

/-- The point in direction `a` with data `(Y, Z)`. -/
noncomputable def angPt (a Y : ℝ × ℝ) : Fin 3 → ℝ := ![Y.1⁻¹ * a.1, Y.1⁻¹ * a.2, Y.1⁻¹ * Y.2]

variable {M σ D}

lemma next_pos (hY : ∀ p k, k < M → 0 < (D p k).1) (p : Fin (m + 1)) {i : ℕ} (hi : i < M) :
    0 < (angDataNext M σ D p i).1 := by
  unfold angDataNext
  split_ifs with h
  · exact hY p (i + 1) h
  · exact hY (σ p) 0 (by omega)

lemma datAt_pos (hY : ∀ p k, k < M → 0 < (D p k).1) (p : Fin (m + 1)) {i : ℕ} (hi : i < M) {t : ℝ}
    (h0 : 0 ≤ t) (h1 : t ≤ 1) : 0 < (datAt M σ D p i t).1 := by
  have a := hY p i hi
  have b := next_pos (σ := σ) hY p hi
  simp only [datAt, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
  rcases eq_or_lt_of_le h0 with rfl | h0
  · simpa using a
  · have := mul_pos h0 b
    have := mul_nonneg (sub_nonneg.2 h1) a.le
    linarith

/-- The points of all sectors depend continuously on the data, uniformly in the place. -/
lemma eventually_place (hY : ∀ p k, k < M → 0 < (D p k).1) {ε : ℝ} (hε : 0 < ε)
    {x₀ : Coord m M → ℝ} (hx₀ : ∀ p k, k < M → dataOf x₀ p k = D p k) (p : Fin (m + 1)) {i : ℕ}
    (hi : i < M) : ∀ᶠ x in 𝓝 x₀, ∀ t ∈ Icc (0 : ℝ) 1,
      dist (angPt (dirAt M d i t) (datAt M σ (dataOf x) p i t))
        (angPt (dirAt M d i t) (datAt M σ D p i t)) < ε := by
  refine isCompact_Icc.eventually_forall_of_forall_eventually fun t ht => ?_
  have hD : ∀ s, datAt M σ (dataOf x₀) p i s = datAt M σ D p i s := by
    intro s
    unfold datAt angDataNext
    rw [hx₀ p i hi]
    split_ifs with h1
    · rw [hx₀ p _ h1]
    · rw [hx₀ (σ p) 0 (by omega)]
  have cx : ∀ (p : Fin (m + 1)) (k : ℕ), ContinuousAt
      (fun z : (Coord m M → ℝ) × ℝ => dataOf z.1 p k) (x₀, t) := fun p k =>
    ((AngData.continuous_dataOf p k).comp continuous_fst).continuousAt
  have cn : ContinuousAt (fun z : (Coord m M → ℝ) × ℝ => angDataNext M σ (dataOf z.1) p i)
      (x₀, t) := by
    unfold angDataNext; split_ifs
    · exact cx _ _
    · exact cx _ _
  have cs : ContinuousAt (fun z : (Coord m M → ℝ) × ℝ => z.2) (x₀, t) := continuousAt_snd
  have c1 : ContinuousAt (fun z : (Coord m M → ℝ) × ℝ => datAt M σ (dataOf z.1) p i z.2) (x₀, t) :=
    ((continuousAt_const.sub cs).smul (cx p i)).add (cs.smul cn)
  have c2 : ContinuousAt (fun z : (Coord m M → ℝ) × ℝ => datAt M σ D p i z.2) (x₀, t) := by
    unfold datAt; fun_prop
  have c3 : ContinuousAt (fun z : (Coord m M → ℝ) × ℝ => dirAt M d i z.2) (x₀, t) := by
    unfold dirAt; fun_prop
  have hp := (datAt_pos (σ := σ) hY p hi ht.1 ht.2).ne'
  have cp : ∀ {F : (Coord m M → ℝ) × ℝ → ℝ × ℝ}, ContinuousAt F (x₀, t) →
      F (x₀, t) = datAt M σ D p i t →
      ContinuousAt (fun z => angPt (dirAt M d i z.2) (F z)) (x₀, t) := by
    intro F hF e
    have ci : ContinuousAt (fun z => (F z).1⁻¹) (x₀, t) := hF.fst.inv₀ (by rw [e]; exact hp)
    refine continuousAt_pi.2 fun j => ?_
    fin_cases j
    · exact ci.mul c3.fst
    · exact ci.mul c3.snd
    · exact ci.mul hF.snd
  have hd := (cp c1 (hD t)).dist (cp c2 rfl)
  refine hd.eventually_lt continuousAt_const ?_
  simp only [hD, dist_self]
  exact hε

/-! ## Moving the data into general position -/

/-- Two families of passes with the same shape: a map of the vertices takes one closure to the
other. -/
lemma exists_vertex_map (hM : 3 ≤ M) {V V' : Fin (m + 1) → ℕ → Fin 3 → ℝ}
    (h : PassInjective M σ V) (h' : PassInjective M σ V') : ∃ f : (Fin 3 → ℝ) → Fin 3 → ℝ,
      (∀ p k, k < M → f (V p k) = V' p k) ∧
      (passClosure M σ V' hM h').dedges = Prod.map f f '' (passClosure M σ V hM h).dedges := by
  let v : Fin (m + 1) × Fin M → Fin 3 → ℝ := fun i => V i.1 i.2
  let v' : Fin (m + 1) × Fin M → Fin 3 → ℝ := fun i => V' i.1 i.2
  have hv : Function.Injective v := by
    rintro ⟨p, k⟩ ⟨p', k'⟩ e
    obtain ⟨rfl, h2, -⟩ := h p p' k k' 0 0 k.2 k'.2 ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩
      (by simpa [passPiece] using e)
    exact Prod.ext rfl (Fin.ext h2)
  let f : (Fin 3 → ℝ) → Fin 3 → ℝ := Function.extend v v' id
  have hf : ∀ p k, k < M → f (V p k) = V' p k := fun p k hk =>
    hv.extend_apply v' id (p, ⟨k, hk⟩)
  have hf' : ∀ p k, k < M → f (passNext M σ V p k) = passNext M σ V' p k := by
    intro p k hk
    unfold passNext
    split_ifs with h1
    · exact hf _ _ h1
    · exact hf _ _ (by omega)
  refine ⟨f, hf, ?_⟩
  rw [passClosure_dedges, passClosure_dedges]
  ext e
  constructor
  · rintro ⟨p, k, hk, rfl⟩
    exact ⟨_, ⟨p, k, hk, rfl⟩, Prod.ext (hf p k hk) (hf' p k hk)⟩
  · rintro ⟨_, ⟨p, k, hk, rfl⟩, rfl⟩
    exact ⟨p, k, hk, Prod.ext (hf p k hk) (hf' p k hk)⟩

/-- **An angular closed braid is isotopic to one with data in general position**, and no point of a
sector moves by more than `ε`. -/
theorem exists_general_good (hM : 3 ≤ M) (h : PassInjective M σ (angVert d D))
    (hY : ∀ p k, k < M → 0 < (D p k).1) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    (hsec : SectorsDisjoint M d) {ε : ℝ} (hε : 0 < ε) :
    ∃ (D' : Fin (m + 1) → ℕ → ℝ × ℝ) (h' : PassInjective M σ (angVert d D')),
      (∀ p k, k < M → 0 < (D' p k).1) ∧ InGeneral M σ D' ∧
      (∀ p i, i < M → ∀ t ∈ Icc (0 : ℝ) 1, dist (angPt (dirAt M d i t) (datAt M σ D' p i t))
        (angPt (dirAt M d i t) (datAt M σ D p i t)) < ε) ∧
      GoodEquiv (passClosure M σ (angVert d D) hM h) (passClosure M σ (angVert d D') hM h') := by
  have hb := passClosure_angVert_isBraided M σ d D hM h hY hdet
  obtain ⟨ε', hε', H⟩ := hb.exists_nhd
  let x₀ : Coord m M → ℝ := fun v => if v.2 then (D v.1.1 v.1.2).1 else (D v.1.1 v.1.2).2
  have hx₀ : ∀ p k, k < M → dataOf x₀ p k = D p k := fun p k hk => by simp [dataOf, x₀, hk]
  have hc : ∀ p (k : Fin M), ∀ᶠ x in 𝓝 x₀, 0 < (dataOf x p k).1 ∧
      ∀ t ∈ Icc (0 : ℝ) 1, dist (angPt (dirAt M d k t) (datAt M σ (dataOf x) p k t))
        (angPt (dirAt M d k t) (datAt M σ D p k t)) < min ε ε' := by
    intro p k
    refine Filter.Eventually.and ?_ (eventually_place d hY (lt_min hε hε') hx₀ p k.2)
    exact near_of_continuous (P := fun y : ℝ × ℝ => 0 < y.1) (AngData.continuous_dataOf p k)
      (continuousAt_fst.eventually (lt_mem_nhds (by rw [hx₀ p k k.2]; exact hY p k k.2)))
  obtain ⟨δ, hδ, Hδ⟩ := Metric.eventually_nhds_iff.1
    (Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun k => hc p k)
  obtain ⟨x, hx, hg⟩ := exists_general (σ := σ) hM x₀ hδ
  have hx' := Hδ (y := x) ((dist_pi_lt_iff hδ).2 fun i => by rw [Real.dist_eq]; exact hx i)
  have hY' : ∀ p k, k < M → 0 < (dataOf x p k).1 := fun p k hk => (hx' p ⟨k, hk⟩).1
  have h' := angVert_passInjective M σ d (dataOf x) hY' hdet hsec hg.slabDistinct
  obtain ⟨f, hf, hf'⟩ := exists_vertex_map hM h h'
  refine ⟨dataOf x, h', hY', hg, fun p i hi t ht =>
    ((hx' p ⟨i, hi⟩).2 t ht).trans_le (min_le_left _ _), H f ?_ _ hf'⟩
  intro e he
  rw [passClosure_dedges] at he
  obtain ⟨p, k, hk, rfl⟩ := he
  rw [hf p k hk]
  have := ((hx' p ⟨k, hk⟩).2 0 ⟨le_rfl, zero_le_one⟩).trans_le (min_le_right _ _)
  exact (by simpa [dirAt, datAt] using this :
    dist (angPt (d k) (dataOf x p k)) (angPt (d k) (D p k)) < ε')

end

end QOU.MathlibExt.PL
