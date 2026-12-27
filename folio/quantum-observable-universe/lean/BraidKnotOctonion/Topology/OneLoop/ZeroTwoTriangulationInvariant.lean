import BraidKnotOctonion.Topology.OneLoop.ZeroTwoTriangulationRows
import BraidKnotOctonion.Topology.OneLoop.PachnerZeroTwoFlattening

/-!
# The 1-loop invariant of an ideal triangulation under a 0–2 move

`IsZeroTwo.triangulationValue_iff`: let `T'` arise from the ideal triangulation `T` by a 0–2 move, with a solution of
the gluing equations of `T'`, and let `L`, `L'` be closed curves that correspond (`SameCurveOpen`). Then the 1-loop
invariants have the same values up to the sign, for any choice of the edges that are left out. The shape parameters
are units of any commutative ring.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing OneLoop

variable {A : Type*} [CommRing A]

section Pattern

variable {E K : Type*} [Fintype K] [DecidableEq K]

/-- The values of a gluing pattern under a 0–2 move. -/
theorem isValue_zeroTwo {N : E → K → Fin 3 → ℤ} {P Q : K → Fin 3 → ℤ} {x y : Option (Option E) → ℤ} {c : E → ℤ}
    {s : K → Fin 3 → Aˣ} {w : Fin 2 → Fin 3 → Aˣ} (hw : ZeroTwo w)
    (hs : ∀ k, QOU.Core.OctahedralGluing.Word.IsShape (s k))
    (hP : gluingProd (withShapes s w) (openPattern N P Q x y (some none)) = 1)
    (hQ : ∑ j, pairing (openPattern N P Q x y (some none) j) (openPattern N P Q x y (some (some none)) j) = 0)
    (hN : ∀ e, ∑ j, pairing (openPattern N P Q x y (some none) j)
      (openPattern N P Q x y (some (some (some e))) j) = 0)
    (σ : K ≃ Option E) (τ : K ⊕ Fin 2 ≃ Option (Option (Option E))) (v : A) :
    IsValue (closedPattern N P Q) (fun o => o.elim 2 c) s σ v ↔ IsValue (openPattern N P Q x y)
      (fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c) (withShapes s w) τ v := by
  constructor
  · rintro ⟨g, hg, ε, e⟩
    obtain ⟨f, hf, h0, rfl⟩ := exists_extend N P Q x y hg
    obtain ⟨δ, e'⟩ := exists_oneLoop_zeroTwo N P Q x y s hw hf h0 σ τ
    exact ⟨f, hf, value_transfer e' e⟩
  · rintro ⟨f, hf, ε, e⟩
    obtain ⟨g, hg, δ, e'⟩ := exists_oneLoop_zeroTwo_flattening hw hs hP hQ hN hf σ τ
    exact ⟨g, hg, value_transfer (value_symm e') e⟩

end Pattern

variable {n n' : ℕ} {K : Type*} [Fintype K]

/-- **The curves `y` and `y'` correspond**, before and after a 0–2 move. At the tetrahedra of `K` they have the same
row. At the two new tetrahedra the row of `y'` has opposite angles at the outer edges, as if the curve crosses both of
them. This is up to `α` times the row of the new edge and `β b` times the angle sum of the tetrahedron `b`. The sum
`2 α + ∑ β` is zero: it is the difference of the rotation numbers. -/
def SameCurveOpen (j : K → Fin n) (j' : K ⊕ Fin 2 → Fin n') (y : Side n → ℤ) (y' : Side n' → ℤ) : Prop :=
  ∃ (α : ℤ) (β : K ⊕ Fin 2 → ℤ) (a b : ℤ), 2 * α + ∑ c, β c = 0 ∧
    (∀ k q, IsTwoThree.cornerRow y' (j' (.inl k), q) = IsTwoThree.cornerRow y (j k, q) + β (.inl k)) ∧
    ∀ i q, IsTwoThree.cornerRow y' (j' (.inr i), q) =
      (if q = 0 then α else if (i = 0 ↔ q = 1) then a else b) + β (.inr i)

namespace IsZeroTwo

open IsTwoThree (prod_row)

variable {T : Triangulation n} {T' : Triangulation n'} {j : K ≃ Fin n} {j' : K ⊕ Fin 2 ≃ Fin n'}

theorem pairing_combination (p c z b : Fin 3 → ℤ) (α β : ℤ) (hb : ∀ q, b q = c q + -1 * p q + (1 - α) * z q + β) :
    pairing p b = pairing p c + (1 - α) * pairing p z := by
  simp only [pairing, hb]
  ring

/-- **The 1-loop invariant of an ideal triangulation does not change under a 0–2 move.** -/
theorem triangulationValue_iff [DecidableEq K] (h : IsZeroTwo T.gluing T'.gluing j j') {x : Fin n × Fin 3 → Aˣ}
    {x' : Fin n' × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (hx' : OneLoop.IsShape x')
    (he : ∀ I, Solves x' (edgeRow T' I)) (hK : ∀ k q, x' (j' (.inl k), q) = x (j k, q)) {L : Loop T.gluing}
    {L' : Loop T'.gluing} (hL : SameCurveOpen j j' L.count L'.count) (I₀ : Fin n) (I₁ : Fin n') (v : A) :
    TriangulationValue T x L I₀ v ↔ TriangulationValue T' x' L' I₁ v := by
  have hw := h.zeroTwo_of_solves hx' he
  obtain ⟨e, d, hd⟩ := h.exists_edgeData
  obtain ⟨α, β, a, b, hαβ, hL1, hL2⟩ := hL
  let Q₀ : Fin n' := d (some (some none))
  rw [triangulationValue_omitted T hx L I₀ e, triangulationValue_omitted T' hx' L' I₁ Q₀]
  -- The angle sum that corrects the value of the curve.
  let β₀ : K → ℤ := Pi.single (j.symm e) 2
  have hβ₀ : ∑ k, β₀ k = 2 := by simp [β₀]
  let s : K → Fin 3 → Aˣ := fun k q => x (j k, q)
  let w : Fin 2 → Fin 3 → Aˣ := fun i q => x' (j' (.inr i), q)
  let N : {I : Fin n // I ≠ e} → K → Fin 3 → ℤ := fun I k q => edgeRow T I (j k, q)
  let P : K → Fin 3 → ℤ := fun k q => edgeRow T' (d (some none)) (j' (.inl k), q)
  let Q : K → Fin 3 → ℤ := fun k q => curveRow T L (j k, q) + β₀ k - P k q
  let X : Option (Option {I : Fin n // I ≠ e}) → ℤ := fun o => if o = some none then
    a - outerX T' j' (d (some none)) else outerX T' j' (d (some o))
  let Y : Option (Option {I : Fin n // I ≠ e}) → ℤ := fun o => if o = some none then
    b - outerY T' j' (d (some none)) else outerY T' j' (d (some o))
  -- The rows of the open pattern.
  have o0 : openPattern N P Q X Y none = fun c q => edgeRow T' (d none) (j' c, q) := by
    funext c q
    rw [hd.axis]
    rcases c with k | i <;> rfl
  have o1 : openPattern N P Q X Y (some none) = fun c q => edgeRow T' (d (some none)) (j' c, q) := by
    funext c q
    rcases c with k | i
    exacts [rfl, (hd.first i q).symm]
  have o3 : ∀ I, openPattern N P Q X Y (some (some (some I))) =
      fun c q => edgeRow T' (d (some (some (some I)))) (j' c, q) := fun I => by
    funext c q
    rcases c with k | i
    exacts [hd.same I k q, (hd.other I i q).symm]
  let β' : K ⊕ Fin 2 → ℤ := Sum.elim (fun k => β₀ k - β (.inl k)) fun i => -β (.inr i)
  have hβ' : ∑ c, β' c = 2 - ∑ c, β c := by
    simp only [β', Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, sum_sub_distrib, sum_neg_distrib, hβ₀]
    ring
  have o2 : ∀ c q, openPattern N P Q X Y (some (some none)) c q = curveRow T' L' (j' c, q) +
      -1 * edgeRow T' (d (some none)) (j' c, q) + (1 - α) * edgeRow T' (d none) (j' c, q) + β' c := fun c q => by
    rw [hd.axis]
    rcases c with k | i
    · have e1 : curveRow T' L' (j' (.inl k), q) = curveRow T L (j k, q) + β (.inl k) := hL1 k q
      rw [e1]
      simp only [openPattern, Sum.elim_inl, Q, P, β']
      ring
    · have e1 : curveRow T' L' (j' (.inr i), q) = _ := hL2 i q
      rw [e1, hd.first]
      simp only [openPattern, Sum.elim_inr, X, Y, β', if_true]
      split_ifs <;> ring
  -- The equation and the isotropy.
  have ne1 : d (some none) ≠ Q₀ := fun e1 => by simpa using d.injective e1
  have ne0 : d none ≠ Q₀ := fun e1 => by simpa using d.injective e1
  have ne3 : ∀ I, d (some (some (some I))) ≠ Q₀ := fun I e1 => by simpa using d.injective e1
  have r : ∀ I, I ≠ Q₀ → OneLoop.row T' Q₀ L' I = edgeRow T' I := fun I hI => if_neg hI
  have rc : OneLoop.row T' Q₀ L' Q₀ = curveRow T' L' := if_pos rfl
  have hP : gluingProd (withShapes s w) (openPattern N P Q X Y (some none)) = 1 := by
    rw [o1, ← withShapes_eq hK]
    exact (prod_row j' _).symm.trans (he _)
  have iso : ∀ I J, ∑ c, pairing (fun q => OneLoop.row T' Q₀ L' I (j' c, q))
      (fun q => OneLoop.row T' Q₀ L' J (j' c, q)) = 0 := fun I J =>
    (Equiv.sum_comp j' fun i => pairing (patternOf (OneLoop.row T' Q₀ L' I) i)
      (patternOf (OneLoop.row T' Q₀ L' J) i)).trans (sum_pairing_row T' Q₀ L' I J)
  have hN : ∀ I, ∑ c, pairing (openPattern N P Q X Y (some none) c)
      (openPattern N P Q X Y (some (some (some I))) c) = 0 := fun I => by
    have := iso (d (some none)) (d (some (some (some I))))
    rw [r _ ne1, r _ (ne3 I)] at this
    rw [o1, o3]
    exact this
  have hQ : ∑ c, pairing (openPattern N P Q X Y (some none) c)
      (openPattern N P Q X Y (some (some none)) c) = 0 := by
    have i1 := iso (d (some none)) Q₀
    have i2 := iso (d (some none)) (d none)
    rw [r _ ne1, rc] at i1
    rw [r _ ne1, r _ ne0] at i2
    rw [o1, sum_congr rfl fun c _ => pairing_combination _ _ _ _ α (β' c) (o2 c), sum_add_distrib, ← mul_sum, i1, i2]
    ring
  -- The pattern before the move.
  have hs : ∀ k, QOU.Core.OctahedralGluing.Word.IsShape (s k) := fun k => isShape_of hx (j k)
  let δ : Option {I : Fin n // I ≠ e} ≃ Fin n := Equiv.optionSubtypeNe e
  have δ0 : δ none = e := Equiv.optionSubtypeNe_none e
  have δ1 : ∀ I, δ (some I) = I := Equiv.optionSubtypeNe_some e
  have hA := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T e L I)) (c := edgeValue e)
    (s := fun i q => x (i, q)) (σ := Equiv.refl _) j δ (j.trans δ.symm) (v := v)
  have hB := isValue_row (N := fun o k => patternOf (OneLoop.row T e L (δ o)) (j k)) (c := fun o => edgeValue e (δ o))
    (σ := j.trans δ.symm) hs 1 0 β₀ (v := v)
  have hold : rowChange (fun o k => patternOf (OneLoop.row T e L (δ o)) (j k)) 1 0 β₀ = closedPattern N P Q := by
    funext o k q
    rcases o with _ | I
    · have e1 : OneLoop.row T e L e = curveRow T L := if_pos rfl
      simp only [rowChange, δ0, e1, patternOf, closedPattern, Pi.add_apply, Pi.zero_apply, zero_mul, sum_const_zero,
        Units.val_one, Q]
      ring
    · have e1 : OneLoop.row T e L I = edgeRow T I := if_neg I.2
      simp only [rowChange, δ1, e1, patternOf, closedPattern, N]
  have cold : (fun o : Option {I : Fin n // I ≠ e} => o.elim (((1 : ℤˣ) : ℤ) * edgeValue e (δ none) +
      ∑ I, (0 : {I : Fin n // I ≠ e} → ℤ) I * edgeValue e (δ (some I)) + ∑ k, β₀ k)
        fun I => edgeValue e (δ (some I))) = fun o => o.elim 2 fun _ => 2 := by
    funext o
    rcases o with _ | I
    · simp [δ0, edgeValue, hβ₀]
    · simp only [Option.elim, δ1, edgeValue, if_neg I.2]
  -- The pattern after the move.
  have hs' : ∀ c, QOU.Core.OctahedralGluing.Word.IsShape fun q => x' (j' c, q) := fun c => isShape_of hx' (j' c)
  let δ' : Option {I : Fin n' // I ≠ Q₀} ≃ Fin n' := Equiv.optionSubtypeNe Q₀
  have δ0' : δ' none = Q₀ := Equiv.optionSubtypeNe_none Q₀
  have δ1' : ∀ I, δ' (some I) = I := Equiv.optionSubtypeNe_some Q₀
  have ne01 : d none ≠ d (some none) := fun e1 => by simpa using d.injective e1
  let γ : {I : Fin n' // I ≠ Q₀} → ℤ := fun I => (if (I : Fin n') = d (some none) then -1 else 0) +
    if (I : Fin n') = d none then 1 - α else 0
  have hγ : ∀ g : Fin n' → ℤ, ∑ I, γ I * g I = -1 * g (d (some none)) + (1 - α) * g (d none) := fun g => by
    simp only [γ, add_mul, ite_mul, zero_mul, sum_add_distrib]
    congr 1
    · rw [sum_eq_single (⟨d (some none), ne1⟩ : {I : Fin n' // I ≠ Q₀})]
      · exact if_pos rfl
      · exact fun I _ hI => if_neg fun h => hI (Subtype.ext h)
      · exact fun h => absurd (mem_univ _) h
    · rw [sum_eq_single (⟨d none, ne0⟩ : {I : Fin n' // I ≠ Q₀})]
      · exact if_pos rfl
      · exact fun I _ hI => if_neg fun h => hI (Subtype.ext h)
      · exact fun h => absurd (mem_univ _) h
  have hC := isValue_zeroTwo (c := fun _ => 2) hw hs hP hQ hN (j.trans δ.symm) (j'.trans d.symm) v
  have hD := isValue_relabel_iff (N := openPattern N P Q X Y) (s := withShapes s w) (σ := j'.trans d.symm)
    (c := fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 fun _ => 2) (Equiv.refl _) (δ'.trans d.symm)
    (j'.trans δ'.symm) (v := v)
  have hE := isValue_relabel_iff (N := fun I => patternOf (OneLoop.row T' Q₀ L' I)) (c := edgeValue Q₀)
    (s := fun i q => x' (i, q)) (σ := Equiv.refl _) j' δ' (j'.trans δ'.symm) (v := v)
  have hF := isValue_row (N := fun o c => patternOf (OneLoop.row T' Q₀ L' (δ' o)) (j' c))
    (c := fun o => edgeValue Q₀ (δ' o)) (σ := j'.trans δ'.symm) hs' 1 γ β' (v := v)
  have hnew : rowChange (fun o c => patternOf (OneLoop.row T' Q₀ L' (δ' o)) (j' c)) 1 γ β' =
      fun o => openPattern N P Q X Y (d.symm (δ' o)) := by
    funext o c q
    rcases o with _ | I
    · have h2 : ∀ I : {I : Fin n' // I ≠ Q₀}, γ I * OneLoop.row T' Q₀ L' I (j' c, q) =
          γ I * edgeRow T' I (j' c, q) := fun I => by rw [r _ I.2]
      simp only [rowChange, δ0', δ1', patternOf, rc, Units.val_one, one_mul]
      rw [sum_congr rfl fun I _ => h2 I, hγ fun I => edgeRow T' I (j' c, q),
        show d.symm Q₀ = some (some none) from d.symm_apply_apply _, o2 c q]
      ring
    · simp only [rowChange, δ1', patternOf, r _ I.2]
      obtain ⟨I, hI⟩ := I
      obtain ⟨o, rfl⟩ := d.surjective I
      rw [d.symm_apply_apply]
      rcases o with _ | _ | _ | I
      · rw [o0]
      · rw [o1]
      · exact absurd rfl hI
      · rw [o3]
  have cnew : (fun o : Option {I : Fin n' // I ≠ Q₀} => o.elim (((1 : ℤˣ) : ℤ) * edgeValue Q₀ (δ' none) +
      ∑ I, γ I * edgeValue Q₀ (δ' (some I)) + ∑ c, β' c) fun I => edgeValue Q₀ (δ' (some I))) =
      fun o => (d.symm (δ' o)).elim 2 fun o => o.elim 2 fun o => o.elim 2 fun _ => 2 := by
    funext o
    rcases o with _ | I
    · simp only [Option.elim_none, δ0', δ1']
      rw [hγ (edgeValue Q₀), hβ', show d.symm Q₀ = some (some none) from d.symm_apply_apply _]
      simp only [Option.elim, edgeValue, if_true, if_neg ne0, if_neg ne1, mul_zero, zero_add]
      linarith
    · simp only [Option.elim_some, δ1', edgeValue, if_neg I.2]
      rcases d.symm (I : Fin n') with _ | _ | _ | _ <;> rfl
  rw [hold, cold] at hB
  rw [hnew, cnew, withShapes_eq hK] at hF
  rw [withShapes_eq hK] at hE
  exact hA.symm.trans (hB.symm.trans (hC.trans (hD.symm.trans (hF.trans hE))))

end IsZeroTwo

end OneLoopTorsion
