import Mathlib.Data.ZMod.Basic
import QOU.Core.AngledGluingAround
import QOU.Core.AngledGluingCount
import QOU.Core.AngledGluingProduct
import QOU.Core.WhiteheadTable

/-!
# The shapes of the Whitehead link complement

`whGluing` glues four tetrahedra to the complement of the Whitehead link. Give each pair of opposite edges of a tetrahedron a unit of a commutative ring `R`, so that the
three units of one tetrahedron are `z`, `1 / (1 - z)` and `1 - 1 / z`. The theorem `complete_iff` says when these units are the shapes of a complete structure: no closed
normal curve in the links of the vertices has holonomy exactly when all four tetrahedra have the same shape `z`, and `z ^ 2 + 1 = 0`. The equations around the edges
are among these equations (`edgeProd_of_curves`).

**Why.** Two short curves say that the first and the third shape are equal, and the second and the fourth. Call the two shapes `a` and `b`, and let `s = a b`. Two more
curves say `a s = a ^ 2 - a + 1` and `b s = b ^ 2 - b + 1`, and the curve around an edge of degree four says `s ^ 2 = 1`. Then `(s - 1) a = (a - 1) ^ 2` is a unit, so
`s = -1`. This gives `a ^ 2 = -1`, and `b = a`. For the other direction, let `z ^ 2 = -1` and `w = 1 + z`. The three parameters are `z`, `z / w` and `w`. The
function `whSide` counts the powers of `z` and of `w` from a fixed side to every other side, so a closed curve has no holonomy.

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.3 and Chapter 4.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n} {M : Type*} [AddCommGroup M]

/-- **A potential on the sides**: if the parameter of a corner is the difference of a function on the two sides next to it, then no closed curve has holonomy. -/
theorem holonomy_eq_zero_of_potential {x : Fin n × Fin 3 → M} (f : Fin n → Fin 4 → Fin 4 → M)
    (hf : ∀ (t : Fin n) (v a b : Fin 4), a ≠ v → b ≠ v → a ≠ b → f (G.partner t b).1 (G.perm t b v) (G.perm t b b) =
      f t v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • x (t, edgeLabel a b))
    {s : ℕ → Seg n} {N : ℕ} (h : IsClosedCurve G s N) : holonomy x s N = 0 := by
  have step : ∀ j, (s j).turn • x (s j).corner = f (s (j + 1)).tet (s (j + 1)).v (s (j + 1)).enter - f (s j).tet (s j).v (s j).enter := fun j => by
    obtain ⟨h1, h2, h3⟩ := h.follows j
    rw [h1, h2, h3, hf _ _ _ _ (s j).enter_ne (s j).exit_ne (s j).ne, add_sub_cancel_left]
    rfl
  rw [holonomy, Finset.sum_congr rfl fun j _ => step j, Finset.sum_range_sub (fun j => f (s j).tet (s j).v (s j).enter), h.closed, sub_self]

/-- A closed curve, given by its first side and its turns, with its holonomy. -/
theorem exists_curve_eval (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) (b : ℕ → Bool) {N : ℕ} (hN : 0 < N) (hc : walk (step G) d b N = d)
    (k : Fin N → Fin n × Fin 3) (hk : ∀ j : Fin N, sideKey (exitSide (!b j) (walk (step G) d b j)) = k j) :
    ∃ s : ℕ → Seg n, IsClosedCurve G s N ∧ ∀ {M : Type*} [AddCommGroup M] (x : Fin n × Fin 3 → M), holonomy x s N = ∑ j : Fin N, sgn (b j) • x (k j) := by
  obtain ⟨s, hs, hj⟩ := exists_curve h hd hN hc
  refine ⟨s, hs, fun x => ?_⟩
  rw [holonomy, ← Fin.sum_univ_eq_sum_range fun j => (s j).turn • x (s j).corner]
  exact Finset.sum_congr rfl fun j _ => by rw [hj j j.2, segOf_turn, segOf_corner, hk]

/-- **The equations of the closed curves contain the equations of the edges.** -/
theorem edgeProd_of_curves (h : G.WellFormed) {N : Type*} [CommGroup N] {x : Fin n × Fin 3 → N}
    (hx : ∀ s m, IsClosedCurve G s m → holonomy (fun e => Additive.ofMul (x e)) s m = 0) {φ : Flag n} (hφ : φ.2.1 ≠ φ.2.2) : edgeProd G x φ = 1 := by
  obtain ⟨s, m, hs, e⟩ := exists_curve_around h hφ
  have := hx s m hs
  rw [e, neg_eq_zero, edgeSum, cycleSum_eq_sum_range] at this
  exact (ofMul_prod _ _).symm.trans this

end QOU.Core.AngledGluing

namespace QOU.Core.WhiteheadComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- One flag on each of the four edges. -/
def whEdges : Fin 4 → Flag 4 := ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 2)]

theorem onDifferentEdges_whEdges : OnDifferentEdges whGluing whEdges := by
  have hp : ∀ a, Function.IsPeriodicPt whGluing.next 24 (whEdges a) :=
    show ∀ a, whGluing.next^[24] (whEdges a) = whEdges a by decide +kernel
  have key : ∀ a b, a ≠ b → ∀ m : Fin 24, whGluing.next^[m] (whEdges a) ≠ whEdges b ∧ whGluing.next^[m] (whEdges a) ≠ flip (whEdges b) := by
    decide +kernel
  intro a b hab
  constructor <;> intro hm <;> obtain ⟨m, hm, e⟩ := Finset.mem_image.1 hm <;>
    have hm' := (Finset.mem_range.1 hm).trans_le ((hp a).minimalPeriod_le (by norm_num))
  · exact (key a b hab ⟨m, hm'⟩).1 e
  · exact (key a b hab ⟨m, hm'⟩).2 e

/-- The powers of `z` (modulo four) and of `1 + z` in the three parameters of a tetrahedron. -/
def whPower : Fin 3 → ZMod 4 × ℤ := ![(1, 0), (1, -1), (0, 1)]

/-- The powers of `z` and of `1 + z` at the sides of the triangles at the vertices: `whSide t v k` is the side in the face `k` of the triangle at the vertex `v` of the
tetrahedron `t`. For `k = v` there is no side, and the value is not used. -/
def whSide : Fin 4 → Fin 4 → Fin 4 → ZMod 4 × ℤ :=
  ![![![(0, 0), (0, 0), (2, -1), (3, -1)], ![(0, 0), (0, 0), (3, -1), (2, -1)], ![(1, -2), (2, -2), (0, 0), (3, -1)], ![(3, -2), (2, -2), (0, -1), (0, 0)]],
    ![![(0, 0), (0, 0), (2, -1), (3, -1)], ![(2, 0), (0, 0), (1, -1), (0, -1)], ![(0, -2), (1, -2), (0, 0), (2, -1)], ![(0, -2), (3, -2), (1, -1), (0, 0)]],
    ![![(0, 0), (2, 0), (0, -1), (1, -1)], ![(0, 0), (0, 0), (3, -1), (2, -1)], ![(2, -2), (3, -2), (0, 0), (0, -1)], ![(2, -2), (1, -2), (3, -1), (0, 0)]],
    ![![(0, 0), (2, 0), (0, -1), (1, -1)], ![(2, 0), (0, 0), (1, -1), (0, -1)], ![(0, -2), (1, -2), (0, 0), (2, -1)], ![(0, -2), (3, -2), (1, -1), (0, 0)]]]

/-- **The next side** of a curve, in powers of `z` and of `1 + z`. -/
theorem whSide_next : ∀ (t : Fin 4) (v a b : Fin 4), a ≠ v → b ≠ v → a ≠ b →
    whSide (whGluing.partner t b).1 (whGluing.perm t b v) (whGluing.perm t b b) =
      whSide t v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • whPower (edgeLabel a b) := by
  decide +kernel

variable {R : Type*} [CommRing R]

/-- **If all four shapes are one root of `z ^ 2 + 1`, no closed curve has holonomy.** -/
theorem holonomy_whGluing {x : Fin 4 × Fin 3 → Rˣ} {z w : Rˣ} (hz : z ^ 4 = 1) (h0 : ∀ i, x (i, 0) = z) (h1 : ∀ i, x (i, 1) = z * w⁻¹) (h2 : ∀ i, x (i, 2) = w)
    {s : ℕ → Seg 4} {N : ℕ} (h : IsClosedCurve whGluing s N) : holonomy (fun e => Additive.ofMul (x e)) s N = 0 := by
  let F : ZMod 4 × ℤ →+ Additive Rˣ :=
    (ZMod.lift 4 ⟨zmultiplesHom (Additive Rˣ) (Additive.ofMul z), by
      change ((4 : ℕ) : ℤ) • Additive.ofMul z = 0
      rw [natCast_zsmul, ← ofMul_pow, hz]; rfl⟩).coprod (zmultiplesHom (Additive Rˣ) (Additive.ofMul w))
  have hF : ∀ (a b : ℤ), F ((a : ZMod 4), b) = a • Additive.ofMul z + b • Additive.ofMul w := fun a b => by
    simp only [F, AddMonoidHom.coprod_apply, ZMod.lift_coe]
    rfl
  have hx : ∀ i c, Additive.ofMul (x (i, c)) = F (whPower c) := fun i c => by
    fin_cases c
    · exact (congrArg Additive.ofMul (h0 i)).trans (((hF 1 0).trans (by rw [one_smul, zero_smul, add_zero])).symm)
    · exact (congrArg Additive.ofMul (h1 i)).trans (((hF 1 (-1)).trans (by rw [one_smul, neg_smul, one_smul]; rfl)).symm)
    · exact (congrArg Additive.ofMul (h2 i)).trans (((hF 0 1).trans (by rw [one_smul, zero_smul, zero_add])).symm)
  refine holonomy_eq_zero_of_potential (fun t v k => F (whSide t v k)) (fun t v a b hav hbv hab => ?_) h
  rw [whSide_next t v a b hav hbv hab, map_add, map_zsmul, hx]

/-- Five curves with their holonomies. -/
theorem curves {x : Fin 4 × Fin 3 → Rˣ} (h : ∀ s N, IsClosedCurve whGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) :
    x (1, 1) = x (3, 1) ∧ x (0, 1) = x (2, 1) ∧ x (2, 2) * x (3, 1) = x (0, 0) ∧ x (0, 1) * x (1, 2) = x (3, 0) ∧
      x (0, 0) * x (1, 0) * x (2, 0) * x (3, 0) = 1 := by
  have wf := whGluing_wellFormed
  obtain ⟨s₁, hs₁, e₁⟩ := exists_curve_eval wf (d := (1, 0, 1)) (by decide) (fun j => decide (j = 0)) (N := 2) (by decide) (by decide) ![(1, 1), (3, 1)] (by decide)
  obtain ⟨s₂, hs₂, e₂⟩ := exists_curve_eval wf (d := (0, 1, 0)) (by decide) (fun j => decide (j = 0)) (N := 2) (by decide) (by decide) ![(0, 1), (2, 1)] (by decide)
  obtain ⟨s₃, hs₃, e₃⟩ := exists_curve_eval wf (d := (0, 0, 2)) (by decide) (fun j => decide (j ≠ 0)) (N := 3) (by decide) (by decide) ![(0, 0), (3, 1), (2, 2)]
    (by decide)
  obtain ⟨s₄, hs₄, e₄⟩ := exists_curve_eval wf (d := (0, 2, 1)) (by decide) (fun j => decide (j = 1)) (N := 3) (by decide) (by decide) ![(0, 1), (3, 0), (1, 2)]
    (by decide)
  obtain ⟨s₅, hs₅, e₅⟩ := exists_curve_eval wf (d := (0, 2, 0)) (by decide) (fun _ => false) (N := 4) (by decide) (by decide) ![(0, 0), (1, 0), (3, 0), (2, 0)]
    (by decide)
  have k₁ := (e₁ _).symm.trans (h s₁ 2 hs₁)
  have k₂ := (e₂ _).symm.trans (h s₂ 2 hs₂)
  have k₃ := (e₃ _).symm.trans (h s₃ 3 hs₃)
  have k₄ := (e₄ _).symm.trans (h s₄ 3 hs₄)
  have k₅ := (e₅ _).symm.trans (h s₅ 4 hs₅)
  rw [Fin.sum_univ_two] at k₁ k₂
  rw [Fin.sum_univ_three] at k₃ k₄
  rw [Fin.sum_univ_four] at k₅
  change (1 : ℤ) • Additive.ofMul (x (1, 1)) + (-1 : ℤ) • Additive.ofMul (x (3, 1)) = 0 at k₁
  change (1 : ℤ) • Additive.ofMul (x (0, 1)) + (-1 : ℤ) • Additive.ofMul (x (2, 1)) = 0 at k₂
  change (-1 : ℤ) • Additive.ofMul (x (0, 0)) + (1 : ℤ) • Additive.ofMul (x (3, 1)) + (1 : ℤ) • Additive.ofMul (x (2, 2)) = 0 at k₃
  change (-1 : ℤ) • Additive.ofMul (x (0, 1)) + (1 : ℤ) • Additive.ofMul (x (3, 0)) + (-1 : ℤ) • Additive.ofMul (x (1, 2)) = 0 at k₄
  change (-1 : ℤ) • Additive.ofMul (x (0, 0)) + (-1 : ℤ) • Additive.ofMul (x (1, 0)) + (-1 : ℤ) • Additive.ofMul (x (3, 0)) + (-1 : ℤ) • Additive.ofMul (x (2, 0)) = 0 at k₅
  simp only [one_smul, neg_smul] at k₁ k₂ k₃ k₄ k₅
  refine ⟨Additive.ofMul.injective (add_neg_eq_zero.1 k₁), Additive.ofMul.injective (add_neg_eq_zero.1 k₂), ?_, ?_, ?_⟩
  · change Additive.ofMul (x (2, 2)) + Additive.ofMul (x (3, 1)) = Additive.ofMul (x (0, 0))
    rw [← sub_eq_zero, ← k₃]; abel
  · change Additive.ofMul (x (0, 1)) + Additive.ofMul (x (1, 2)) = Additive.ofMul (x (3, 0))
    rw [← sub_eq_zero, ← neg_eq_zero, ← k₄]; abel
  · change Additive.ofMul (x (0, 0)) + Additive.ofMul (x (1, 0)) + Additive.ofMul (x (2, 0)) + Additive.ofMul (x (3, 0)) = 0
    rw [← neg_eq_zero, ← k₅]; abel

/-- **The shapes of the complete structure** on the complement of the Whitehead link, over a commutative ring: no closed normal curve has holonomy exactly when all four
tetrahedra have the same shape `z`, and `z ^ 2 + 1 = 0`. -/
theorem complete_iff {x : Fin 4 × Fin 3 → Rˣ} (hx : ∀ i c, (1 - (x (i, c) : R)) * x (i, c + 1) = 1) :
    (∀ s N, IsClosedCurve whGluing s N → holonomy (fun e => Additive.ofMul (x e)) s N = 0) ↔
      (∀ i, x (i, 0) = x (0, 0)) ∧ (x (0, 0) : R) ^ 2 + 1 = 0 := by
  have h0 : ∀ i, (1 - (x (i, 0) : R)) * x (i, 1) = 1 := fun i => hx i 0
  have h1 : ∀ i, (1 - (x (i, 1) : R)) * x (i, 2) = 1 := fun i => hx i 1
  have h2 : ∀ i, (1 - (x (i, 2) : R)) * x (i, 0) = 1 := fun i => hx i 2
  have val : ∀ {u v : Rˣ}, u = v → (u : R) = v := fun h => congrArg Units.val h
  constructor
  · intro h
    obtain ⟨c1, c2, c3, c4, c5⟩ := curves h
    -- equal second parameters give equal shapes
    have eqs : ∀ i j, x (i, 1) = x (j, 1) → x (i, 0) = x (j, 0) := fun i j e => Units.ext (by
      have e' := val e
      have hi := h0 i
      rw [e'] at hi
      have := h0 j
      refine (x (j, 1)).isUnit.mul_right_cancel ?_
      linear_combination this - hi)
    have e31 := eqs _ _ c1.symm
    have e20 := eqs _ _ c2.symm
    have c3' := val c3
    have c4' := val c4
    have c5' := val c5
    rw [e31] at c4'
    rw [e31, e20] at c5'
    have g1 := h0 1
    rw [val c1] at g1
    have g2 := h2 2
    rw [e20] at g2
    push_cast at c3' c4' c5'
    generalize ha : x (0, 0) = a at *
    generalize hb : x (1, 0) = b at *
    have a0 := h0 0
    have b2 := h2 1
    rw [ha] at a0
    rw [hb] at b2
    have p1 : (a : R) * (a * b) = a ^ 2 - a + 1 := by
      linear_combination ((a : R) * (1 - b)) * c3' + g2 - (a : R) * x (2, 2) * g1
    have p2 : (b : R) * (a * b) = b ^ 2 - b + 1 := by
      linear_combination ((b : R) * (1 - a)) * c4' + b2 - (b : R) * x (1, 2) * a0
    have s2 : ((a : R) * b) ^ 2 = 1 := by linear_combination c5'
    have u1 : (1 - (a : R)) ^ 2 * x (0, 1) ^ 2 = 1 := by linear_combination ((1 - (a : R)) * x (0, 1) + 1) * a0
    have s1 : (a : R) * b = -1 := by
      linear_combination (-((a : R) * b + 1)) * u1 + ((a : R) * b + 1) * (x (0, 1) : R) ^ 2 * (-p1) + (a : R) * (x (0, 1) : R) ^ 2 * s2
    have q : (a : R) ^ 2 + 1 = 0 := by linear_combination -p1 + (a : R) * s1
    have hab : b = a := Units.ext (a.isUnit.mul_left_cancel (by linear_combination s1 - q))
    refine ⟨fun i => ?_, q⟩
    fin_cases i
    exacts [ha, hb.trans hab, e20, e31.trans hab]
  · rintro ⟨e, q⟩
    have hz : x (0, 0) ^ 4 = 1 := Units.ext (by push_cast; linear_combination ((x (0, 0) : R) ^ 2 - 1) * q)
    have k2 : ∀ i, (x (i, 2) : R) = 1 + x (0, 0) := fun i => by
      have := h2 i
      rw [e i] at this
      linear_combination (x (0, 0) : R) * this + ((x (i, 2) : R) - 1) * q
    have e2 : ∀ i, x (i, 2) = x (0, 2) := fun i => Units.ext ((k2 i).trans (k2 0).symm)
    refine fun s N => holonomy_whGluing hz e (fun i => ?_) e2
    rw [eq_mul_inv_iff_mul_eq]
    refine Units.ext ?_
    have := h0 i
    rw [e i] at this
    rw [Units.val_mul, k2 0]
    linear_combination (x (0, 0) : R) * this + (x (i, 1) : R) * q

end QOU.Core.WhiteheadComplement
