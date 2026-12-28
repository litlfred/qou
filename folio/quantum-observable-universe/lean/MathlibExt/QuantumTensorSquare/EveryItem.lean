/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.QuantumTensorSquare.Classification
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.LinearAlgebra.LinearIndependent.Basic

/-!
# The submodules of two strands: every item in one statement

`symSpan` and `altSpan` are the spans of the `q`-symmetric and the `q`-antisymmetric vectors. They are free with these vectors as
bases, and complementary. The submodule `piece q p I J` is `I • symSpan ⊔ J • altSpan` (`piece_eq`), so `stable_iff` says that these are
the stable submodules (`strand_pair_submodules_every_item`). No `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumTensorSquare

open Finset

variable {R : Type*} [CommRing R] {n : ℕ} (q : Rˣ)

/-- The span of the `q`-symmetric vectors `s_{xy}`, `x ≤ y`. -/
def symSpan (n : ℕ) : Submodule R (Fin n → Fin n → R) :=
  Submodule.span R (Set.range fun i : {i : Fin n × Fin n // i.1 ≤ i.2} => sym q i.1.1 i.1.2)

/-- The span of the `q`-antisymmetric vectors `a_{xy}`, `x < y`. -/
def altSpan (n : ℕ) : Submodule R (Fin n → Fin n → R) :=
  Submodule.span R (Set.range fun i : {i : Fin n × Fin n // i.1 < i.2} => alt q i.1.1 i.1.2)

variable {q} {p : R}

theorem piece_eq (hp : p * ((q : R) ^ 2 + 1) = 1) (I J : Ideal R) :
    piece (n := n) q p I J = I • symSpan q n ⊔ J • altSpan q n := by
  refine le_antisymm (fun v hv => ?_) (sup_le (Submodule.smul_le.2 fun r hr v hv => ?_) (Submodule.smul_le.2 fun r hr v hv => ?_))
  · rw [eq_sum_part hp v]
    refine sum_mem fun x _ => sum_mem fun y _ => ?_
    rw [part]
    refine add_mem ?_ ?_
    · split_ifs with h
      · exact Submodule.mem_sup_left (Submodule.smul_mem_smul (hv.1 x y h) (Submodule.subset_span ⟨⟨(x, y), h⟩, rfl⟩))
      · exact zero_mem _
    · split_ifs with h
      · exact Submodule.mem_sup_right (Submodule.smul_mem_smul (hv.2 x y h) (Submodule.subset_span ⟨⟨(x, y), h⟩, rfl⟩))
      · exact zero_mem _
  · induction hv using Submodule.span_induction with
    | mem v h => obtain ⟨i, rfl⟩ := h; exact sym_mem_piece I J i.2 hr
    | zero => rw [smul_zero]; exact zero_mem _
    | add v w _ _ h1 h2 => rw [smul_add]; exact add_mem h1 h2
    | smul c v _ h => rw [smul_comm]; exact Submodule.smul_mem _ c h
  · induction hv using Submodule.span_induction with
    | mem v h => obtain ⟨i, rfl⟩ := h; exact alt_mem_piece I J i.2 hr
    | zero => rw [smul_zero]; exact zero_mem _
    | add v w _ _ h1 h2 => rw [smul_add]; exact add_mem h1 h2
    | smul c v _ h => rw [smul_comm]; exact Submodule.smul_mem _ c h

/-- The coefficient of `s_{xy}` as a linear form. -/
def symL (q : Rˣ) (p : R) (x y : Fin n) : (Fin n → Fin n → R) →ₗ[R] R where
  toFun v := symCoeff q p v x y
  map_add' v w := by simp only [symCoeff, Pi.add_apply]; split_ifs <;> ring
  map_smul' c v := by simp only [symCoeff, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- The coefficient of `a_{xy}` as a linear form. -/
def altL (q : Rˣ) (p : R) (x y : Fin n) : (Fin n → Fin n → R) →ₗ[R] R where
  toFun v := altCoeff q p v x y
  map_add' v w := by simp only [altCoeff, Pi.add_apply]; ring
  map_smul' c v := by simp only [altCoeff, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- A family with dual linear forms is linearly independent. -/
theorem linearIndependent_of_dual {ι M : Type*} [DecidableEq ι] [AddCommGroup M] [Module R M] (v : ι → M) (f : ι → M →ₗ[R] R)
    (h : ∀ i j, f i (v j) = if i = j then 1 else 0) : LinearIndependent R v := by
  refine linearIndependent_iff'.2 fun s g hg i hi => ?_
  have := congrArg (f i) hg
  rw [map_sum, map_zero, sum_eq_single i] at this
  · rwa [map_smul, h, if_pos rfl, smul_eq_mul, mul_one] at this
  · intro j _ hj
    rw [map_smul, h, if_neg hj.symm, smul_zero]
  · exact fun hi' => absurd hi hi'

theorem sym_linearIndependent (hp : p * ((q : R) ^ 2 + 1) = 1) :
    LinearIndependent R fun i : {i : Fin n × Fin n // i.1 ≤ i.2} => sym q i.1.1 i.1.2 :=
  linearIndependent_of_dual _ (fun i => symL q p i.1.1 i.1.2) fun i j => by
    refine (symCoeff_sym hp j.2 i.2).trans (if_congr ?_ rfl rfl)
    rw [Subtype.ext_iff, Prod.ext_iff]

theorem alt_linearIndependent (hp : p * ((q : R) ^ 2 + 1) = 1) :
    LinearIndependent R fun i : {i : Fin n × Fin n // i.1 < i.2} => alt q i.1.1 i.1.2 :=
  linearIndependent_of_dual _ (fun i => altL q p i.1.1 i.1.2) fun i j => by
    refine (altCoeff_alt hp j.2 i.2).trans (if_congr ?_ rfl rfl)
    rw [Subtype.ext_iff, Prod.ext_iff]

theorem symSpan_isCompl_altSpan (hp : p * ((q : R) ^ 2 + 1) = 1) : IsCompl (symSpan q n) (altSpan q n : Submodule R _) := by
  have hS : symSpan q n = piece q p (⊤ : Ideal R) ⊥ := by rw [piece_eq hp, Submodule.top_smul, Submodule.bot_smul, sup_bot_eq]
  have hA : altSpan q n = piece q p (⊥ : Ideal R) ⊤ := by rw [piece_eq hp, Submodule.top_smul, Submodule.bot_smul, bot_sup_eq]
  refine ⟨Submodule.disjoint_def.2 fun v h1 h2 => ?_, codisjoint_iff.2 (eq_top_iff.2 fun v _ => ?_)⟩
  · rw [hS] at h1
    rw [hA] at h2
    rw [eq_sum_part hp v]
    refine sum_eq_zero fun x _ => sum_eq_zero fun y _ => ?_
    rw [part]
    have e1 : (if x ≤ y then symCoeff q p v x y • sym q x y else 0) = 0 := by
      split_ifs with h
      · rw [(Ideal.mem_bot).1 (h2.1 x y h), zero_smul]
      · rfl
    have e2 : (if x < y then altCoeff q p v x y • alt q x y else 0) = 0 := by
      split_ifs with h
      · rw [(Ideal.mem_bot).1 (h1.2 x y h), zero_smul]
      · rfl
    rw [e1, e2, add_zero]
  · have : v ∈ piece q p (⊤ : Ideal R) ⊤ := ⟨fun _ _ _ => trivial, fun _ _ _ => trivial⟩
    rwa [piece_eq hp, Submodule.top_smul, Submodule.top_smul] at this

section Cartan

variable {R : Type*} [CommRing R] {n : ℕ}

/-- `K ⊗ K` for the neighbouring colours `a` and `b`. -/
def cartan (q : Rˣ) (a b : Fin n) : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R) where
  toFun v u w := ((wt q a b u * wt q a b w : Rˣ) : R) * v u w
  map_add' v v' := by funext u w; exact mul_add _ _ _
  map_smul' c v := by funext u w; exact mul_left_comm _ _ _

theorem cartan_e (q : Rˣ) (a b x y : Fin n) :
    cartan (R := R) q a b (e x y) = ((wt q a b x * wt q a b y : Rˣ) : R) • (e x y : Fin n → Fin n → R) := by
  funext u w
  change ((wt q a b u * wt q a b w : Rˣ) : R) * e x y u w = ((wt q a b x * wt q a b y : Rˣ) : R) * e x y u w
  by_cases h : u = x ∧ w = y
  · rw [h.1, h.2]
  · rw [e, if_neg h, mul_zero, mul_zero]

/-- A submodule that `ΔE` and `ΔF` preserve is preserved by `ΔK`. -/

theorem Stable.cartan_mem {m : ℕ} {q : Rˣ} (hq : IsUnit ((q : R) ^ 2 + 1)) {M : Submodule R (Fin (m + 2) → Fin (m + 2) → R)}
    (hM : Stable q M) (a b : Fin (m + 2)) {v : Fin (m + 2) → Fin (m + 2) → R} (hv : v ∈ M) : cartan q a b v ∈ M := by
  obtain ⟨p, hp⟩ := hq.exists_left_inv
  obtain ⟨I, J, rfl⟩ := (stable_iff hp M).1 hM
  refine ⟨fun x y h => ?_, fun x y h => ?_⟩
  · have : symCoeff q p (cartan q a b v) x y =
        ((wt q a b x * wt q a b y : Rˣ) : R) * symCoeff q p v x y := by
      simp only [symCoeff, cartan, LinearMap.coe_mk, AddHom.coe_mk, Units.val_mul]
      split_ifs with hxy
      · subst hxy; rfl
      · ring
    rw [this]; exact I.mul_mem_left _ (hv.1 x y h)
  · have : altCoeff q p (cartan q a b v) x y =
        ((wt q a b x * wt q a b y : Rˣ) : R) * altCoeff q p v x y := by
      simp only [altCoeff, cartan, LinearMap.coe_mk, AddHom.coe_mk, Units.val_mul]
      ring
    rw [this]; exact J.mul_mem_left _ (hv.2 x y h)

end Cartan

/-- **Every item of `prop:strand-pair-submodules`.** Let `q` and `q² + 1` be units of `R` and let there be `n = m + 2 ≥ 2` colours; a
vector of `V ⊗ V` is the table of its coefficients, and `e x y` is `e_x ⊗ e_y`. (0) On these the operators of the neighbouring colours
`b` and `a` are `ΔE = E ⊗ K + 1 ⊗ E` and `ΔF = F ⊗ 1 + K⁻¹ ⊗ F`, and `ΔK = K ⊗ K`. The vectors `s_{xy}` and `a_{xy}` are linearly independent, and their
spans `Sym²` and `Λ²` are complementary. (1) A submodule is stable under all these operators exactly when it is `I • Sym² ⊕ J • Λ²` for
two ideals. (2) The ideals are determined by it, and inclusions correspond to inclusions of the ideals. (3) If the only ideals of `R`
are `0` and `R`, the stable submodules are `0`, `Sym²`, `Λ²` and `V ⊗ V`. (4) `ΔK` preserves every
stable submodule. -/
theorem strand_pair_submodules_every_item {m : ℕ} (hq : IsUnit ((q : R) ^ 2 + 1)) :
    (∀ a b x y : Fin (m + 2),
      raise q a b (e x y) = (if x = b then (wt q a b y : R) • e a y else 0) + (if y = b then e x a else 0) ∧
      lower q a b (e x y) = (if x = a then e b y else 0) + (if y = a then (((wt q a b x)⁻¹ : Rˣ) : R) • e x b else 0) ∧
      cartan q a b (e x y) = ((wt q a b x * wt q a b y : Rˣ) : R) • (e x y : Fin (m + 2) → Fin (m + 2) → R)) ∧
    (LinearIndependent R (fun i : {i : Fin (m + 2) × Fin (m + 2) // i.1 ≤ i.2} => sym q i.1.1 i.1.2) ∧
      LinearIndependent R (fun i : {i : Fin (m + 2) × Fin (m + 2) // i.1 < i.2} => alt q i.1.1 i.1.2) ∧
      IsCompl (symSpan q (m + 2)) (altSpan q (m + 2) : Submodule R _)) ∧
    (∀ M : Submodule R (Fin (m + 2) → Fin (m + 2) → R), Stable q M ↔
      ∃ I J : Ideal R, M = I • symSpan q (m + 2) ⊔ J • altSpan q (m + 2) ∧ Disjoint (I • symSpan q (m + 2)) (J • altSpan q (m + 2))) ∧
    (∀ I J I' J' : Ideal R,
      (I • symSpan q (m + 2) ⊔ J • altSpan q (m + 2) ≤ I' • symSpan q (m + 2) ⊔ J' • altSpan q (m + 2) ↔ I ≤ I' ∧ J ≤ J') ∧
      (I • symSpan q (m + 2) ⊔ J • altSpan q (m + 2) = I' • symSpan q (m + 2) ⊔ J' • altSpan q (m + 2) ↔ I = I' ∧ J = J')) ∧
    ((∀ I : Ideal R, I = ⊥ ∨ I = ⊤) → ∀ M : Submodule R (Fin (m + 2) → Fin (m + 2) → R),
      Stable q M ↔ M = ⊥ ∨ M = symSpan q (m + 2) ∨ M = altSpan q (m + 2) ∨ M = ⊤) ∧
    ∀ M : Submodule R (Fin (m + 2) → Fin (m + 2) → R), Stable q M → ∀ a b, ∀ v ∈ M, cartan q a b v ∈ M := by
  obtain ⟨p, hp⟩ := hq.exists_left_inv
  have hc := symSpan_isCompl_altSpan (n := m + 2) hp
  have hle : ∀ I J I' J' : Ideal R,
      I • symSpan q (m + 2) ⊔ J • altSpan q (m + 2) ≤ I' • symSpan q (m + 2) ⊔ J' • altSpan q (m + 2) ↔ I ≤ I' ∧ J ≤ J' :=
    fun I J I' J' => by rw [← piece_eq hp, ← piece_eq hp]; exact piece_le_iff hp
  have hst : ∀ M : Submodule R (Fin (m + 2) → Fin (m + 2) → R), Stable q M ↔
      ∃ I J : Ideal R, M = I • symSpan q (m + 2) ⊔ J • altSpan q (m + 2) := fun M => by
    simp only [← piece_eq hp]; exact stable_iff hp M
  refine ⟨fun a b x y => ⟨raise_e q a b x y, lower_e q a b x y, cartan_e q a b x y⟩, ⟨sym_linearIndependent hp, alt_linearIndependent hp, hc⟩,
    fun M => (hst M).trans ⟨fun ⟨I, J, h⟩ => ⟨I, J, h, hc.disjoint.mono Submodule.smul_le_right Submodule.smul_le_right⟩,
      fun ⟨I, J, h, _⟩ => ⟨I, J, h⟩⟩, fun I J I' J' => ⟨hle I J I' J', ⟨fun h => ?_, fun h => by rw [h.1, h.2]⟩⟩,
    fun hs M => (hst M).trans ⟨fun ⟨I, J, h⟩ => ?_, fun h => ?_⟩,
    fun M hM a b v hv => hM.cartan_mem hq a b hv⟩
  · have h1 := (hle I J I' J').1 h.le
    have h2 := (hle I' J' I J).1 h.ge
    exact ⟨le_antisymm h1.1 h2.1, le_antisymm h1.2 h2.2⟩
  · rcases hs I with rfl | rfl <;> rcases hs J with rfl | rfl <;> simp only [Submodule.bot_smul, Submodule.top_smul, bot_sup_eq,
      sup_bot_eq, hc.sup_eq_top] at h <;> simp [h]
  · rcases h with h | h | h | h
    · exact ⟨⊥, ⊥, by simp [h]⟩
    · exact ⟨⊤, ⊥, by simp [h]⟩
    · exact ⟨⊥, ⊤, by simp [h]⟩
    · exact ⟨⊤, ⊤, by simp [h, hc.sup_eq_top]⟩

end MathlibExt.QuantumTensorSquare
