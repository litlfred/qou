import QOU.BraidsAndKnots.CupAlgebraHilbertInstance
import QOU.GrobnerShirshov.QSerreStandard

/-!
# Changing the generators of a cup algebra, over a commutative ring

For a bilinear form `B` on `Rⁿ` the cup is `Σ B(e_i, e_j) x_i x_j` in the free algebra
`R⟨x₁,…,xₙ⟩`. A linear map `P : Rⁿ → Rⁿ` acts on generators by `x_i ↦ Σ_j (P e_j)_i x_j`
(`subst`), and this sends the cup of `B` to the cup of `B(P ·, P ·)` (`subst_cup`), hence the
two-sided ideal of one cup into the other (`subst_cupIdeal`), preserving word length
(`subst_degW`) and composing contravariantly (`subst_comp`). The permutations (`perm`) and the
shear `x₀ ↦ x₀ + t x₁` (`shear`) are the invertible changes used to reach a normal form.

Everything here holds over any commutative ring `R`; the Hilbert-function consequences, which need
ranks, are in `CupChangeOfGenerators`.
-/

namespace QOU.BraidsAndKnots.CupCongruence

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic MathlibExt.GrobnerShirshov.HomogeneousGrading
  QOU.BraidsAndKnots.CupAlgebraHilbertInstance Finset

variable {n : ℕ} {R : Type*} [CommRing R]


/-- The span of the words of length `d`. -/
noncomputable def degW (d : ℕ) : Submodule R (MA (Fin n) R) :=
  Submodule.span R (Set.range fun w : {w : Monomial (Fin n) // w.length = d} => ofW w.val)

/-- The ideal of the cup, as the span of its words-in-context. -/
noncomputable def cupIdeal (E : Fin n → Fin n → R) : Submodule R (MA (Fin n) R) :=
  ctxSpan {cup E}

/-- The coordinate vector `e_i`. -/
noncomputable abbrev e (i : Fin n) : Fin n → R := Pi.single i 1

/-- The coefficients `B(e_i, e_j)` of a bilinear form. -/
noncomputable def coef (B : LinearMap.BilinForm R (Fin n → R)) : Fin n → Fin n → R :=
  fun i j => B (e i) (e j)

theorem vec_eq_sum (x : Fin n → R) : x = ∑ i, x i • e i := by
  ext l
  simp [Finset.sum_apply, Pi.single_apply]

theorem map_eq_sum (f : Module.End R (Fin n → R)) (x : Fin n → R) :
    f x = ∑ j, x j • f (e j) := by
  conv_lhs => rw [vec_eq_sum x]
  simp only [map_sum, map_smul]

/-- `B(f e_a, g e_b)` expanded in coordinates. -/
theorem coef_compl (B : LinearMap.BilinForm R (Fin n → R)) (f g : Module.End R (Fin n → R))
    (a b : Fin n) :
    coef (B.compl₁₂ f g) a b = ∑ p : Fin n × Fin n, f (e a) p.1 * g (e b) p.2 * coef B p.1 p.2 := by
  simp only [coef, LinearMap.compl₁₂_apply]
  conv_lhs => rw [vec_eq_sum (f (e a)), vec_eq_sum (g (e b))]
  simp only [map_sum, map_smul, LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply,
    smul_eq_mul, Fintype.sum_prod_type, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

/-- The new generator `Σ_j (P e_j)_i x_j`. -/
noncomputable def gen (P : Module.End R (Fin n → R)) (i : Fin n) : MA (Fin n) R :=
  ∑ j, P (e j) i • ofW [j]

/-- **The change of generators** `x_i ↦ Σ_j (P e_j)_i x_j`, as an algebra map of the free algebra. -/
noncomputable def subst (P : Module.End R (Fin n → R)) : MA (Fin n) R →ₐ[R] MA (Fin n) R :=
  MonoidAlgebra.lift R (MA (Fin n) R) (FreeMonoid (Fin n)) (FreeMonoid.lift (gen P))

theorem subst_ofW (P : Module.End R (Fin n → R)) (w : List (Fin n)) :
    subst P (ofW w) = (w.map (gen P)).prod := by
  rw [subst, ofW, MonoidAlgebra.lift_single, one_smul, FreeMonoid.lift_ofList]

theorem subst_ofW_cons (P : Module.End R (Fin n → R)) (i : Fin n) (w : List (Fin n)) :
    subst P (ofW (i :: w)) = gen P i * subst P (ofW w) := by
  rw [subst_ofW, subst_ofW, List.map_cons, List.prod_cons]

theorem subst_gen (P : Module.End R (Fin n → R)) (i : Fin n) : subst P (ofW [i]) = gen P i := by
  rw [subst_ofW]; simp

theorem subst_pair (P : Module.End R (Fin n → R)) (i j : Fin n) :
    subst P (ofW [i, j]) = gen P i * gen P j := by
  rw [subst_ofW]; simp

/-- **The cup transforms by congruence**: the change of generators by `P` sends the cup of `B` to
the cup of `B(P ·, P ·)`. -/
theorem subst_cup (P : Module.End R (Fin n → R)) (B : LinearMap.BilinForm R (Fin n → R)) :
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

theorem subst_cupIdeal (P : Module.End R (Fin n → R)) (B : LinearMap.BilinForm R (Fin n → R)) :
    cupIdeal (coef B) ≤ (cupIdeal (coef (B.compl₁₂ P P))).comap (subst P).toLinearMap := by
  intro x hx
  rw [Submodule.mem_comap, AlgHom.toLinearMap_apply]
  have hx' : x ∈ Submodule.span R {y | ∃ z ∈ ({cup (coef B)} : Set (MA (Fin n) R)),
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

theorem ofW_mem_degW (w : List (Fin n)) : (ofW w : MA (Fin n) R) ∈ degW w.length :=
  Submodule.subset_span ⟨⟨w, rfl⟩, rfl⟩

theorem degW_mul {d₁ d₂ : ℕ} {x y : MA (Fin n) R} (hx : x ∈ degW d₁) (hy : y ∈ degW d₂) :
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

theorem gen_mem (P : Module.End R (Fin n → R)) (i : Fin n) : gen P i ∈ degW 1 :=
  Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (ofW_mem_degW [j])

theorem subst_ofW_mem (P : Module.End R (Fin n → R)) (w : List (Fin n)) :
    subst P (ofW w) ∈ degW w.length := by
  induction w with
  | nil => rw [ofW_nil, map_one, ← ofW_nil]; exact ofW_mem_degW []
  | cons i w ih =>
    rw [subst_ofW_cons, List.length_cons, add_comm]
    exact degW_mul (gen_mem P i) ih

theorem subst_degW (P : Module.End R (Fin n → R)) (d : ℕ) :
    (degW d).map (subst P).toLinearMap ≤ (degW d : Submodule R (MA (Fin n) R)) := by
  rw [degW, Submodule.map_span_le]
  rintro _ ⟨⟨w, rfl⟩, rfl⟩
  exact subst_ofW_mem P w

theorem subst_comp (P Q : Module.End R (Fin n → R)) :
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

theorem subst_one : subst (1 : Module.End R (Fin n → R)) = AlgHom.id R _ := by
  refine MonoidAlgebra.algHom_ext' (FreeMonoid.hom_eq fun i => ?_) (Subsingleton.elim _ _)
  change subst 1 (ofW [i]) = ofW [i]
  rw [subst_gen, gen]
  simp [Pi.single_apply]

theorem compl_compl (B : LinearMap.BilinForm R (Fin n → R)) (P Q : Module.End R (Fin n → R)) :
    (B.compl₁₂ P P).compl₁₂ Q Q = B.compl₁₂ (P * Q) (P * Q) := by
  ext x y
  simp [LinearMap.compl₁₂_apply, Module.End.mul_apply]

/-- Left separation survives an invertible change of generators. -/
theorem separatingLeft_compl (P Q : Module.End R (Fin n → R)) (B : LinearMap.BilinForm R (Fin n → R))
    (hPQ : P * Q = 1) (hQP : Q * P = 1) (hB : B.SeparatingLeft) :
    (B.compl₁₂ P P).SeparatingLeft := by
  intro x hx
  have hPx : P x = 0 := hB _ fun z => by
    have := hx (Q z)
    rwa [LinearMap.compl₁₂_apply, ← Module.End.mul_apply, hPQ, Module.End.one_apply] at this
  have := congrArg Q hPx
  rwa [← Module.End.mul_apply, hQP, Module.End.one_apply, map_zero] at this


section Normalise

variable {m : ℕ}

theorem e_ne_zero [Nontrivial R] (i : Fin n) : (e i : Fin n → R) ≠ 0 := fun h => by
  simpa using congrFun h i

theorem exists_row_ne [Nontrivial R] (B : LinearMap.BilinForm R (Fin (m + 2) → R)) (hB : B.SeparatingLeft) :
    ∃ j, coef B 0 j ≠ 0 := by
  by_contra h
  push_neg at h
  refine e_ne_zero (R := R) (0 : Fin (m + 2)) (hB _ fun y => ?_)
  rw [vec_eq_sum y, map_sum]
  exact Finset.sum_eq_zero fun j _ => by rw [map_smul, smul_eq_mul, ← coef, h j, mul_zero]

/-- The relabelling of generators by a permutation: `v ↦ v ∘ σ`. -/
noncomputable def perm (σ : Equiv.Perm (Fin (m + 2))) : Module.End R (Fin (m + 2) → R) :=
  LinearMap.funLeft R R σ

theorem perm_e (σ : Equiv.Perm (Fin (m + 2))) (a : Fin (m + 2)) :
    perm (R := R) σ (e a) = e (σ.symm a) := by
  ext x
  simp only [perm, LinearMap.funLeft_apply, Pi.single_apply, Equiv.eq_symm_apply]

theorem perm_congr (σ : Equiv.Perm (Fin (m + 2))) (B : LinearMap.BilinForm R (Fin (m + 2) → R))
    (a b : Fin (m + 2)) :
    coef (B.compl₁₂ (perm σ) (perm σ)) a b = coef B (σ.symm a) (σ.symm b) := by
  simp only [coef, LinearMap.compl₁₂_apply, perm_e]

theorem perm_swap_mul (i j : Fin (m + 2)) :
    perm (R := R) (Equiv.swap i j) * perm (Equiv.swap i j) = 1 := by
  refine LinearMap.ext fun v => funext fun x => ?_
  rw [Module.End.mul_apply, Module.End.one_apply]
  simp only [perm, LinearMap.funLeft_apply]
  rw [Equiv.swap_apply_self]

/-- The shear `x₀ ↦ x₀ + t x₁`: on vectors, `v ↦ v + t v₀ e₁`. -/
noncomputable def shear (t : R) : Module.End R (Fin (m + 2) → R) :=
  1 + t • (LinearMap.proj (R := R) (φ := fun _ : Fin (m + 2) => R) 0).smulRight (e 1)

theorem shear_apply (t : R) (v : Fin (m + 2) → R) :
    shear t v = v + (t * v 0) • e 1 := by
  simp [shear, LinearMap.smulRight_apply, LinearMap.proj_apply, smul_smul]

theorem shear_mul_shear (t : R) : shear (m := m) t * shear (-t) = 1 := by
  have h10 : (e (1 : Fin (m + 2)) : Fin (m + 2) → R) 0 = 0 := by
    simp
  refine LinearMap.ext fun v => funext fun x => ?_
  simp only [Module.End.mul_apply, shear_apply, Pi.add_apply, Pi.smul_apply, h10, smul_eq_mul,
    Module.End.one_apply, mul_zero, add_zero]
  ring

theorem shear_congr_zero (t : R) (B : LinearMap.BilinForm R (Fin (m + 2) → R)) :
    coef (B.compl₁₂ (shear t) (shear t)) 0 0 =
      coef B 0 0 + t * (coef B 0 1 + coef B 1 0) + t ^ 2 * coef B 1 1 := by
  have h10 : (e (1 : Fin (m + 2)) : Fin (m + 2) → R) 0 = 0 := by simp
  simp only [coef, LinearMap.compl₁₂_apply, shear_apply, Pi.single_eq_same, mul_one, map_add,
    map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
  ring

end Normalise

end QOU.BraidsAndKnots.CupCongruence
