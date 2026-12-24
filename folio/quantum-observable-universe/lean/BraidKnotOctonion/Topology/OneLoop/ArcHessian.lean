import QOU.Core.TwoBridgeKnot
import MathlibExt.OneLoopTorsion.Hessian

/-!
# The arc equations of a 2-bridge knot have the Hessian of the potential as determinant

Garoufalidis–Yoon (arXiv 2411.03801), Lemma 4.8, for the collapsed triangulation of a mixed
2-bridge word, in logarithmic form and in the segment variables, over any commutative ring:

* `Word.exists_det_arc_eq_hessian`: if the arc graph is connected, the logarithmic Jacobian of the arc
  equations, with one of them left out, has the determinant of the Hessian `(x_j ∂_j (x_i ∂_i V))` of the
  Yokota potential `V`, up to sign;
* `Word.exists_det_arc_eq_hessian_of_isKnot`: this holds when the closure is a knot.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset OneLoopTorsion

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

open EdgeName

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- **The Hessian** `x_j ∂_j (x_i ∂_i V)` of the potential, as a linear map. -/
def hessian (w : Word n) (s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ) (x : Fin (n + 1) → Aˣ) :
    (Seg one p → A) →ₗ[A] Seg one p → A :=
  LinearMap.pi fun i => ∑ j, (∑ c : Corner one p, (sgn w c : A) * expo c i * expo c j *
    monomial (fun l : Seg one p => x l.1) (expo c) * ↑(val w s c)⁻¹) • LinearMap.proj j

/-- **Garoufalidis–Yoon, Lemma 4.8**, in logarithmic form and in the segment variables. Let the
tetrahedra have shape parameters given by the segment variables `x`. If the arc graph is
connected, the logarithmic Jacobian of the arc equations, without the one of the arc `r`, has the
determinant of the Hessian of the potential, up to sign. -/
theorem exists_det_arc_eq_hessian [DecidablePred w.Removed] (h : w.Mixed one p)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r})
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src h j = a ∧ tgt h j = b) r a) :
    ∃ ε : ℤˣ, LinearMap.det (logJac (fun j : Seg one p => (x j.1 : A) • d j)
        fun i => w.edgeProd one p s (U (e i).1.1)) =
      ((ε : ℤ) : A) * LinearMap.det (hessian (one := one) (p := p) w s x) := by
  have hc : (-1 : Aˣ) * -1 = 1 := by rw [neg_mul_neg, one_mul]
  obtain ⟨ε, hε⟩ := exists_det_logJac_incidence (src h) (tgt h) e hconn
    (fun j : Seg one p => (x j.1 : A) • d j) (fun i => w.seg s i.1)
    (fun a => w.edgeProd one p s (U a.1))
    (fun a => ∏ j ∈ Icc one p, (if w.underAt p j = a.1 then -1 else 1) *
      (if w.overAt j = a.1 then -1 else 1))
    (fun i a => by
      have key : ∀ D : Derivation k A A, ∀ u v : Aˣ, D u = 0 → D v = 0 → D ↑(u * v) = 0 :=
        fun D u v hu hv => by rw [Units.val_mul, Derivation.leibniz, hu, hv]; simp
      have h1 : ∀ D : Derivation k A A, D ((1 : Aˣ) : A) = 0 := fun D => D.map_one_eq_zero
      have h2 : ∀ D : Derivation k A A, D ((-1 : Aˣ) : A) = 0 := fun D => by
        rw [Units.val_neg, map_neg, h1, neg_zero]
      refine prod_induction _ (fun u : Aˣ => ((x i.1 : A) • d i) (u : A) = 0) (key _) (h1 _)
        fun j _ => key _ _ _ ?_ ?_ <;> split_ifs <;> first | exact h1 _ | exact h2 _)
    (edgeProd_U_inc h hc (fun y hy => (hs y hy).prod) hx.reduced)
  refine ⟨ε, hε.trans (congrArg _ (congrArg _ ?_))⟩
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [logJac_apply, hessian, LinearMap.pi_apply, LinearMap.sum_apply]
  refine sum_congr rfl fun j _ => ?_
  rw [LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul, logD_smul, ← crit_eq_seg h s i]
  exact congrArg (· * v j) (logJac_critical_eq_hessian d (fun l : Seg one p => x l.1) hd expo
    (sgn w) (val w s) (val_eq h hs hx) i j)

/-- **Garoufalidis–Yoon, Lemma 4.8, for 2-bridge knots.** The logarithmic Jacobian of the arc
equations, with any one of them left out, has the determinant of the Hessian of the potential, up
to sign. -/
theorem exists_det_arc_eq_hessian_of_isKnot [DecidablePred w.Removed] (h : w.Mixed one p) (hk : w.diagram.IsKnot)
    {s : Fin (n + 1) × Fin 4 → Fin 3 → Aˣ} {x : Fin (n + 1) → Aˣ}
    (hs : ∀ y, ¬ w.Removed y → IsShape (s y)) (hx : w.Param one p (fun y => s y 0) x)
    (d : Seg one p → Derivation k A A)
    (hd : ∀ j l : Seg one p, d j (x l.1) = if j = l then 1 else 0)
    {r : Arc p} (e : Seg one p ≃ {a : Arc p // a ≠ r}) :
    ∃ ε : ℤˣ, LinearMap.det (OneLoopTorsion.logJac (fun j : Seg one p => (x j.1 : A) • d j)
        fun i => w.edgeProd one p s (EdgeName.U (e i).1.1)) =
      ((ε : ℤ) : A) * LinearMap.det (hessian (one := one) (p := p) w s x) :=
  exists_det_arc_eq_hessian h hs hx d hd e (arc_connected h hk r)

end Word

end QOU.Core.OctahedralGluing
