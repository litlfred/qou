import QOU.Transcendental.MathlibExt.CompactSurface.Values

/-!
# Functions with a bounded pole at one point

`finrank_poleSpace`: `poleSpace P m` has dimension at most `m + 1`. `exists_clear`: a polynomial
in a function with its only pole at `P` clears the poles of any function outside `P`.

Archimedean step: T3 exists_clear
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem val (x : X) : IsNormVal (ord x : Mero X → ℤ) := (ord_mem x).1

theorem val_const (x : X) (c : ℂ) (hc : c ≠ 0) : ord x (algebraMap ℂ (Mero X) c) = 0 :=
  ord_algebraMap x hc

/-- Functions whose only pole is at `P`, of order at most `m`. -/
def poleSpace (P : X) (m : ℕ) : Submodule ℂ (Mero X) where
  carrier := {F | (∀ x, x ≠ P → Near (ord x) 0 F) ∧ Near (ord P) (-(m : ℤ)) F}
  zero_mem' := ⟨fun _ _ => .inl rfl, .inl rfl⟩
  add_mem' := fun h h' => ⟨fun x hx => Near.add (val x) (h.1 x hx) (h'.1 x hx),
    Near.add (val P) h.2 h'.2⟩
  smul_mem' := fun c F h => by
    rw [Algebra.smul_def]
    exact ⟨fun x hx => Near.mul_left (val x) (Near.const (val x) (val_const x) c) (h.1 x hx),
      Near.mul_left (val P) (Near.const (val P) (val_const P) c) h.2⟩

theorem mem_poleSpace {P : X} {m : ℕ} {F : Mero X} :
    F ∈ poleSpace P m ↔ (∀ x, x ≠ P → Near (ord x) 0 F) ∧ Near (ord P) (-(m : ℤ)) F := Iff.rfl

theorem poleSpace_zero (P : X) : poleSpace P 0 ≤ Submodule.span ℂ {1} := fun F hF => by
  obtain ⟨c, hc⟩ := const_of_ord_nonneg (F := F) fun x => by
    have h1 : Near (ord x) 0 F := by
      by_cases hx : x = P
      · rw [hx]; simpa using hF.2
      · exact hF.1 x hx
    exact h1.elim (fun h => by rw [h, ord_zero]) id
  rw [← hc, Algebra.algebraMap_eq_smul_one]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

theorem poleSpace_succ (P : X) (m : ℕ) :
    ∃ G : Mero X, poleSpace P (m + 1) ≤ poleSpace P m ⊔ Submodule.span ℂ {G} := by
  by_cases h : ∃ G ∈ poleSpace P (m + 1), G ≠ 0 ∧ ord P G = -((m : ℤ) + 1)
  · obtain ⟨G, hG, hG0, hGo⟩ := h
    refine ⟨G, fun F hF => ?_⟩
    have h1 : Near (ord P) 0 (F * G⁻¹) := by
      have := Near.mul (val P) hF.2 (g := G⁻¹) (m := m + 1)
        (.inr (by rw [(val P).inv hG0, hGo, neg_neg]))
      exact this.mono (by push_cast; omega)
    obtain ⟨c, hc⟩ := hasValues P _ h1
    have h2 : F - algebraMap ℂ _ c * G ∈ poleSpace P m := by
      constructor
      · have h3 := (poleSpace P (m + 1)).sub_mem hF ((poleSpace P (m + 1)).smul_mem c hG)
        rw [Algebra.smul_def] at h3
        exact h3.1
      · have h3 := Near.mul (val P) hc (.inr hGo.ge : Near (ord P) (-((m : ℤ) + 1)) G)
        rw [sub_mul, inv_mul_cancel_right₀ hG0] at h3
        exact h3.mono (by omega)
    refine Submodule.mem_sup.2 ⟨_, h2, algebraMap ℂ _ c * G, ?_, sub_add_cancel _ _⟩
    rw [← Algebra.smul_def]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
  · push_neg at h
    refine ⟨0, fun F hF => Submodule.mem_sup_left ⟨hF.1, ?_⟩⟩
    by_cases hF0 : F = 0
    · exact .inl hF0
    · have h1 := hF.2.resolve_left hF0
      have h2 := h F hF hF0
      push_cast at h1
      exact .inr (by omega)

/-- **The space of functions with one pole of order at most `m` has dimension at most `m + 1`.** -/
theorem finrank_poleSpace (P : X) (m : ℕ) :
    FiniteDimensional ℂ (poleSpace P m) ∧ Module.finrank ℂ (poleSpace P m) ≤ m + 1 := by
  induction m with
  | zero =>
    haveI := Submodule.finiteDimensional_of_le (poleSpace_zero P)
    exact ⟨inferInstance, (Submodule.finrank_mono (poleSpace_zero P)).trans
      (finrank_span_singleton one_ne_zero).le⟩
  | succ m ih =>
    obtain ⟨h1, h2⟩ := ih
    obtain ⟨G, hG⟩ := poleSpace_succ P m
    refine ⟨Submodule.finiteDimensional_of_le hG, (Submodule.finrank_mono hG).trans ?_⟩
    refine (Submodule.finrank_add_le_finrank_add_finrank _ _).trans (add_le_add h2 ?_)
    refine (finrank_span_le_card _).trans ?_
    simp

theorem mul_mem_poleSpace {P : X} {m n : ℕ} {F G : Mero X} (hF : F ∈ poleSpace P m)
    (hG : G ∈ poleSpace P n) : F * G ∈ poleSpace P (m + n) :=
  ⟨fun x hx => Near.mul_left (val x) (hF.1 x hx) (hG.1 x hx), by
    have := Near.mul (val P) hF.2 hG.2
    exact this.mono (by push_cast; omega)⟩

theorem one_mem_poleSpace (P : X) : (1 : Mero X) ∈ poleSpace P 0 :=
  ⟨fun x _ => .inr (val x).one.ge, .inr (by rw [(val P).one]; simp)⟩

theorem pow_mem_poleSpace {P : X} {m : ℕ} {F : Mero X} (hF : F ∈ poleSpace P m) (n : ℕ) :
    F ^ n ∈ poleSpace P (n * m) := by
  induction n with
  | zero => rw [pow_zero, zero_mul]; exact one_mem_poleSpace P
  | succ n ih => rw [pow_succ, add_mul, one_mul]; exact mul_mem_poleSpace ih hF

/-- Constants are the algebraic elements. -/
theorem ord_of_isAlgebraic {F : Mero X} (h : IsAlgebraic ℂ F) (x : X) : ord x F = 0 := by
  obtain ⟨c, rfl⟩ := mem_range_of_isAlgClosed F h
  by_cases hc : c = 0
  · rw [hc, map_zero, ord_zero]
  · exact val_const x c hc

/-- **Poles outside `P` can be cleared** by a polynomial in a function whose only pole is at `P`. -/
theorem exists_clear {P : X} {m : ℕ} {f : Mero X} (hf : f ∈ poleSpace P m)
    (ht : Transcendental ℂ f) (h : Mero X) :
    ∃ q : ℂ[X], q ≠ 0 ∧ ∀ x, x ≠ P → Near (ord x) 0 (aeval f q * h) := by
  have key : ∀ S : Set X, S.Finite → P ∉ S →
      ∃ q : ℂ[X], q ≠ 0 ∧ ∀ x ∈ S, Near (ord x) 0 (aeval f q * h) := by
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨1, one_ne_zero, fun x hx => absurd hx (Set.notMem_empty x)⟩
    | @insert Q S hQ _ ih =>
      intro hP
      rw [Set.mem_insert_iff, not_or] at hP
      obtain ⟨q, hq0, hq⟩ := ih hP.2
      obtain ⟨c, hc⟩ := hasValues Q f (hf.1 Q (Ne.symm hP.1))
      have hfc : f - algebraMap ℂ _ c ≠ 0 := fun h0 =>
        ht (sub_eq_zero.1 h0 ▸ isAlgebraic_algebraMap c)
      set n := (-ord Q h).toNat
      have hn : Near (ord Q) (n : ℤ) ((f - algebraMap ℂ _ c) ^ n) := by
        refine .inr ?_
        rw [(val Q).pow hfc]
        have := hc.resolve_left hfc
        nlinarith [Int.natCast_nonneg n]
      have e : aeval f (q * (Polynomial.X - C c) ^ n) * h =
          aeval f q * ((f - algebraMap ℂ _ c) ^ n * h) := by
        rw [map_mul, map_pow, map_sub, aeval_X, aeval_C, mul_assoc]
      have e' : aeval f (q * (Polynomial.X - C c) ^ n) * h =
          aeval f ((Polynomial.X - C c) ^ n) * (aeval f q * h) := by
        rw [map_mul]; ring
      refine ⟨q * (Polynomial.X - C c) ^ n, mul_ne_zero hq0 (pow_ne_zero _ (X_sub_C_ne_zero c)),
        fun x hx => ?_⟩
      rcases Set.mem_insert_iff.1 hx with rfl | hxS
      · rw [e]
        refine Near.mul_left (val x)
          (near_aeval (val x) (val_const x) (hf.1 x (Ne.symm hP.1)) q) ?_
        have h1 : Near (ord x) (-(n : ℤ)) h := .inr (by omega)
        simpa using Near.mul (val x) hn h1
      · rw [e']
        exact Near.mul_left (val x) (near_aeval (val x) (val_const x)
          (hf.1 x fun h => hP.2 (h ▸ hxS)) _) (hq x hxS)
  obtain ⟨q, hq0, hq⟩ := key ({x | ord x h ≠ 0} \ {P}) ((finite_ord_ne_zero h).subset diff_subset)
    fun h => h.2 rfl
  refine ⟨q, hq0, fun x hx => ?_⟩
  by_cases h0 : ord x h = 0
  · exact Near.mul_left (val x) (near_aeval (val x) (val_const x) (hf.1 x hx) q) (.inr h0.ge)
  · exact hq x ⟨h0, hx⟩

end CompactSurface
