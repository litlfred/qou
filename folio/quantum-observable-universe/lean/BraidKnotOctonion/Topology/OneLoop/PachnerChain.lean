import BraidKnotOctonion.Topology.OneLoop.PachnerZeroTwoFlattening

/-!
# The 1-loop invariant along a chain of moves

A `GluingDatum` consists of a gluing pattern, shape parameters that solve its equations, and the values of a
flattening at the equations. The rows are isotropic, as they are for a triangulation (Neumann and Zagier;
`OneLoop.form_eq_zero`). `HasValue D v` says that the 1-loop invariant of `D` is `v` up to the sign, for some
flattening.

`Step D D'` is one of the following changes:

* `twoThree`, `zeroTwo`: the 2–3 move and the 0–2 move;
* `relabel`: another numbering of the tetrahedra and of the equations;
* `rotate`: another pair of opposite edges with the parameter `z`, in every tetrahedron;
* `row`: one equation replaced by `±` itself times powers of the others, and of `z z' z'' = -1`. This covers
  another choice of the edge that is left out.

`hasValue_iff_of_eqvGen`: two data that are joined by such steps, in either direction, have the same values. The
parameters are units of any commutative ring.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset QOU.Core.OctahedralGluing QOU.Core.OctahedralGluing.Word

variable {A : Type*} [CommRing A]

section Changes

variable {E J : Type*} [Fintype J]

/-- **The parameters `ζ` after a rotation** differ from the old ones by a factor of the tetrahedron. -/
theorem zeta_rotate {s : Fin 3 → Aˣ} (hs : IsShape s) (r q : Fin 3) :
    zeta (fun q => s (q + r)) q = zeta s (q + r) * (zeta s r * s r)⁻¹ := by
  have h2 := shape_two hs
  fin_cases r <;> fin_cases q <;>
    simp only [zeta, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceAdd, Fin.reduceEq,
      if_true, if_false, one_ne_zero, zero_add, add_zero, h2, mul_neg, neg_mul, inv_neg, neg_neg, mul_inv,
      inv_inv, neg_inj] <;>
    apply Additive.ofMul.injective <;> simp only [ofMul_mul, ofMul_inv, ofMul_one] <;> abel

/-- A factor at each coordinate. -/
theorem famDet_mul_coord [DecidableEq J] (C : J → J → A) (μ : J → A) :
    famDet (fun j i => C j i * μ i) = (∏ i, μ i) * famDet C := by
  refine Eq.trans ?_ (((Pi.basisFun A J).toMatrix C).det_mul_column μ)
  change ((Pi.basisFun A J).toMatrix _).det = _
  refine congrArg _ (funext fun i => funext fun j => ?_)
  exact mul_comm _ _

/-- The rows after a rotation. -/
theorem gluingRow_rotate {s : J → Fin 3 → Aˣ} (hs : ∀ j, IsShape (s j)) (r : J → Fin 3) (n : J → Fin 3 → ℤ)
    (j : J) : gluingRow (fun j q => s j (q + r j)) (fun j q => n j (q + r j)) j =
      gluingRow s n j * ((zeta (s j) (r j) * s j (r j))⁻¹ : Aˣ) := by
  rw [gluingRow, gluingRow, sum_mul]
  refine Eq.trans (sum_congr rfl fun q _ => ?_) (Equiv.sum_comp (Equiv.addRight (r j)) _)
  change _ * ((zeta (fun q => s j (q + r j)) q : Aˣ) : A) = _
  rw [zeta_rotate (hs j) (r j) q, Units.val_mul, mul_assoc]
  rfl

theorem prod_zpow_sum {ι : Type*} (S : Finset ι) (u : Aˣ) (f : ι → ℤ) : ∏ i ∈ S, u ^ f i = u ^ ∑ i ∈ S, f i :=
  (map_sum (zmultiplesHom (Additive Aˣ) (.ofMul u)) f S).symm

/-- The product `∏ ζ^f` after a rotation, for a flattening. -/
theorem zetaPow_rotate {s : J → Fin 3 → Aˣ} (hs : ∀ j, IsShape (s j)) (r : J → Fin 3) {f : J → Fin 3 → ℤ}
    (hf : ∀ j, f j 0 + (f j 1 + f j 2) = 1) :
    zetaPow (fun j q => s j (q + r j)) (fun j q => f j (q + r j)) =
      zetaPow s f * ∏ j, (zeta (s j) (r j) * s j (r j))⁻¹ := by
  rw [zetaPow, zetaPow, ← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  rw [← Equiv.prod_comp (Equiv.addRight (r j)) fun q => zeta (s j) q ^ f j q]
  have h1 : ∑ q, f j (q + r j) = 1 := by
    refine (Equiv.sum_comp (Equiv.addRight (r j)) (f j)).trans ?_
    rw [Fin.sum_univ_three, add_assoc, hf j]
  calc _ = ∏ q, zeta (s j) (q + r j) ^ f j (q + r j) * (zeta (s j) (r j) * s j (r j))⁻¹ ^ f j (q + r j) :=
        prod_congr rfl fun q _ => by rw [zeta_rotate (hs j) (r j) q, mul_zpow]
    _ = _ := by rw [prod_mul_distrib, prod_zpow_sum, h1, zpow_one]; rfl

theorem gluingSum_rotate (r : J → Fin 3) (n f : J → Fin 3 → ℤ) :
    gluingSum (fun j q => n j (q + r j)) (fun j q => f j (q + r j)) = gluingSum n f :=
  sum_congr rfl fun j _ => Equiv.sum_comp (Equiv.addRight (r j)) fun q => n j q * f j q

variable [Fintype E]

/-- **One equation replaced by a combination.** -/
def rowChange (N : Option E → J → Fin 3 → ℤ) (ε : ℤˣ) (a : E → ℤ) (b : J → ℤ) : Option E → J → Fin 3 → ℤ
  | none => fun j q => ε * N none j q + ∑ e, a e * N (some e) j q + b j
  | some e => N (some e)

theorem gluingSum_rowChange (N : Option E → J → Fin 3 → ℤ) (ε : ℤˣ) (a : E → ℤ) (b : J → ℤ)
    {f : J → Fin 3 → ℤ} (hf : ∀ j, f j 0 + (f j 1 + f j 2) = 1) :
    gluingSum (rowChange N ε a b none) f =
      ε * gluingSum (N none) f + ∑ e, a e * gluingSum (N (some e)) f + ∑ j, b j := by
  have h1 : ∀ j, ∑ q, rowChange N ε a b none j q * f j q = ε * ∑ q, N none j q * f j q +
      ∑ e, a e * ∑ q, N (some e) j q * f j q + b j := fun j => by
    have hb : b j = ∑ q, b j * f j q := by
      rw [← mul_sum, Fin.sum_univ_three, add_assoc, hf j, mul_one]
    simp only [rowChange, add_mul, sum_add_distrib, ← hb, mul_sum, sum_mul, mul_assoc]
    rw [sum_comm]
  simp only [gluingSum, h1, sum_add_distrib, mul_sum]
  rw [sum_comm (s := (univ : Finset J)) (t := (univ : Finset E))]

theorem gluingRow_rowChange {s : J → Fin 3 → Aˣ} (hs : ∀ j, IsShape (s j)) (N : Option E → J → Fin 3 → ℤ)
    (ε : ℤˣ) (a : E → ℤ) (b : J → ℤ) :
    gluingRow s (rowChange N ε a b none) =
      ((ε : ℤ) : A) • gluingRow s (N none) + ∑ e, (a e : A) • gluingRow s (N (some e)) := by
  funext j
  have h0 := TwoThree.sum_zeta (hs j)
  have h1 : (b j : A) * ∑ q, (zeta (s j) q : A) = 0 := by rw [h0, mul_zero]
  simp only [gluingRow, rowChange, Pi.add_apply, Pi.smul_apply, Finset.sum_apply, smul_eq_mul, Int.cast_add,
    Int.cast_mul, Int.cast_sum, add_mul, sum_add_distrib, sum_mul, mul_assoc]
  rw [← mul_sum univ _ (b j : A), h1, add_zero, sum_comm]
  simp only [mul_sum]

/-- The determinant after a change of one equation. -/
theorem oneLoopDet_rowChange [DecidableEq J] {s : J → Fin 3 → Aˣ} (hs : ∀ j, IsShape (s j))
    (N : Option E → J → Fin 3 → ℤ) (ε : ℤˣ) (a : E → ℤ) (b : J → ℤ) (σ : J ≃ Option E) :
    oneLoopDet s (rowChange N ε a b) σ = ((ε : ℤ) : A) * oneLoopDet s N σ := by
  let D := (Pi.basisFun A J).det
  let C : J → J → A := fun i => gluingRow s (N (σ i))
  let i₀ := σ.symm none
  have hC : C i₀ = gluingRow s (N none) := congrArg (fun o => gluingRow s (N o)) (σ.apply_symm_apply none)
  have h1 : (fun i => gluingRow s (rowChange N ε a b (σ i))) = Function.update C i₀
      (((ε : ℤ) : A) • gluingRow s (N none) + ∑ e, (a e : A) • gluingRow s (N (some e))) := by
    funext i
    by_cases hi : i = i₀
    · subst hi
      rw [Function.update_self, ← gluingRow_rowChange hs, σ.apply_symm_apply]
    · rw [Function.update_of_ne hi]
      have : σ i ≠ none := fun h => hi ((σ.symm_apply_eq.2 h.symm).symm)
      obtain ⟨e, he⟩ := Option.ne_none_iff_exists'.1 this
      change _ = gluingRow s (N (σ i))
      rw [he]
      rfl
  have h2 : ∀ e, D (Function.update C i₀ (gluingRow s (N (some e)))) = 0 := fun e => by
    have hne : σ.symm (some e) ≠ i₀ := fun h => Option.some_ne_none e (σ.symm.injective h)
    refine D.map_eq_zero_of_eq _ (i := i₀) (j := σ.symm (some e)) ?_ hne.symm
    rw [Function.update_self, Function.update_of_ne hne]
    exact (congrArg (fun o => gluingRow s (N o)) (σ.apply_symm_apply (some e))).symm
  change D (fun i => gluingRow s (rowChange N ε a b (σ i))) = _ * D C
  rw [h1, D.map_update_add, D.map_update_smul, ← hC, Function.update_eq_self]
  have h3 : D (Function.update C i₀ (∑ e, (a e : A) • gluingRow s (N (some e)))) = 0 := by
    refine (D.toMultilinearMap.map_update_sum univ i₀ (fun e => (a e : A) • gluingRow s (N (some e))) C).trans
      (sum_eq_zero fun e _ => ?_)
    refine (D.map_update_smul C i₀ (a e : A) _).trans ?_
    rw [h2, smul_zero]
  rw [h3, add_zero, smul_eq_mul]

end Changes

/-- **The conditions on a gluing pattern and its shape parameters.** The rows are isotropic for the form of
Neumann and Zagier, and the parameters solve the equations. -/
structure IsSolution {J E : Type*} [Fintype J] (N : E → J → Fin 3 → ℤ) (s : J → Fin 3 → Aˣ) : Prop where
  shape : ∀ j, IsShape (s j)
  solves : ∀ e, gluingProd s (N e) = 1
  isotropic : ∀ e e', ∑ j, pairing (N e j) (N e' j) = 0

/-- **A gluing pattern with a solution.** -/
structure GluingDatum (A : Type*) [CommRing A] where
  /-- The tetrahedra. -/
  J : Type
  /-- The equations. -/
  E : Type
  [fintype : Fintype J]
  [decEq : DecidableEq J]
  /-- The gluing pattern. -/
  N : E → J → Fin 3 → ℤ
  /-- The value of a flattening at an equation: `2` for an edge and `0` for a curve in the cusp. -/
  c : E → ℤ
  /-- The shape parameters. -/
  s : J → Fin 3 → Aˣ
  /-- There are as many equations as tetrahedra. -/
  σ : J ≃ E
  isSolution : IsSolution N s

attribute [instance] GluingDatum.fintype GluingDatum.decEq

/-- **The 1-loop invariant is `v`, up to the sign**, for some flattening. The factor `1/2` is left out. -/
def IsValue {J E : Type*} [Fintype J] [DecidableEq J] (N : E → J → Fin 3 → ℤ) (c : E → ℤ) (s : J → Fin 3 → Aˣ)
    (σ : J ≃ E) (v : A) : Prop :=
  ∃ f, IsFlat N c f ∧ ∃ ε : ℤˣ, oneLoopDet s N σ = ((ε : ℤ) : A) * v * (zetaPow s f : Aˣ)

/-- The 1-loop invariant of a gluing pattern with a solution. -/
def HasValue (D : GluingDatum A) (v : A) : Prop := IsValue D.N D.c D.s D.σ v

/-- **One change of a gluing pattern with a solution.** -/
inductive Step : GluingDatum A → GluingDatum A → Prop
  | twoThree {K E : Type} [Fintype K] [DecidableEq K] (N : E → K → Fin 3 → ℤ) (m : E → Fin 3 → ℤ)
      (p : E → Fin 2 → Fin 3 → ℤ) (c : E → ℤ) (s : K → Fin 3 → Aˣ) {t : Fin 2 → Fin 3 → Aˣ}
      {w : Fin 3 → Fin 3 → Aˣ} (_ : TwoThree t w) (σ : K ⊕ Fin 2 ≃ E) (τ : K ⊕ Fin 3 ≃ Option E)
      (h₁ : IsSolution (twoPattern N m p) (withShapes s t))
      (h₂ : IsSolution (threePattern N m p) (withShapes s w)) :
      Step ⟨K ⊕ Fin 2, E, twoPattern N m p, c, withShapes s t, σ, h₁⟩
        ⟨K ⊕ Fin 3, Option E, threePattern N m p, fun o => o.elim 2 c, withShapes s w, τ, h₂⟩
  | zeroTwo {K E : Type} [Fintype K] [DecidableEq K] (N : E → K → Fin 3 → ℤ) (P Q : K → Fin 3 → ℤ)
      (x y : Option (Option E) → ℤ) (c : E → ℤ) (s : K → Fin 3 → Aˣ) {w : Fin 2 → Fin 3 → Aˣ} (_ : ZeroTwo w)
      (σ : K ≃ Option E) (τ : K ⊕ Fin 2 ≃ Option (Option (Option E)))
      (h₁ : IsSolution (closedPattern N P Q) s) (h₂ : IsSolution (openPattern N P Q x y) (withShapes s w)) :
      Step ⟨K, Option E, closedPattern N P Q, fun o => o.elim 2 c, s, σ, h₁⟩
        ⟨K ⊕ Fin 2, Option (Option (Option E)), openPattern N P Q x y,
          fun o => o.elim 2 fun o => o.elim 2 fun o => o.elim 2 c, withShapes s w, τ, h₂⟩
  | relabel (D : GluingDatum A) {J E : Type} [Fintype J] [DecidableEq J] (κ : J ≃ D.J) (d : E ≃ D.E)
      (σ : J ≃ E) (h : IsSolution (fun e j => D.N (d e) (κ j)) fun j => D.s (κ j)) :
      Step D ⟨J, E, fun e j => D.N (d e) (κ j), fun e => D.c (d e), fun j => D.s (κ j), σ, h⟩
  | rotate (D : GluingDatum A) (r : D.J → Fin 3)
      (h : IsSolution (fun e j q => D.N e j (q + r j)) fun j q => D.s j (q + r j)) :
      Step D ⟨D.J, D.E, fun e j q => D.N e j (q + r j), D.c, fun j q => D.s j (q + r j), D.σ, h⟩
  | row {J E : Type} [Fintype J] [DecidableEq J] [Fintype E] (N : Option E → J → Fin 3 → ℤ) (c : Option E → ℤ)
      (s : J → Fin 3 → Aˣ) (σ : J ≃ Option E) (ε : ℤˣ) (a : E → ℤ) (b : J → ℤ) (h₁ : IsSolution N s)
      (h₂ : IsSolution (rowChange N ε a b) s) :
      Step ⟨J, Option E, N, c, s, σ, h₁⟩ ⟨J, Option E, rowChange N ε a b,
        fun o => o.elim (ε * c none + ∑ e, a e * c (some e) + ∑ j, b j) fun e => c (some e), s, σ, h₂⟩

theorem sign_mul_self (ε : ℤˣ) : ((ε : ℤ) : A) * ((ε : ℤ) : A) = 1 := by
  rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one]

/-- The value of one side, from the relation between the two determinants. -/
theorem value_transfer {d d' v : A} {z z' : Aˣ} {ε δ : ℤˣ} (h : d' * z = ((ε : ℤ) : A) * d * z')
    (hd : d = ((δ : ℤ) : A) * v * z) : ∃ η : ℤˣ, d' = ((η : ℤ) : A) * v * z' := by
  refine ⟨ε * δ, ?_⟩
  rw [← Units.mul_left_inj z, h, hd]
  push_cast
  ring

/-- The relation between the two determinants, read from right to left. -/
theorem value_symm {d d' : A} {z z' : Aˣ} {ε : ℤˣ} (h : d' * z = ((ε : ℤ) : A) * d * z') :
    d * z' = ((ε : ℤ) : A) * d' * z := by
  linear_combination (-((ε : ℤ) : A)) * h - (d * z' : A) * sign_mul_self (A := A) ε

section Values

variable {J E : Type*} [Fintype J] [DecidableEq J]

theorem isValue_relabel {J' E' : Type*} [Fintype J'] [DecidableEq J'] {N : E → J → Fin 3 → ℤ} {c : E → ℤ}
    {s : J → Fin 3 → Aˣ} {σ : J ≃ E} (κ : J' ≃ J) (d : E' ≃ E) (σ' : J' ≃ E') {v : A} (h : IsValue N c s σ v) :
    IsValue (fun e j => N (d e) (κ j)) (fun e => c (d e)) (fun j => s (κ j)) σ' v := by
  obtain ⟨f, hf, ε, e⟩ := h
  have key : ∃ ε : ℤˣ, oneLoopDet (fun j => s (κ j)) (fun e j => N (d e) (κ j)) σ' =
      ((ε : ℤ) : A) * oneLoopDet s N σ := by
    obtain ⟨ε, e⟩ := exists_oneLoopDet_listing s N σ (κ.symm.trans (σ'.trans d))
    refine ⟨ε, Eq.trans ?_ e⟩
    rw [oneLoopDet, oneLoopDet, ← famDet_equiv κ]
    refine congrArg _ (funext fun i => funext fun j => ?_)
    simp only [Equiv.trans_apply, κ.symm_apply_apply]
    rfl
  have hz : zetaPow (fun j => s (κ j)) (fun j => f (κ j)) = zetaPow s f := by
    rw [zetaPow, zetaPow]
    exact Equiv.prod_comp κ fun j => ∏ q, zeta (s j) q ^ f j q
  obtain ⟨δ, e'⟩ := key
  have hg : ∀ e, gluingSum (fun j => N (d e) (κ j)) (fun j => f (κ j)) = c (d e) := fun e => by
    rw [← hf.sum (d e), gluingSum, gluingSum]
    exact Equiv.sum_comp κ fun j => ∑ q, N (d e) j q * f j q
  refine ⟨fun j => f (κ j), ⟨fun j => hf.tet _, hg⟩, δ * ε, ?_⟩
  rw [e', e, hz]
  push_cast
  ring

theorem isValue_rotate {N : E → J → Fin 3 → ℤ} {c : E → ℤ} {s : J → Fin 3 → Aˣ} {σ : J ≃ E}
    (hs : ∀ j, IsShape (s j)) (r : J → Fin 3) {v : A} :
    IsValue (fun e j q => N e j (q + r j)) c (fun j q => s j (q + r j)) σ v ↔ IsValue N c s σ v := by
  let μ : J → Aˣ := fun j => (zeta (s j) (r j) * s j (r j))⁻¹
  have hd : oneLoopDet (fun j q => s j (q + r j)) (fun e j q => N e j (q + r j)) σ =
      ((∏ j, μ j : Aˣ) : A) * oneLoopDet s N σ := by
    rw [Units.coe_prod, oneLoopDet, oneLoopDet, ← famDet_mul_coord]
    refine congrArg famDet (funext fun i => funext fun j => ?_)
    exact gluingRow_rotate hs r (N (σ i)) j
  have ht : ∀ f : J → Fin 3 → ℤ, ∀ j, f j (0 + r j) + (f j (1 + r j) + f j (2 + r j)) =
      f j 0 + (f j 1 + f j 2) := fun f j => by
    generalize f j = g, r j = k
    fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, Fin.reduceAdd, zero_add,
      add_zero] <;> ring
  constructor
  · rintro ⟨f, hf, ε, e⟩
    let g : J → Fin 3 → ℤ := fun j q => f j (q - r j)
    have hg : (fun j q => g j (q + r j)) = f := funext fun j => funext fun q => by simp [g]
    have hg' : ∀ j, g j 0 + (g j 1 + g j 2) = 1 := fun j => by
      rw [← ht g j, ← hf.tet j, ← hg]
    refine ⟨g, ⟨hg', fun e => ?_⟩, ε, ?_⟩
    · rw [← gluingSum_rotate r, hg]
      exact hf.sum e
    · rw [hd, ← hg, zetaPow_rotate hs r hg', Units.val_mul] at e
      refine (Units.mul_right_inj (∏ j, μ j)).1 (e.trans ?_)
      ring
  · rintro ⟨f, hf, ε, e⟩
    refine ⟨fun j q => f j (q + r j), ⟨fun j => (ht f j).trans (hf.tet j),
      fun e => (gluingSum_rotate r _ f).trans (hf.sum e)⟩, ε, ?_⟩
    rw [hd, e, zetaPow_rotate hs r hf.tet, Units.val_mul]
    ring

theorem isValue_row [Fintype E] {N : Option E → J → Fin 3 → ℤ} {c : Option E → ℤ} {s : J → Fin 3 → Aˣ}
    {σ : J ≃ Option E} (hs : ∀ j, IsShape (s j)) (ε : ℤˣ) (a : E → ℤ) (b : J → ℤ) {v : A} :
    IsValue (rowChange N ε a b)
      (fun o => o.elim (ε * c none + ∑ e, a e * c (some e) + ∑ j, b j) fun e => c (some e)) s σ v ↔
      IsValue N c s σ v := by
  have hd := oneLoopDet_rowChange hs N ε a b σ
  have hε : (ε : ℤ) * ε = 1 := by rw [← Units.val_mul, Int.units_mul_self, Units.val_one]
  constructor
  · rintro ⟨f, hf, δ, e⟩
    have hs : ∀ e, gluingSum (N (some e)) f = c (some e) := fun e => hf.sum (some e)
    refine ⟨f, ⟨hf.tet, ?_⟩, ε * δ, ?_⟩
    · rintro (_ | e)
      · have h1 := (gluingSum_rowChange N ε a b hf.tet).symm.trans (hf.sum none)
        simp only [hs, Option.elim] at h1
        linear_combination (ε : ℤ) * h1 - (gluingSum (N none) f - c none) * hε
      · exact hs e
    · rw [hd] at e
      push_cast
      linear_combination ((ε : ℤ) : A) * e - oneLoopDet s N σ * sign_mul_self (A := A) ε
  · rintro ⟨f, hf, δ, e⟩
    refine ⟨f, ⟨hf.tet, ?_⟩, ε * δ, ?_⟩
    · rintro (_ | e)
      · refine (gluingSum_rowChange N ε a b hf.tet).trans ?_
        rw [hf.sum none, sum_congr rfl fun e _ => by rw [hf.sum (some e)]]
        rfl
      · exact hf.sum (some e)
    · rw [hd, e]
      push_cast
      ring

end Values

/-- **One change keeps the values of the 1-loop invariant.** -/
theorem Step.hasValue_iff {D D' : GluingDatum A} (h : Step D D') (v : A) : HasValue D v ↔ HasValue D' v := by
  cases h with
  | twoThree N m p c s ht σ τ h₁ h₂ =>
    constructor
    · rintro ⟨g, hg, ε, e⟩
      obtain ⟨f, hf, rfl⟩ := exists_merge_eq N m p hg
      obtain ⟨δ, e'⟩ := exists_oneLoop_twoThree N m p ht s hf σ τ
      exact ⟨f, hf, value_transfer e' e⟩
    · rintro ⟨f, hf, ε, e⟩
      obtain ⟨δ, e'⟩ := exists_oneLoop_twoThree N m p ht s hf σ τ
      exact ⟨_, hf.merge, value_transfer (value_symm e') e⟩
  | zeroTwo N P Q x y c s hw σ τ h₁ h₂ =>
    constructor
    · rintro ⟨g, hg, ε, e⟩
      obtain ⟨f, hf, h0, rfl⟩ := exists_extend N P Q x y hg
      obtain ⟨δ, e'⟩ := exists_oneLoop_zeroTwo N P Q x y s hw hf h0 σ τ
      exact ⟨f, hf, value_transfer e' e⟩
    · rintro ⟨f, hf, ε, e⟩
      obtain ⟨g, hg, δ, e'⟩ := exists_oneLoop_zeroTwo_flattening hw h₁.shape (h₂.solves _)
        (h₂.isotropic _ _) (fun _ => h₂.isotropic _ _) hf σ τ
      exact ⟨g, hg, value_transfer (value_symm e') e⟩
  | relabel _ κ d σ h =>
    refine ⟨isValue_relabel κ d σ, fun h => ?_⟩
    have h1 := isValue_relabel κ.symm d.symm D.σ h
    simp only [Equiv.apply_symm_apply] at h1
    exact h1
  | rotate _ r h => exact (isValue_rotate D.isSolution.shape r).symm
  | row N c s σ ε a b h₁ h₂ => exact (isValue_row h₁.shape ε a b).symm

/-- **The 1-loop invariant does not change along a chain of moves**, in either direction. -/
theorem hasValue_iff_of_eqvGen {D D' : GluingDatum A} (h : Relation.EqvGen Step D D') (v : A) :
    HasValue D v ↔ HasValue D' v := by
  induction h with
  | rel _ _ h => exact h.hasValue_iff v
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

end OneLoopTorsion
