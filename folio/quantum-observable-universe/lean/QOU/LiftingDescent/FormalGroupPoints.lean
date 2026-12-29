import QOU.LiftingDescent.FormalGroupLaw
import QOU.LiftingDescent.MultiplicativeFormalGroup

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Points of a formal group law in power-series algebras (layer L2)

Layer L2 of the group-scheme infrastructure plan
(`docs/audits/2026-12-05-group-scheme-infrastructure-inventory-and-plan.md`).

For a formal group law `G` over `R` and a set of variables `τ`, the *points of `G` with values in
the maximal ideal of `R⟦τ⟧`* are the tuples `a : ι → R⟦τ⟧` of series with zero constant term. The
law `G.F` makes them a monoid: `(a * b)_j = G.F_j(a, b)`.

* `Pt G τ`: the points, with `Monoid` instance (`one = 0`; unit laws from `unit_left/right`,
  associativity from `assoc`, via the composition lemma `subst_subst2`).
* `Pt.mul_comm`: points of a commutative law commute.
* `multiplicativePtEquiv`: for `Ĝ_m`, **`Ĝ_m(𝔪) ≃* 1 + 𝔪`**, the monoid of series with constant
  term `1`, `a ↦ 1 + a`. This is the statement `Ĝ_m(N) = 1 + N` for the nilpotent-free
  (power-series) points; evaluation on an arbitrary nilpotent algebra `N` is a follow-up (L2b).

Everything is sorry-free. No empirical input.

-- Ref: [leitner2005] Def. 4.1.1, Ex. 4.1.9
-/

namespace FormalGroups

open MvPowerSeries

noncomputable section

variable {R : Type*} [CommRing R] {ι : Type*} [Finite ι]

section Comp

variable {τ σ : Type*} [Finite σ]

lemma subst_zero_tuple {vs : σ → MvPowerSeries τ R} (hvs : ∀ p, constantCoeff (vs p) = 0) :
    subst vs (0 : MvPowerSeries σ R) = 0 := by
  rw [← substAlgHom_apply (hasSubst_of_constantCoeff_zero hvs), map_zero]

/-- Substitution commutes with `subst2`: `subst vs (subst2 u v f) = subst2 (vs∘u) (vs∘v) f`. -/
lemma subst_subst2 {u v : ι → MvPowerSeries σ R} (hu : NoConst u) (hv : NoConst v)
    {vs : σ → MvPowerSeries τ R} (hvs : ∀ p, constantCoeff (vs p) = 0)
    (f : MvPowerSeries (Fin 2 × ι) R) :
    subst vs (subst2 u v f) = subst2 (fun i => subst vs (u i)) (fun i => subst vs (v i)) f := by
  rw [subst2, subst_comp_subst_apply (hasSubst2 hu hv) (hasSubst_of_constantCoeff_zero hvs), subst2]
  congr 1
  funext ⟨k, j⟩
  fin_cases k <;> rfl

end Comp

/-- Points of `G` with values in the maximal ideal of `R⟦τ⟧`: tuples of series with no constant
term. -/
@[ext]
structure Pt (G : FormalGroupLaw R ι) (τ : Type*) where
  val : ι → MvPowerSeries τ R
  noConst : NoConst val

namespace Pt

variable {G : FormalGroupLaw R ι} {τ : Type*}

instance : One (Pt G τ) := ⟨⟨0, noConst_zero⟩⟩

instance : Mul (Pt G τ) :=
  ⟨fun a b => ⟨fun j => subst2 a.val b.val (G.F j), noConst_subst2 a.noConst b.noConst G.noConst⟩⟩

lemma one_val : (1 : Pt G τ).val = 0 := rfl

lemma mul_val (a b : Pt G τ) (j : ι) : (a * b).val j = subst2 a.val b.val (G.F j) := rfl

/-- Substituting a tuple `vs` for the `Fin m × ι` coordinates is `NoConst`-compatible. -/
private lemma coords_subst {m : ℕ} {vs : Fin m × ι → MvPowerSeries τ R}
    (hvs : ∀ p, constantCoeff (vs p) = 0) (k : Fin m) (i : ι) :
    subst vs (coords (R := R) k i) = vs (k, i) :=
  subst_X (hasSubst_of_constantCoeff_zero hvs) (k, i)

lemma one_mul' (b : Pt G τ) : 1 * b = b := by
  refine Pt.ext (funext fun j => ?_)
  have hvs : ∀ p : Fin 1 × ι, constantCoeff (b.val p.2) = 0 := fun p => b.noConst p.2
  have h2 := congrArg (subst (fun p : Fin 1 × ι => b.val p.2)) (congrFun G.unit_right j)
  rw [subst_subst2 noConst_zero (noConst_coords 0) hvs] at h2
  simp only [coords_subst hvs] at h2
  have h3 : (fun i => subst (fun p : Fin 1 × ι => b.val p.2) ((0 : ι → MvPowerSeries (Fin 1 × ι) R) i)) = 0 := by
    funext i; exact subst_zero_tuple hvs
  rw [mul_val]; rw [h3] at h2; exact h2

lemma mul_one' (a : Pt G τ) : a * 1 = a := by
  refine Pt.ext (funext fun j => ?_)
  have hvs : ∀ p : Fin 1 × ι, constantCoeff (a.val p.2) = 0 := fun p => a.noConst p.2
  have h2 := congrArg (subst (fun p : Fin 1 × ι => a.val p.2)) (congrFun G.unit_left j)
  rw [subst_subst2 (noConst_coords 0) noConst_zero hvs] at h2
  simp only [coords_subst hvs] at h2
  have h3 : (fun i => subst (fun p : Fin 1 × ι => a.val p.2)
      ((0 : ι → MvPowerSeries (Fin 1 × ι) R) i)) = 0 := by
    funext i; exact subst_zero_tuple hvs
  rw [mul_val]; rw [h3] at h2; exact h2

lemma mul_assoc' (a b c : Pt G τ) : a * b * c = a * (b * c) := by
  refine Pt.ext (funext fun j => ?_)
  let vs : Fin 3 × ι → MvPowerSeries τ R :=
    fun p => (![a.val, b.val, c.val] : Fin 3 → ι → MvPowerSeries τ R) p.1 p.2
  have hvs : ∀ p, constantCoeff (vs p) = 0 := by
    rintro ⟨k, i⟩; fin_cases k
    · exact a.noConst i
    · exact b.noConst i
    · exact c.noConst i
  have h2 := congrArg (subst vs) (congrFun G.assoc j)
  have nab := noConst_subst2 (noConst_coords (R := R) (ι := ι) (m := 3) 0) (noConst_coords 1) G.noConst
  have nbc := noConst_subst2 (noConst_coords (R := R) (ι := ι) (m := 3) 1) (noConst_coords 2) G.noConst
  rw [subst_subst2 nab (noConst_coords 2) hvs,
    subst_subst2 (noConst_coords 0) nbc hvs] at h2
  have e0 : (fun i => subst vs (coords (R := R) (m := 3) 0 i)) = a.val := by
    funext i; exact coords_subst hvs 0 i
  have e1 : (fun i => subst vs (coords (R := R) (m := 3) 1 i)) = b.val := by
    funext i; exact coords_subst hvs 1 i
  have e2 : (fun i => subst vs (coords (R := R) (m := 3) 2 i)) = c.val := by
    funext i; exact coords_subst hvs 2 i
  have eab : (fun i => subst vs (subst2 (coords (R := R) (m := 3) 0) (coords 1) (G.F i))) =
      fun i => subst2 a.val b.val (G.F i) := by
    funext i
    rw [subst_subst2 (noConst_coords 0) (noConst_coords 1) hvs, e0, e1]
  have ebc : (fun i => subst vs (subst2 (coords (R := R) (m := 3) 1) (coords 2) (G.F i))) =
      fun i => subst2 b.val c.val (G.F i) := by
    funext i
    rw [subst_subst2 (noConst_coords 1) (noConst_coords 2) hvs, e1, e2]
  rw [eab, e2, e0, ebc] at h2
  exact h2

instance : Monoid (Pt G τ) where
  mul_assoc := mul_assoc'
  one_mul := one_mul'
  mul_one := mul_one'

lemma mul_comm' (hG : G.IsComm) (a b : Pt G τ) : a * b = b * a := by
  refine Pt.ext (funext fun j => ?_)
  let vs : Fin 2 × ι → MvPowerSeries τ R :=
    fun p => (![a.val, b.val] : Fin 2 → ι → MvPowerSeries τ R) p.1 p.2
  have hvs : ∀ p, constantCoeff (vs p) = 0 := by
    rintro ⟨k, i⟩; fin_cases k
    · exact a.noConst i
    · exact b.noConst i
  have h2 := congrArg (subst vs) (hG j)
  rw [subst_subst2 (noConst_coords 1) (noConst_coords 0) hvs] at h2
  have e0 : (fun i => subst vs (coords (R := R) (m := 2) 0 i)) = a.val := by
    funext i; exact coords_subst hvs 0 i
  have e1 : (fun i => subst vs (coords (R := R) (m := 2) 1 i)) = b.val := by
    funext i; exact coords_subst hvs 1 i
  rw [e0, e1] at h2
  rw [mul_val, mul_val]
  exact h2.symm

end Pt

/-- The monoid `1 + 𝔪` of power series in `τ` with constant term `1`. -/
def onePlusMax (R : Type*) [CommRing R] (τ : Type*) : Submonoid (MvPowerSeries τ R) where
  carrier := {f | constantCoeff f = 1}
  mul_mem' := fun {a b} ha hb => by
    simp only [Set.mem_setOf_eq] at *; rw [map_mul, ha, hb, one_mul]
  one_mem' := by simp

/-- **`Ĝ_m(𝔪) ≃* 1 + 𝔪`.** The points of the multiplicative formal group law with values in the
maximal ideal of `R⟦τ⟧` form the monoid of series with constant term `1`, via `a ↦ 1 + a`. -/
def multiplicativePtEquiv (R : Type*) [CommRing R] (τ : Type*) :
    Pt (multiplicative (R := R)) τ ≃* onePlusMax R τ where
  toFun a := ⟨1 + a.val (), by simp [onePlusMax, a.noConst ()]⟩
  invFun f := ⟨fun _ => (f : MvPowerSeries τ R) - 1, fun _ => by
    have := f.2; simp only [onePlusMax, Submonoid.mem_mk, Subsemigroup.mem_mk, Set.mem_setOf_eq] at this
    simp [this]⟩
  left_inv a := by
    refine Pt.ext (funext fun j => ?_); cases j; simp
  right_inv f := by ext; simp
  map_mul' a b := by
    apply Subtype.ext
    show 1 + subst2 a.val b.val (multiplicativeF ()) = (1 + a.val ()) * (1 + b.val ())
    rw [subst2_multiplicativeF a.noConst b.noConst]; ring

/-- **`Ĝ_m(𝔪) ≃* 1 + 𝔪`, as a statement.** The points of the multiplicative formal group law with
values in the maximal ideal of `R⟦τ⟧` form a monoid isomorphic to the series with constant term `1`,
by `a ↦ 1 + a`. The isomorphism is `multiplicativePtEquiv`. -/
theorem multiplicativePt_iso (R : Type*) [CommRing R] (τ : Type*) :
    ∃ e : Pt (multiplicative (R := R)) τ ≃* onePlusMax R τ,
      ∀ a, (e a : MvPowerSeries τ R) = 1 + a.val () :=
  ⟨multiplicativePtEquiv R τ, fun _ => rfl⟩

/-- **`prop:gm-formal-group-law`**, all items. The points of a formal group law form a monoid,
commutative if the law is; `X + Y + X Y` is a commutative formal group law with
`(1 + X)(1 + Y) = 1 + F(X, Y)`; and `a ↦ 1 + a` identifies its points with the series of constant
term `1`. -/
theorem gm_formal_group_law (R : Type*) [CommRing R] (τ : Type*) :
    (∀ {ι : Type*} [Finite ι] (G : FormalGroupLaw R ι),
      ((∀ (a b : Pt G τ) (j : ι), (a * b).val j = subst2 a.val b.val (G.F j)) ∧
        (1 : Pt G τ).val = 0 ∧ (∀ a b c : Pt G τ, a * b * c = a * (b * c)) ∧
        (∀ a : Pt G τ, 1 * a = a ∧ a * 1 = a)) ∧
      (G.IsComm → ∀ a b : Pt G τ, a * b = b * a)) ∧
    ((multiplicative (R := R)).F () = X (0, ()) + X (1, ()) + X (0, ()) * X (1, ()) ∧
      (multiplicative (R := R)).IsComm ∧
      (1 + X (0, ()) : MvPowerSeries (Fin 2 × Unit) R) * (1 + X (1, ())) =
        1 + (multiplicative (R := R)).F ()) ∧
    ∃ e : Pt (multiplicative (R := R)) τ ≃* onePlusMax R τ,
      ∀ a, (e a : MvPowerSeries τ R) = 1 + a.val () :=
  ⟨fun G => ⟨⟨fun _ _ _ => rfl, rfl, mul_assoc, fun a => ⟨one_mul a, mul_one a⟩⟩, Pt.mul_comm'⟩,
    ⟨rfl, multiplicative_isComm, one_add_mul_one_add ()⟩, multiplicativePt_iso R τ⟩

end

end FormalGroups
