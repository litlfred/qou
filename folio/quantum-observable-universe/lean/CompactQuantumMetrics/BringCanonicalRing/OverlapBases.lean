import CompactQuantumMetrics.BringCanonicalRing.CanonicalForms
import Mathlib.Algebra.Polynomial.Laurent

set_option autoImplicit false

/-!
# Dual bases on the overlap of two charts of Bring's curve

Let `B = Overlap k` be the ring of functions where `x₃` and `x₄` are both invertible, and
`u = x₃/x₄`. `residue` is the coefficient of `u⁻¹ x₀² x₁` of a function, which is the residue of the
differential `b η`. The products `uᵉ x₀ⁱ x₁ʲ` (`xfam`) and the family `yfam` span `B`
(`span_xfam`, `span_yfam`) and are dual for the residue of the product (`residue_dual`), over every
commutative ring `k`. `res₃_bas` and `res₃_dbas` say how they transform between the charts.
-/

namespace QOU.BringCanonicalRing

open LaurentPolynomial KaehlerDifferential MathlibExt.SymmetricDifferentials

/-! ### The overlap in the splitting algebra -/

section Residue

variable (k : Type*) [CommRing k]

/-- The splitting algebra over the Laurent polynomials in `u = x₃/x₄`. -/
abbrev LTower : Type _ := Step₂ (A := k[T;T⁻¹]) (T 1) 1

/-- The Laurent polynomials in the splitting algebra. -/
noncomputable def lt : k[T;T⁻¹] →+* LTower k := (ι₂ _ _).comp (ι₁ _ _)

theorem isPoint_lt : IsPoint (ι₂ (A := k[T;T⁻¹]) (T 1) 1 (r₀ _ _)) (r₁ _ _)
    (-(ι₂ (A := k[T;T⁻¹]) (T 1) 1 (r₀ _ _) + r₁ _ _ + lt k (T 1) + 1)) (lt k (T 1)) := by
  have hq := r₁_rel (A := k[T;T⁻¹]) (T 1) 1
  have hc := congrArg (ι₂ _ _) (r₀_rel (A := k[T;T⁻¹]) (T 1) 1)
  simp only [map_add, map_mul, map_pow, map_one, map_zero] at hq hc
  change _ + (_ + (lt k (T 1) + 1)) * _ + (_ + (lt k (T 1) + 1) * _ +
    (lt k (T 1) ^ 2 + lt k (T 1) * 1 + 1 ^ 2)) = 0 at hq
  change _ + (lt k (T 1) + 1) * _ + (lt k (T 1) ^ 2 + lt k (T 1) * 1 + 1 ^ 2) * _ +
    (lt k (T 1) ^ 3 + lt k (T 1) ^ 2 * 1 + lt k (T 1) * 1 ^ 2 + 1 ^ 3) = 0 at hc
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination -hq
  · linear_combination hc - (ι₂ (A := k[T;T⁻¹]) (T 1) 1 (r₀ _ _) + lt k (T 1) + 1) * hq

/-- The chart `x₄ = 1` in the splitting algebra. -/
noncomputable def chartLT : Chart k →ₐ[k] LTower k :=
  chartLift ![ι₂ _ _ (r₀ _ _), r₁ _ _,
    -(ι₂ (A := k[T;T⁻¹]) (T 1) 1 (r₀ _ _) + r₁ _ _ + lt k (T 1) + 1), lt k (T 1)] (isPoint_lt k)

theorem lt_mul (m n : ℤ) : lt k (T m) * lt k (T n) = lt k (T (m + n)) := by
  rw [T_add, map_mul]

theorem lt_zero : lt k (T 0) = 1 := by rw [T_zero, map_one]

/-- The overlap in the splitting algebra. -/
noncomputable def ovLT : Overlap k →ₐ[k] LTower k :=
  IsLocalization.liftAlgHom (M := Submonoid.powers (cx k 3)) (f := chartLT k) (by
    rintro ⟨_, n, rfl⟩
    change IsUnit (chartLT k (cx k 3 ^ n))
    rw [map_pow]
    refine IsUnit.pow n (isUnit_iff_exists_inv.2 ⟨lt k (T (-1)), ?_⟩)
    have e : chartLT k (cx k 3) = lt k (T 1) := chartLift_cx _ _ 3
    rw [e, lt_mul]; exact lt_zero k)

theorem ovLT_res₄ (a : Chart k) : ovLT k (res₄ k a) = chartLT k a := IsLocalization.lift_eq _ _

/-- The unit `u = x₃/x₄` of the overlap. -/
noncomputable def uu : (Overlap k)ˣ := ⟨res₄ k (cx k 3), inv₃ k, mul_inv₃, by
  rw [mul_comm]; exact mul_inv₃⟩

theorem ovLT_uu (n : ℤ) : ovLT k ((uu k ^ n : (Overlap k)ˣ) : Overlap k) = lt k (T n) := by
  have h1 : ovLT k (uu k : Overlap k) = lt k (T 1) :=
    (ovLT_res₄ k _).trans (chartLift_cx _ _ 3)
  have hp : ∀ n : ℕ, ovLT k ((uu k ^ n : (Overlap k)ˣ) : Overlap k) = lt k (T n) := fun n => by
    rw [Units.val_pow_eq_pow_val, map_pow, h1, ← map_pow, T_pow, mul_one]
  rcases n with n | n
  · exact_mod_cast hp n
  · have h2 : ovLT k ((uu k ^ (Int.negSucc n) : (Overlap k)ˣ) : Overlap k) *
        lt k (T ((n + 1 : ℕ) : ℤ)) = 1 := by
      rw [← hp, ← map_mul, ← Units.val_mul, zpow_negSucc, inv_mul_cancel, Units.val_one, map_one]
    have h3 : lt k (T ((n + 1 : ℕ) : ℤ)) * lt k (T (Int.negSucc n)) = 1 := by
      rw [lt_mul, Int.negSucc_eq]; push_cast; rw [add_neg_cancel]; exact lt_zero k
    linear_combination lt k (T (Int.negSucc n)) * h2 -
      ovLT k ((uu k ^ (Int.negSucc n) : (Overlap k)ˣ) : Overlap k) * h3

/-- The coefficient of `x₀² x₁`, a Laurent polynomial in `u`. -/
noncomputable def ovTop : Overlap k →+ k[T;T⁻¹] :=
  ((top₁ _ _).comp (top₂ _ _)).comp (ovLT k).toRingHom.toAddMonoidHom

theorem ovTop_apply (b : Overlap k) : ovTop k b = top₁ _ _ (top₂ _ _ (ovLT k b)) := rfl

/-- **The residue** of `b η`: the coefficient of `u⁻¹ x₀² x₁` in `b`. -/
noncomputable def residue : Overlap k →ₗ[k] k where
  toFun b := (ovTop k b).coeff (-1)
  map_add' a b := by rw [map_add]; rfl
  map_smul' c b := by
    have : ovTop k (c • b) = C c * ovTop k b := by
      rw [ovTop_apply, map_smul, ovTop_apply]
      refine Eq.trans ?_ ((perfectForm_top (A := k[T;T⁻¹]) (T 1) 1).map_mul' _ _)
      refine congrArg (fun z => top₁ _ _ (top₂ _ _ z)) ?_
      rw [Algebra.smul_def]; rfl
    rw [this, ← smul_eq_C_mul]; rfl

/-! ### Two dual bases -/

/-- The products `x₀ⁱ x₁ʲ`. -/
noncomputable def bas (b : Fin 3 × Fin 2) : Chart k := cx k 0 ^ (b.1 : ℕ) * cx k 1 ^ (b.2 : ℕ)

/-- The first factor of the dual basis. -/
noncomputable def dual₀ {B : Type*} [CommRing B] (x u : B) : Fin 3 → B :=
  ![x ^ 2 + (u + 1) * x + (u ^ 2 + u + 1), x + (u + 1), 1]

/-- The second factor of the dual basis. -/
noncomputable def dual₁ {B : Type*} [CommRing B] (x y u : B) : Fin 2 → B := ![y + (x + (u + 1)), 1]

/-- The basis dual to the products `x₀ⁱ x₁ʲ`. -/
noncomputable def dbas (b : Fin 3 × Fin 2) : Chart k :=
  dual₀ (cx k 0) (cx k 3) b.1 * dual₁ (cx k 0) (cx k 1) (cx k 3) b.2

theorem top₁_dual (i i' : Fin 3) : top₁ (A := k[T;T⁻¹]) (T 1) 1
    (r₀ _ _ ^ (i : ℕ) * dual₀ (r₀ _ _) (ι₁ _ _ (T 1)) i') = if i = i' then 1 else 0 := by
  have hc := r₀_rel (A := k[T;T⁻¹]) (T 1) 1
  have key : ∀ (z : Step₁ (A := k[T;T⁻¹]) (T 1) 1) (a₀ a₁ a₂ : k[T;T⁻¹]),
      z = ι₁ _ _ a₀ + ι₁ _ _ a₁ * r₀ _ _ + ι₁ _ _ a₂ * r₀ _ _ ^ 2 → top₁ _ _ z = a₂ :=
    fun z a₀ a₁ a₂ h => h ▸ top₁_eq _ _ _ _ _
  simp only [map_add, map_pow, map_one, mul_one, one_pow] at hc
  fin_cases i <;> fin_cases i' <;> simp only [dual₀, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    Matrix.cons_val, pow_zero, pow_one, one_mul, mul_one]
  · refine key _ (T 1 ^ 2 + T 1 + 1) (T 1 + 1) 1 ?_
    simp only [map_add, map_pow, map_one]; ring
  · refine key _ (T 1 + 1) 1 0 ?_
    simp only [map_add, map_one, map_zero]; ring
  · refine key _ 1 0 0 ?_
    simp only [map_one, map_zero]; ring
  · refine key _ (-(T 1 ^ 3 + T 1 ^ 2 + T 1 + 1)) 0 0 ?_
    simp only [map_neg, map_add, map_pow, map_one, map_zero]; linear_combination hc
  · refine key _ 0 (T 1 + 1) 1 ?_
    simp only [map_add, map_one, map_zero]; ring
  · refine key _ 0 1 0 ?_
    simp only [map_one, map_zero]; ring
  · refine key _ 0 (-(T 1 ^ 3 + T 1 ^ 2 + T 1 + 1)) 0 ?_
    simp only [map_neg, map_add, map_pow, map_one, map_zero]
    linear_combination r₀ (A := k[T;T⁻¹]) (T 1) 1 * hc
  · refine key _ (-(T 1 ^ 3 + T 1 ^ 2 + T 1 + 1)) (-(T 1 ^ 2 + T 1 + 1)) 0 ?_
    simp only [map_neg, map_add, map_pow, map_one, map_zero]; linear_combination hc
  · refine key _ 0 0 1 ?_
    simp only [map_one, map_zero]; ring

theorem top₂_dual (j j' : Fin 2) : top₂ (A := k[T;T⁻¹]) (T 1) 1
    (r₁ _ _ ^ (j : ℕ) * dual₁ (ι₂ _ _ (r₀ _ _)) (r₁ _ _) (lt k (T 1)) j') =
      if j = j' then 1 else 0 := by
  have hq := r₁_rel (A := k[T;T⁻¹]) (T 1) 1
  have key : ∀ (z : LTower k) (a₀ a₁ : Step₁ (A := k[T;T⁻¹]) (T 1) 1),
      z = ι₂ _ _ a₀ + ι₂ _ _ a₁ * r₁ _ _ → top₂ _ _ z = a₁ :=
    fun z a₀ a₁ h => h ▸ top₂_eq _ _ _ _
  have e : ι₂ (A := k[T;T⁻¹]) (T 1) 1 (ι₁ _ _ (T 1)) = lt k (T 1) := rfl
  simp only [map_add, map_mul, map_pow, map_one, e] at hq
  fin_cases j <;> fin_cases j' <;> simp only [dual₁, Fin.zero_eta, Fin.mk_one,
    Matrix.cons_val, pow_zero, pow_one, one_mul, mul_one]
  · refine key _ (r₀ _ _ + ι₁ _ _ (T 1) + 1) 1 ?_
    simp only [map_add, map_one, e]; ring
  · refine key _ 1 0 ?_
    simp only [map_one, map_zero]; ring
  · refine key _ (-(r₀ _ _ ^ 2 + (ι₁ _ _ (T 1) + 1) * r₀ _ _ +
      (ι₁ _ _ (T 1) ^ 2 + ι₁ _ _ (T 1) + 1))) 0 ?_
    simp only [map_neg, map_add, map_mul, map_pow, map_one, map_zero, e]; linear_combination hq
  · refine key _ 0 1 ?_
    simp only [map_one, map_zero]; ring

/-- The indices: a product `x₀ⁱ x₁ʲ` and an exponent of `u`. -/
abbrev Idx : Type := (Fin 3 × Fin 2) × ℤ

/-- The first basis of the overlap. -/
noncomputable def xfam (i : Idx) : Overlap k := ((uu k ^ i.2 : (Overlap k)ˣ) : Overlap k) *
  res₄ k (bas k i.1)

/-- The dual basis of the overlap. -/
noncomputable def yfam (i : Idx) : Overlap k := ((uu k ^ (-1 - i.2) : (Overlap k)ˣ) : Overlap k) *
  res₄ k (dbas k i.1)

theorem ovLT_bas (b : Fin 3 × Fin 2) : ovLT k (res₄ k (bas k b)) =
    ι₂ _ _ (r₀ _ _ ^ (b.1 : ℕ)) * r₁ _ _ ^ (b.2 : ℕ) := by
  have h0 : chartLT k (cx k 0) = ι₂ _ _ (r₀ _ _) := chartLift_cx _ _ 0
  have h1 : chartLT k (cx k 1) = r₁ _ _ := chartLift_cx _ _ 1
  rw [ovLT_res₄, bas, map_mul, map_pow, map_pow, h0, h1, map_pow]

theorem ovLT_dbas (b : Fin 3 × Fin 2) : ovLT k (res₄ k (dbas k b)) =
    ι₂ _ _ (dual₀ (r₀ _ _) (ι₁ _ _ (T 1)) b.1) *
      dual₁ (ι₂ _ _ (r₀ _ _)) (r₁ _ _) (lt k (T 1)) b.2 := by
  have h0 : chartLT k (cx k 0) = ι₂ _ _ (r₀ _ _) := chartLift_cx _ _ 0
  have h1 : chartLT k (cx k 1) = r₁ _ _ := chartLift_cx _ _ 1
  have h3 : chartLT k (cx k 3) = lt k (T 1) := chartLift_cx _ _ 3
  have e : ι₂ (A := k[T;T⁻¹]) (T 1) 1 (ι₁ _ _ (T 1)) = lt k (T 1) := rfl
  obtain ⟨i, j⟩ := b
  rw [ovLT_res₄, dbas, map_mul]
  congr 1
  · fin_cases i <;> simp [dual₀, h0, h3, e]
  · fin_cases j <;> simp [dual₁, h0, h1, h3]

/-- The two families are dual for the residue of the product. -/
theorem residue_dual (i j : Idx) : residue k (xfam k i * yfam k j) = if i = j then 1 else 0 := by
  obtain ⟨⟨a, b⟩, e⟩ := i
  obtain ⟨⟨a', b'⟩, e'⟩ := j
  have h : ovLT k (xfam k ((a, b), e) * yfam k ((a', b'), e')) =
      ι₂ _ _ (ι₁ _ _ (T (e + (-1 - e'))) *
        (r₀ _ _ ^ (a : ℕ) * dual₀ (r₀ _ _) (ι₁ _ _ (T 1)) a')) *
        (r₁ _ _ ^ (b : ℕ) * dual₁ (ι₂ _ _ (r₀ _ _)) (r₁ _ _) (lt k (T 1)) b') := by
    simp only [xfam, yfam, map_mul, ovLT_uu, ovLT_bas, ovLT_dbas, T_add]
    have e1 : ∀ n, ι₂ (A := k[T;T⁻¹]) (T 1) 1 (ι₁ _ _ (T n)) = lt k (T n) := fun _ => rfl
    simp only [e1]
    ring
  have h2 : ovTop k (xfam k ((a, b), e) * yfam k ((a', b'), e')) =
      if b = b' then (if a = a' then T (e + (-1 - e')) else 0) else 0 := by
    rw [ovTop_apply, h, (perfectForm_top₂ (A := k[T;T⁻¹]) (T 1) 1).map_mul', top₂_dual]
    split_ifs with h1 h2
    · rw [mul_one, (perfectForm_top₁ (A := k[T;T⁻¹]) (T 1) 1).map_mul', top₁_dual, if_pos h2,
        mul_one]
    · rw [mul_one, (perfectForm_top₁ (A := k[T;T⁻¹]) (T 1) 1).map_mul', top₁_dual, if_neg h2,
        mul_zero]
    · rw [mul_zero, map_zero]
  change (ovTop k _).coeff (-1) = _
  rw [h2]
  by_cases h1 : b = b'
  · by_cases h3 : a = a'
    · rw [if_pos h1, if_pos h3, T_apply]
      by_cases h4 : e = e'
      · rw [if_pos (by omega), if_pos (by rw [h1, h3, h4])]
      · rw [if_neg (by omega), if_neg (fun h => h4 (congrArg Prod.snd h))]
    · rw [if_pos h1, if_neg h3, if_neg (fun h => h3 (congrArg (fun z => z.1.1) h))]; rfl
  · rw [if_neg h1, if_neg (fun h => h1 (congrArg (fun z => z.1.2) h))]; rfl

end Residue

/-! ### The two bases span -/

section Span

variable (k : Type*) [CommRing k]

/-- The products `uᵖ x₀ⁱ x₁ʲ` span the chart. -/
theorem span_bas : Submodule.span k
    (Set.range fun i : (Fin 3 × Fin 2) × ℕ => cx k 3 ^ i.2 * bas k i.1) = ⊤ := by
  rw [eq_top_iff]
  intro f _
  let e : BringRing k →ₐ[k] Chart k :=
    ((Polynomial.aeval (1 : Chart k)).restrictScalars k).comp (chart₄ k)
  have he : ∀ i, e (coord k i) = ![cx k 0, cx k 1, cx k 2, cx k 3, 1] i := fun i => by
    change Polynomial.aeval (1 : Chart k) (chart₄ k (coord k i)) = _
    rw [chart₄_coord]
    fin_cases i <;> simp
  obtain ⟨n, a, ha⟩ := exists_clear (chart₄ k) (coord k 4) (chart₄_coord k 4)
    ![coord k 0, coord k 1, coord k 2, coord k 3]
    (by intro i; fin_cases i <;> exact chart₄_coord k _) (Polynomial.C f)
  have hf : f = e a := by
    change f = Polynomial.aeval (1 : Chart k) (chart₄ k a)
    rw [ha]; simp
  have hp : ∀ p : Param k, e (param k p) ∈
      Submodule.span k (Set.range fun n : ℕ => cx k 3 ^ n) := by
    intro p
    induction p using MvPolynomial.induction_on with
    | C c =>
      have : e (param k (MvPolynomial.C c)) = c • cx k 3 ^ 0 := by
        rw [pow_zero, ← Algebra.algebraMap_eq_smul_one]
        exact (e.comp (param k)).commutes c
      rw [this]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩)
    | add p q hp hq => rw [map_add, map_add]; exact add_mem hp hq
    | mul_X p i hp =>
      rw [map_mul, map_mul]
      have hu : e (param k (MvPolynomial.X i)) = ![cx k 3, 1] i := by
        fin_cases i
        · exact (congrArg e (param_zero k)).trans (he 3)
        · exact (congrArg e (param_one k)).trans (he 4)
      rw [hu]
      generalize e (param k p) = z at hp ⊢
      fin_cases i
      · change _ * cx k 3 ∈ _
        induction hp using Submodule.span_induction with
        | mem x hx =>
          obtain ⟨n, rfl⟩ := hx
          exact Submodule.subset_span ⟨n + 1, pow_succ _ _⟩
        | zero => rw [zero_mul]; exact zero_mem _
        | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
        | smul c x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx
      · change _ * 1 ∈ _
        rwa [mul_one]
  obtain ⟨c, hc⟩ := exists_expansion a
  rw [hf, hc]
  simp only [map_sum]
  refine Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ => ?_
  have hb : e (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) = bas k (i, j) := by
    rw [map_mul, map_pow, map_pow, he, he]; rfl
  rw [map_mul, hb]
  have := hp (c i j)
  generalize e (param k (c i j)) = z at this ⊢
  induction this using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨n, rfl⟩ := hx
    exact Submodule.subset_span ⟨((i, j), n), rfl⟩
  | zero => rw [zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
  | smul c x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx

/-- The dual products span the chart. -/
theorem span_dbas : Submodule.span k
    (Set.range fun i : (Fin 3 × Fin 2) × ℕ => cx k 3 ^ i.2 * dbas k i.1) = ⊤ := by
  set S := Submodule.span k
    (Set.range fun i : (Fin 3 × Fin 2) × ℕ => cx k 3 ^ i.2 * dbas k i.1) with hS
  have hu : ∀ x ∈ S, cx k 3 * x ∈ S := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨b, n⟩, rfl⟩ := hx
      refine Submodule.subset_span ⟨(b, n + 1), ?_⟩
      change cx k 3 ^ (n + 1) * dbas k b = cx k 3 * (cx k 3 ^ n * dbas k b)
      ring
    | zero => rw [mul_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
    | smul c x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hx
  have hd : ∀ b, dbas k b ∈ S := fun b =>
    Submodule.subset_span ⟨(b, 0), by change _ ^ 0 * _ = _; rw [pow_zero, one_mul]⟩
  have hun : ∀ n x, x ∈ S → cx k 3 ^ n * x ∈ S := by
    intro n
    induction n with
    | zero => intro x hx; rwa [pow_zero, one_mul]
    | succ n ih => intro x hx; rw [pow_succ, mul_assoc]; exact ih _ (hu x hx)
  have d00 : dbas k (0, 0) = (cx k 0 ^ 2 + (cx k 3 + 1) * cx k 0 + (cx k 3 ^ 2 + cx k 3 + 1)) *
    (cx k 1 + (cx k 0 + (cx k 3 + 1))) := rfl
  have d01 : dbas k (0, 1) = (cx k 0 ^ 2 + (cx k 3 + 1) * cx k 0 + (cx k 3 ^ 2 + cx k 3 + 1)) *
    1 := rfl
  have d10 : dbas k (1, 0) = (cx k 0 + (cx k 3 + 1)) * (cx k 1 + (cx k 0 + (cx k 3 + 1))) := rfl
  have d11 : dbas k (1, 1) = (cx k 0 + (cx k 3 + 1)) * 1 := rfl
  have d20 : dbas k (2, 0) = 1 * (cx k 1 + (cx k 0 + (cx k 3 + 1))) := rfl
  have d21 : dbas k (2, 1) = 1 * 1 := rfl
  have hc := (isPoint_cx k).cub
  have u1 := fun x hx => hun 1 x hx
  have u2 := fun x hx => hun 2 x hx
  have u3 := fun x hx => hun 3 x hx
  have hb : ∀ b, bas k b ∈ S := by
    rintro ⟨i, j⟩
    fin_cases i <;> fin_cases j
    · have : bas k (0, 0) = dbas k (2, 1) := by rw [d21, bas]; simp
      exact this ▸ hd _
    · have : bas k (0, 1) = dbas k (2, 0) - dbas k (1, 1) := by rw [d20, d11, bas]; simp
      exact this ▸ sub_mem (hd _) (hd _)
    · have : bas k (1, 0) = dbas k (1, 1) - cx k 3 ^ 1 * dbas k (2, 1) - dbas k (2, 1) := by
        rw [d21, d11]; change cx k 0 ^ 1 * cx k 1 ^ 0 = _; ring
      exact this ▸ sub_mem (sub_mem (hd _) (u1 _ (hd _))) (hd _)
    · have : bas k (1, 1) = dbas k (1, 0) - cx k 3 ^ 1 * dbas k (2, 0) - dbas k (2, 0) -
          dbas k (0, 1) + cx k 3 ^ 2 * dbas k (2, 1) + cx k 3 ^ 1 * dbas k (2, 1) +
          dbas k (2, 1) := by
        rw [d21, d01, d20, d10]; change cx k 0 ^ 1 * cx k 1 ^ 1 = _; ring
      exact this ▸ add_mem (add_mem (add_mem (sub_mem (sub_mem (sub_mem (hd _) (u1 _ (hd _)))
        (hd _)) (hd _)) (u2 _ (hd _))) (u1 _ (hd _))) (hd _)
    · have : bas k (2, 0) = dbas k (0, 1) - cx k 3 ^ 1 * dbas k (1, 1) - dbas k (1, 1) +
          cx k 3 ^ 1 * dbas k (2, 1) := by
        rw [d21, d01, d11]; change cx k 0 ^ 2 * cx k 1 ^ 0 = _; ring
      exact this ▸ add_mem (sub_mem (sub_mem (hd _) (u1 _ (hd _))) (hd _)) (u1 _ (hd _))
    · have : bas k (2, 1) = dbas k (0, 0) - cx k 3 ^ 1 * dbas k (1, 0) - dbas k (1, 0) +
          cx k 3 ^ 1 * dbas k (2, 0) + (cx k 3 ^ 2 * dbas k (1, 1) + cx k 3 ^ 1 * dbas k (1, 1) +
          dbas k (1, 1)) - (cx k 3 ^ 2 * dbas k (2, 1) + cx k 3 ^ 1 * dbas k (2, 1)) := by
        rw [d21, d00, d10, d20, d11]; change cx k 0 ^ 2 * cx k 1 ^ 1 = _
        linear_combination -hc
      exact this ▸ sub_mem (add_mem (add_mem (sub_mem (sub_mem (hd _) (u1 _ (hd _))) (hd _))
        (u1 _ (hd _))) (add_mem (add_mem (u2 _ (hd _)) (u1 _ (hd _))) (hd _)))
        (add_mem (u2 _ (hd _)) (u1 _ (hd _)))
  rw [eq_top_iff, ← span_bas, Submodule.span_le]
  rintro _ ⟨⟨b, n⟩, rfl⟩
  exact hun n _ (hb b)

/-- The weight of a product. -/
def wt (b : Fin 3 × Fin 2) : ℤ := (b.1 : ℕ) + (b.2 : ℕ)

theorem val_zpow_add (m n : ℤ) : ((uu k ^ (m + n) : (Overlap k)ˣ) : Overlap k) =
    ((uu k ^ m : (Overlap k)ˣ) : Overlap k) * ((uu k ^ n : (Overlap k)ˣ) : Overlap k) := by
  rw [zpow_add, Units.val_mul]

theorem val_uu_pow (n : ℕ) : ((uu k ^ (n : ℤ) : (Overlap k)ˣ) : Overlap k) =
    res₄ k (cx k 3) ^ n := by
  rw [zpow_natCast, Units.val_pow_eq_pow_val]; rfl

theorem val_uu_neg (n : ℕ) : ((uu k ^ (-n : ℤ) : (Overlap k)ˣ) : Overlap k) = inv₃ k ^ n := by
  rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]; rfl

theorem res₃_bas (b : Fin 3 × Fin 2) (p : ℕ) : res₃ k (cx k 3 ^ p * bas k b) =
    ((uu k ^ (-p - wt b) : (Overlap k)ˣ) : Overlap k) * res₄ k (bas k b) := by
  have r0 : res₃ k (cx k 0) = res₄ k (cx k 0) * inv₃ k := res₃_cx k 0
  have r1 : res₃ k (cx k 1) = res₄ k (cx k 1) * inv₃ k := res₃_cx k 1
  have r3 : res₃ k (cx k 3) = inv₃ k := res₃_cx k 3
  have e : (-p - wt b : ℤ) = -((p + b.1 + b.2 : ℕ) : ℤ) := by unfold wt; push_cast; ring
  rw [e, val_uu_neg, bas]
  simp only [map_mul, map_pow, r0, r1, r3]
  ring

theorem res₃_dbas (b : Fin 3 × Fin 2) (p : ℕ) : res₃ k (cx k 3 ^ p * dbas k b) =
    ((uu k ^ (-p - (3 - wt b)) : (Overlap k)ˣ) : Overlap k) * res₄ k (dbas k b) := by
  have r0 : res₃ k (cx k 0) = res₄ k (cx k 0) * inv₃ k := res₃_cx k 0
  have r1 : res₃ k (cx k 1) = res₄ k (cx k 1) * inv₃ k := res₃_cx k 1
  have r3 : res₃ k (cx k 3) = inv₃ k := res₃_cx k 3
  have hu : res₄ k (cx k 3) * inv₃ k = 1 := mul_inv₃
  obtain ⟨i, j⟩ := b
  have e : (-p - (3 - wt (i, j)) : ℤ) = -((p + (2 - i) + (1 - j) : ℕ) : ℤ) := by
    have h : wt (i, j) = (i : ℕ) + (j : ℕ) := rfl
    rw [h]; omega
  have h0 : res₃ k (dual₀ (cx k 0) (cx k 3) i) =
      inv₃ k ^ (2 - i : ℕ) * res₄ k (dual₀ (cx k 0) (cx k 3) i) := by
    fin_cases i
    · change res₃ k (cx k 0 ^ 2 + (cx k 3 + 1) * cx k 0 + (cx k 3 ^ 2 + cx k 3 + 1)) =
        inv₃ k ^ 2 * res₄ k (cx k 0 ^ 2 + (cx k 3 + 1) * cx k 0 + (cx k 3 ^ 2 + cx k 3 + 1))
      simp only [map_mul, map_pow, map_add, map_one, r0, r3]
      linear_combination -(res₄ k (cx k 0) * inv₃ k + res₄ k (cx k 3) * inv₃ k + 1 +
        inv₃ k) * hu
    · change res₃ k (cx k 0 + (cx k 3 + 1)) = inv₃ k ^ 1 * res₄ k (cx k 0 + (cx k 3 + 1))
      simp only [map_add, map_one, r0, r3]
      linear_combination -hu
    · change res₃ k 1 = inv₃ k ^ 0 * res₄ k 1
      simp
  have h1 : res₃ k (dual₁ (cx k 0) (cx k 1) (cx k 3) j) =
      inv₃ k ^ (1 - j : ℕ) * res₄ k (dual₁ (cx k 0) (cx k 1) (cx k 3) j) := by
    fin_cases j
    · change res₃ k (cx k 1 + (cx k 0 + (cx k 3 + 1))) =
        inv₃ k ^ 1 * res₄ k (cx k 1 + (cx k 0 + (cx k 3 + 1)))
      simp only [map_add, map_one, r0, r1, r3]
      linear_combination -hu
    · change res₃ k 1 = inv₃ k ^ 0 * res₄ k 1
      simp
  rw [e, val_uu_neg, dbas]
  simp only [map_mul, map_pow, h0, h1, r3]
  ring

/-- A family that spans the chart spans its image under a linear map. -/
theorem range_eq_span {J : Type*} {g : J → Chart k} (hg : Submodule.span k (Set.range g) = ⊤)
    (L : Chart k →ₗ[k] Overlap k) {I : Type*} {y : I → Overlap k} {P : Set I}
    (h1 : ∀ j, ∃ i ∈ P, y i = L (g j)) (h2 : ∀ i ∈ P, ∃ j, y i = L (g j)) :
    LinearMap.range L = Submodule.span k (y '' P) := by
  rw [LinearMap.range_eq_map, ← hg, Submodule.map_span]
  congr 1
  ext z
  constructor
  · rintro ⟨_, ⟨j, rfl⟩, rfl⟩
    obtain ⟨i, hi, e⟩ := h1 j
    exact ⟨i, hi, e⟩
  · rintro ⟨i, hi, rfl⟩
    obtain ⟨j, e⟩ := h2 i hi
    exact ⟨_, ⟨j, rfl⟩, e.symm⟩

/-- Clearing denominators on the overlap. -/
theorem exists_uu_mul (b : Overlap k) :
    ∃ (n : ℕ) (a : Chart k), b = ((uu k ^ (-n : ℤ) : (Overlap k)ˣ) : Overlap k) * res₄ k a := by
  obtain ⟨⟨a, _, n, rfl⟩, h⟩ := IsLocalization.surj (Submonoid.powers (cx k 3)) b
  refine ⟨n, a, ?_⟩
  have h' : b * res₄ k (cx k 3 ^ n) = res₄ k a := h
  rw [← h', map_pow, ← val_uu_pow, mul_left_comm, ← val_zpow_add, neg_add_cancel, zpow_zero,
    Units.val_one, mul_one]

theorem span_xfam : Submodule.span k (Set.range (xfam k)) = ⊤ := by
  rw [eq_top_iff]
  intro b _
  obtain ⟨n, a, rfl⟩ := exists_uu_mul k b
  have ha : a ∈ Submodule.span k (Set.range fun i : (Fin 3 × Fin 2) × ℕ =>
    cx k 3 ^ i.2 * bas k i.1) := by rw [span_bas]; trivial
  induction ha using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨b, p⟩, rfl⟩ := hx
    refine Submodule.subset_span ⟨(b, -n + p), ?_⟩
    change ((uu k ^ (-n + p : ℤ) : (Overlap k)ˣ) : Overlap k) * _ =
      _ * res₄ k (cx k 3 ^ p * bas k b)
    rw [val_zpow_add, val_uu_pow, map_mul, map_pow, mul_assoc]
  | zero => rw [map_zero, mul_zero]; exact zero_mem _
  | add x y _ _ hx hy =>
    rw [map_add, mul_add]; exact add_mem (hx trivial) (hy trivial)
  | smul c x _ hx => rw [map_smul, mul_smul_comm]; exact Submodule.smul_mem _ _ (hx trivial)

theorem span_yfam : Submodule.span k (Set.range (yfam k)) = ⊤ := by
  rw [eq_top_iff]
  intro b _
  obtain ⟨n, a, rfl⟩ := exists_uu_mul k b
  have ha : a ∈ Submodule.span k (Set.range fun i : (Fin 3 × Fin 2) × ℕ =>
    cx k 3 ^ i.2 * dbas k i.1) := by rw [span_dbas]; trivial
  induction ha using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨b, p⟩, rfl⟩ := hx
    refine Submodule.subset_span ⟨(b, -1 - (-n + p)), ?_⟩
    change ((uu k ^ (-1 - (-1 - (-n + p)) : ℤ) : (Overlap k)ˣ) : Overlap k) * _ =
      _ * res₄ k (cx k 3 ^ p * dbas k b)
    rw [sub_sub_cancel, val_zpow_add, val_uu_pow, map_mul, map_pow, mul_assoc]
  | zero => rw [map_zero, mul_zero]; exact zero_mem _
  | add x y _ _ hx hy =>
    rw [map_add, mul_add]; exact add_mem (hx trivial) (hy trivial)
  | smul c x _ hx => rw [map_smul, mul_smul_comm]; exact Submodule.smul_mem _ _ (hx trivial)

end Span

end QOU.BringCanonicalRing
