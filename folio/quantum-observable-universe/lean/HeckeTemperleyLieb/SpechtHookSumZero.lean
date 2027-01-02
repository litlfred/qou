import HeckeTemperleyLieb.SpechtRecognition

/-!
# The hook Specht module `S^(2,1)` as the vectors of sum zero

Over every commutative ring `R` the Specht module of the partition `(2,1)` is the
representation of `S_3` on the vectors `x` in `R^3` with `x_0 + x_1 + x_2 = 0`
(`hookEquiv`). The map sends a tabloid to the unit vector of the label in its second row.

* `permRep`: `S_n` permutes the coordinates of `R^n`;
* `sumZeroRep`: its restriction to the vectors of sum zero;
* `hookEquiv`, `hookEquiv_equivariant`: the isomorphism `S^(2,1) = sum-zero vectors`.

-- Ref: [james1984representation] G. James, A. Kerber, *The representation theory of the
--   symmetric group*, §7.1.
-/

open scoped BigOperators

namespace QOU.BraidKnot.SpechtHook

open Equiv (Perm)
open Specht SpechtClassification SpechtSign

/-- The partition `(2,1)`. -/
def hook : YoungDiagram := YoungDiagram.ofRowLens [2, 1] (by decide)

theorem nOf_hook : nOf hook = 3 := by decide

lemma mem_hook (c : ℕ × ℕ) : c ∈ hook.cells ↔ c = (0, 0) ∨ c = (0, 1) ∨ c = (1, 0) := by
  have h : hook.cells = {(0, 0), (0, 1), (1, 0)} := by decide
  rw [h]
  simp

/-- `S_n` permutes the coordinates of `R^n`: `(g x)_i = x_{g⁻¹ i}`. -/
def permRep (R : Type) [CommRing R] (n : ℕ) : Representation R (Perm (Fin n)) (Fin n → R) where
  toFun g :=
    { toFun := fun x i => x (g⁻¹ i)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  map_one' := rfl
  map_mul' g g' := by
    refine LinearMap.ext fun x => funext fun i => ?_
    show x ((g * g')⁻¹ i) = x (g'⁻¹ (g⁻¹ i))
    rw [mul_inv_rev]
    rfl

@[simp] lemma permRep_apply {R : Type} [CommRing R] {n : ℕ} (g : Perm (Fin n)) (x : Fin n → R)
    (i : Fin n) : permRep R n g x i = x (g⁻¹ i) := rfl

/-- The vectors of sum zero. -/
def sumZero (R : Type) [CommRing R] (n : ℕ) : Submodule R (Fin n → R) where
  carrier := {x | ∑ i, x i = 0}
  add_mem' {x y} hx hy := by
    show ∑ i, (x i + y i) = 0
    rw [Finset.sum_add_distrib, show ∑ i, x i = 0 from hx, show ∑ i, y i = 0 from hy, add_zero]
  zero_mem' := by simp
  smul_mem' c x hx := by
    show ∑ i, c * x i = 0
    rw [← Finset.mul_sum, show ∑ i, x i = 0 from hx, mul_zero]

lemma sum_permRep {R : Type} [CommRing R] {n : ℕ} (g : Perm (Fin n)) (x : Fin n → R) :
    ∑ i, permRep R n g x i = ∑ i, x i :=
  Equiv.sum_comp g⁻¹ x

/-- `S_n` on the vectors of sum zero. -/
def sumZeroRep (R : Type) [CommRing R] (n : ℕ) :
    Representation R (Perm (Fin n)) (sumZero R n) where
  toFun g := (permRep R n g).restrict fun x hx => by
    show ∑ i, permRep R n g x i = 0
    rw [sum_permRep]
    exact hx
  map_one' := rfl
  map_mul' g g' := by
    refine LinearMap.ext fun x => Subtype.ext ?_
    show permRep R n (g * g') x.1 = permRep R n g (permRep R n g' x.1)
    rw [map_mul]
    rfl

@[simp] lemma sumZeroRep_coe {R : Type} [CommRing R] {n : ℕ} (g : Perm (Fin n))
    (x : sumZero R n) : (sumZeroRep R n g x : Fin n → R) = permRep R n g x := rfl

/-! ### The three labels of a tableau of shape `(2,1)` -/

/-- The row function of a tableau, on `Fin n`. -/
def rowFn {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) (t : Tableau μ) : Fin n → ℕ :=
  fun i => rowPattern t (finCongr h.symm i)

/-- A tableau of shape `(2,1)` has labels `a` and `b` in its first column, with `b` in the
second row, and the label `c` in its second column. -/
lemma exists_labels {n : ℕ} (h : nOf hook = n) (t : Tableau hook) :
    ∃ a b c : Fin n, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ (∀ i, i = a ∨ i = b ∨ i = c) ∧
      (colFn h t a = 0 ∧ colFn h t b = 0 ∧ colFn h t c = 1) ∧
      (rowFn h t a = 0 ∧ rowFn h t b = 1 ∧ rowFn h t c = 0) := by
  subst h
  have hA : ((0, 0) : ℕ × ℕ) ∈ hook.cells := (mem_hook _).2 (Or.inl rfl)
  have hB : ((1, 0) : ℕ × ℕ) ∈ hook.cells := (mem_hook _).2 (Or.inr (Or.inr rfl))
  have hC : ((0, 1) : ℕ × ℕ) ∈ hook.cells := (mem_hook _).2 (Or.inr (Or.inl rfl))
  refine ⟨t.symm ⟨_, hA⟩, t.symm ⟨_, hB⟩, t.symm ⟨_, hC⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; have := congrArg Subtype.val (t.symm.injective h); simp at this
  · intro h; have := congrArg Subtype.val (t.symm.injective h); simp at this
  · intro h; have := congrArg Subtype.val (t.symm.injective h); simp at this
  · intro i
    rcases (mem_hook _).1 (t i).2 with h | h | h
    · exact Or.inl ((Equiv.eq_symm_apply t).2 (Subtype.ext h))
    · exact Or.inr (Or.inr ((Equiv.eq_symm_apply t).2 (Subtype.ext h)))
    · exact Or.inr (Or.inl ((Equiv.eq_symm_apply t).2 (Subtype.ext h)))
  · refine ⟨?_, ?_, ?_⟩ <;> simp [colFn, colPattern]
  · refine ⟨?_, ?_, ?_⟩ <;> simp [rowFn, rowPattern]

/-- A permutation of three letters that fixes one letter is the identity or the swap of the
other two. -/
lemma perm_three : ∀ (a b c : Fin 3), a ≠ b → a ≠ c → b ≠ c → ∀ π : Perm (Fin 3), π c = c →
    π = 1 ∨ π = Equiv.swap a b := by decide

lemma perm_of_colFn {h : nOf hook = 3} {t : Tableau hook} {a b c : Fin 3} (hab : a ≠ b)
    (hac : a ≠ c) (hbc : b ≠ c) (hall : ∀ i, i = a ∨ i = b ∨ i = c)
    (hc : colFn h t a = 0 ∧ colFn h t b = 0 ∧ colFn h t c = 1) {π : Perm (Fin 3)}
    (hπ : ∀ i, colFn h t (π i) = colFn h t i) : π = 1 ∨ π = Equiv.swap a b := by
  refine perm_three a b c hab hac hbc π ?_
  have h1 := hπ c
  rw [hc.2.2] at h1
  rcases hall (π c) with h2 | h2 | h2
  · rw [h2, hc.1] at h1; exact absurd h1 (by decide)
  · rw [h2, hc.2.1] at h1; exact absurd h1 (by decide)
  · exact h2

/-! ### Tabloids as unit vectors -/

/-- The row function of a tabloid. -/
def rowT {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) (d : Tabloid μ) : Fin n → ℕ :=
  Quotient.lift (s := rowEquiv μ) (rowFn h)
    (fun _ _ hst => funext fun i => congrFun hst (finCongr h.symm i)) d

lemma rowT_injective {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) :
    Function.Injective (rowT h : Tabloid μ → Fin n → ℕ) := by
  subst h
  intro d d'
  refine Quotient.inductionOn₂ d d' fun s t hst => ?_
  exact Quotient.sound (s := rowEquiv μ) (funext fun i => congrFun hst i)

lemma rowT_smul {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) (g : Perm (Fin n)) (d : Tabloid μ)
    (i : Fin n) : rowT h (transportPermHom h.symm g • d) i = rowT h d (g⁻¹ i) := by
  subst h
  refine Quotient.inductionOn d fun t => ?_
  rfl

section Map

variable (R : Type) [CommRing R]

/-- The linear map `M^(2,1) → R^3` that takes a tabloid to its row function, which is the unit
vector of the label in the second row. -/
noncomputable def rowMap {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) :
    Mtab (k := R) μ →ₗ[R] (Fin n → R) :=
  Finsupp.linearCombination R fun d i => ((rowT h d i : ℕ) : R)

lemma rowMap_single {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) (d : Tabloid μ) (c : R)
    (i : Fin n) : rowMap R h (Finsupp.single d c) i = c * ((rowT h d i : ℕ) : R) := by
  rw [rowMap, Finsupp.linearCombination_single]
  rfl

lemma rowMap_rep {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) (g : Perm (Fin n))
    (x : Mtab (k := R) μ) :
    rowMap R h (Mtab.rep μ (transportPermHom h.symm g) x) = permRep R n g (rowMap R h x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | single d c =>
    funext i
    rw [Mtab.rep_single, rowMap_single, permRep_apply, rowMap_single, rowT_smul]

lemma rowMap_injective (h : nOf hook = 3) : Function.Injective (rowMap R h) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  ext d
  have key : ∃ b : Fin 3, ∀ d', rowT h d' b = if d' = d then 1 else 0 := by
    obtain ⟨t, rfl⟩ := Quotient.exists_rep d
    obtain ⟨a, b, c, hab, hac, hbc, hall, -, hr⟩ := exists_labels h t
    refine ⟨b, fun d' => ?_⟩
    split_ifs with hd
    · rw [hd]; exact hr.2.1
    · obtain ⟨s, rfl⟩ := Quotient.exists_rep d'
      obtain ⟨a', b', c', hab', hac', hbc', hall', -, hr'⟩ := exists_labels h s
      show rowFn h s b = 0
      rcases hall' b with h1 | h1 | h1
      · rw [h1]; exact hr'.1
      · refine absurd (rowT_injective h (funext fun i => ?_)) hd
        show rowFn h s i = rowFn h t i
        have h0 : ∀ (u : Tableau hook) (a b c : Fin 3), (∀ i, i = a ∨ i = b ∨ i = c) →
            (rowFn h u a = 0 ∧ rowFn h u b = 1 ∧ rowFn h u c = 0) →
            ∀ i, rowFn h u i = if i = b then 1 else 0 := by
          intro u a b c hall hr i
          split_ifs with hi
          · rw [hi]; exact hr.2.1
          · rcases hall i with h2 | h2 | h2
            · rw [h2]; exact hr.1
            · exact absurd h2 hi
            · rw [h2]; exact hr.2.2
        rw [h0 s a' b' c' hall' hr', h0 t a b c hall hr, h1]
      · rw [h1]; exact hr'.2.2
  obtain ⟨b, hb⟩ := key
  have h1 := congrFun hx b
  rw [rowMap, Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply] at h1
  rw [Finset.sum_eq_single d] at h1
  · simpa [hb] using h1
  · intro d' _ hd'
    simp [hb, hd']
  · intro hd
    simp [Finsupp.notMem_support_iff.1 hd]

/-- The polytabloid goes to the difference of two unit vectors. -/
lemma rowMap_polytabloid (h : nOf hook = 3) (t : Tableau hook) {a b c : Fin 3} (hab : a ≠ b)
    (hac : a ≠ c) (hbc : b ≠ c) (hall : ∀ i, i = a ∨ i = b ∨ i = c)
    (hc : colFn h t a = 0 ∧ colFn h t b = 0 ∧ colFn h t c = 1)
    (hr : rowFn h t a = 0 ∧ rowFn h t b = 1 ∧ rowFn h t c = 0) :
    rowMap R h (polytabloid t) = fun i => if i = b then 1 else if i = a then -1 else 0 := by
  have hmem : ∀ π : Perm (Fin 3), transportPermHom h.symm π ∈ colStab t ↔
      ∀ i, colFn h t (π i) = colFn h t i := by
    intro π
    rw [mem_colStab]
    constructor
    · intro hp i
      have := congrFun hp (finCongr h.symm (π i))
      rw [arrow_smul_apply] at this
      have h2 : (transportPermHom h.symm π).symm (finCongr h.symm (π i)) = finCongr h.symm i := by
        rw [Equiv.symm_apply_eq]
        exact Fin.ext rfl
      rw [h2] at this
      exact this.symm
    · intro hp
      funext j
      rw [arrow_smul_apply]
      have := hp (finCongr h ((transportPermHom h.symm π).symm j))
      have h2 : finCongr h.symm (π (finCongr h ((transportPermHom h.symm π).symm j))) = j := by
        have : transportPermHom h.symm π ((transportPermHom h.symm π).symm j) = j :=
          Equiv.apply_symm_apply _ _
        exact this
      unfold colFn at this
      rw [h2] at this
      exact this.symm
  have hs : transportPermHom h.symm (Equiv.swap a b) ∈ colStab t := by
    rw [hmem]
    intro i
    rcases hall i with rfl | rfl | rfl
    · rw [Equiv.swap_apply_left, hc.1, hc.2.1]
    · rw [Equiv.swap_apply_right, hc.1, hc.2.1]
    · rw [Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm]
  have hne : (1 : colStab t) ≠ ⟨_, hs⟩ := by
    intro h1
    have h2 := congrArg Subtype.val h1
    have h3 : transportPermHom h.symm (1 : Perm (Fin 3)) =
        transportPermHom h.symm (Equiv.swap a b) := by rw [map_one]; exact h2
    have h4 := congrArg (fun p => (p (finCongr h.symm a)).val) h3
    have h5 : a = Equiv.swap a b a := Fin.ext h4
    rw [Equiv.swap_apply_left] at h5
    exact hab h5
  have huniv : (Finset.univ : Finset (colStab t)) = {1, ⟨_, hs⟩} := by
    ext π
    obtain ⟨π, hπ⟩ := π
    obtain ⟨g, rfl⟩ := transportPermHom_surjective h.symm π
    simp only [Finset.mem_univ, Finset.mem_insert, Finset.mem_singleton, true_iff]
    rcases perm_of_colFn hab hac hbc hall hc ((hmem g).1 hπ) with rfl | rfl
    · exact Or.inl (Subtype.ext (map_one _))
    · exact Or.inr rfl
  have hsign : Perm.sign (transportPermHom h.symm (Equiv.swap a b)) = -1 := by
    have : transportPermHom h.symm (Equiv.swap a b) =
        (finCongr h.symm).permCongr (Equiv.swap a b) := Equiv.ext fun _ => Fin.ext rfl
    rw [this, Perm.sign_permCongr, Perm.sign_swap hab]
  unfold polytabloid
  rw [huniv, Finset.sum_pair hne, map_add, map_zsmul, map_zsmul]
  funext i
  rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply]
  show ((Perm.sign (1 : Perm (Fin (nOf hook))) : ℤˣ) : ℤ) •
      rowMap R h (Finsupp.single (Tabloid.mk ((1 : Perm (Fin (nOf hook))) • t)) 1) i +
    ((Perm.sign (transportPermHom h.symm (Equiv.swap a b)) : ℤˣ) : ℤ) •
      rowMap R h (Finsupp.single (transportPermHom h.symm (Equiv.swap a b) • Tabloid.mk t) 1) i = _
  rw [hsign, rowMap_single, rowMap_single, rowT_smul, one_smul, map_one]
  show ((1 : ℤˣ) : ℤ) • (1 * ((rowFn h t i : ℕ) : R)) +
    ((-1 : ℤˣ) : ℤ) • (1 * ((rowFn h t ((Equiv.swap a b)⁻¹ i) : ℕ) : R)) = _
  rw [Equiv.swap_inv]
  rcases hall i with rfl | rfl | rfl
  · rw [Equiv.swap_apply_left, hr.1, hr.2.1]; simp [hab]
  · rw [Equiv.swap_apply_right, hr.1, hr.2.1]; simp
  · rw [Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm, hr.2.2]; simp [hac.symm, hbc.symm]

lemma rowMap_mem (h : nOf hook = 3) (x : SpechtSubmodule (k := R) hook) :
    rowMap R h x.1 ∈ sumZero R 3 := by
  have hle : SpechtSubmodule (k := R) hook ≤ (sumZero R 3).comap (rowMap R h) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨t, rfl⟩
    obtain ⟨a, b, c, hab, hac, hbc, hall, hc, hr⟩ := exists_labels h t
    show ∑ i, rowMap R h (polytabloid t) i = 0
    rw [rowMap_polytabloid R h t hab hac hbc hall hc hr]
    have huniv : (Finset.univ : Finset (Fin 3)) = {a, b, c} := by
      ext i; simpa using hall i
    rw [huniv, Finset.sum_insert (by simp [hab, hac]), Finset.sum_pair hbc]
    simp [hab, hac.symm, hbc.symm]
  exact hle x.2

/-- The map `S^(2,1) → {x : x_0 + x_1 + x_2 = 0}`. -/
noncomputable def hookMap (h : nOf hook = 3) : SpechtSubmodule (k := R) hook →ₗ[R] sumZero R 3 :=
  ((rowMap R h).comp (SpechtSubmodule (k := R) hook).subtype).codRestrict _ (rowMap_mem R h)

lemma hookMap_equivariant (h : nOf hook = 3) (g : Perm (Fin 3))
    (x : SpechtSubmodule (k := R) hook) :
    hookMap R h (spechtRepAt h g x) = sumZeroRep R 3 g (hookMap R h x) :=
  Subtype.ext (rowMap_rep R h g x.1)

lemma hookMap_bijective (h : nOf hook = 3) : Function.Bijective (hookMap R h) := by
  constructor
  · intro x y hxy
    exact Subtype.ext (rowMap_injective R h (congrArg Subtype.val hxy))
  · intro y
    obtain ⟨t, -⟩ := exists_tableau nOf_hook
    obtain ⟨a, b, c, hab, hac, hbc, hall, hc, hr⟩ := exists_labels h t
    have hy : ∑ i, y.1 i = 0 := y.2
    refine ⟨y.1 b • poly R t + y.1 c • spechtRepAt h (Equiv.swap b c) (poly R t), ?_⟩
    apply Subtype.ext
    rw [map_add, map_smul, map_smul, hookMap_equivariant]
    have h1 : (hookMap R h (poly R t)).1 = _ := rowMap_polytabloid R h t hab hac hbc hall hc hr
    show y.1 b • (hookMap R h (poly R t)).1 + y.1 c • permRep R 3 (Equiv.swap b c)
      (hookMap R h (poly R t)).1 = y.1
    rw [h1]
    have huniv : (Finset.univ : Finset (Fin 3)) = {a, b, c} := by
      ext i; simpa using hall i
    rw [huniv, Finset.sum_insert (by simp [hab, hac]), Finset.sum_pair hbc] at hy
    funext i
    simp only [Pi.add_apply, Pi.smul_apply, permRep_apply, Equiv.swap_inv, smul_eq_mul]
    rcases hall i with rfl | rfl | rfl
    · simp only [Equiv.swap_apply_of_ne_of_ne hab hac, hab, if_false, if_true]
      linear_combination -hy
    · simp [Equiv.swap_apply_left, hbc.symm, hac.symm]
    · simp [Equiv.swap_apply_right, hbc.symm, hac.symm]

/-- **`S^(2,1)` is the module of vectors of sum zero in `R^3`**, over every commutative ring. -/
noncomputable def hookEquiv (h : nOf hook = 3) :
    SpechtSubmodule (k := R) hook ≃ₗ[R] sumZero R 3 :=
  LinearEquiv.ofBijective (hookMap R h) (hookMap_bijective R h)

theorem hookEquiv_equivariant (h : nOf hook = 3) (g : Perm (Fin 3))
    (x : SpechtSubmodule (k := R) hook) :
    hookEquiv R h (spechtRepAt h g x) = sumZeroRep R 3 g (hookEquiv R h x) :=
  hookMap_equivariant R h g x

end Map

end QOU.BraidKnot.SpechtHook
