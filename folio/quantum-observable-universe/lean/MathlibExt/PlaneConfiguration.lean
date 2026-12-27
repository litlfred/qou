import MathlibExt.BlochSuslinAndGoncharovB3
import MathlibExt.ConfigurationClass
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Spectrum.Maximal.Basic

/-!
# Configurations of vectors in the plane and the Bloch group

Let `R` be a commutative ring. Consider lists of vectors of `R²` of which any two form a basis. The
cross-ratio of four such vectors is a unit `x` such that `1 - x` is a unit. Its class in the pre-Bloch
group is invariant under `GL₂(R)`, and the five-term relation says that it is a cocycle. If for every finite
set of vectors that are part of a basis there is a vector that forms a basis with each of them, then the
complex of lists is acyclic, and the cocycle gives a homomorphism `H_3(GL₂(R); ℤ) → P(R)`.

* `PlaneConfiguration.HasGeneralPosition`: this condition. It holds for rings with finitely many maximal
  ideals and infinite residue fields.
* `PlaneConfiguration.crossRatio`, `PlaneConfiguration.crossClass_five`: the cross-ratio and the five-term
  relation.
* `PlaneConfiguration.dehnSuslin_crossClass`: the image of the cocycle in `Rˣ ∧ Rˣ` is a coboundary.
* `PlaneConfiguration.blochMap`, `PlaneConfiguration.blochMap_mem`: the homomorphism, with values in the
  Bloch group.

References: A. A. Suslin (1991), *K_3 of a field, and the Bloch group*, Proc. Steklov Inst. Math. 183, 217-239;
J. Dupont and C.-H. Sah (1982), *Scissors congruences II*, J. Pure Appl. Algebra 25, 159-195.
-/

namespace MathlibExt.PlaneConfiguration

open OrderedClique BlochSuslinAndGoncharovB3 Finsupp

variable {R : Type*} [CommRing R]

/-- The determinant of two vectors of `R²`. -/
def area (u v : Fin 2 → R) : R := u 0 * v 1 - u 1 * v 0

/-- `area` as an alternating form. -/
def areaForm : (Fin 2 → R) [⋀^Fin 2]→ₗ[R] R where
  toFun m := area (m 0) (m 1)
  map_update_add' m i x y := by
    fin_cases i <;> simp [area] <;> ring
  map_update_smul' m i c x := by
    fin_cases i <;> simp [area] <;> ring
  map_eq_zero_of_eq' m i j h hij := by
    have h₀ : m 0 = m 1 := by
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | exact h | exact h.symm
    rw [h₀, area]
    ring

theorem area_smul (g : LinearMap.GeneralLinearGroup R (Fin 2 → R)) (u v : Fin 2 → R) :
    area (g • u) (g • v) = LinearMap.det (g : (Fin 2 → R) →ₗ[R] Fin 2 → R) * area u v := by
  let e := Pi.basisFun R (Fin 2)
  have h := areaForm.eq_smul_basis_det e
  have h₁ (m : Fin 2 → Fin 2 → R) : area (m 0) (m 1) = areaForm e * e.det m :=
    congrArg (fun f : (Fin 2 → R) [⋀^Fin 2]→ₗ[R] R => f m) h
  refine (h₁ ![g • u, g • v]).trans ((congrArg (_ * ·) (Eq.trans (congrArg e.det ?_)
    (e.det_comp g.val ![u, v]))).trans ((mul_left_comm _ _ _).trans
      (congrArg (_ * ·) (h₁ ![u, v]).symm)))
  funext i
  fin_cases i <;> rfl

/-- The Plücker relation. -/
theorem area_mul_area (a b c d : Fin 2 → R) :
    area a c * area b d = area a b * area c d + area a d * area b c := by
  simp only [area]; ring

/-- Two vectors that form a basis of `R²`. -/
def IsBasis (u v : Fin 2 → R) : Prop := IsUnit (area u v)

variable (R) in
/-- The vectors that are part of a basis of `R²`. -/
def unimodular : Set (Fin 2 → R) := {u | ∃ v, IsBasis u v}

variable (R) in
/-- The configurations: lists of unimodular vectors of which any two form a basis. -/
def configurations : Set (List (Fin 2 → R)) :=
  {l | (∀ x ∈ l, x ∈ unimodular R) ∧ l.Pairwise IsBasis}

theorem configurations_sublistClosed : SublistClosed (configurations R) := fun h hl =>
  ⟨fun x hx => h.1 x (hl.subset hx), h.2.sublist hl⟩

theorem IsBasis.smul (g : LinearMap.GeneralLinearGroup R (Fin 2 → R)) {u v : Fin 2 → R}
    (h : IsBasis u v) : IsBasis (g • u) (g • v) := by
  rw [IsBasis, area_smul]
  exact (LinearMap.isUnit_det _ g.isUnit).mul h

theorem configurations_smul (g : LinearMap.GeneralLinearGroup R (Fin 2 → R)) :
    ∀ l ∈ configurations R, l.map (g • ·) ∈ configurations R := fun l h =>
  ⟨fun x hx => by
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
    obtain ⟨v, hv⟩ := h.1 y hy
    exact ⟨g • v, hv.smul g⟩, h.2.map _ fun _ _ => IsBasis.smul g⟩

/-- For every finite set of unimodular vectors there is a vector that forms a basis with each of
them. -/
class HasGeneralPosition (R : Type*) [CommRing R] : Prop where
  exists_isBasis {s : Set (Fin 2 → R)} (hf : s.Finite) (hs : ∀ u ∈ s, u ∈ unimodular R) :
    ∃ v ∈ unimodular R, ∀ u ∈ s, IsBasis v u

theorem acyc_configurations [HasGeneralPosition R] (k : Type*) [CommRing k] (n : ℕ) :
    Acyc k (configurations R) n := by
  intro z hz h₀
  obtain ⟨v, hv, h⟩ := HasGeneralPosition.exists_isBasis (s := ⋃ l ∈ z.support, {u | u ∈ l})
    (z.support.finite_toSet.biUnion fun l _ => l.finite_toSet) fun u hu => by
      obtain ⟨l, hl, hu⟩ := Set.mem_iUnion₂.1 hu
      exact (hz hl).1.1 u hu
  have hX : z ∈ supported k k (lev {l | l ∈ configurations R ∧ ∀ u ∈ l, IsBasis v u} n) :=
    fun l hl => ⟨⟨(hz hl).1, fun u hu =>
      h u (Set.mem_iUnion₂.2 ⟨l, hl, hu⟩)⟩, (hz hl).2⟩
  exact exists_cone_lev (T := configurations R) (X := {l | l ∈ configurations R ∧ ∀ u ∈ l, IsBasis v u}) (e := v)
    (fun l hl => ⟨List.forall_mem_cons.2 ⟨hv, hl.1.1⟩, List.pairwise_cons.2 ⟨hl.2, hl.1.2⟩⟩) hX h₀

/-- **Rings with finitely many maximal ideals and infinite residue fields** have general position.
This includes infinite fields and local rings with an infinite residue field. -/
instance [Finite (MaximalSpectrum R)] [∀ m : MaximalSpectrum R, Infinite (R ⧸ m.asIdeal)] :
    HasGeneralPosition R where
  exists_isBasis {s} hf hs := by
    have h (m : MaximalSpectrum R) : ∃ t : R, ∀ u ∈ s, area ![1, t] u ∉ m.asIdeal := by
      have := m.isMaximal
      let _ := Ideal.Quotient.field m.asIdeal
      obtain ⟨t, ht⟩ := (hf.image fun u => Ideal.Quotient.mk m.asIdeal (u 1) / Ideal.Quotient.mk m.asIdeal (u 0)).exists_notMem
      obtain ⟨t, rfl⟩ := Ideal.Quotient.mk_surjective t
      refine ⟨t, fun u hu h => ht ⟨u, hu, ?_⟩⟩
      have h₁ : Ideal.Quotient.mk m.asIdeal (u 1) =
          Ideal.Quotient.mk m.asIdeal t * Ideal.Quotient.mk m.asIdeal (u 0) := by
        have := Ideal.Quotient.eq_zero_iff_mem.2 h
        simp only [area, Matrix.cons_val_zero, Matrix.cons_val_one, one_mul, map_sub, map_mul] at this
        exact sub_eq_zero.1 this
      refine (eq_div_of_mul_eq (fun h₀ => ?_) h₁.symm).symm
      obtain ⟨v, hv⟩ := hs u hu
      refine m.isMaximal.ne_top (Ideal.eq_top_of_isUnit_mem _ (x := area u v) ?_ hv)
      rw [h₀, mul_zero] at h₁
      exact sub_mem (Ideal.mul_mem_right _ _ (Ideal.Quotient.eq_zero_iff_mem.1 h₀))
        (Ideal.mul_mem_right _ _ (Ideal.Quotient.eq_zero_iff_mem.1 h₁))
    choose t ht using h
    obtain ⟨r, hr⟩ := Ideal.exists_forall_sub_mem_ideal
      (I := fun m : MaximalSpectrum R => m.asIdeal) (fun m m' h =>
        have := m.isMaximal
        have := m'.isMaximal
        Ideal.isCoprime_of_isMaximal (fun h' => h (MaximalSpectrum.ext h'))) t
    refine ⟨![1, r], ⟨![0, 1], by simp [IsBasis, area]⟩, fun u hu => ?_⟩
    by_contra h
    obtain ⟨m, hm, h⟩ := exists_max_ideal_of_mem_nonunits h
    refine ht ⟨m, hm⟩ u hu ?_
    have h₁ : area ![1, t ⟨m, hm⟩] u = area ![1, r] u + (r - t ⟨m, hm⟩) * u 0 := by
      simp only [area, Matrix.cons_val_zero, Matrix.cons_val_one]
      ring
    rw [h₁]
    exact add_mem h (Ideal.mul_mem_right _ _ (hr ⟨m, hm⟩))

noncomputable section

/-- The unit `det(u, v)`. -/
def areaUnit {u v : Fin 2 → R} (h : IsBasis u v) : Rˣ := h.unit

theorem coe_areaUnit {u v : Fin 2 → R} (h : IsBasis u v) : (areaUnit h : R) = area u v := rfl

/-- The cross-ratio `(a d)(b c) / (a c)(b d)`, with `1 - (a d)(b c) / (a c)(b d) = (a b)(c d) / (a c)(b d)`. -/
def crossRatio {a b c d : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c) (had : IsBasis a d)
    (hbc : IsBasis b c) (hbd : IsBasis b d) (hcd : IsBasis c d) : AdmissibleUnit R where
  u := areaUnit had * areaUnit hbc / (areaUnit hac * areaUnit hbd)
  oneSub := areaUnit hab * areaUnit hcd / (areaUnit hac * areaUnit hbd)
  val_oneSub := by
    have h := (areaUnit hac * areaUnit hbd).mul_inv
    rw [Units.val_mul, coe_areaUnit, coe_areaUnit, area_mul_area] at h
    rw [div_eq_mul_inv, div_eq_mul_inv, Units.val_mul _ (areaUnit hac * areaUnit hbd)⁻¹,
      Units.val_mul _ (areaUnit hac * areaUnit hbd)⁻¹, Units.val_mul, Units.val_mul, coe_areaUnit,
      coe_areaUnit, coe_areaUnit, coe_areaUnit]
    linear_combination h

/-- Three vectors of which any two form a basis. -/
structure Triple (R : Type*) [CommRing R] where
  (a b c : Fin 2 → R)
  ab : IsBasis a b
  ac : IsBasis a c
  bc : IsBasis b c

/-- Four vectors of which any two form a basis. -/
structure Quadruple (R : Type*) [CommRing R] where
  (a b c d : Fin 2 → R)
  ab : IsBasis a b
  ac : IsBasis a c
  ad : IsBasis a d
  bc : IsBasis b c
  bd : IsBasis b d
  cd : IsBasis c d

/-- The class of the cross-ratio of four vectors in the pre-Bloch group, and `0` for other lists. -/
def crossClass : List (Fin 2 → R) → PreBlochGroup₂ R :=
  Function.extend (fun q : Quadruple R => [q.a, q.b, q.c, q.d])
    (fun q => preBlochClass (crossRatio q.ab q.ac q.ad q.bc q.bd q.cd)) 0

/-- `(a b) ∧ (b c) + (b c) ∧ (a c) + (a c) ∧ (a b)` for three vectors, and `0` for other lists. -/
def triangleClass : List (Fin 2 → R) → ExteriorSquareZ Rˣ :=
  Function.extend (fun q : Triple R => [q.a, q.b, q.c])
    (fun q => wedgeZ (Additive.ofMul (areaUnit q.ab)) (Additive.ofMul (areaUnit q.bc)) +
      wedgeZ (Additive.ofMul (areaUnit q.bc)) (Additive.ofMul (areaUnit q.ac)) +
      wedgeZ (Additive.ofMul (areaUnit q.ac)) (Additive.ofMul (areaUnit q.ab))) 0

theorem crossClass_apply {a b c d : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c)
    (had : IsBasis a d) (hbc : IsBasis b c) (hbd : IsBasis b d) (hcd : IsBasis c d) :
    crossClass [a, b, c, d] = preBlochClass (crossRatio hab hac had hbc hbd hcd) := by
  refine Function.Injective.extend_apply (fun p q h => ?_) _ _
    (⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd⟩ : Quadruple R)
  cases p; cases q; simp_all

theorem triangleClass_apply {a b c : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c)
    (hbc : IsBasis b c) : triangleClass [a, b, c] =
      wedgeZ (Additive.ofMul (areaUnit hab)) (Additive.ofMul (areaUnit hbc)) +
      wedgeZ (Additive.ofMul (areaUnit hbc)) (Additive.ofMul (areaUnit hac)) +
      wedgeZ (Additive.ofMul (areaUnit hac)) (Additive.ofMul (areaUnit hab)) := by
  refine Function.Injective.extend_apply (fun p q h => ?_) _ _ (⟨a, b, c, hab, hac, hbc⟩ : Triple R)
  cases p; cases q; simp_all

theorem val_div_eq_sub {p q r s t u : Rˣ} (h : (t * q * s : R) = p * u * s - r * u * q) :
    ((t / u : Rˣ) : R) = ((p / q : Rˣ) : R) - ((r / s : Rˣ) : R) := by
  have h₁ : ((t / u : Rˣ) : R) * u = t := by rw [← Units.val_mul, div_mul_cancel]
  have h₂ : ((p / q : Rˣ) : R) * q = p := by rw [← Units.val_mul, div_mul_cancel]
  have h₃ : ((r / s : Rˣ) : R) * s = r := by rw [← Units.val_mul, div_mul_cancel]
  refine (u * q * s).isUnit.mul_right_cancel ?_
  rw [Units.val_mul, Units.val_mul]
  linear_combination h + q * s * h₁ - u * s * h₂ + u * q * h₃

/-- The five-term relation for the cross-ratios of five vectors. -/
theorem crossClass_five {a b c d e : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c)
    (had : IsBasis a d) (hae : IsBasis a e) (hbc : IsBasis b c) (hbd : IsBasis b d)
    (hbe : IsBasis b e) (hcd : IsBasis c d) (hce : IsBasis c e) (hde : IsBasis d e) :
    crossClass [a, b, c, d] - crossClass [a, b, c, e] + crossClass [a, b, d, e] -
      crossClass [a, c, d, e] + crossClass [b, c, d, e] = 0 := by
  let p : RogersUnitPair R :=
    { x := (crossRatio hab hac had hbc hbd hcd).u
      y := (crossRatio hab hac hae hbc hbe hce).u
      oneSubX := (crossRatio hab hac had hbc hbd hcd).oneSub
      oneSubY := (crossRatio hab hac hae hbc hbe hce).oneSub
      xSubY := areaUnit hbc * areaUnit hab * areaUnit hde /
        (areaUnit hac * areaUnit hbd * areaUnit hbe)
      val_oneSubX := (crossRatio hab hac had hbc hbd hcd).val_oneSub
      val_oneSubY := (crossRatio hab hac hae hbc hbe hce).val_oneSub
      val_xSubY := by
        refine val_div_eq_sub ?_
        simp only [Units.val_mul, coe_areaUnit]
        linear_combination -area a c * area b c * area a c * area b d * area b e *
          area_mul_area a b d e }
  have h₁ : p.entry₁ = crossRatio hab hac had hbc hbd hcd := rfl
  have h₂ : p.entry₂ = crossRatio hab hac hae hbc hbe hce := rfl
  have h₃ : p.entry₃ = crossRatio hab had hae hbd hbe hde := AdmissibleUnit.ext_u (by
    change _ / _ * (_ / _)⁻¹ = _ / _
    rw [← div_eq_mul_inv, div_div_div_eq, div_eq_div_iff_mul_eq_mul]
    ac_rfl)
  have h₄ : p.entry₄ = crossRatio hac had hae hcd hce hde := AdmissibleUnit.ext_u (by
    change _ / _ * (_ / _) * (_ / _ * (_ / _))⁻¹ = _ / _
    rw [← div_eq_mul_inv, div_mul_div_comm, div_mul_div_comm, div_div_div_eq,
      div_eq_div_iff_mul_eq_mul]
    ac_rfl)
  have h₅ : p.entry₅ = crossRatio hbc hbd hbe hcd hce hde := AdmissibleUnit.ext_u (by
    change _ / _ * (_ / _)⁻¹ = _ / _
    rw [← div_eq_mul_inv, div_div_div_eq, div_eq_div_iff_mul_eq_mul]
    ac_rfl)
  have h : (QuotientAddGroup.mk (fiveTermRel p) : PreBlochGroup₂ R) = 0 :=
    (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure ⟨p, rfl⟩)
  rw [fiveTermRel, h₁, h₂, h₃, h₄, h₅] at h
  rw [crossClass_apply hab hac had hbc hbd hcd, crossClass_apply hab hac hae hbc hbe hce,
    crossClass_apply hab had hae hbd hbe hde, crossClass_apply hac had hae hcd hce hde,
    crossClass_apply hbc hbd hbe hcd hce hde]
  exact h

/-- **The symbol of the cross-ratio is a coboundary**: `[x] ↦ x ∧ (1 - x)` takes the class of the
cross-ratio of four vectors to the alternating sum of `triangleClass`. -/
theorem dehnSuslin_crossClass {a b c d : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c)
    (had : IsBasis a d) (hbc : IsBasis b c) (hbd : IsBasis b d) (hcd : IsBasis c d) :
    dehnSuslin₂ModPreBloch R (crossClass [a, b, c, d]) = triangleClass [b, c, d] -
      triangleClass [a, c, d] + triangleClass [a, b, d] - triangleClass [a, b, c] := by
  rw [crossClass_apply hab hac had hbc hbd hcd, triangleClass_apply hbc hbd hcd,
    triangleClass_apply hac had hcd, triangleClass_apply hab had hbd, triangleClass_apply hab hac hbc]
  have h : dehnSuslin₂ModPreBloch R (preBlochClass (crossRatio hab hac had hbc hbd hcd)) =
      wedgeZ (Additive.ofMul (crossRatio hab hac had hbc hbd hcd).u)
        (Additive.ofMul (crossRatio hab hac had hbc hbd hcd).oneSub) := suslinSymbol_gen₂ _ _
  rw [h]
  simp only [crossRatio, ofMul_div, ofMul_mul]
  generalize Additive.ofMul (areaUnit hab) = x₁
  generalize Additive.ofMul (areaUnit hac) = x₂
  generalize Additive.ofMul (areaUnit had) = x₃
  generalize Additive.ofMul (areaUnit hbc) = x₄
  generalize Additive.ofMul (areaUnit hbd) = x₅
  generalize Additive.ofMul (areaUnit hcd) = x₆
  simp only [map_add, map_sub, AddMonoidHom.add_apply, AddMonoidHom.sub_apply, wedgeZ_self,
    wedgeZ_swap x₁ x₂, wedgeZ_swap x₁ x₃, wedgeZ_swap x₁ x₄, wedgeZ_swap x₁ x₅, wedgeZ_swap x₂ x₃, wedgeZ_swap x₂ x₄, wedgeZ_swap x₂ x₅, wedgeZ_swap x₃ x₅, wedgeZ_swap x₃ x₆, wedgeZ_swap x₄ x₅, wedgeZ_swap x₅ x₆]
  abel

section Invariance

variable (g : LinearMap.GeneralLinearGroup R (Fin 2 → R))

theorem areaUnit_smul {u v : Fin 2 → R} (h : IsBasis u v) :
    areaUnit (h.smul g) = Units.map LinearMap.det g * areaUnit h :=
  Units.ext (area_smul g u v)

theorem crossRatio_smul {a b c d : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c)
    (had : IsBasis a d) (hbc : IsBasis b c) (hbd : IsBasis b d) (hcd : IsBasis c d) :
    crossRatio (hab.smul g) (hac.smul g) (had.smul g) (hbc.smul g) (hbd.smul g) (hcd.smul g) =
      crossRatio hab hac had hbc hbd hcd := AdmissibleUnit.ext_u (by
  change _ / _ = _ / _
  rw [areaUnit_smul g had, areaUnit_smul g hbc, areaUnit_smul g hac, areaUnit_smul g hbd,
    mul_mul_mul_comm, mul_mul_mul_comm _ (areaUnit hac), mul_div_mul_left_eq_div])

theorem triangleClass_smul {a b c : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c)
    (hbc : IsBasis b c) : triangleClass [g • a, g • b, g • c] = triangleClass [a, b, c] := by
  rw [triangleClass_apply (hab.smul g) (hac.smul g) (hbc.smul g), triangleClass_apply hab hac hbc,
    areaUnit_smul g hab, areaUnit_smul g hac, areaUnit_smul g hbc]
  simp only [ofMul_mul]
  generalize Additive.ofMul (areaUnit hab) = x₁
  generalize Additive.ofMul (areaUnit hac) = x₂
  generalize Additive.ofMul (areaUnit hbc) = x₃
  generalize Additive.ofMul _ = y
  simp only [map_add, AddMonoidHom.add_apply, wedgeZ_self, wedgeZ_swap y x₁, wedgeZ_swap y x₂,
    wedgeZ_swap y x₃]
  abel

end Invariance

section Map

variable {R : Type} [CommRing R]

theorem isCocycle_crossClass :
    IsCocycle ℤ (LinearMap.GeneralLinearGroup R (Fin 2 → R)) (configurations R) 3 crossClass where
  smul g l hl := by
    obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, b, c, d, rfl⟩ := List.length_eq_four.1 hl
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, -⟩, ⟨hbc, hbd, -⟩, ⟨hcd, -⟩, -⟩ := h
    change crossClass [g • a, g • b, g • c, g • d] = _
    rw [crossClass_apply (hab.smul g) (hac.smul g) (had.smul g) (hbc.smul g) (hbd.smul g)
      (hcd.smul g), crossRatio_smul, crossClass_apply hab hac had hbc hbd hcd]
  bdry l hl := by
    obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, l, rfl⟩ := List.exists_cons_of_length_eq_add_one hl
    obtain ⟨b, c, d, e, rfl⟩ := List.length_eq_four.1 (Nat.succ_injective hl)
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, hae, -⟩, ⟨hbc, hbd, hbe, -⟩, ⟨hcd, hce, -⟩, ⟨hde, -⟩, -⟩ := h
    rw [← crossClass_five hab hac had hae hbc hbd hbe hcd hce hde]
    simp only [bdryList, map_sub, app_single, linearCombination_single, one_smul, List.cons_append,
      List.nil_append, map_zero]
    abel

variable [HasGeneralPosition R]

/-- **The Bloch map** `H_3(GL₂(R); ℤ) → P(R)`, given by the cross-ratio of four vectors. -/
def blochMap : groupHomology (Rep.trivial ℤ (LinearMap.GeneralLinearGroup R (Fin 2 → R)) ℤ) 3 →+
    PreBlochGroup₂ R :=
  classHom configurations_sublistClosed configurations_smul isCocycle_crossClass
    (fun i _ => acyc_configurations ℤ i) ⟨by simp, List.Pairwise.nil⟩

/-- **The Bloch map takes its values in the Bloch group.** -/
theorem blochMap_mem (x) : blochMap (R := R) x ∈ BlochGroup₂ R := by
  refine map_classMap (n := 2) configurations_sublistClosed configurations_smul
    (dehnSuslin₂ModPreBloch R).toIntLinearMap triangleClass (fun g l hl => ?_) isCocycle_crossClass
    (fun l hl => ?_) (fun i _ => acyc_configurations ℤ i) ⟨by simp, List.Pairwise.nil⟩ x
  · obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, b, c, rfl⟩ := List.length_eq_three.1 hl
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, -⟩, ⟨hbc, -⟩, -⟩ := h
    exact triangleClass_smul g hab hac hbc
  · obtain ⟨⟨-, h⟩, hl⟩ := hl
    obtain ⟨a, b, c, d, rfl⟩ := List.length_eq_four.1 hl
    simp only [List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, -⟩, ⟨hbc, hbd, -⟩, ⟨hcd, -⟩, -⟩ := h
    refine (dehnSuslin_crossClass hab hac had hbc hbd hcd).trans ?_
    simp only [bdryList, map_sub, app_single, linearCombination_single, one_smul, List.cons_append,
      List.nil_append, map_zero]
    abel

end Map

end

end MathlibExt.PlaneConfiguration
