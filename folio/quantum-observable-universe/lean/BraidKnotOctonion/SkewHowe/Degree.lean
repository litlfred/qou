import BraidKnotOctonion.SkewHowe.Coinvariants
import BraidKnotOctonion.SkewHowe.SkewHowe
import BraidKnotOctonion.GhostWeightModule
import MathlibExt.QuantumExterior.Words

/-!
# The quantum exterior algebra in degree `K` as coinvariants of the Hecke algebra

Let `C = (R^n)^{⊗K}` and `F = (R^{n'})^{⊗K}` with Jimbo's braidings `Ř_a`. The map
`prodMap : C ⊗ F → QExt q n n'`, `e_x ⊗ e_y ↦ z_{x₁y₁} ⋯ z_{x_K y_K}`, has as its kernel the span of
the images of all `Ř_a ⊗ 1 + 1 ⊗ Ř_a⁻¹` (`ker_prodMap`), when `q + q⁻¹` is a unit. So the part of
degree `K` of the quantum exterior algebra is `C ⊗_H F`, with `H` acting on `F` through
`σ ↦ -σ⁻¹`.

The relations of Cautis–Kamnitzer–Morrison use the symmetric tensors `x_i ⊗ x_j + q x_j ⊗ x_i`,
`i < j`. These are the eigenvectors of `Ř(q⁻¹, q)`, so the Hecke algebra here has the parameter
`q⁻¹`.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior
open scoped TensorProduct

variable {R : Type*} [CommRing R] (q : Rˣ) {n n' m : ℕ}

/-- The basis tensor of a word. -/
def ket {d K : ℕ} (x : Fin K → Fin d) : Tensor R d K := Pi.single x 1

/-- The basis tensor of a word in the letters `(i, j)`. -/
noncomputable def pairKet {K : ℕ} (g : Fin K → Fin n × Fin n') : Tensor R n K ⊗[R] Tensor R n' K :=
  ket (fun k => (g k).1) ⊗ₜ ket fun k => (g k).2

/-- The word `g` with the letters `A`, `B` in the places `a`, `a + 1`. -/
def upd {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) (A B : α) : Fin (m + 1) → α :=
  Function.update (Function.update g a.castSucc A) a.succ B

theorem upd_castSucc {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) (A B : α) :
    upd a g A B a.castSucc = A := by
  simp [upd, Function.update_of_ne (Fin.castSucc_lt_succ (i := a)).ne]

theorem upd_succ {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) (A B : α) :
    upd a g A B a.succ = B := by simp [upd]

theorem upd_of_ne {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) (A B : α) {k : Fin (m + 1)}
    (h : k ≠ a.castSucc) (h' : k ≠ a.succ) : upd a g A B k = g k := by simp [upd, h, h']

theorem upd_comp {α β : Type*} (f : α → β) (a : Fin m) (g : Fin (m + 1) → α) (A B : α) :
    (fun k => f (upd a g A B k)) = upd a (fun k => f (g k)) (f A) (f B) := by
  funext k
  by_cases h : k = a.castSucc
  · subst h; simp only [upd_castSucc]
  by_cases h' : k = a.succ
  · subst h'; simp only [upd_succ]
  · simp only [upd_of_ne _ _ _ _ h h']

theorem upd_swap {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) (A B : α) :
    upd a g A B ∘ Equiv.swap a.castSucc a.succ = upd a g B A := by
  funext k
  by_cases h : k = a.castSucc
  · subst h; simp only [Function.comp_apply, Equiv.swap_apply_left, upd_castSucc, upd_succ]
  by_cases h' : k = a.succ
  · subst h'; simp only [Function.comp_apply, Equiv.swap_apply_right, upd_castSucc, upd_succ]
  · simp only [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h h', upd_of_ne _ _ _ _ h h']

/-- The braiding on a basis tensor. -/
theorem braidEnd_ket {d : ℕ} (s si : R) (a : Fin m) (x : Fin (m + 1) → Fin d) (i l : Fin d) :
    braidEnd s si a (ket (upd a x i l)) =
      (if i = l then s else if i < l then s - si else 0) • ket (upd a x i l)
        + if i = l then 0 else (ket (upd a x l i) : Tensor R d (m + 1)) := by
  funext c
  rw [SiteRMatrix.braidEnd_apply]
  have hs : ket (R := R) (upd a x i l) (c ∘ Equiv.swap a.castSucc a.succ) = ket (upd a x l i) c := by
    simp only [ket, Pi.single_apply]
    congr 1
    rw [← upd_swap a x i l]
    refine propext ⟨fun h => ?_, fun h => ?_⟩
    · rw [← h]; funext k; simp
    · rw [h]; funext k; simp
  rw [hs]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hc : c = upd a x i l
  · subst hc
    simp only [upd_castSucc, upd_succ]
    split_ifs <;> simp
  · have h0 : ket (R := R) (upd a x i l) c = 0 := by simp [ket, hc]
    rw [h0, mul_zero, mul_zero, zero_add, zero_add]
    by_cases hc' : c = upd a x l i
    · subst hc'
      simp only [upd_castSucc, upd_succ, eq_comm (a := l)]
      split_ifs <;> rfl
    · have h1 : ket (R := R) (upd a x l i) c = 0 := by simp [ket, hc']
      rw [h1]
      split_ifs <;> simp [h1]

/-! ## Words -/

theorem ofFn_upd {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) :
    ∃ u v : List α, u.length = a ∧ v.length + 2 + a = m + 1 ∧
      ∀ A B, List.ofFn (upd a g A B) = u ++ A :: B :: v := by
  refine ⟨(List.ofFn g).take a, (List.ofFn g).drop (a + 2), ?_, ?_, fun A B => ?_⟩
  · simp; omega
  · simp; omega
  · refine List.ext_getElem ?_ fun k h1 h2 => ?_
    · simp; omega
    rw [List.getElem_ofFn]
    have ha : (List.take a (List.ofFn g)).length = a := by simp; omega
    have hk : k < m + 1 := by simpa using h1
    rcases lt_trichotomy k a with h | h | h
    · rw [List.getElem_append_left (by omega), List.getElem_take, List.getElem_ofFn,
        upd_of_ne]
      · exact fun h' => by have := congrArg Fin.val h'; simp at this; omega
      · exact fun h' => by have := congrArg Fin.val h'; simp at this; omega
    · subst h
      rw [List.getElem_append_right (by omega)]
      simp only [ha, Nat.sub_self, List.getElem_cons_zero]
      exact upd_castSucc a g A B
    · rw [List.getElem_append_right (by omega)]
      simp only [ha]
      obtain ⟨j, rfl⟩ : ∃ j, k = a + 1 + j := ⟨k - (a + 1), by omega⟩
      rcases j with _ | j
      · simp only [show (a : ℕ) + 1 + 0 - a = 0 + 1 by omega, List.getElem_cons_succ,
          List.getElem_cons_zero]
        exact upd_succ a g A B
      · simp only [show (a : ℕ) + 1 + (j + 1) - a = j + 1 + 1 by omega, List.getElem_cons_succ,
          List.getElem_drop, List.getElem_ofFn]
        rw [upd_of_ne]
        · congr 1; ext; simp; try omega
        · exact fun h' => by have := congrArg Fin.val h'; simp at this; omega
        · exact fun h' => by have := congrArg Fin.val h'; simp at this

/-- The braid relation of the coinvariants on a pair of letters. -/
theorem exists_upd {α : Type*} (u v : List α) (A B : α) (h : u.length + 2 + v.length = m + 1) :
    ∃ (a : Fin m) (g : Fin (m + 1) → α), ∀ A' B', List.ofFn (upd a g A' B') = u ++ A' :: B' :: v := by
  have hl : (u ++ A :: B :: v).length = m + 1 := by simp; omega
  refine ⟨⟨u.length, by omega⟩, fun k => (u ++ A :: B :: v)[(k : ℕ)]'(by omega), fun A' B' => ?_⟩
  obtain ⟨u', v', hu, hv, H⟩ := ofFn_upd (⟨u.length, by omega⟩ : Fin m)
    (fun k => (u ++ A :: B :: v)[(k : ℕ)]'(by omega))
  have h0 := H A B
  have e : upd (⟨u.length, by omega⟩ : Fin m)
      (fun k : Fin (m + 1) => (u ++ A :: B :: v)[(k : ℕ)]'(by omega)) A B
      = fun k : Fin (m + 1) => (u ++ A :: B :: v)[(k : ℕ)]'(by omega) := by
    funext k
    by_cases h1 : k = (⟨u.length, by omega⟩ : Fin m).castSucc
    · subst h1; rw [upd_castSucc]; simp
    by_cases h2 : k = (⟨u.length, by omega⟩ : Fin m).succ
    · subst h2; rw [upd_succ]; simp
    · rw [upd_of_ne _ _ _ _ h1 h2]
  have e2 : List.ofFn (fun k : Fin (m + 1) => (u ++ A :: B :: v)[(k : ℕ)]'(by omega))
      = u ++ A :: B :: v := by
    refine List.ext_getElem (by simp; omega) fun k _ _ => by rw [List.getElem_ofFn]
  rw [e, e2] at h0
  obtain ⟨h3, h4⟩ := List.append_inj h0 (by simpa using hu.symm)
  rw [H, h3]
  simp only [List.cons.injEq, true_and] at h4
  rw [h4]

/-! ## The braid relation and the quadratic relations -/

/-- The diagonal coefficient of `Ř(q⁻¹, q)`. -/
def diagCoeff {d : ℕ} (i l : Fin d) : R :=
  if i = l then ((q⁻¹ : Rˣ) : R) else if i < l then ((q⁻¹ : Rˣ) : R) - q else 0

/-- The braid relation for a function of two letters. -/
def BraidRel {M : Type*} [AddCommGroup M] [Module R M]
    (φ : Fin n × Fin n' → Fin n × Fin n' → M) : Prop :=
  ∀ i l j p, (diagCoeff q i l + diagCoeff q j p - (((q⁻¹ : Rˣ) : R) - q)) • φ (i, j) (l, p)
    + (if i = l then 0 else φ (l, j) (i, p)) + (if j = p then 0 else φ (i, p) (l, j)) = 0

section Relations

variable {q} {M : Type*} [AddCommGroup M] [Module R M] {φ : Fin n × Fin n' → Fin n × Fin n' → M}

theorem q_mul_inv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv

/-- **The braid relation gives the quadratic relations** when `q + q⁻¹` is a unit. -/
theorem BraidRel.quad (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (h : BraidRel q φ)
    {r : (Fin n × Fin n') × (Fin n × Fin n') →₀ R} (hr : Quad q r) :
    Finsupp.linearCombination R (fun p => φ p.1 p.2) r = 0 := by
  have e := q_mul_inv (q := q)
  unfold BraidRel diagCoeff at h
  cases hr with
  | sq i j =>
    have := h i i j j
    simp only [if_true, add_zero] at this
    simp only [Finsupp.linearCombination_single, one_smul]
    refine h2.smul_left_cancel.1 ?_
    rw [smul_zero, ← this]
    module
  | col j hl =>
    rename_i i l
    have := h i l j j
    simp only [if_true, if_neg hl.ne, if_pos hl, add_zero] at this
    simp only [map_add, map_smul, Finsupp.linearCombination_single, one_smul]
    generalize ((q⁻¹ : Rˣ) : R) = p at *
    have := congrArg (fun x => (q : R) • x) this
    simp only [smul_zero] at this
    rw [← this]
    match_scalars <;> grind
  | row i hl =>
    rename_i j l
    have := h i i j l
    simp only [if_true, if_neg hl.ne, if_pos hl, add_zero] at this
    simp only [map_add, map_smul, Finsupp.linearCombination_single, one_smul]
    generalize ((q⁻¹ : Rˣ) : R) = p at *
    have := congrArg (fun x => (q : R) • x) this
    simp only [smul_zero] at this
    rw [← this]
    match_scalars <;> grind
  | comm h1 h3 =>
    rename_i i l j p
    have := h i l p j
    simp only [if_neg h1.ne, if_neg h3.ne', if_pos h1, if_neg h3.not_gt] at this
    simp only [map_add, Finsupp.linearCombination_single, one_smul]
    rw [← this]
    module
  | cross h1 h3 =>
    rename_i i l j p
    have := h i l p j
    simp only [if_neg h1.ne, if_neg h3.ne, if_pos h1, if_pos h3] at this
    simp only [map_add, map_sub, map_smul, Finsupp.linearCombination_single, one_smul]
    rw [← this]
    module

/-- The quadratic relations give the braid relation. -/
theorem braidRel_of_quad
    (h : ∀ r, Quad q r → Finsupp.linearCombination R (fun p => φ p.1 p.2) r = 0) :
    BraidRel q φ := by
  have e := q_mul_inv (q := q)
  intro i l j p
  unfold diagCoeff
  have col : ∀ {i l} (j) (_ : i < l), φ (i, j) (l, j) + (q : R) • φ (l, j) (i, j) = 0 :=
    fun j hl => by simpa using h _ (Quad.col j hl)
  have row : ∀ (i) {j p} (_ : j < p), φ (i, j) (i, p) + (q : R) • φ (i, p) (i, j) = 0 :=
    fun i _ _ hl => by simpa using h _ (Quad.row i hl)
  have comm : ∀ {i l j p} (_ : i < l) (_ : j < p), φ (i, j) (l, p) + φ (l, p) (i, j) = 0 :=
    fun h1 h2 => by simpa using h _ (Quad.comm h1 h2)
  have cross : ∀ {i l j p} (_ : i < l) (_ : p < j), φ (i, j) (l, p) + φ (l, p) (i, j)
      - ((q : R) - ((q⁻¹ : Rˣ) : R)) • φ (i, p) (l, j) = 0 :=
    fun h1 h2 => by
      have := h _ (Quad.cross h1 h2)
      simpa only [map_add, map_sub, map_smul, Finsupp.linearCombination_single, one_smul] using this
  generalize ((q⁻¹ : Rˣ) : R) = t at *
  rcases lt_trichotomy i l with h1 | rfl | h1 <;> rcases lt_trichotomy j p with h3 | rfl | h3
  · simp only [if_neg h1.ne, if_neg h3.ne, if_pos h1, if_pos h3]
    rw [← cross h1 h3]; module
  · simp only [if_neg h1.ne, if_pos h1, if_true, add_zero]
    have := congrArg (fun x => t • x) (col j h1)
    simp only [smul_zero] at this
    rw [← this]
    match_scalars <;> grind
  · simp only [if_neg h1.ne, if_neg h3.ne', if_pos h1, if_neg h3.not_gt]
    rw [← comm h1 h3]; module
  · simp only [if_neg h3.ne, if_pos h3, if_true, add_zero]
    have := congrArg (fun x => t • x) (row i h3)
    simp only [smul_zero] at this
    rw [← this]
    match_scalars <;> grind
  · have := h _ (Quad.sq i j)
    simp only [Finsupp.linearCombination_single, one_smul] at this
    simp [this]
  · simp only [if_neg h3.ne', if_neg h3.not_gt, if_true, add_zero]
    rw [← row i h3]; module
  · simp only [if_neg h1.ne', if_neg h3.ne, if_neg h1.not_gt, if_pos h3]
    rw [← comm h1 h3]; module
  · simp only [if_neg h1.ne', if_neg h1.not_gt, if_true, add_zero]
    rw [← col j h1]; module
  · simp only [if_neg h1.ne', if_neg h3.ne', if_neg h1.not_gt, if_neg h3.not_gt]
    have a := cross h1 h3
    have b := comm h1 h3
    have : φ (l, p) (i, j) = - φ (i, j) (l, p) := eq_neg_of_add_eq_zero_left b
    rw [this] at a
    rw [← a]; module

end Relations

/-! ## The natural map -/

/-- The words as a basis of `C ⊗ F`. -/
noncomputable def pairBasis (K : ℕ) : Module.Basis ((Fin K → Fin n) × (Fin K → Fin n')) R
    (Tensor R n K ⊗[R] Tensor R n' K) :=
  (Pi.basisFun R _).tensorProduct (Pi.basisFun R _)

theorem pairBasis_eq {K : ℕ} (g : Fin K → Fin n × Fin n') :
    pairBasis (R := R) K (fun k => (g k).1, fun k => (g k).2) = pairKet g := by
  rw [pairBasis, Module.Basis.tensorProduct_apply, Pi.basisFun_apply, Pi.basisFun_apply]
  rfl

theorem pairKet_ext {K : ℕ} {M : Type*} [AddCommMonoid M] [Module R M]
    {f f' : Tensor R n K ⊗[R] Tensor R n' K →ₗ[R] M} (h : ∀ g, f (pairKet g) = f' (pairKet g)) :
    f = f' :=
  (pairBasis K).ext fun p => by
    have := h fun k => (p.1 k, p.2 k)
    rwa [← pairBasis_eq] at this

variable (R n n') in
/-- A basis tensor as a word of pairs. -/
noncomputable def toWords (K : ℕ) : Tensor R n K ⊗[R] Tensor R n' K →ₗ[R] Words R n n' :=
  (pairBasis K).constr R fun p => Finsupp.single (List.ofFn fun k => (p.1 k, p.2 k)) 1

theorem toWords_pairKet {K : ℕ} (g : Fin K → Fin n × Fin n') :
    toWords R n n' K (pairKet g) = Finsupp.single (List.ofFn g) 1 := by
  rw [← pairBasis_eq, toWords, Module.Basis.constr_basis]

variable (R n n') in
/-- A word of length `K` as a basis tensor. -/
noncomputable def ofWords (K : ℕ) : Words R n n' →ₗ[R] Tensor R n K ⊗[R] Tensor R n' K :=
  Finsupp.linearCombination R fun w =>
    if h : w.length = K then pairKet fun k => w[(k : ℕ)]'(by omega) else 0

theorem ofWords_ofFn {K : ℕ} (g : Fin K → Fin n × Fin n') :
    ofWords R n n' K (Finsupp.single (List.ofFn g) 1) = pairKet g := by
  rw [ofWords, Finsupp.linearCombination_single, one_smul, dif_pos (by simp)]
  congr 1
  funext k
  rw [List.getElem_ofFn]

theorem ofWords_toWords {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    ofWords R n n' K (toWords R n n' K w) = w := by
  suffices H : ofWords R n n' K ∘ₗ toWords R n n' K = LinearMap.id from LinearMap.congr_fun H w
  exact pairKet_ext fun g => by
    rw [LinearMap.comp_apply, toWords_pairKet, ofWords_ofFn, LinearMap.id_apply]

theorem lengthPart_toWords {K : ℕ} (w : Tensor R n K ⊗[R] Tensor R n' K) :
    lengthPart K (toWords R n n' K w) = toWords R n n' K w := by
  suffices H : lengthPart K ∘ₗ toWords R n n' K = toWords R n n' K from LinearMap.congr_fun H w
  exact pairKet_ext fun g => by
    rw [LinearMap.comp_apply, toWords_pairKet, lengthPart_single, if_pos (by simp)]

variable (n n') in
/-- **The natural map** `e_x ⊗ e_y ↦ z_{x₁y₁} ⋯ z_{x_K y_K}`. -/
noncomputable def prodMap (K : ℕ) : Tensor R n K ⊗[R] Tensor R n' K →ₗ[R] QExt q n n' :=
  wordMap q n n' ∘ₗ toWords R n n' K

theorem prodMap_pairKet {K : ℕ} (g : Fin K → Fin n × Fin n') :
    prodMap q n n' K (pairKet g) = (List.ofFn fun k => gen q (g k).1 (g k).2).prod := by
  rw [prodMap, LinearMap.comp_apply, toWords_pairKet, wordMap_single, one_smul, wordProd,
    List.map_ofFn]
  rfl

/-! ## The braids -/

/-- `Ř_a ⊗ 1 + 1 ⊗ Ř_a⁻¹` for the parameter `q⁻¹`. -/
noncomputable def strandRel (a : Fin m) :
    Module.End R (Tensor R n (m + 1) ⊗[R] Tensor R n' (m + 1)) :=
  TensorProduct.map (braidEnd ((q⁻¹ : Rˣ) : R) q a) 1
    + TensorProduct.map 1 (braidEnd ((q⁻¹ : Rˣ) : R) q a) - (((q⁻¹ : Rˣ) : R) - q) • 1

theorem strandRel_pairKet (a : Fin m) (g : Fin (m + 1) → Fin n × Fin n') (i l : Fin n)
    (j p : Fin n') : strandRel (R := R) q a (pairKet (upd a g (i, j) (l, p))) =
      (diagCoeff q i l + diagCoeff q j p - (((q⁻¹ : Rˣ) : R) - q)) • pairKet (upd a g (i, j) (l, p))
        + (if i = l then 0 else pairKet (upd a g (l, j) (i, p)))
        + (if j = p then 0 else pairKet (upd a g (i, p) (l, j))) := by
  have e : ∀ i l j p, pairKet (R := R) (upd a g (i, j) (l, p)) =
      ket (upd a (fun k => (g k).1) i l) ⊗ₜ ket (upd a (fun k => (g k).2) j p) := fun i l j p => by
    rw [pairKet, upd_comp Prod.fst, upd_comp Prod.snd]
  simp only [e, strandRel, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
    TensorProduct.map_tmul, Module.End.one_apply, braidEnd_ket, TensorProduct.add_tmul,
    TensorProduct.tmul_add, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul]
  unfold diagCoeff
  split_ifs <;> (try simp only [TensorProduct.zero_tmul, TensorProduct.tmul_zero, add_zero]) <;>
    module

variable (n n' m) in
/-- The span of the images of the braid relations. -/
noncomputable def strandSpan : Submodule R (Tensor R n (m + 1) ⊗[R] Tensor R n' (m + 1)) :=
  ⨆ a : Fin m, LinearMap.range (strandRel q a)

theorem upd_self {α : Type*} (a : Fin m) (g : Fin (m + 1) → α) :
    upd a g (g a.castSucc) (g a.succ) = g := by simp [upd]

/-- **The part of degree `m + 1`**: the kernel of the natural map is spanned by the images of
`Ř_a ⊗ 1 + 1 ⊗ Ř_a⁻¹`. -/
theorem ker_prodMap (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    LinearMap.ker (prodMap q n n' (m + 1)) = strandSpan q n n' m := by
  apply le_antisymm
  · intro w hw
    have h1 := (wordMap_eq_zero_iff_length (lengthPart_toWords w)).1 (LinearMap.mem_ker.1 hw)
    rw [← ofWords_toWords w]
    refine Submodule.span_le (p := (strandSpan q n n' m).comap (ofWords R n n' (m + 1))).2 ?_ h1
    rintro _ ⟨u, v, r, hr, hK, rfl⟩
    rcases isEmpty_or_nonempty (Fin n × Fin n') with he | ⟨⟨A⟩⟩
    · have : r = 0 := Finsupp.ext fun p => (he.false p.1).elim
      rw [this, map_zero]; exact Submodule.zero_mem _
    obtain ⟨a, g, hg⟩ := exists_upd u v A A hK
    rw [SetLike.mem_coe, Submodule.mem_comap, ← Submodule.Quotient.mk_eq_zero]
    have hφ : BraidRel q fun A B => (strandSpan q n n' m).mkQ (pairKet (upd a g A B)) := by
      intro i l j p
      have := (Submodule.Quotient.mk_eq_zero (strandSpan q n n' m)).2
        (Submodule.mem_iSup_of_mem a ⟨pairKet (upd a g (i, j) (l, p)), rfl⟩)
      rw [strandRel_pairKet, ← Submodule.mkQ_apply] at this
      refine Eq.trans ?_ this
      simp only [map_add, map_smul, apply_ite (strandSpan q n n' m).mkQ, map_zero]
    have := hφ.quad h2 hr
    rw [← this, ← Submodule.mkQ_apply]
    suffices H : (strandSpan q n n' m).mkQ ∘ₗ ofWords R n n' (m + 1) ∘ₗ place u v =
        Finsupp.linearCombination R fun p : (Fin n × Fin n') × (Fin n × Fin n') =>
          (strandSpan q n n' m).mkQ (pairKet (upd a g p.1 p.2)) from LinearMap.congr_fun H r
    refine Finsupp.lhom_ext' fun p => LinearMap.ext_ring ?_
    change (strandSpan q n n' m).mkQ (ofWords R n n' (m + 1) (place u v (Finsupp.single p 1)))
      = Finsupp.linearCombination R _ (Finsupp.single p 1)
    rw [place, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      Finsupp.linearCombination_single, one_smul, ← hg, ofWords_ofFn]
  · refine iSup_le fun a => ?_
    rintro _ ⟨w, rfl⟩
    rw [LinearMap.mem_ker, ← LinearMap.comp_apply, ← LinearMap.zero_apply (σ₁₂ := RingHom.id R) w]
    congr 1
    refine pairKet_ext fun g => ?_
    obtain ⟨u, v, _, _, H⟩ := ofFn_upd a g
    have hφ : BraidRel q fun A B => prodMap q n n' (m + 1) (pairKet (upd a g A B)) := by
      refine braidRel_of_quad fun r hr => ?_
      rw [← wordMap_place u v hr]
      suffices E : (wordMap q n n') ∘ₗ place u v =
          Finsupp.linearCombination R fun p : (Fin n × Fin n') × (Fin n × Fin n') =>
            prodMap q n n' (m + 1) (pairKet (upd a g p.1 p.2)) from (LinearMap.congr_fun E r).symm
      refine Finsupp.lhom_ext' fun p => LinearMap.ext_ring ?_
      change wordMap q n n' (place u v (Finsupp.single p 1))
        = Finsupp.linearCombination R _ (Finsupp.single p 1)
      rw [place, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
        Finsupp.linearCombination_single, one_smul, ← H, prodMap, LinearMap.comp_apply,
        toWords_pairKet]
    have := hφ (g a.castSucc).1 (g a.succ).1 (g a.castSucc).2 (g a.succ).2
    rw [LinearMap.comp_apply, LinearMap.zero_apply]
    refine Eq.trans ?_ this
    conv_lhs => rw [← upd_self a g]
    rw [strandRel_pairKet]
    simp only [map_add, map_smul, apply_ite (prodMap q n n' (m + 1)), map_zero]

end QOU.SkewHowe
