import BraidKnotOctonion.Topology.OneLoop.TwoThreeTriangulationRows

/-!
# The 1-loop invariant of an ideal triangulation under a 2–3 move

`IsTwoThree.isValue_iff`: let `T'` arise from the ideal triangulation `T` by a 2–3 move, with shape parameters
that correspond, and let `L`, `L'` be closed curves that correspond (`SameCurve`). Then the 1-loop invariants
have the same values up to the sign, for any choice of the edges that are left out. The parameters are units of
any commutative ring.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {A : Type*} [CommRing A]

section Values

variable {J E J' E' : Type*} [Fintype J] [DecidableEq J] [Fintype J'] [DecidableEq J']

theorem isValue_relabel_iff {N : E → J → Fin 3 → ℤ} {c : E → ℤ} {s : J → Fin 3 → Aˣ} {σ : J ≃ E} (κ : J' ≃ J)
    (d : E' ≃ E) (σ' : J' ≃ E') {v : A} :
    IsValue (fun e j => N (d e) (κ j)) (fun e => c (d e)) (fun j => s (κ j)) σ' v ↔ IsValue N c s σ v := by
  refine ⟨fun h => ?_, isValue_relabel κ d σ'⟩
  have h1 := isValue_relabel κ.symm d.symm σ h
  simp only [Equiv.apply_symm_apply] at h1
  exact h1

theorem isValue_twoThree {K : Type*} [Fintype K] [DecidableEq K] (N : E → K → Fin 3 → ℤ) (m : E → Fin 3 → ℤ)
    (p : E → Fin 2 → Fin 3 → ℤ) (c : E → ℤ) (s : K → Fin 3 → Aˣ) {t : Fin 2 → Fin 3 → Aˣ}
    {w : Fin 3 → Fin 3 → Aˣ} (ht : TwoThree t w) (σ : K ⊕ Fin 2 ≃ E) (τ : K ⊕ Fin 3 ≃ Option E) (v : A) :
    IsValue (twoPattern N m p) c (withShapes s t) σ v ↔
      IsValue (threePattern N m p) (fun o => o.elim 2 c) (withShapes s w) τ v := by
  constructor
  · rintro ⟨g, hg, ε, e⟩
    obtain ⟨f, hf, rfl⟩ := exists_merge_eq N m p hg
    obtain ⟨δ, e'⟩ := exists_oneLoop_twoThree N m p ht s hf σ τ
    exact ⟨f, hf, value_transfer e' e⟩
  · rintro ⟨f, hf, ε, e⟩
    obtain ⟨δ, e'⟩ := exists_oneLoop_twoThree N m p ht s hf σ τ
    exact ⟨_, hf.merge, value_transfer (value_symm e') e⟩

end Values

section Omitted

variable {n : ℕ} (T : Triangulation n)

/-- The value of a flattening at the equations of a triangulation: `0` for the curve in the place of `I₀`. -/
def edgeValue (I₀ I : Fin n) : ℤ := if I = I₀ then 0 else 2

/-- **The 1-loop invariant of the triangulation `T`** has the value `v`, up to the sign and without the factor
`1/2`. The curve `L` is in the place of the edge `I₀`. -/
def TriangulationValue (x : Fin n × Fin 3 → Aˣ) (L : Loop T.gluing) (I₀ : Fin n) (v : A) : Prop :=
  IsValue (fun I => patternOf (OneLoop.row T I₀ L I)) (edgeValue I₀) (fun i q => x (i, q)) (Equiv.refl _) v

/-- **Any edge can be left out.** -/
theorem triangulationValue_omitted {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (L : Loop T.gluing)
    (I₀ I₁ : Fin n) (v : A) : TriangulationValue T x L I₀ v ↔ TriangulationValue T x L I₁ v := by
  by_cases h01 : I₀ = I₁
  · rw [h01]
  let d : Option {I // I ≠ I₁} ≃ Fin n := Equiv.optionSubtypeNe I₁
  have d0 : d none = I₁ := Equiv.optionSubtypeNe_none I₁
  have d1 : ∀ e, d (some e) = e := Equiv.optionSubtypeNe_some I₁
  let sw := Equiv.swap I₀ I₁
  let a : {I // I ≠ I₁} → ℤ := fun e => if (e : Fin n) = I₀ then 0 else -1
  have hA := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T I₀ L I)) (c := edgeValue I₀)
    (s := fun i q => x (i, q)) (σ := Equiv.refl _) (Equiv.refl _) d d.symm (v := v)
  have hB := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T I₁ L I)) (c := edgeValue I₁)
    (s := fun i q => x (i, q)) (σ := Equiv.refl _) (Equiv.refl _) (d.trans sw) d.symm (v := v)
  have hC := isValue_row (N := fun e => patternOf (OneLoop.row T I₀ L (d e))) (c := fun e => edgeValue I₀ (d e))
    (σ := d.symm) (isShape_of hx) (-1) a (fun _ => 2) (v := v)
  have hsum : ∀ g : Fin n → ℤ, ∑ e, a e * g e = g I₀ + g I₁ - ∑ I, g I := fun g => by
    have e1 : ∑ I, g I = g I₁ + ∑ e : {I // I ≠ I₁}, g e := by
      rw [← Equiv.sum_comp d, Fintype.sum_option, d0]
      exact congrArg _ (sum_congr rfl fun e _ => by rw [d1])
    have e2 : ∑ e : {I // I ≠ I₁}, (if (e : Fin n) = I₀ then g e else 0) = g I₀ := by
      rw [sum_eq_single (⟨I₀, h01⟩ : {I // I ≠ I₁})]
      · exact if_pos rfl
      · exact fun e _ he => if_neg fun h => he (Subtype.ext h)
      · exact fun h => absurd (mem_univ _) h
    have e3 : ∀ e, a e * g e = (if (e : Fin n) = I₀ then g e else 0) - g e := fun e => by
      simp only [a]
      split_ifs <;> ring
    rw [sum_congr rfl fun e _ => e3 e, sum_sub_distrib, e1, e2]
    ring
  have r0 : ∀ I, I ≠ I₀ → OneLoop.row T I₀ L I = edgeRow T I := fun I h => if_neg h
  have r1 : ∀ I, I ≠ I₁ → OneLoop.row T I₁ L I = edgeRow T I := fun I h => if_neg h
  have c0 : OneLoop.row T I₀ L I₀ = curveRow T L := if_pos rfl
  have c1 : OneLoop.row T I₁ L I₁ = curveRow T L := if_pos rfl
  have hN : (fun e => patternOf (OneLoop.row T I₁ L (sw (d e)))) =
      rowChange (fun e => patternOf (OneLoop.row T I₀ L (d e))) (-1) a fun _ => 2 := by
    funext e i q
    rcases e with _ | e
    · simp only [rowChange, patternOf, d0, d1, sw, Equiv.swap_apply_right]
      have h2 : ∀ e, a e * OneLoop.row T I₀ L (e : Fin n) (i, q) = a e * edgeRow T (e : Fin n) (i, q) :=
        fun e => by
          by_cases he : (e : Fin n) = I₀
          · simp only [a, if_pos he, zero_mul]
          · rw [r0 _ he]
      rw [sum_congr rfl fun e _ => h2 e, hsum fun I => edgeRow T I (i, q), sum_edgeRow, r1 _ h01,
        r0 _ (Ne.symm h01)]
      push_cast
      ring
    · simp only [rowChange, d1]
      by_cases he : (e : Fin n) = I₀
      · rw [he, Equiv.swap_apply_left, c0, c1]
      · rw [Equiv.swap_apply_of_ne_of_ne he e.2, r0 _ he, r1 _ e.2]
  have hc : (fun e => edgeValue I₁ (sw (d e))) = fun o => o.elim (((-1 : ℤˣ) : ℤ) * edgeValue I₀ (d none) +
      ∑ e, a e * edgeValue I₀ (d (some e)) + ∑ _ : Fin n, 2) fun e => edgeValue I₀ (d (some e)) := by
    funext e
    rcases e with _ | e
    · have h2 : ∀ e, a e * edgeValue I₀ (e : Fin n) = a e * 2 := fun e => by
        by_cases he : (e : Fin n) = I₀
        · simp only [a, if_pos he, zero_mul]
        · rw [edgeValue, if_neg he]
      simp only [Option.elim, d0, d1, sw, Equiv.swap_apply_right, sum_congr rfl fun e _ => h2 e,
        hsum fun _ => 2]
      simp only [edgeValue, if_neg h01, if_neg (Ne.symm h01)]
      push_cast
      ring
    · simp only [Option.elim, d1]
      by_cases he : (e : Fin n) = I₀
      · rw [he, Equiv.swap_apply_left, edgeValue, edgeValue, if_pos rfl, if_pos rfl]
      · rw [Equiv.swap_apply_of_ne_of_ne he e.2, edgeValue, edgeValue, if_neg he, if_neg e.2]
  refine hA.symm.trans (hC.symm.trans (Iff.trans (iff_of_eq ?_) hB))
  rw [← hN, ← hc]
  rfl

end Omitted

section Move

variable {n n' : ℕ} {K : Type*} [Fintype K] [DecidableEq K] {T : Triangulation n} {T' : Triangulation n'}
  {j : K ⊕ Fin 2 ≃ Fin n} {j' : K ⊕ Fin 3 ≃ Fin n'}

/-- **The curves `y` and `y'` correspond.** The row of `y'` is the one of the pattern, up to `α` times the row of
the axis and `β a` times the angle sum of the tetrahedron `a`. The sum `2 α + ∑ β` is zero: it is the difference
of the rotation numbers. By `IsTwoThree.exists_cornerRow_new` the first condition holds when the curves cross the
outer faces in the same way. -/
def SameCurve (j : K ⊕ Fin 2 → Fin n) (j' : K ⊕ Fin 3 → Fin n') (y : Side n → ℤ) (y' : Side n' → ℤ) : Prop :=
  ∃ (α : ℤ) (β : K ⊕ Fin 3 → ℤ), 2 * α + ∑ a, β a = 0 ∧ ∀ a q, IsTwoThree.cornerRow y' (j' a, q) =
    threePattern (fun (_ : Unit) k q => IsTwoThree.cornerRow y (j (.inl k), q)) (fun _ _ => 0)
      (fun _ i l => IsTwoThree.cornerRow y (j (.inr i), idx i l)) (some ()) a q +
      α * threePattern (E := Unit) (fun _ _ _ => 0) (fun _ _ => 0) (fun _ _ _ => 0) none a q + β a

/-- **The 1-loop invariant of an ideal triangulation does not change under a 2–3 move.** -/
theorem IsTwoThree.triangulationValue_iff (h : IsTwoThree T.gluing T'.gluing j j') {x : Fin n × Fin 3 → Aˣ}
    {x' : Fin n' × Fin 3 → Aˣ} (hx' : OneLoop.IsShape x')
    (hK : ∀ k q, x' (j' (.inl k), q) = x (j (.inl k), q))
    (ht : TwoThree (fun i q => x (j (.inr i), q)) fun l q => x' (j' (.inr l), q)) {L : Loop T.gluing}
    {L' : Loop T'.gluing} (hL : SameCurve j j' L.count L'.count) (I₀ : Fin n) (I₁ : Fin n') (v : A) :
    TriangulationValue T x L I₀ v ↔ TriangulationValue T' x' L' I₁ v := by
  obtain ⟨φ, hφ⟩ := h.exists_edgeEquiv
  obtain ⟨α, β, hαβ, hL⟩ := hL
  rw [triangulationValue_omitted T' hx' L' I₁ (φ.symm (some I₀))]
  -- The pattern with the curve in the place of `I₀`.
  let N : Fin n → K → Fin 3 → ℤ := fun I k q => OneLoop.row T I₀ L I (j (.inl k), q)
  let m : Fin n → Fin 3 → ℤ := fun I => if I = I₀ then fun _ => 0 else equatorRow T j I
  let p : Fin n → Fin 2 → Fin 3 → ℤ := fun I =>
    if I = I₀ then fun i l => cornerRow L.count (j (.inr i), idx i l) else apexRow T j I
  let s : K → Fin 3 → Aˣ := fun k q => x (j (.inl k), q)
  let d : Option {o : Option (Fin n) // o ≠ some I₀} ≃ Option (Fin n) := Equiv.optionSubtypeNe (some I₀)
  have d0 : d none = some I₀ := Equiv.optionSubtypeNe_none _
  have d1 : ∀ e, d (some e) = e := Equiv.optionSubtypeNe_some _
  let a : {o : Option (Fin n) // o ≠ some I₀} → ℤ := fun e => if (e : Option (Fin n)) = none then α else 0
  have ha : ∀ g : Option (Fin n) → ℤ, ∑ e, a e * g e = α * g none := fun g => by
    rw [sum_eq_single (⟨none, (Option.some_ne_none I₀).symm⟩ : {o : Option (Fin n) // o ≠ some I₀})]
    · simp only [a, if_true]
    · exact fun e _ he => by simp only [a, if_neg fun h => he (Subtype.ext h), zero_mul]
    · exact fun h => absurd (mem_univ _) h
  have hs' : ∀ b, QOU.Core.OctahedralGluing.Word.IsShape fun q => x' (j' b, q) := fun b => isShape_of hx' (j' b)
  have hw : (fun b q => x' (j' b, q)) = withShapes s fun l q => x' (j' (.inr l), q) := by
    funext b q
    rcases b with k | l
    · exact hK k q
    · rfl
  have hv : (fun b q => x (j b, q)) = withShapes s fun i q => x (j (.inr i), q) := by
    funext b q
    rcases b with k | i <;> rfl
  have hA := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T I₀ L I)) (c := edgeValue I₀)
    (s := fun i q => x (i, q)) (σ := Equiv.refl _) j (Equiv.refl _) j (v := v)
  have hB := isValue_twoThree N m p (edgeValue I₀) s ht j (j'.trans φ) v
  have hC := isValue_relabel_iff (N := threePattern N m p) (c := fun o => o.elim 2 (edgeValue I₀))
    (s := fun b q => x' (j' b, q)) (σ := j'.trans φ) (Equiv.refl _) d (j'.trans (φ.trans d.symm)) (v := v)
  have hD := isValue_row (N := fun e => threePattern N m p (d e)) (c := fun e => (d e).elim 2 (edgeValue I₀))
    (σ := j'.trans (φ.trans d.symm)) hs' 1 a β (v := v)
  have hE := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T' (φ.symm (some I₀)) L' I))
    (c := edgeValue (φ.symm (some I₀))) (s := fun i q => x' (i, q)) (σ := Equiv.refl _) j' (d.trans φ.symm)
    (j'.trans (φ.trans d.symm)) (v := v)
  have hold : (fun I b => patternOf (OneLoop.row T I₀ L I) (j b)) = twoPattern N m p := by
    funext I b q
    by_cases hI : I = I₀
    · rcases b with k | i
      · rfl
      · have ii : idx i (idx i q) = q := by revert i q; decide
        change OneLoop.row T I₀ L I (j (.inr i), q) = m I (idx i q) + p I i (idx i q)
        simp only [m, p, if_pos hI, ii, zero_add]
        exact congrFun (if_pos hI) _
    · have e1 : OneLoop.row T I₀ L I = edgeRow T I := if_neg hI
      change OneLoop.row T I₀ L I (j b, q) = _
      rw [e1, h.edgeRow_old]
      rcases b with k | i
      · exact (congrFun e1 _).symm
      · simp only [twoPattern, Sum.elim_inr, m, p, if_neg hI]
  have hnew : (fun e b => patternOf (OneLoop.row T' (φ.symm (some I₀)) L' (φ.symm (d e))) (j' b)) =
      rowChange (fun e => threePattern N m p (d e)) 1 a β := by
    funext e b q
    rcases e with _ | e
    · have e1 : OneLoop.row T' (φ.symm (some I₀)) L' (φ.symm (some I₀)) = curveRow T' L' := if_pos rfl
      have e2 : OneLoop.row T I₀ L I₀ = curveRow T L := if_pos rfl
      simp only [rowChange, d0, d1, e1, patternOf]
      refine (hL b q).trans ?_
      rw [ha fun o => threePattern N m p o b q, Units.val_one, one_mul]
      refine congrArg₂ (· + ·) (congrArg₂ (· + ·) ?_ rfl) rfl
      rcases b with k | l
      · exact (congrFun e2 _).symm
      · simp only [threePattern, Sum.elim_inr, m, p, if_true]
    · have he : φ.symm (e : Option (Fin n)) ≠ φ.symm (some I₀) := fun h => e.2 (φ.symm.injective h)
      have e1 : OneLoop.row T' (φ.symm (some I₀)) L' (φ.symm e) = edgeRow T' (φ.symm e) := if_neg he
      simp only [rowChange, d1, e1, patternOf]
      rw [edgeRow_new hφ]
      obtain ⟨o, ho⟩ := e
      rcases o with _ | I
      · rcases b with k | l <;> rfl
      · have hI : I ≠ I₀ := fun h => ho (congrArg some h)
        have e3 : OneLoop.row T I₀ L I = edgeRow T I := if_neg hI
        rcases b with k | l
        · exact (congrFun e3 _).symm
        · simp only [threePattern, Sum.elim_inr, m, p, if_neg hI]
  have hval : (fun e => edgeValue (φ.symm (some I₀)) (φ.symm (d e))) = fun o => o.elim
      (((1 : ℤˣ) : ℤ) * (d none).elim 2 (edgeValue I₀) + ∑ e, a e * (d (some e)).elim 2 (edgeValue I₀) +
        ∑ b, β b) fun e => (d (some e)).elim 2 (edgeValue I₀) := by
    funext e
    rcases e with _ | e
    · simp only [Option.elim_none, d0, d1]
      rw [ha fun o => o.elim 2 (edgeValue I₀)]
      simp only [Option.elim, edgeValue, if_true]
      push_cast
      linarith
    · simp only [Option.elim_some, d1]
      have he : φ.symm (e : Option (Fin n)) ≠ φ.symm (some I₀) := fun h => e.2 (φ.symm.injective h)
      rw [edgeValue, if_neg he]
      obtain ⟨o, ho⟩ := e
      rcases o with _ | I
      · rfl
      · exact (if_neg fun h => ho (congrArg some h)).symm
  rw [← hold] at hB
  rw [← hw, ← hv] at hB
  refine hA.symm.trans (hB.trans (hC.symm.trans (hD.symm.trans (Iff.trans (iff_of_eq ?_) hE))))
  rw [← hnew, ← hval]
  rfl

end Move

end OneLoopTorsion
