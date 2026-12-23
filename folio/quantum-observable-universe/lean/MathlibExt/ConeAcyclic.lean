import Mathlib.Algebra.Homology.ConcreteCategory
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# Isomorphisms on homology, by elements, and gluing

* `ChainComplex.ConeAcyclic φ`: the mapping cone of a chain map `φ` is exact, stated on elements.
* `ChainComplex.coneAcyclic_iff`: this holds if and only if `φ` is an isomorphism on homology.
* `ChainComplex.ConeAcyclic.glue`: let `C` and `D` be sums of two subcomplexes. If a chain map
  `C ⟶ D` is an isomorphism on homology for both parts and for the intersections, it is one on the
  whole.
-/

open CategoryTheory

universe u

namespace ChainComplex

variable {k : Type u} [Ring k] {C D E : ChainComplex (ModuleCat.{u} k) ℕ}

/-- The mapping cone of `φ` is exact, on elements. -/
structure ConeAcyclic (φ : C ⟶ D) : Prop where
  zero (d : D.X 0) : ∃ c w, d = φ.f 0 c + D.d 1 0 w
  succ (n : ℕ) (c : C.X n) (d : D.X (n + 1)) (hc : ∀ m, C.d n m c = 0)
    (h : φ.f n c = D.d (n + 1) n d) :
    ∃ c' w, C.d (n + 1) n c' = c ∧ d = φ.f (n + 1) c' + D.d (n + 2) (n + 1) w

theorem d_d_apply (C : ChainComplex (ModuleCat.{u} k) ℕ) (i j l : ℕ) (z : C.X i) :
    C.d j l (C.d i j z) = 0 := ConcreteCategory.congr_hom (C.d_comp_d i j l) z

theorem comm_apply (φ : C ⟶ D) (i j : ℕ) (z : C.X i) : D.d i j (φ.f i z) = φ.f j (C.d i j z) :=
  ConcreteCategory.congr_hom (φ.comm i j) z

theorem homologyπ_surjective (n : ℕ) (a : C.homology n) :
    ∃ z, C.homologyπ n z = a := (ModuleCat.epi_iff_surjective _).mp inferInstance a

theorem homologyπ_eq_zero_iff (n : ℕ) (z : C.cycles n) :
    C.homologyπ n z = 0 ↔ ∃ w, C.d (n + 1) n w = C.iCycles n z := by
  have ex := (ShortComplex.moduleCat_exact_iff _).mp
    (ShortComplex.exact_of_g_is_cokernel (ShortComplex.mk _ _ (C.toCycles_comp_homologyπ (n + 1) n))
      (C.homologyIsCokernel (n + 1) n (by simp)))
  constructor
  · intro h
    obtain ⟨w, hw⟩ := ex z h
    exact ⟨w, (ConcreteCategory.congr_hom (C.toCycles_i (n + 1) n) w).symm.trans
      (congrArg (C.iCycles n) hw)⟩
  · rintro ⟨w, hw⟩
    have e : C.toCycles (n + 1) n w = z := (ModuleCat.mono_iff_injective (C.iCycles n)).mp
      inferInstance ((ConcreteCategory.congr_hom (C.toCycles_i (n + 1) n) w).trans hw)
    rw [← e]
    exact ConcreteCategory.congr_hom (C.toCycles_comp_homologyπ (n + 1) n) w

theorem exists_cycle (n : ℕ) (z : C.X n) (hz : ∀ m, C.d n m z = 0) :
    ∃ y, C.iCycles n y = z :=
  (ShortComplex.moduleCat_exact_iff _).mp
    (ShortComplex.exact_of_f_is_kernel (ShortComplex.mk _ _ (C.iCycles_d n _))
      (C.cyclesIsKernel n _ rfl)) z (hz _)

theorem d_iCycles (n m : ℕ) (y : C.cycles n) : C.d n m (C.iCycles n y) = 0 :=
  ConcreteCategory.congr_hom (C.iCycles_d n m) y

theorem map_homologyπ (φ : C ⟶ D) (n : ℕ) (y : C.cycles n) :
    HomologicalComplex.homologyMap φ n (C.homologyπ n y) =
      D.homologyπ n (HomologicalComplex.cyclesMap φ n y) :=
  ConcreteCategory.congr_hom (HomologicalComplex.homologyπ_naturality φ n) y

theorem iCycles_map (φ : C ⟶ D) (n : ℕ) (y : C.cycles n) :
    D.iCycles n (HomologicalComplex.cyclesMap φ n y) = φ.f n (C.iCycles n y) :=
  ConcreteCategory.congr_hom (HomologicalComplex.cyclesMap_i φ n) y

/-- The mapping cone is exact if and only if the map is an isomorphism on homology. -/
theorem coneAcyclic_iff (φ : C ⟶ D) :
    ConeAcyclic φ ↔ ∀ n, IsIso (HomologicalComplex.homologyMap φ n) := by
  constructor
  · intro h n
    rw [ConcreteCategory.isIso_iff_bijective]
    constructor
    · refine (injective_iff_map_eq_zero (HomologicalComplex.homologyMap φ n).hom).mpr fun a ha => ?_
      obtain ⟨y, rfl⟩ := homologyπ_surjective n a
      replace ha := (map_homologyπ φ n y).symm.trans ha
      obtain ⟨w, hw⟩ := (homologyπ_eq_zero_iff n _).mp ha
      rw [iCycles_map] at hw
      obtain ⟨c, _, hc, _⟩ := h.succ n _ w (fun m => d_iCycles n m y) hw.symm
      exact (homologyπ_eq_zero_iff n _).mpr ⟨c, hc⟩
    · intro a
      obtain ⟨y, rfl⟩ := homologyπ_surjective n a
      have : ∃ c w, (∀ m, C.d n m c = 0) ∧ D.iCycles n y = φ.f n c + D.d (n + 1) n w := by
        cases n with
        | zero =>
          obtain ⟨c, w, e⟩ := h.zero (D.iCycles 0 y)
          exact ⟨c, w, fun m => by rw [C.shape 0 m (by simp)]; rfl, e⟩
        | succ n =>
          obtain ⟨c, w, hc, e⟩ := h.succ n 0 (D.iCycles (n + 1) y) (fun m => map_zero _)
            (by rw [map_zero, d_iCycles])
          refine ⟨c, w, fun m => ?_, e⟩
          by_cases hm : m = n
          · subst hm; exact hc
          · rw [C.shape _ _ (by simpa using fun h => hm h)]; rfl
      obtain ⟨c, w, hc, e⟩ := this
      obtain ⟨x, rfl⟩ := exists_cycle n c hc
      refine ⟨C.homologyπ n x, ?_⟩
      refine (map_homologyπ φ n x).trans ?_
      rw [← sub_eq_zero, ← map_sub, homologyπ_eq_zero_iff]
      refine ⟨-w, ?_⟩
      rw [map_sub, iCycles_map, e, map_neg]
      abel
  · intro h
    have inj (n : ℕ) (c : C.X n) (d : D.X (n + 1)) (hc : ∀ m, C.d n m c = 0)
        (e : φ.f n c = D.d (n + 1) n d) : ∃ c', C.d (n + 1) n c' = c := by
      obtain ⟨y, rfl⟩ := exists_cycle n c hc
      refine (homologyπ_eq_zero_iff n y).mp ?_
      refine ((ConcreteCategory.isIso_iff_bijective _).mp (h n)).1 ?_
      rw [map_zero, map_homologyπ, homologyπ_eq_zero_iff]
      exact ⟨d, by rw [iCycles_map, e]⟩
    have sur (n : ℕ) (d : D.X n) (hd : ∀ m, D.d n m d = 0) :
        ∃ c w, (∀ m, C.d n m c = 0) ∧ d = φ.f n c + D.d (n + 1) n w := by
      obtain ⟨y, rfl⟩ := exists_cycle n d hd
      obtain ⟨a, ha⟩ := ((ConcreteCategory.isIso_iff_bijective _).mp (h n)).2 (D.homologyπ n y)
      obtain ⟨x, rfl⟩ := homologyπ_surjective n a
      replace ha := (map_homologyπ φ n x).symm.trans ha
      rw [eq_comm, ← sub_eq_zero, ← map_sub, homologyπ_eq_zero_iff] at ha
      obtain ⟨w, hw⟩ := ha
      refine ⟨C.iCycles n x, w, fun m => d_iCycles n m x, ?_⟩
      rw [hw, map_sub, iCycles_map]
      abel
    refine ⟨fun d => ?_, fun n c d hc e => ?_⟩
    · obtain ⟨c, w, _, e⟩ := sur 0 d fun m => by rw [D.shape 0 m (by simp)]; rfl
      exact ⟨c, w, e⟩
    · obtain ⟨c₀, rfl⟩ := inj n c d hc e
      obtain ⟨c₁, w, h1, e1⟩ := sur (n + 1) (d - φ.f (n + 1) c₀) fun m => by
        by_cases hm : m = n
        · subst hm; rw [map_sub, comm_apply, e, sub_self]
        · rw [D.shape _ _ (by simpa using fun h => hm h)]; rfl
      refine ⟨c₀ + c₁, w, by rw [map_add, h1, add_zero], ?_⟩
      rw [map_add, add_assoc, ← e1]
      abel

/-- A complex `C` as the sum of the images of `C₁` and `C₂`, with intersection `C₀`. -/
structure IsGluing {C₀ C₁ C₂ C : ChainComplex (ModuleCat.{u} k) ℕ} (p₁ : C₀ ⟶ C₁) (p₂ : C₀ ⟶ C₂)
    (i₁ : C₁ ⟶ C) (i₂ : C₂ ⟶ C) : Prop where
  comm (n : ℕ) (x : C₀.X n) : i₁.f n (p₁.f n x) = i₂.f n (p₂.f n x)
  inj₁ (n : ℕ) : Function.Injective (i₁.f n)
  inj₂ (n : ℕ) : Function.Injective (i₂.f n)
  inj (n : ℕ) : Function.Injective (p₁.f n)
  split (n : ℕ) (z : C.X n) : ∃ a b, z = i₁.f n a + i₂.f n b
  inter (n : ℕ) (a : C₁.X n) (b : C₂.X n) (h : i₁.f n a = i₂.f n b) :
    ∃ x, p₁.f n x = a ∧ p₂.f n x = b

/-- **Gluing.** A map of complexes that are glued from two parts is an isomorphism on homology if it
is one on the parts and on their intersection. -/
theorem ConeAcyclic.glue {C₀ C₁ C₂ C D₀ D₁ D₂ D : ChainComplex (ModuleCat.{u} k) ℕ}
    {p₁ : C₀ ⟶ C₁} {p₂ : C₀ ⟶ C₂} {i₁ : C₁ ⟶ C} {i₂ : C₂ ⟶ C} (hC : IsGluing p₁ p₂ i₁ i₂)
    {q₁ : D₀ ⟶ D₁} {q₂ : D₀ ⟶ D₂} {j₁ : D₁ ⟶ D} {j₂ : D₂ ⟶ D} (hD : IsGluing q₁ q₂ j₁ j₂)
    {φ₀ : C₀ ⟶ D₀} {φ₁ : C₁ ⟶ D₁} {φ₂ : C₂ ⟶ D₂} {φ : C ⟶ D}
    (e₁ : p₁ ≫ φ₁ = φ₀ ≫ q₁) (e₂ : p₂ ≫ φ₂ = φ₀ ≫ q₂) (f₁ : i₁ ≫ φ = φ₁ ≫ j₁)
    (f₂ : i₂ ≫ φ = φ₂ ≫ j₂) (h₀ : ConeAcyclic φ₀) (h₁ : ConeAcyclic φ₁) (h₂ : ConeAcyclic φ₂) :
    ConeAcyclic φ := by
  have E₁ (n) (x) : φ₁.f n (p₁.f n x) = q₁.f n (φ₀.f n x) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom e₁ n) x
  have E₂ (n) (x) : φ₂.f n (p₂.f n x) = q₂.f n (φ₀.f n x) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom e₂ n) x
  have F₁ (n) (x) : φ.f n (i₁.f n x) = j₁.f n (φ₁.f n x) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom f₁ n) x
  have F₂ (n) (x) : φ.f n (i₂.f n x) = j₂.f n (φ₂.f n x) :=
    ConcreteCategory.congr_hom (HomologicalComplex.congr_hom f₂ n) x
  refine ⟨fun d => ?_, fun n c d hc h => ?_⟩
  · obtain ⟨d₁, d₂, rfl⟩ := hD.split 0 d
    obtain ⟨c₁, w₁, rfl⟩ := h₁.zero d₁
    obtain ⟨c₂, w₂, rfl⟩ := h₂.zero d₂
    refine ⟨i₁.f 0 c₁ + i₂.f 0 c₂, j₁.f 1 w₁ + j₂.f 1 w₂, ?_⟩
    simp only [map_add, F₁, F₂, comm_apply]
    abel
  · obtain ⟨c₁, c₂, rfl⟩ := hC.split n c
    obtain ⟨d₁, d₂, rfl⟩ := hD.split (n + 1) d
    simp only [map_add, F₁, F₂, comm_apply] at h
    -- the defect of the first part lies in the intersection
    obtain ⟨y, y1, y2⟩ := hD.inter n (φ₁.f n c₁ - D₁.d (n + 1) n d₁)
      (D₂.d (n + 1) n d₂ - φ₂.f n c₂) (by
        rw [map_sub, map_sub, sub_eq_sub_iff_add_eq_add, h]; abel)
    have key : ∃ (g : C₀.X n) (v : D₀.X (n + 1)), (∀ m, C₁.d n m (p₁.f n g) = C₁.d n m c₁) ∧
        (∀ m, C₂.d n m (p₂.f n g) = -C₂.d n m c₂) ∧ y = φ₀.f n g + D₀.d (n + 1) n v := by
      have hx (m : ℕ) : i₁.f m (C₁.d n m c₁) = i₂.f m (-C₂.d n m c₂) := by
        have := hc m
        rw [map_add, comm_apply, comm_apply] at this
        rw [map_neg]
        exact eq_neg_of_add_eq_zero_left this
      cases n with
      | zero =>
        obtain ⟨g, v, e⟩ := h₀.zero y
        have z (C : ChainComplex (ModuleCat.{u} k) ℕ) (m) (x) : C.d 0 m x = 0 := by
          rw [C.shape 0 m (by simp)]; rfl
        exact ⟨g, v, fun m => by rw [z, z], fun m => by rw [z, z, neg_zero], e⟩
      | succ n =>
        obtain ⟨x, x1, x2⟩ := hC.inter n _ _ (hx n)
        obtain ⟨g, v, e1, e2⟩ := h₀.succ n x y (fun m => hC.inj m (by
            rw [← comm_apply, x1, d_d_apply, map_zero])) (hD.inj n (by
            rw [← E₁, x1, ← comm_apply, ← comm_apply q₁, y1, map_sub, d_d_apply, sub_zero]))
        have s (C : ChainComplex (ModuleCat.{u} k) ℕ) (m) (hm : m ≠ n) (x) : C.d (n + 1) m x = 0 := by
          rw [C.shape _ _ (by simpa using fun h => hm h)]; rfl
        refine ⟨g, v, fun m => ?_, fun m => ?_, e2⟩
        · by_cases hm : m = n
          · subst hm; rw [comm_apply, e1, x1]
          · rw [s _ _ hm, s _ _ hm]
        · by_cases hm : m = n
          · subst hm; rw [comm_apply, e1, x2]
          · rw [s _ _ hm, s _ _ hm, neg_zero]
    obtain ⟨g, v, k1, k2, rfl⟩ := key
    obtain ⟨a₁, w₁, r1, s1⟩ := h₁.succ n (c₁ - p₁.f n g) (d₁ + q₁.f (n + 1) v)
      (fun m => by rw [map_sub, k1, sub_self]) (by
        rw [map_sub, map_add, E₁, comm_apply]
        rw [map_add] at y1
        rw [sub_eq_iff_eq_add, add_assoc, add_comm (q₁.f n _) (q₁.f n _), y1]; abel)
    obtain ⟨a₂, w₂, r2, s2⟩ := h₂.succ n (c₂ + p₂.f n g) (d₂ - q₂.f (n + 1) v)
      (fun m => by rw [map_add, k2, add_neg_cancel]) (by
        rw [map_add, map_sub, E₂, comm_apply]
        rw [map_add] at y2
        rw [eq_sub_iff_add_eq, add_assoc, y2]; abel)
    refine ⟨i₁.f _ a₁ + i₂.f _ a₂, j₁.f _ w₁ + j₂.f _ w₂, ?_, ?_⟩
    · rw [map_add, comm_apply, comm_apply, r1, r2, map_sub, map_add, hC.comm]; abel
    · have t1 := congrArg (j₁.f (n + 1)) s1
      have t2 := congrArg (j₂.f (n + 1)) s2
      simp only [map_add, map_sub] at t1 t2
      have t := congrArg₂ (· + ·) t1 t2
      simp only [map_add, F₁, F₂, comm_apply, hD.comm] at t ⊢
      refine Eq.trans ?_ (t.trans ?_) <;> abel

/-- A complex of modules is exact at a degree if and only if it is so on elements. -/
theorem isZero_homology_succ_iff (C : ChainComplex (ModuleCat.{u} k) ℕ)
    (n : ℕ) : Limits.IsZero (C.homology (n + 1)) ↔
      ∀ z, C.d (n + 1) n z = 0 → ∃ w, C.d (n + 2) (n + 1) w = z := by
  rw [← HomologicalComplex.exactAt_iff_isZero_homology,
    HomologicalComplex.exactAt_iff' _ (n + 2) (n + 1) n (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff]
  rfl

end ChainComplex
