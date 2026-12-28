import BraidKnotOctonion.SeminormalCouplingFree

/-!
# Hoefsmit's operators: every item of the convolution-grid page

`prop:knot-indexed-convolution-grid-hoefsmit`. The operators `σ_i v_T = a_ρ v_T + c_ρ v_{s_i T}` on the
standard tableaux of a shape, with `a_ρ (1 - q^{-2ρ}) = q - q⁻¹`, are a representation of the Hecke
algebra with coefficients in the base ring, and its trace is the character of the shape. The base ring
is a commutative ring in which `q` and the `1 - q^m`, `m ≠ 0`, are units; `ℚ(q)` is the case of the page.
-/

set_option autoImplicit false

universe u

namespace QOU.BraidKnot.HoefsmitEveryItem

open QOU.BraidKnot.SeminormalGeneral QOU.SchurWeyl
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter

/-- The statement over one base ring: scalars, operators, relations and trace. The base ring contains
the scalars and the entries, so the trace lies in it. -/
def Holds (R : Type u) [CommRing R] (q : Rˣ) : Prop :=
  ∃ a c : ℤ → R,
    (∀ x : ℤ, x ≠ 0 → a x * (1 - qpow2 q (-x)) = (q : R) - ((q⁻¹ : Rˣ) : R)) ∧
    (∀ x : ℤ, x ≠ 1 → c x = ((q⁻¹ : Rˣ) : R) + a x) ∧ c 1 = 0 ∧
    ∀ (μ : YoungDiagram) (m : ℕ), μ.cells.card = m + 1 →
      ∃ φ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Module.End R (SYT μ (m + 1) → R),
        (∀ (i : Fin m) (T : SYT μ (m + 1)),
          φ (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i) (vec R T)
            = a (rho T.1 i.castSucc i.succ) • vec R T +
              (if h : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
                c (rho T.1 i.castSucc i.succ) • vec R (⟨_, h⟩ : SYT μ (m + 1)) else 0)) ∧
        Function.Surjective φ ∧
        ∃ (hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1) (hg : GenericUnits (q : R)) (hN : μ.cells.card = m + 1),
          ∀ x, LinearMap.trace R _ (φ x)
            = LinearMap.trace R _ (seminormalRepEndOf (μ := μ) (q : R) ((q⁻¹ : Rˣ) : R) hq hg m hN x)

/-- The statement holds for every unit `q` that is generic in the base ring. -/
theorem holds {R : Type u} [CommRing R] (q : Rˣ) (hg : GenericUnits (q : R)) : Holds R q := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hu : SeminormalBridge.qUnit (q : R) ((q⁻¹ : Rˣ) : R) hq = q := Units.ext rfl
  have hd : ∀ x : ℤ, x ≠ 0 →
      (qpow2 q x - 1) * SeminormalBridge.dInv (q : R) ((q⁻¹ : Rˣ) : R) hq x = 1 := fun x hx => by
    have h := SeminormalBridge.qpow2_sub_one_mul_dInv (q : R) _ hq hg hx
    rwa [hu] at h
  refine ⟨aR q _, cR q _, fun x hx => ?_, fun x hx => if_neg hx, if_pos rfl, fun μ m hN =>
    ⟨hoefsmitRep μ m q hd, hoefsmitRep_σ_vec μ m q hd, hoefsmitRep_surjective q hg hd μ m,
      hq, hg, hN, fun x => trace_seminormalRep (hoefsmitData q hd) hg m hN x⟩⟩
  · have h1 := aR_mul q (hd x hx)
    have h2 := qpow2_neg_mul q x
    linear_combination qpow2 q (-x) * h1
      + ((q : R) - ((q⁻¹ : Rˣ) : R) - aR q (SeminormalBridge.dInv (q : R) _ hq) x) * h2

/-- **`prop:knot-indexed-convolution-grid-hoefsmit`, every item.** If `q` is a unit and generic in a
commutative ring `R`, Hoefsmit's scalars `a_ρ`, `c_ρ` lie in `R`, the operators define an `R`-linear
representation of the Hecke algebra for every shape, onto the endomorphisms, and its trace, an element
of `R`, is the character of the shape. This applies to `ℚ(q)`. -/
theorem hoefsmit_grid_every_item :
    (∀ {R : Type u} [CommRing R] (q : Rˣ), GenericUnits (q : R) → Holds R q) ∧
    Holds.{0} (RatFunc ℚ) SeminormalRationalField.qX :=
  ⟨holds, holds _ genericUnits_X⟩

end QOU.BraidKnot.HoefsmitEveryItem
