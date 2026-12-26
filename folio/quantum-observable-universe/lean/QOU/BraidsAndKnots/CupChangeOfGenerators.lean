import QOU.BraidsAndKnots.CupAlgebraHilbertInstance
import QOU.GrobnerShirshov.QSerreStandard
import Mathlib.FieldTheory.IsAlgClosed.Basic
import UGB.GrobnerShirshov.AlgOps

/-!
# The cup algebra's Hilbert function does not depend on the choice of generators

`hilb E d` is the rank of the degree-`d` piece of `A_E = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)`, defined
on Mathlib's free algebra with no rewriting system and no word order. Two facts:

* `finrank_degPart_eq_hilb`: when the cup has an off-diagonal unit leading term, the rewriting
  system `CupAlgebraHilbertInstance.cupData` computes it.
* `hilb_congr`: an invertible linear change of generators `P` turns the cup of a bilinear form
  `B` into the cup of `B(P ·, P ·)` and leaves the Hilbert function unchanged.
-/

namespace QOU.BraidsAndKnots.CupChangeOfGenerators

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic QOU.GrobnerShirshov.HomogeneousGrading
  QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.BraidsAndKnots.CupAlgebraHilbertInstance Finset

variable {n : ℕ} {k : Type*} [Field k]

/-- The span of the words of length `d`. -/
noncomputable def degW (d : ℕ) : Submodule k (MA (Fin n) k) :=
  Submodule.span k (Set.range fun w : {w : Monomial (Fin n) // w.length = d} => ofW w.val)

/-- The ideal of the cup, as the span of its words-in-context. -/
noncomputable def cupIdeal (E : Fin n → Fin n → k) : Submodule k (MA (Fin n) k) :=
  ctxSpan {cup E}

/-- The degree-`d` piece of `A_E`. -/
noncomputable def piece (E : Fin n → Fin n → k) (d : ℕ) :
    Submodule k (MA (Fin n) k ⧸ cupIdeal E) :=
  (degW d).map (cupIdeal E).mkQ

/-- **The Hilbert function of the cup algebra.** -/
noncomputable def hilb (E : Fin n → Fin n → k) (d : ℕ) : ℕ := Module.finrank k (piece E d)

/-- Rescaling a relation by a unit does not change its two-sided ideal; over any commutative ring. -/
theorem ctxSpan_singleton_smul {R : Type*} [CommRing R] (x : MA (Fin n) R) (c : Rˣ) :
    ctxSpan {(c : R) • x} = ctxSpan ({x} : Set (MA (Fin n) R)) := by
  have key : ∀ (c : R) (y : MA (Fin n) R), ctxSpan {c • y} ≤ ctxSpan ({y} : Set (MA (Fin n) R)) := by
    intro c y
    refine Submodule.span_le.2 ?_
    rintro _ ⟨_, rfl, a, b, rfl⟩
    rw [mul_smul_comm, smul_mul_assoc]
    exact Submodule.smul_mem _ c (Submodule.subset_span ⟨y, rfl, a, b, rfl⟩)
  refine le_antisymm (key c x) ?_
  have := key (↑c⁻¹ : R) ((c : R) • x)
  rwa [smul_smul, Units.inv_mul, one_smul] at this

section Bridge

variable [DecidableEq k] (ord : AdmissibleOrder (Fin n)) (E : Fin n → Fin n → k) (a b : Fin n)
  (u : kˣ) (hu : (u : k) = E a b)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

omit [DecidableEq k] in
include hu in
theorem sysRels_cupData :
    sysRels (cupData ord E a b u hlead).sys = {(↑u⁻¹ : k) • cup E} := by
  ext x
  constructor
  · rintro ⟨r, ⟨p, rfl⟩, rfl⟩
    obtain ⟨⟨x', y'⟩, hp⟩ := p
    have hp' : (x', y') = (a, b) := hp
    obtain ⟨rfl, rfl⟩ := Prod.mk.injEq _ _ _ _ ▸ hp'
    rw [Set.mem_singleton_iff, QuadData.toMA_rule]
    exact relMA_eq ord E x' y' u hu hlead
  · rintro rfl
    refine ⟨_, ⟨⟨(a, b), rfl⟩, rfl⟩, ?_⟩
    rw [QuadData.toMA_rule]
    exact (relMA_eq ord E a b u hu hlead).symm

include hu in
/-- **The rewriting system computes the Hilbert function.** -/
theorem finrank_degPart_eq_hilb (d : ℕ) :
    Module.finrank k (degPart (cupData ord E a b u hlead).sys d) = hilb E d := by
  have hI : (systemIdeal (cupData ord E a b u hlead).sys).map
      (freeAlgEquivMA (G := Fin n) (k := k)).toLinearMap = cupIdeal E := by
    rw [systemIdeal_map, sysRels_cupData ord E a b u hu hlead, cupIdeal,
      ctxSpan_singleton_smul _ u⁻¹]
  let e := Submodule.Quotient.equiv _ _ (freeAlgEquivMA (G := Fin n) (k := k)) hI
  have hmap : (degPart (cupData ord E a b u hlead).sys d).map e.toLinearMap = piece E d := by
    rw [degPart, Submodule.map_span, piece, degW, Submodule.map_span, ← Set.range_comp,
      ← Set.range_comp]
    refine congrArg (Submodule.span k) (congrArg Set.range (funext fun w => ?_))
    show e (Submodule.Quotient.mk (word w.val)) = _
    rw [Submodule.Quotient.equiv_apply]
    show Submodule.Quotient.mk (freeAlgEquivMA (FreeAlg.mk _)) = _
    rw [freeAlgEquivMA_mk, toMA_single]
    rfl
  rw [hilb, ← hmap, LinearEquiv.finrank_map_eq]

end Bridge

section Change

/-- The coordinate vector `e_i`. -/
noncomputable abbrev e (i : Fin n) : Fin n → k := Pi.single i 1

/-- The coefficients `B(e_i, e_j)` of a bilinear form. -/
noncomputable def coef (B : LinearMap.BilinForm k (Fin n → k)) : Fin n → Fin n → k :=
  fun i j => B (e i) (e j)

theorem vec_eq_sum (x : Fin n → k) : x = ∑ i, x i • e i := by
  ext l
  simp [Finset.sum_apply, Pi.single_apply]

theorem map_eq_sum (f : Module.End k (Fin n → k)) (x : Fin n → k) :
    f x = ∑ j, x j • f (e j) := by
  conv_lhs => rw [vec_eq_sum x]
  simp only [map_sum, map_smul]

/-- `B(f e_a, g e_b)` expanded in coordinates. -/
theorem coef_compl (B : LinearMap.BilinForm k (Fin n → k)) (f g : Module.End k (Fin n → k))
    (a b : Fin n) :
    coef (B.compl₁₂ f g) a b = ∑ p : Fin n × Fin n, f (e a) p.1 * g (e b) p.2 * coef B p.1 p.2 := by
  simp only [coef, LinearMap.compl₁₂_apply]
  conv_lhs => rw [vec_eq_sum (f (e a)), vec_eq_sum (g (e b))]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
    smul_eq_mul, Fintype.sum_prod_type, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  (try ring)

/-- The new generator `Σ_j (P e_j)_i x_j`. -/
noncomputable def gen (P : Module.End k (Fin n → k)) (i : Fin n) : MA (Fin n) k :=
  ∑ j, P (e j) i • ofW [j]

/-- **The change of generators** `x_i ↦ Σ_j (P e_j)_i x_j`, as an algebra map of the free algebra. -/
noncomputable def subst (P : Module.End k (Fin n → k)) : MA (Fin n) k →ₐ[k] MA (Fin n) k :=
  MonoidAlgebra.lift k (MA (Fin n) k) (FreeMonoid (Fin n)) (FreeMonoid.lift (gen P))

theorem subst_ofW (P : Module.End k (Fin n → k)) (w : List (Fin n)) :
    subst P (ofW w) = (w.map (gen P)).prod := by
  rw [subst, ofW, MonoidAlgebra.lift_single, one_smul, FreeMonoid.lift_ofList]

theorem subst_ofW_cons (P : Module.End k (Fin n → k)) (i : Fin n) (w : List (Fin n)) :
    subst P (ofW (i :: w)) = gen P i * subst P (ofW w) := by
  rw [subst_ofW, subst_ofW, List.map_cons, List.prod_cons]

theorem subst_gen (P : Module.End k (Fin n → k)) (i : Fin n) : subst P (ofW [i]) = gen P i := by
  rw [subst_ofW]; simp

theorem subst_pair (P : Module.End k (Fin n → k)) (i j : Fin n) :
    subst P (ofW [i, j]) = gen P i * gen P j := by
  rw [subst_ofW]; simp

/-- **The cup transforms by congruence**: the change of generators by `P` sends the cup of `B` to
the cup of `B(P ·, P ·)`. -/
theorem subst_cup (P : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k)) :
    subst P (cup (coef B)) = cup (coef (B.compl₁₂ P P)) := by
  have hpair : ∀ i j, gen P i * gen P j =
      ∑ p : Fin n × Fin n, (P (e p.1) i * P (e p.2) j) • ofW [p.1, p.2] := by
    intro i j
    rw [gen, gen, Finset.sum_mul, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, smul_smul, ← ofW_append]
    rfl
  rw [cup, map_sum]
  simp only [map_smul, subst_pair, hpair, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm, cup]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [← Finset.sum_smul, coef_compl]
  congr 1
  refine Finset.sum_congr rfl fun p _ => ?_
  ring

theorem subst_cupIdeal (P : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k)) :
    cupIdeal (coef B) ≤ (cupIdeal (coef (B.compl₁₂ P P))).comap (subst P).toLinearMap := by
  intro x hx
  rw [Submodule.mem_comap, AlgHom.toLinearMap_apply]
  have hx' : x ∈ Submodule.span k {y | ∃ z ∈ ({cup (coef B)} : Set (MA (Fin n) k)),
      ∃ a b : Monomial (Fin n), y = ofW a * z * ofW b} := hx
  clear hx
  induction hx' using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨z, hz, a, b, rfl⟩ := hy
    rw [Set.mem_singleton_iff] at hz
    subst hz
    rw [map_mul, map_mul, subst_cup]
    have h0 : cup (coef (B.compl₁₂ P P)) ∈ cupIdeal (coef (B.compl₁₂ P P)) :=
      Submodule.subset_span ⟨_, rfl, [], [], by rw [ofW_nil, one_mul, mul_one]⟩
    exact ctxSpan_mul_right _ (ctxSpan_mul_left _ h0 _) _
  | zero => rw [map_zero]; exact zero_mem _
  | add y z _ _ hy hz => rw [map_add]; exact add_mem hy hz
  | smul c y _ hy => rw [map_smul]; exact Submodule.smul_mem _ c hy

theorem ofW_mem_degW (w : List (Fin n)) : (ofW w : MA (Fin n) k) ∈ degW w.length :=
  Submodule.subset_span ⟨⟨w, rfl⟩, rfl⟩

theorem degW_mul {d₁ d₂ : ℕ} {x y : MA (Fin n) k} (hx : x ∈ degW d₁) (hy : y ∈ degW d₂) :
    x * y ∈ degW (d₁ + d₂) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨w₁, rfl⟩, rfl⟩ := hx
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨⟨w₂, rfl⟩, rfl⟩ := hy
      rw [← ofW_append, ← List.length_append]
      exact ofW_mem_degW _
    | zero => simp
    | add y z _ _ hy hz => rw [mul_add]; exact add_mem hy hz
    | smul c y _ hy => rw [mul_smul_comm]; exact Submodule.smul_mem _ c hy
  | zero => simp
  | add x z _ _ hx hz => rw [add_mul]; exact add_mem hx hz
  | smul c x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c hx

theorem gen_mem (P : Module.End k (Fin n → k)) (i : Fin n) : gen P i ∈ degW 1 :=
  Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (ofW_mem_degW [j])

theorem subst_ofW_mem (P : Module.End k (Fin n → k)) (w : List (Fin n)) :
    subst P (ofW w) ∈ degW w.length := by
  induction w with
  | nil => rw [ofW_nil, map_one, ← ofW_nil]; exact ofW_mem_degW []
  | cons i w ih =>
    rw [subst_ofW_cons, List.length_cons, add_comm]
    exact degW_mul (gen_mem P i) ih

theorem subst_degW (P : Module.End k (Fin n → k)) (d : ℕ) :
    (degW d).map (subst P).toLinearMap ≤ (degW d : Submodule k (MA (Fin n) k)) := by
  rw [degW, Submodule.map_span_le]
  rintro _ ⟨⟨w, rfl⟩, rfl⟩
  exact subst_ofW_mem P w

theorem subst_comp (P Q : Module.End k (Fin n → k)) :
    (subst Q).comp (subst P) = subst (P * Q) := by
  refine MonoidAlgebra.algHom_ext' (FreeMonoid.hom_eq fun i => ?_) (Subsingleton.elim _ _)
  change subst Q (subst P (ofW [i])) = subst (P * Q) (ofW [i])
  rw [subst_gen, subst_gen, gen, map_sum, gen]
  simp only [map_smul, subst_gen, gen, Finset.smul_sum, smul_smul, Module.End.mul_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [← Finset.sum_smul, map_eq_sum P (Q (e l)), Finset.sum_apply]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Pi.smul_apply, smul_eq_mul, mul_comm]

theorem subst_one : subst (1 : Module.End k (Fin n → k)) = AlgHom.id k _ := by
  refine MonoidAlgebra.algHom_ext' (FreeMonoid.hom_eq fun i => ?_) (Subsingleton.elim _ _)
  change subst 1 (ofW [i]) = ofW [i]
  rw [subst_gen, gen]
  simp [Pi.single_apply]

instance degW_finite (d : ℕ) : Module.Finite k (degW d : Submodule k (MA (Fin n) k)) := by
  have : Finite {w : Monomial (Fin n) // w.length = d} :=
    inferInstanceAs (Finite (List.Vector (Fin n) d))
  exact Module.Finite.iff_fg.2 (Submodule.fg_span (Set.finite_range _))

instance piece_finite (E : Fin n → Fin n → k) (d : ℕ) : Module.Finite k (piece E d) :=
  Module.Finite.iff_fg.2 (Submodule.FG.map _ (Module.Finite.iff_fg.1 (degW_finite d)))

theorem compl_compl (B : LinearMap.BilinForm k (Fin n → k)) (P Q : Module.End k (Fin n → k)) :
    (B.compl₁₂ P P).compl₁₂ Q Q = B.compl₁₂ (P * Q) (P * Q) := by
  ext x y
  simp [LinearMap.compl₁₂_apply, Module.End.mul_apply]

/-- One direction of the invariance: a change of generators with a right inverse does not lower
the Hilbert function. -/
theorem hilb_le (P Q : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k))
    (hPQ : P * Q = 1) (d : ℕ) :
    hilb (coef B) d ≤ hilb (coef (B.compl₁₂ P P)) d := by
  set B' := B.compl₁₂ P P
  have hE : B'.compl₁₂ Q Q = B := by
    rw [compl_compl, hPQ]
    ext x y
    simp
  let Φ := (cupIdeal (coef B)).mapQ (cupIdeal (coef B')) (subst P).toLinearMap (subst_cupIdeal P B)
  let Ψ := (cupIdeal (coef B')).mapQ (cupIdeal (coef B)) (subst Q).toLinearMap
    (hE ▸ subst_cupIdeal Q B')
  have hΨΦ : ∀ x, Ψ (Φ x) = x := by
    intro x
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      show Submodule.Quotient.mk (subst Q (subst P y)) = Submodule.Quotient.mk y
      rw [← AlgHom.comp_apply, subst_comp, hPQ, subst_one]
      rfl
  have hinj : Function.Injective Φ := fun x y h => by rw [← hΨΦ x, ← hΨΦ y, h]
  have hle : (piece (coef B) d).map Φ ≤ piece (coef B') d := by
    rw [piece, piece, ← Submodule.map_comp, Submodule.mapQ_mkQ, Submodule.map_comp]
    exact Submodule.map_mono (subst_degW P d)
  calc hilb (coef B) d = Module.finrank k ((piece (coef B) d).map Φ) :=
        (Submodule.equivMapOfInjective Φ hinj (piece (coef B) d)).finrank_eq
    _ ≤ hilb (coef B') d := Submodule.finrank_mono hle

/-- **The Hilbert function is invariant under an invertible change of generators.** -/
theorem hilb_congr (P Q : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k))
    (hPQ : P * Q = 1) (d : ℕ) :
    hilb (coef (B.compl₁₂ P P)) d = hilb (coef B) d := by
  refine le_antisymm ?_ (hilb_le P Q B hPQ d)
  have hQP : Q * P = 1 := mul_eq_one_comm.1 hPQ
  have h := hilb_le Q P (B.compl₁₂ P P) hQP d
  rwa [compl_compl, hPQ, show B.compl₁₂ (1 : Module.End k (Fin n → k)) 1 = B by ext; simp] at h

/-- Left separation survives an invertible change of generators. -/
theorem separatingLeft_compl (P Q : Module.End k (Fin n → k)) (B : LinearMap.BilinForm k (Fin n → k))
    (hPQ : P * Q = 1) (hB : B.SeparatingLeft) : (B.compl₁₂ P P).SeparatingLeft := by
  have hQP : Q * P = 1 := mul_eq_one_comm.1 hPQ
  intro x hx
  have hPx : P x = 0 := hB _ fun z => by
    have := hx (Q z)
    rwa [LinearMap.compl₁₂_apply, ← Module.End.mul_apply, hPQ, Module.End.one_apply] at this
  have := congrArg Q hPx
  rwa [← Module.End.mul_apply, hQP, Module.End.one_apply, map_zero] at this

end Change

section Normalise

variable {m : ℕ}

theorem e_ne_zero (i : Fin n) : (e i : Fin n → k) ≠ 0 := fun h => by
  simpa using congrFun h i

theorem exists_row_ne (B : LinearMap.BilinForm k (Fin (m + 2) → k)) (hB : B.SeparatingLeft) :
    ∃ j, coef B 0 j ≠ 0 := by
  by_contra h
  push_neg at h
  refine e_ne_zero (k := k) (0 : Fin (m + 2)) (hB _ fun y => ?_)
  rw [vec_eq_sum y, map_sum]
  exact Finset.sum_eq_zero fun j _ => by rw [map_smul, smul_eq_mul, ← coef, h j, mul_zero]

/-- The relabelling of generators by a permutation: `v ↦ v ∘ σ`. -/
noncomputable def perm (σ : Equiv.Perm (Fin (m + 2))) : Module.End k (Fin (m + 2) → k) :=
  LinearMap.funLeft k k σ

theorem perm_e (σ : Equiv.Perm (Fin (m + 2))) (a : Fin (m + 2)) :
    perm (k := k) σ (e a) = e (σ.symm a) := by
  ext x
  simp only [perm, LinearMap.funLeft_apply, Pi.single_apply, Equiv.eq_symm_apply]

theorem perm_congr (σ : Equiv.Perm (Fin (m + 2))) (B : LinearMap.BilinForm k (Fin (m + 2) → k))
    (a b : Fin (m + 2)) :
    coef (B.compl₁₂ (perm σ) (perm σ)) a b = coef B (σ.symm a) (σ.symm b) := by
  simp only [coef, LinearMap.compl₁₂_apply, perm_e]

theorem perm_swap_mul (i j : Fin (m + 2)) :
    perm (k := k) (Equiv.swap i j) * perm (Equiv.swap i j) = 1 := by
  refine LinearMap.ext fun v => funext fun x => ?_
  rw [Module.End.mul_apply, Module.End.one_apply]
  simp only [perm, LinearMap.funLeft_apply]
  rw [Equiv.swap_apply_self]

/-- The shear `x₀ ↦ x₀ + t x₁`: on vectors, `v ↦ v + t v₀ e₁`. -/
noncomputable def shear (t : k) : Module.End k (Fin (m + 2) → k) :=
  1 + t • (LinearMap.proj (R := k) (φ := fun _ : Fin (m + 2) => k) 0).smulRight (e 1)

theorem shear_apply (t : k) (v : Fin (m + 2) → k) :
    shear t v = v + (t * v 0) • e 1 := by
  simp [shear, LinearMap.smulRight_apply, LinearMap.proj_apply, smul_smul]

theorem shear_mul_shear (t : k) : shear (m := m) t * shear (-t) = 1 := by
  have h10 : (e (1 : Fin (m + 2)) : Fin (m + 2) → k) 0 = 0 := by
    simp
  refine LinearMap.ext fun v => funext fun x => ?_
  simp only [Module.End.mul_apply, shear_apply, Pi.add_apply, Pi.smul_apply, h10, smul_eq_mul,
    Module.End.one_apply, mul_zero, add_zero]
  ring

theorem shear_congr_zero (t : k) (B : LinearMap.BilinForm k (Fin (m + 2) → k)) :
    coef (B.compl₁₂ (shear t) (shear t)) 0 0 =
      coef B 0 0 + t * (coef B 0 1 + coef B 1 0) + t ^ 2 * coef B 1 1 := by
  have h10 : (e (1 : Fin (m + 2)) : Fin (m + 2) → k) 0 = 0 := by simp
  simp only [coef, LinearMap.compl₁₂_apply, shear_apply, Pi.single_eq_same, mul_one, map_add,
    map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
  ring

/-- With `E₀₀ = 0`, a transposition of generators makes `E₀₁ ≠ 0`. -/
theorem step_offdiag (B : LinearMap.BilinForm k (Fin (m + 2) → k)) (hB : B.SeparatingLeft)
    (h00 : coef B 0 0 = 0) :
    ∃ B' : LinearMap.BilinForm k (Fin (m + 2) → k),
      (∀ d, hilb (coef B') d = hilb (coef B) d) ∧ coef B' 0 0 = 0 ∧ coef B' 0 1 ≠ 0 := by
  obtain ⟨j, hj⟩ := exists_row_ne B hB
  have hj0 : j ≠ 0 := by rintro rfl; exact hj h00
  have h01 : (0 : Fin (m + 2)) ≠ 1 := by simp
  have hσ0 : (Equiv.swap (1 : Fin (m + 2)) j).symm 0 = 0 := by
    rw [Equiv.symm_swap]; exact Equiv.swap_apply_of_ne_of_ne h01 hj0.symm
  refine ⟨B.compl₁₂ (perm (Equiv.swap 1 j)) (perm (Equiv.swap 1 j)),
    fun d => hilb_congr _ _ B (perm_swap_mul 1 j) d, ?_, ?_⟩
  · rw [perm_congr, hσ0, h00]
  · rw [perm_congr, hσ0, Equiv.symm_swap, Equiv.swap_apply_left]; exact hj

/-- **Normal form over an algebraically closed field.** Every left-separating `B` is congruent,
by an invertible change of generators, to one with `B(e₀, e₀) = 0` and `B(e₀, e₁) ≠ 0`. The step
that needs the field to be algebraically closed is an isotropic vector `e₀ + t e₁`. -/
theorem exists_normal [IsAlgClosed k] (B : LinearMap.BilinForm k (Fin (m + 2) → k))
    (hB : B.SeparatingLeft) :
    ∃ B' : LinearMap.BilinForm k (Fin (m + 2) → k),
      (∀ d, hilb (coef B') d = hilb (coef B) d) ∧ coef B' 0 0 = 0 ∧ coef B' 0 1 ≠ 0 := by
  by_cases h00 : coef B 0 0 = 0
  · exact step_offdiag B hB h00
  by_cases h11 : coef B 1 1 = 0
  · have hP := perm_swap_mul (k := k) (0 : Fin (m + 2)) 1
    have hE1 : coef (B.compl₁₂ (perm (Equiv.swap (0 : Fin (m + 2)) 1))
        (perm (Equiv.swap 0 1))) 0 0 = 0 := by
      rw [perm_congr, Equiv.symm_swap, Equiv.swap_apply_left]; exact h11
    obtain ⟨B', hd, h0, h1'⟩ := step_offdiag _ (separatingLeft_compl _ _ B hP hB) hE1
    exact ⟨B', fun d => (hd d).trans (hilb_congr _ _ B hP d), h0, h1'⟩
  · open Polynomial in
    have hdeg : (C (coef B 1 1) * X ^ 2 + C (coef B 0 1 + coef B 1 0) * X +
        C (coef B 0 0)).degree = 2 := degree_quadratic h11
    obtain ⟨t, ht⟩ := IsAlgClosed.exists_root
      (Polynomial.C (coef B 1 1) * Polynomial.X ^ 2 +
        Polynomial.C (coef B 0 1 + coef B 1 0) * Polynomial.X + Polynomial.C (coef B 0 0))
      (by rw [hdeg]; norm_num)
    have ht' : coef B 0 0 + t * (coef B 0 1 + coef B 1 0) + t ^ 2 * coef B 1 1 = 0 := by
      simp only [Polynomial.IsRoot, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_pow, Polynomial.eval_X] at ht
      linear_combination ht
    have hP := shear_mul_shear (m := m) t
    have hE1 : coef (B.compl₁₂ (shear t) (shear t)) 0 0 = 0 := by
      rw [shear_congr_zero]; exact ht'
    obtain ⟨B', hd, h0, h1'⟩ := step_offdiag _ (separatingLeft_compl _ _ B hP hB) hE1
    exact ⟨B', fun d => (hd d).trans (hilb_congr _ _ B hP d), h0, h1'⟩

/-- **Zhang's Hilbert series, over an algebraically closed field.** For every nondegenerate
(left-separating) bilinear form `B` on `kⁿ`, `n ≥ 2`, the cup algebra
`A_B = k⟨x₁,…,xₙ⟩ / (Σ B(e_i, e_j) x_i x_j)` has graded ranks satisfying the recursion of
`1/(1 − n t + t²)` (Zhang 1998, Thm 0.1; Dubois-Violette–Launer). -/
theorem cupHilbert_hilb [IsAlgClosed k] [DecidableEq k]
    (B : LinearMap.BilinForm k (Fin (m + 2) → k)) (hB : B.SeparatingLeft) :
    CupHilbert ((m + 2 : ℕ) : ℤ) (fun d => (hilb (coef B) d : ℤ)) := by
  obtain ⟨B', hd, h0, h1⟩ := exists_normal B hB
  let rank : Fin (m + 2) → ℕ := fun i => m + 2 - i.val
  have hinj : Function.Injective rank := fun a b h => by
    have := a.isLt; have := b.isLt
    exact Fin.ext (by simp only [rank] at h; omega)
  let ord := mkDegLexOrder rank hinj
  let u := Units.mk0 (coef B' 0 1) h1
  have hlead : ∀ i j, coef B' i j ≠ 0 → (i, j) ≠ (0, 1) → ord.lt [i, j] [0, 1] := by
    intro i j hij hne
    right
    refine ⟨rfl, ?_⟩
    by_cases hi : i = 0
    · subst hi
      have hj0 : j.val ≠ 0 := fun h => hij (by rw [show j = 0 from Fin.ext h]; exact h0)
      have hj1 : j.val ≠ 1 := fun h => hne (by rw [show j = 1 from Fin.ext (by simp [h])])
      have := j.isLt
      refine List.Lex.cons (List.Lex.rel ?_)
      simp only [rank, Fin.val_one]
      omega
    · have hi0 : i.val ≠ 0 := fun h => hi (Fin.ext h)
      have := i.isLt
      refine List.Lex.rel ?_
      simp only [rank, Fin.val_zero]
      omega
  have key := cupHilbert ord (coef B') 0 1 u hlead (by simp)
  have heq : (fun d => (hilb (coef B) d : ℤ)) =
      fun d => (Module.finrank k (degPart (cupData ord (coef B') 0 1 u hlead).sys d) : ℤ) :=
    funext fun d => by rw [finrank_degPart_eq_hilb ord (coef B') 0 1 u rfl hlead, hd]
  rw [heq]
  exact key

end Normalise

end QOU.BraidsAndKnots.CupChangeOfGenerators
