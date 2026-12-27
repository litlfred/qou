import BraidKnotOctonion.OneLoop.Independence
import BraidKnotOctonion.Topology.OneLoop.PachnerChain

/-!
# The gluing pattern of an ideal triangulation

`OneLoop.Triangulation` is an ideal triangulation of an oriented manifold with one cusp, given by its face
pairings. Its gluing equations, with the equation of a closed curve in the place of one edge, are a gluing
pattern. A solution gives a `GluingDatum` (`triangulationDatum`): the rows are isotropic by
`OneLoop.form_eq_zero`.

`exists_twiceOneLoop_eq`: `HasValue` for this datum is the 1-loop invariant `OneLoop.twiceOneLoop` of Dimofte and
Garoufalidis, up to the sign.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing.Word OneLoop

variable {A : Type*} [CommRing A] {n : ℕ} (T : Triangulation n)

/-- The integers of a row, by tetrahedron and pair of opposite edges. -/
def patternOf (H : Fin n × Fin 3 → ℤ) : Fin n → Fin 3 → ℤ := fun i q => H (i, q)

theorem form_eq_pairing (H K : Fin n × Fin 3 → ℤ) :
    form H K = -∑ i, pairing (patternOf H i) (patternOf K i) := by
  rw [form, ← sum_neg_distrib]
  exact sum_congr rfl fun i _ => by simp only [pairing, patternOf]; ring

theorem pairing_swap (a b : Fin 3 → ℤ) : pairing a b = -pairing b a := by simp only [pairing]; ring

theorem isEdgeFun_const {S : Type*} (G : QOU.Core.IdealGluingCombinatorics.Gluing n) (a : S) :
    IsEdgeFun G fun _ => a := ⟨fun _ => rfl, fun _ _ => rfl⟩

theorem isEdgeFun_edge (I : Fin n) : IsEdgeFun T.gluing fun s => if T.edge s = I then (1 : ℤ) else 0 :=
  ⟨fun c => by simp only [T.edgeFun.flip c], fun c hc => by simp only [T.edgeFun.around c hc]⟩

/-- **The rows of a triangulation are isotropic.** -/
theorem sum_pairing_row (I₀ : Fin n) (L : Loop T.gluing) (I J : Fin n) :
    ∑ i, pairing (patternOf (row T I₀ L I) i) (patternOf (row T I₀ L J) i) = 0 := by
  have h2 : ∀ r : ℤ, r + r = 0 → r = 0 := fun r h => by omega
  have hee : ∀ I J, ∑ i, pairing (patternOf (edgeRow T I) i) (patternOf (edgeRow T J) i) = 0 := fun I J => by
    have h := form_eq_zero h2 T.wellFormed (isEdgeFun_edge T I) (isEdgeFun_edge T J)
      (y := fun _ => 0) fun e _ => by simp [diff]
    have e1 : total (fun s => if T.edge s = J then (1 : ℤ) else 0) (fun _ => 0) =
        fun s => if T.edge s = J then (1 : ℤ) else 0 := funext fun s => by simp [total]
    rw [e1, form_eq_pairing] at h
    exact neg_eq_zero.1 h
  have hec : ∀ I, ∑ i, pairing (patternOf (edgeRow T I) i) (patternOf (curveRow T L) i) = 0 := fun I => by
    have h := form_eq_zero h2 T.wellFormed (isEdgeFun_edge T I) (isEdgeFun_const T.gluing (0 : ℤ))
      (L.isTurning T.wellFormed)
    have e1 : total (fun _ => 0) L.count = fun s => L.count s + L.count (OneLoop.flip s) :=
      funext fun s => zero_add _
    rw [e1, form_eq_pairing] at h
    exact neg_eq_zero.1 h
  unfold OneLoop.row
  split_ifs
  · exact sum_eq_zero fun i _ => by simp only [pairing]; ring
  · rw [← neg_eq_zero, ← sum_neg_distrib, ← hec J]
    exact sum_congr rfl fun i _ => (pairing_swap _ _).symm
  · exact hec I
  · exact hee I J

/-- The shape parameters of one tetrahedron. -/
theorem isShape_of {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (i : Fin n) :
    QOU.Core.OctahedralGluing.Word.IsShape fun q => x (i, q) := by
  have h0 : (1 - (x (i, 0) : A)) * x (i, 1) = 1 := hx i 0
  have h2 : (1 - (x (i, 2) : A)) * x (i, 0) = 1 := hx i 2
  refine ⟨(Units.eq_inv_of_mul_eq_one_right h0).symm, ?_⟩
  rw [← Units.eq_inv_of_mul_eq_one_left ((mul_comm _ _).trans h2)]
  ring

/-- **The gluing datum of a triangulation** with a solution, a curve `L`, and an edge `I₀` that is left out. -/
def triangulationDatum {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (he : ∀ I, Solves x (edgeRow T I))
    (L : Loop T.gluing) (hL : Solves x (curveRow T L)) (I₀ : Fin n) : GluingDatum A where
  J := Fin n
  E := Fin n
  N I := patternOf (row T I₀ L I)
  c I := if I = I₀ then 0 else 2
  s i q := x (i, q)
  σ := Equiv.refl _
  isSolution := by
    refine ⟨isShape_of hx, fun I => ?_, sum_pairing_row T I₀ L⟩
    refine (Fintype.prod_prod_type fun p => x p ^ row T I₀ L I p).symm.trans ?_
    unfold OneLoop.row
    split_ifs
    exacts [hL, he I]

/-- **A flattening of the triangulation** is a flattening of its pattern. The sum at the edge that is left out is
`2` as well, because all edges together meet each tetrahedron six times. -/
theorem isFlattening_iff {I₀ : Fin n} {L : Loop T.gluing} {f : Fin n × Fin 3 → ℤ} :
    IsFlattening T L f ↔
      IsFlat (fun I => patternOf (row T I₀ L I)) (fun I => if I = I₀ then 0 else 2) (patternOf f) := by
  have h1 : ∀ i, ∑ c, f (i, c) = patternOf f i 0 + (patternOf f i 1 + patternOf f i 2) := fun i => by
    rw [Fin.sum_univ_three, add_assoc]; rfl
  have h2 : ∀ I, ∑ p, row T I₀ L I p * f p = gluingSum (patternOf (row T I₀ L I)) (patternOf f) :=
    fun I => Fintype.sum_prod_type fun p => row T I₀ L I p * f p
  constructor
  · intro h
    refine ⟨fun i => (h1 i).symm.trans (h.tet i), fun I => (h2 I).symm.trans ?_⟩
    unfold OneLoop.row
    split_ifs
    exacts [h.curve, h.edge I]
  · intro h
    have ht : ∀ i, ∑ c, f (i, c) = 1 := fun i => (h1 i).trans (h.tet i)
    have hr : ∀ I, ∑ p, row T I₀ L I p * f p = if I = I₀ then 0 else 2 := fun I => (h2 I).trans (h.sum I)
    have he : ∀ I, I ≠ I₀ → ∑ p, edgeRow T I p * f p = 2 := fun I hI => by
      have := hr I
      unfold OneLoop.row at this
      simpa only [if_neg hI] using this
    have hc : ∑ p, curveRow T L p * f p = 0 := by
      have := hr I₀
      unfold OneLoop.row at this
      simpa only [if_true] using this
    refine ⟨ht, fun I => ?_, hc⟩
    by_cases hI : I = I₀
    · subst hI
      have e1 : ∑ J, ∑ p, edgeRow T J p * f p = 2 * n := by
        rw [sum_comm]
        simp only [← sum_mul, sum_edgeRow, ← mul_sum]
        rw [Fintype.sum_prod_type, sum_congr rfl fun i _ => ht i]
        simp
      rw [← add_sum_erase _ _ (mem_univ I), sum_congr rfl fun J hJ => he J (ne_of_mem_erase hJ), sum_const,
        card_erase_of_mem (mem_univ I), card_univ, Fintype.card_fin] at e1
      have hn : 1 ≤ n := Fin.pos I
      simp only [nsmul_eq_mul, Nat.cast_sub hn, Nat.cast_one] at e1
      linarith
    · exact he I hI

/-- The two forms of a row. -/
theorem entry_eq {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (H : Fin n × Fin 3 → ℤ) (i : Fin n) :
    entry x 0 H i = gluingRow (fun i q => x (i, q)) (patternOf H) i * (x (i, 0) * x (i, 2) : Aˣ) := by
  have hs := isShape_of hx i
  have e0 : (x (i, 0) : A) * ↑(x (i, 0))⁻¹ = 1 := Units.mul_inv _
  have e2 : (x (i, 2) : A) = 1 - ↑(x (i, 0))⁻¹ := hs.two
  have e1 : (x (i, 1) : A) * (1 - x (i, 0)) = 1 := by rw [mul_comm]; exact hx i 0
  have z0 : (zeta (fun q => x (i, q)) 0 : A) = ↑(x (i, 0))⁻¹ := by simp [zeta]
  have z1 : (zeta (fun q => x (i, q)) 1 : A) = x (i, 1) := by simp [zeta]
  have z2 : (zeta (fun q => x (i, q)) 2 : A) = -(↑(x (i, 0))⁻¹ * x (i, 1)) := TwoThree.zeta_two_eq hs
  change ((H (i, 0) - H (i, 1) : ℤ) : A) * x (i, 2) + ((H (i, 2) - H (i, 1) : ℤ) : A) * ↑(x (i, 0))⁻¹ = _
  rw [gluingRow, Fin.sum_univ_three, z0, z1, z2, Units.val_mul, e2]
  simp only [patternOf]
  push_cast
  generalize (H (i, 0) : A) = a, (H (i, 1) : A) = b, (H (i, 2) : A) = c, (x (i, 0) : A) = z,
    (↑(x (i, 0))⁻¹ : A) = u, (x (i, 1) : A) = v at *
  linear_combination (a * u + b * v - c * u * v - a) * e0 + (b - c * u) * e1

/-- The exponents of `mk_monomial`, in a commutative group. -/
theorem monomial_aux {G : Type*} [AddCommGroup G] (z v : G) (f : Fin 3 → ℤ) (h : f 0 + (f 1 + f 2) = 1) :
    z + (-z + -v) + (f 2 • z + (-f 0) • (-z + -v)) + (f 0 • -z + f 1 • v + f 2 • (-z + v)) = 0 := by
  have e : f 1 = 1 - f 0 - f 2 := by linarith
  rw [e]
  module

/-- The factor of one tetrahedron in the two forms of the invariant. -/
theorem mk_monomial {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) {f : Fin n × Fin 3 → ℤ} {i : Fin n}
    (h : patternOf f i 0 + (patternOf f i 1 + patternOf f i 2) = 1) :
    (QuotientGroup.mk (x (i, 0) * x (i, 2) * OneLoop.monomial x 0 f i * ∏ q, zeta (fun q => x (i, q)) q ^ f (i, q)) :
      Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ)) = 1 := by
  have hs := isShape_of hx i
  have e2 : x (i, 2) = -((x (i, 0))⁻¹ * (x (i, 1))⁻¹) := shape_two hs
  have z0 : zeta (fun q => x (i, q)) 0 = (x (i, 0))⁻¹ := by simp [zeta]
  have z1 : zeta (fun q => x (i, q)) 1 = x (i, 1) := by simp [zeta]
  have hm : OneLoop.monomial x 0 f i = x (i, 0) ^ f (i, 2) * x (i, 2) ^ (-f (i, 0)) := rfl
  rw [hm]
  simp only [Fin.prod_univ_three, z0, z1, zeta_two_unit hs, e2, QuotientGroup.mk_mul, QuotientGroup.mk_zpow,
    mk_neg, QuotientGroup.mk_inv]
  exact monomial_aux (G := Additive (Aˣ ⧸ Subgroup.zpowers (-1 : Aˣ))) (.ofMul (QuotientGroup.mk (x (i, 0))))
    (.ofMul (QuotientGroup.mk (x (i, 1)))) (patternOf f i) h

/-- **The invariant of Dimofte and Garoufalidis** is the determinant of the pattern divided by `∏ ζ^f`, up to the
sign. -/
theorem exists_twiceOneLoop_eq {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x) (I₀ : Fin n)
    (L : Loop T.gluing) {f : Fin n × Fin 3 → ℤ}
    (hf : ∀ i, patternOf f i 0 + (patternOf f i 1 + patternOf f i 2) = 1) :
    ∃ ε : ℤˣ, oneLoopDet (fun i q => x (i, q)) (fun I => patternOf (row T I₀ L I)) (Equiv.refl _) =
      ((ε : ℤ) : A) * twiceOneLoop T x (fun _ => 0) I₀ L f *
        (zetaPow (fun i q => x (i, q)) (patternOf f) : Aˣ) := by
  have h1 : vol (fun I i => entry x 0 (row T I₀ L I) i) = ((∏ i, x (i, 0) * x (i, 2) : Aˣ) : A) *
      oneLoopDet (fun i q => x (i, q)) (fun I => patternOf (row T I₀ L I)) (Equiv.refl _) := by
    rw [Units.coe_prod, oneLoopDet, ← famDet_mul_coord]
    exact congrArg famDet (funext fun I => funext fun i => entry_eq hx _ i)
  have h2 : SignEq ((∏ i, x (i, 0) * x (i, 2)) * (∏ i, OneLoop.monomial x 0 f i) *
      zetaPow (fun i q => x (i, q)) (patternOf f)) 1 := by
    rw [signEq_iff, zetaPow, ← prod_mul_distrib, ← prod_mul_distrib]
    change QuotientGroup.mk' (Subgroup.zpowers (-1 : Aˣ)) _ = 1
    rw [map_prod]
    exact prod_eq_one fun i _ => mk_monomial hx (hf i)
  obtain ⟨ε, e⟩ := h2
  refine ⟨ε, ?_⟩
  rw [twiceOneLoop, h1]
  simp only [Units.val_mul, Units.val_one, mul_one] at e
  linear_combination (-((ε : ℤ) : A) * oneLoopDet (fun i q => x (i, q)) (fun I => patternOf (row T I₀ L I))
    (Equiv.refl _)) * e - oneLoopDet (fun i q => x (i, q)) (fun I => patternOf (row T I₀ L I))
    (Equiv.refl _) * sign_mul_self (A := A) ε

/-- **The values of the datum of a triangulation** are the values of its 1-loop invariant (without the factor
`1/2`), up to the sign. -/
theorem hasValue_triangulationDatum_iff {x : Fin n × Fin 3 → Aˣ} (hx : OneLoop.IsShape x)
    (he : ∀ I, Solves x (edgeRow T I)) (L : Loop T.gluing) (hL : Solves x (curveRow T L)) (I₀ : Fin n) (v : A) :
    HasValue (triangulationDatum T hx he L hL I₀) v ↔
      ∃ f, IsFlattening T L f ∧ ∃ ε : ℤˣ, twiceOneLoop T x (fun _ => 0) I₀ L f = ((ε : ℤ) : A) * v := by
  constructor
  · rintro ⟨f, hf, ε, e⟩
    have hf' : IsFlattening T L fun p => f p.1 p.2 := (isFlattening_iff T (I₀ := I₀)).2 hf
    obtain ⟨δ, e'⟩ := exists_twiceOneLoop_eq T hx I₀ L (f := fun p => f p.1 p.2) hf.tet
    refine ⟨_, hf', δ * ε, ?_⟩
    have e2 := e'.symm.trans e
    have e3 := (Units.mul_left_inj _).1 e2
    push_cast
    linear_combination ((δ : ℤ) : A) * e3 - twiceOneLoop T x (fun _ => 0) I₀ L (fun p => f p.1 p.2) *
      sign_mul_self (A := A) δ
  · rintro ⟨f, hf, ε, e⟩
    have hf' := (isFlattening_iff T (I₀ := I₀)).1 hf
    obtain ⟨δ, e'⟩ := exists_twiceOneLoop_eq T hx I₀ L hf'.tet
    refine ⟨patternOf f, hf', δ * ε, e'.trans ?_⟩
    rw [e]
    push_cast
    exact congrArg (· * _) (mul_assoc _ _ _).symm

end OneLoopTorsion
