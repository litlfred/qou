import QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget
import Mathlib.RingTheory.TensorProduct.Finite
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# Associators on finite algebras give associators at every level

Beans `qou-3fdg`, `qou-tnz5`. A `NilAssociator K` is a natural rule `Φ(a, b)` for nilpotent `a`, `b` in
the finite `K`-algebras, with inversion, the pentagon, the hexagon with `exp(x/2)`, and
`Φ(a + a', b + b') = Φ(a, b) Φ(a', b')` when `a, b` commute with `a', b'`.

Evaluated at the generators of the free algebra modulo words of length `N` and lifted to `K⟨X, Y⟩`, it
is a group-like `K`-associator modulo `N` (`NilAssociator.exists_assoc`), which is what
`KZAssociatorExists K` asks for when `K` is a field.

The rule is constructed over `ℂ`, from the Knizhnik–Zamolodchikov equation, in
`QOU/Transcendental/BraidsAndKnots/NilAssociatorKZ.lean`; nothing here is analytic.

Base ring (§7c): a commutative domain `K` over `ℚ`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs KZTowerTarget

local notation "F2" => FreeAlgebra ℚ (Fin 2)

universe u

/-- `exp(x/2)` truncated at degree `N`, with coefficients in `K`. -/
noncomputable def expHalfK (K : Type*) [CommRing K] [Algebra ℚ K] {B : Type*} [Ring B] [Algebra K B]
    (N : ℕ) (x : B) : B :=
  ∑ n ∈ Finset.range N, algebraMap ℚ K (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹) • x ^ n

/-- A natural associator on the nilpotent elements of the finite `K`-algebras. -/
structure NilAssociator (K : Type u) [CommRing K] [Algebra ℚ K] where
  /-- The value at two nilpotent elements. -/
  Φ : ∀ {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B] (a b : B),
    IsNilpotent a → IsNilpotent b → B
  /-- Naturality. -/
  map : ∀ {B B' : Type u} [Ring B] [Algebra K B] [Module.Finite K B] [Ring B'] [Algebra K B']
    [Module.Finite K B'] (f : B →ₐ[K] B') (a b : B) (ha : IsNilpotent a) (hb : IsNilpotent b),
    f (Φ a b ha hb) = Φ (f a) (f b) (ha.map f) (hb.map f)
  /-- Inversion. -/
  swap : ∀ {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B] (a b : B) (ha : IsNilpotent a)
    (hb : IsNilpotent b), Φ a b ha hb * Φ b a hb ha = 1
  /-- Group-likeness. -/
  mul : ∀ {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B] (a b a' b' : B)
    (ha : IsNilpotent a) (hb : IsNilpotent b) (ha' : IsNilpotent a') (hb' : IsNilpotent b')
    (haa : IsNilpotent (a + a')) (hbb : IsNilpotent (b + b')),
    Commute a a' → Commute a b' → Commute b a' → Commute b b' →
      Φ (a + a') (b + b') haa hbb = Φ a b ha hb * Φ a' b' ha' hb'
  /-- The pentagon. -/
  pentagon : ∀ {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B]
    (t12 t13 t14 t23 t24 t34 : B), DK4 t12 t13 t14 t23 t24 t34 →
    ∀ (h12 : IsNilpotent t12) (h23 : IsNilpotent t23) (h34 : IsNilpotent t34)
      (h1213 : IsNilpotent (t12 + t13)) (h2434 : IsNilpotent (t24 + t34))
      (h2324 : IsNilpotent (t23 + t24)) (h1323 : IsNilpotent (t13 + t23)),
      IsNilpotent (t12 + t13 + t23) → IsNilpotent (t23 + t24 + t34) →
      Φ t12 (t23 + t24) h12 h2324 * Φ (t13 + t23) t34 h1323 h34 =
        Φ t23 t34 h23 h34 * Φ (t12 + t13) (t24 + t34) h1213 h2434 * Φ t12 t23 h12 h23
  /-- The hexagon. -/
  hexagon : ∀ {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B] (t12 t13 t23 : B),
    DK3 t12 t13 t23 → ∀ (h12 : IsNilpotent t12) (h13 : IsNilpotent t13) (h23 : IsNilpotent t23),
      IsNilpotent (t12 + t23) → ∀ N : ℕ, t12 ^ N = 0 → t13 ^ N = 0 → t23 ^ N = 0 →
        (t13 + t23) ^ N = 0 →
        expHalfK K N (t13 + t23) = Φ t13 t12 h13 h12 * expHalfK K N t13 * Φ t23 t13 h23 h13 *
          expHalfK K N t23 * Φ t12 t23 h12 h23

namespace NilAssociator

variable {K : Type u} [CommRing K] [Algebra ℚ K]

lemma congr (Ψ : NilAssociator K) {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B]
    {a b a' b' : B} (e : a = a') (e' : b = b') (ha : IsNilpotent a) (hb : IsNilpotent b)
    (ha' : IsNilpotent a') (hb' : IsNilpotent b') : Ψ.Φ a b ha hb = Ψ.Φ a' b' ha' hb' := by
  subst e e'; rfl

/-- `Φ(0, 0) = 1`. -/
lemma zero (Ψ : NilAssociator K) {B : Type u} [Ring B] [Algebra K B] [Module.Finite K B]
    (h : IsNilpotent (0 : B)) : Ψ.Φ (0 : B) 0 h h = 1 := by
  have h1 := Ψ.mul (0 : B) 0 0 0 h h h h (by rwa [add_zero]) (by rwa [add_zero])
    (Commute.refl _) (Commute.refl _) (Commute.refl _) (Commute.refl _)
  rw [Ψ.congr (add_zero 0) (add_zero 0) _ _ h h] at h1
  have h2 := Ψ.swap (0 : B) 0 h h
  rw [h2] at h1; exact h1

end NilAssociator

section Finite

variable (K : Type u) [CommRing K] [IsDomain K] [Algebra ℚ K]

/-- The free algebra modulo the words of length `N`: the ideal. -/
def wordIdeal (N : ℕ) : Ideal (K ⊗[ℚ] F2) where
  carrier := FFK K N
  zero_mem' := zero_mem _
  add_mem' := add_mem
  smul_mem' a _ hx := FFK_mul_left a hx

instance (N : ℕ) : (wordIdeal K N).IsTwoSided := ⟨fun a hx => FFK_mul_right a hx⟩

/-- `K ⊗ (ℚ⟨X, Y⟩ ⊗ ℚ⟨X, Y⟩)`, as a `K`-algebra. -/
def Square : Type u := K ⊗[ℚ] (F2 ⊗[ℚ] F2)

noncomputable instance : Ring (Square K) := inferInstanceAs (Ring (K ⊗[ℚ] (F2 ⊗[ℚ] F2)))

noncomputable instance : Algebra K (Square K) :=
  inferInstanceAs (Algebra K (K ⊗[ℚ] (F2 ⊗[ℚ] F2)))

/-- The same for the tensor square, with the total length. -/
def wordIdeal₂ (N : ℕ) : Ideal (Square K) where
  carrier := (FF2K K N : Set (K ⊗[ℚ] (F2 ⊗[ℚ] F2)))
  zero_mem' := zero_mem (FF2K K N)
  add_mem' := fun ha hb => add_mem (S := Submodule ℚ (K ⊗[ℚ] (F2 ⊗[ℚ] F2))) ha hb
  smul_mem' a _ hx := FF2K_mul_left a hx

instance (N : ℕ) : (wordIdeal₂ K N).IsTwoSided := ⟨fun a hx => FF2K_mul_right a hx⟩

/-- The words of length less than `N` are finitely many. -/
lemma finite_words {X : Type*} [Finite X] (N : ℕ) : {w : List X | w.length < N}.Finite := by
  refine (Set.finite_iUnion fun i : Fin N =>
    Set.finite_range fun v : Fin i → X => List.ofFn v).subset fun w hw => ?_
  exact Set.mem_iUnion.mpr ⟨⟨w.length, hw⟩, w.get, List.ofFn_get w⟩

/-- A quotient of a `K`-algebra is finite if all but finitely many elements of a spanning family lie in
the ideal. -/
theorem finite_quotient {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A] (I : Ideal A)
    [I.IsTwoSided] {ι : Type*} (g : ι → A) (hg : ∀ x, x ∈ Submodule.span K (Set.range g))
    {S : Set ι} (hS : S.Finite) (hI : ∀ i, i ∉ S → g i ∈ I) : Module.Finite K (A ⧸ I) := by
  refine ⟨⟨(hS.image fun i => Ideal.Quotient.mk I (g i)).toFinset, ?_⟩⟩
  rw [Set.Finite.coe_toFinset, eq_top_iff]
  rintro x -
  obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
  have h := Submodule.mem_map_of_mem (f := (Ideal.Quotient.mkₐ K I).toLinearMap) (hg x)
  rw [Submodule.map_span] at h
  refine Submodule.span_le.mpr ?_ h
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  by_cases hi : i ∈ S
  · exact Submodule.subset_span ⟨i, hi, rfl⟩
  · change Ideal.Quotient.mk I (g i) ∈ _
    rw [Ideal.Quotient.eq_zero_iff_mem.mpr (hI i hi)]
    exact zero_mem _

omit [IsDomain K] in
lemma span_words (x : K ⊗[ℚ] F2) : x ∈ Submodule.span K (Set.range fun w : List (Fin 2) =>
    (1 : K) ⊗ₜ[ℚ] (w.map (FreeAlgebra.ι ℚ)).prod) := by
  have hk (k : K) (y : F2) : k ⊗ₜ[ℚ] y = k • ((1 : K) ⊗ₜ[ℚ] y) := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  induction x using TensorProduct.induction_on with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem hx hy
  | tmul k y =>
    rw [hk]
    refine Submodule.smul_mem _ _ ?_
    have hy : y ∈ FF 0 := mem_FF_zero y
    unfold FF at hy
    induction hy using Submodule.span_induction with
    | zero => rw [tmul_zero]; exact zero_mem _
    | add a b _ _ ha hb => rw [tmul_add]; exact add_mem ha hb
    | smul r a _ ha =>
      rw [← smul_tmul, hk]
      exact Submodule.smul_mem _ _ ha
    | mem y hy => obtain ⟨w, -, rfl⟩ := hy; exact Submodule.subset_span ⟨w, rfl⟩

lemma span_words₂ (x : K ⊗[ℚ] (F2 ⊗[ℚ] F2)) :
    x ∈ Submodule.span K (Set.range fun w : List (Fin 2) × List (Fin 2) =>
      (1 : K) ⊗ₜ[ℚ] ((w.1.map (FreeAlgebra.ι ℚ)).prod ⊗ₜ[ℚ] (w.2.map (FreeAlgebra.ι ℚ)).prod)) := by
  have hk (k : K) (y : F2 ⊗[ℚ] F2) : k ⊗ₜ[ℚ] y = k • ((1 : K) ⊗ₜ[ℚ] y) := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  have hx := mem_FF2K_zero x
  unfold FF2K at hx
  induction hx using Submodule.span_induction with
  | zero => exact zero_mem _
  | add x y _ _ hx hy => exact add_mem hx hy
  | smul r x _ hx => rw [← algebraMap_smul K r x]; exact Submodule.smul_mem _ _ hx
  | mem x hx =>
    obtain ⟨k, v, w, -, rfl⟩ := hx
    rw [hk]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(v, w), rfl⟩)

instance finite_word (N : ℕ) : Module.Finite K ((K ⊗[ℚ] F2) ⧸ wordIdeal K N) :=
  finite_quotient _ _ (span_words K) (finite_words N) fun w hw =>
    tmul_mem_FFK 1 (word_mem_FF w (not_lt.mp hw))

/-- The words in two sets of letters, as elements of the tensor square. -/
def word₂ (w : List (Fin 2) × List (Fin 2)) : Square K :=
  (1 : K) ⊗ₜ[ℚ] ((w.1.map (FreeAlgebra.ι ℚ)).prod ⊗ₜ[ℚ] (w.2.map (FreeAlgebra.ι ℚ)).prod)

omit [IsDomain K] in
lemma word₂_mem (N : ℕ) (w : List (Fin 2) × List (Fin 2))
    (hw : w ∉ {w : List (Fin 2) | w.length < N} ×ˢ {w : List (Fin 2) | w.length < N}) :
    word₂ K w ∈ FF2K K N := by
  refine Submodule.subset_span ⟨1, w.1, w.2, ?_, rfl⟩
  by_contra h
  exact hw ⟨show w.1.length < N by omega, show w.2.length < N by omega⟩

instance finite_word₂ (N : ℕ) : Module.Finite K (Square K ⧸ wordIdeal₂ K N) :=
  finite_quotient (wordIdeal₂ K N) (word₂ K) (span_words₂ K) ((finite_words N).prod (finite_words N))
    (word₂_mem K N)

instance finite_U4 (N : ℕ) : Module.Finite ℚ (U4 N) := by
  refine ⟨⟨((finite_words (X := Fin 6) N).image fun w => (w.map (t N)).prod).toFinset, ?_⟩⟩
  rw [Set.Finite.coe_toFinset, eq_top_iff]
  rintro x -
  have hx := mem_Fil_zero x
  unfold Fil at hx
  refine Submodule.span_le.mpr ?_ hx
  rintro _ ⟨w, -, rfl⟩
  by_cases h : w.length < N
  · exact Submodule.subset_span ⟨w, h, rfl⟩
  · have h0 : (w.map (t N)).prod = 0 := eq_zero_of_mem_Fil (word_mem_Fil w (not_lt.mp h))
    rw [h0]; exact zero_mem _

end Finite

/-! ## The associator at level `N` -/

namespace NilAssociator

variable {K : Type u} [CommRing K] [Algebra ℚ K] (Ψ : NilAssociator K)

/-- An element of `A` whose value modulo `I` is `Φ(x, y)` is carried to `Φ(f x, f y)` by every
homomorphism `f` that kills `I`. -/
theorem map_lift {A B : Type u} [Ring A] [Algebra K A] (I : Ideal A) [I.IsTwoSided]
    [Module.Finite K (A ⧸ I)] [Ring B] [Algebra K B] [Module.Finite K B] {x y z : A}
    {hx : IsNilpotent (Ideal.Quotient.mk I x)} {hy : IsNilpotent (Ideal.Quotient.mk I y)}
    (hz : Ideal.Quotient.mk I z = Ψ.Φ _ _ hx hy) (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a = 0)
    (hfx : IsNilpotent (f x)) (hfy : IsNilpotent (f y)) : f z = Ψ.Φ (f x) (f y) hfx hfy := by
  have h := congrArg (Ideal.Quotient.liftₐ I f hf) hz
  rw [Ψ.map] at h
  exact h

/-- Group-likeness, for homomorphisms `D`, `i₁`, `i₂` with `D = i₁ + i₂` on `x` and `y`. -/
theorem group_like {A B : Type u} [Ring A] [Algebra K A] (I : Ideal A) [I.IsTwoSided]
    [Module.Finite K (A ⧸ I)] [Ring B] [Algebra K B] (J : Ideal B) [J.IsTwoSided]
    [Module.Finite K (B ⧸ J)] {x y z : A}
    {hx : IsNilpotent (Ideal.Quotient.mk I x)} {hy : IsNilpotent (Ideal.Quotient.mk I y)}
    (hz : Ideal.Quotient.mk I z = Ψ.Φ _ _ hx hy) (D i₁ i₂ : A →ₐ[K] B) (hD : ∀ a ∈ I, D a ∈ J)
    (h₁ : ∀ a ∈ I, i₁ a ∈ J) (h₂ : ∀ a ∈ I, i₂ a ∈ J) (hDx : D x = i₁ x + i₂ x)
    (hDy : D y = i₁ y + i₂ y) (hc : ∀ a b, Commute (i₁ a) (i₂ b)) : D z - i₁ z * i₂ z ∈ J := by
  let π := Ideal.Quotient.mkₐ K J
  have hπ (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a ∈ J) (a : A) (ha : a ∈ I) : (π.comp f) a = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.mpr (hf a ha)
  have hn (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a ∈ J) {a : A} (ha : IsNilpotent (Ideal.Quotient.mk I a)) :
      IsNilpotent ((π.comp f) a) := ha.map (Ideal.Quotient.liftₐ I (π.comp f) (hπ f hf))
  have key (f : A →ₐ[K] B) (hf : ∀ a ∈ I, f a ∈ J) :=
    Ψ.map_lift I hz (π.comp f) (hπ f hf) (hn f hf hx) (hn f hf hy)
  have e (a) (ha : D a = i₁ a + i₂ a) : (π.comp D) a = (π.comp i₁) a + (π.comp i₂) a :=
    (congrArg π ha).trans (map_add π _ _)
  have hc' (a b) : Commute ((π.comp i₁) a) ((π.comp i₂) b) := (hc a b).map π
  refine Ideal.Quotient.eq.mp (show π (D z) = π (i₁ z * i₂ z) from ?_)
  rw [map_mul]
  refine (key D hD).trans (Eq.trans ?_ (congrArg₂ (· * ·) (key i₁ h₁) (key i₂ h₂)).symm)
  rw [Ψ.congr (e x hDx) (e y hDy) _ _ (e x hDx ▸ hn D hD hx) (e y hDy ▸ hn D hD hy)]
  exact Ψ.mul _ _ _ _ _ _ _ _ _ _ (hc' _ _) (hc' _ _) (hc' _ _) (hc' _ _)

lemma eval_expHalf {B : Type*} [Ring B] [Algebra K B] [Algebra ℚ B] [IsScalarTower ℚ K B] (N : ℕ)
    (x : B) : eval x 0 (expHalfTrunc N) = expHalfK K N x := by
  rw [expHalfTrunc, map_sum, expHalfK]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_smul, map_pow, eval_X, algebraMap_smul]

variable [IsDomain K]

section Square

variable (K)

/-- The coproduct, with values in `Square K`. -/
def copS : K ⊗[ℚ] F2 →ₐ[K] Square K := copK K

/-- `p ↦ p ⊗ 1`, with values in `Square K`. -/
def i1S : K ⊗[ℚ] F2 →ₐ[K] Square K := i1K K

/-- `p ↦ 1 ⊗ p`, with values in `Square K`. -/
def i2S : K ⊗[ℚ] F2 →ₐ[K] Square K := i2K K

lemma cop_gen (i : Fin 2) : copS K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) =
    i1S K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) + i2S K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) := by
  have h : copK K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) =
      i1K K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) + i2K K ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) := by
    rw [copK_tmul, i1K_tmul, i2K_tmul, ← tmul_add]
    exact congrArg _ (cop_g _)
  exact h

lemma commute_S (a b : K ⊗[ℚ] F2) : Commute (i1S K a) (i2S K b) := i1K_mul_i2K a b

end Square

include Ψ in
/-- **A natural associator gives a group-like associator modulo words of length `N`.** -/
theorem exists_assoc {N : ℕ} (hN : 1 ≤ N) :
    ∃ Z : K ⊗[ℚ] F2, AssocK K N (expHalfTrunc N) Z ∧ GLK K N Z := by
  have hg (i : Fin 2) : IsNilpotent (Ideal.Quotient.mk (wordIdeal K N)
      ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i)) := by
    refine ⟨N, ?_⟩
    rw [← map_pow, Algebra.TensorProduct.tmul_pow, one_pow]
    refine Ideal.Quotient.eq_zero_iff_mem.mpr (tmul_mem_FFK 1 ?_)
    have := word_mem_FF (List.replicate N i) (List.length_replicate).ge
    rwa [List.map_replicate, List.prod_replicate] at this
  obtain ⟨Z, hZ⟩ := Ideal.Quotient.mk_surjective (Ψ.Φ _ _ (hg 0) (hg 1))
  haveI : Module.Finite K (K ⊗[ℚ] U4 N) := Module.Finite.base_change ℚ K (U4 N)
  -- the values in `K ⊗ U4 N`
  have hn {a : U4 N} (ha : a ∈ Fil N 1) : ιK K N a ^ N = 0 := by
    rw [← map_pow, eq_zero_of_mem_Fil (pow_mem_Fil ha N), map_zero]
  have hv {a b : U4 N} (ha : a ∈ Fil N 1) (hb : b ∈ Fil N 1) :
      evK (ιK K N a) (ιK K N b) Z = Ψ.Φ _ _ ⟨N, hn ha⟩ ⟨N, hn hb⟩ := by
    have e0 : evK (ιK K N a) (ιK K N b) ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ 0) = ιK K N a := by
      rw [evK_one_tmul]; simp [eval]
    have e1 : evK (ιK K N a) (ιK K N b) ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ 1) = ιK K N b := by
      rw [evK_one_tmul]; simp [eval]
    rw [Ψ.map_lift (wordIdeal K N) hZ (evK (ιK K N a) (ιK K N b))
      (fun x hx => eq_zero_of_mem_FilK (evK_mem_FilK ha hb hx)) (by rw [e0]; exact ⟨N, hn ha⟩)
      (by rw [e1]; exact ⟨N, hn hb⟩)]
    exact Ψ.congr e0 e1 _ _ _ _
  have ht (i : Fin 6) : t N i ∈ Fil N 1 := t_mem_Fil_one i
  have dk := dk4 N
  have cm {a b : U4 N} (h : Commute a b) : Commute (ιK K N a) (ιK K N b) := h.map _
  refine ⟨Z, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · -- the constant term
    have e (i : Fin 2) : evK (0 : K) 0 ((1 : K) ⊗ₜ[ℚ] FreeAlgebra.ι ℚ i) = 0 := by
      rw [evK_one_tmul]; fin_cases i <;> simp [eval]
    have h0 : ∀ x ∈ wordIdeal K N, evK (0 : K) 0 x = 0 := by
      rintro _ ⟨z, rfl⟩
      induction z using TensorProduct.induction_on with
      | zero => rw [map_zero, map_zero]
      | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
      | tmul k p =>
        rw [LinearMap.lTensor_tmul, evK_tmul]
        obtain ⟨p, hp⟩ := p
        suffices h : eval (0 : K) 0 p = 0 by
          change _ * eval (0 : K) 0 p = 0; rw [h, mul_zero]
        unfold FF at hp
        induction hp using Submodule.span_induction with
        | zero => exact map_zero _
        | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
        | smul r a _ ha => rw [map_smul, ha, smul_zero]
        | mem p hp =>
          obtain ⟨w, hw, rfl⟩ := hp
          obtain ⟨i, w, rfl⟩ := List.exists_cons_of_length_pos (lt_of_lt_of_le hN hw)
          rw [List.map_cons, List.prod_cons, map_mul]
          have : eval (0 : K) 0 (FreeAlgebra.ι ℚ i) = 0 := by fin_cases i <;> simp [eval]
          rw [this, zero_mul]
    have hz : IsNilpotent (0 : K) := IsNilpotent.zero
    rw [Ψ.map_lift (wordIdeal K N) hZ (evK (0 : K) 0) h0 (by rw [e]; exact hz) (by rw [e]; exact hz),
      Ψ.congr (e 0) (e 1) _ _ hz hz]
    exact Ψ.zero hz
  · intro a b ha hb
    rw [hv ha hb, hv hb ha]
    exact Ψ.swap _ _ _ _
  · have h1 := add_mem (ht 1) (ht 3)
    have h := Ψ.hexagon (ιK K N (t N 0)) (ιK K N (t N 1)) (ιK K N (t N 3))
      ⟨by rw [← map_add]; exact cm dk.n12_3, by rw [← map_add]; exact cm dk.n13_2,
        by rw [← map_add]; exact cm dk.n23_1⟩ ⟨N, hn (ht 0)⟩ ⟨N, hn (ht 1)⟩ ⟨N, hn (ht 3)⟩
      ⟨N, by rw [← map_add]; exact hn (add_mem (ht 0) (ht 3))⟩ N (hn (ht 0)) (hn (ht 1)) (hn (ht 3))
      (by rw [← map_add]; exact hn h1)
    unfold HexagonF
    beta_reduce
    rw [eval_expHalf (K := K), eval_expHalf (K := K), eval_expHalf (K := K), hv (ht 1) (ht 0),
      hv (ht 3) (ht 1), hv (ht 0) (ht 3)]
    exact h
  · have hs {i j : Fin 6} : IsNilpotent (ιK K N (t N i) + ιK K N (t N j)) :=
      ⟨N, by rw [← map_add]; exact hn (add_mem (ht i) (ht j))⟩
    have hs3 {i j l : Fin 6} : IsNilpotent (ιK K N (t N i) + ιK K N (t N j) + ιK K N (t N l)) :=
      ⟨N, by rw [← map_add, ← map_add]; exact hn (add_mem (add_mem (ht i) (ht j)) (ht l))⟩
    have h := Ψ.pentagon (ιK K N (t N 0)) (ιK K N (t N 1)) (ιK K N (t N 2)) (ιK K N (t N 3))
      (ιK K N (t N 4)) (ιK K N (t N 5))
      (dk.map' (ιK K N).toRingHom)
      ⟨N, hn (ht 0)⟩ ⟨N, hn (ht 3)⟩ ⟨N, hn (ht 5)⟩ hs hs hs hs hs3 hs3
    unfold PentagonF
    beta_reduce
    simp only [← map_add] at h ⊢
    rw [hv (ht 0) (add_mem (ht 3) (ht 4)), hv (add_mem (ht 1) (ht 3)) (ht 5), hv (ht 3) (ht 5),
      hv (add_mem (ht 0) (ht 1)) (add_mem (ht 4) (ht 5)), hv (ht 0) (ht 3)]
    exact h
  · -- group-likeness
    exact Ψ.group_like (wordIdeal K N) (wordIdeal₂ K N) hZ (copS K) (i1S K) (i2S K)
      (fun _ h => copK_mem h) (fun _ h => i1K_mem h) (fun _ h => i2K_mem h)
      (cop_gen K 0) (cop_gen K 1) (commute_S K)

end NilAssociator

end QOU.BraidsAndKnots.RationalAssociator
