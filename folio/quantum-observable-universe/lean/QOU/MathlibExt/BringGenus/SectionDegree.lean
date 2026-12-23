import QOU.MathlibExt.BringGenus.LowDegree
import QOU.MathlibExt.Hyperelliptic.Rebase

/-!
# A function in `L(W)`, `W` effective of degree `≤ d`, has degree `≤ d`

`no_succ`: if `W ≥ 0`, `deg W ≤ d` and `h ∈ L(W)`, then no `d + 1` elements of `F` are
independent over `k[h]`. The sections `hⁱ wₗ` (`i ≤ j`, `l ≤ d`) are `(j + 1)(d + 1)` independent
elements of `L(jW + E)`, whose dimension grows like `j · d`.

`Rebase k F h` is `F` with the coordinate `h`, i.e. with `k(h) → F`; `rank_coord_le` then says
`[F : k(h)] ≤ d`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open IsDedekindDomain Polynomial nonZeroDivisors

namespace RiemannRoch

namespace Rebase

variable {k F : Type*} [Field k] [Field F] [Algebra k F] (h : F) [hh : Fact (Transcendental k h)]

/-- The image of `k(h)` is `k(h) ⊆ F`. -/
theorem fieldRange_lift :
    (lift h).fieldRange = IntermediateField.adjoin k ({h} : Set (Rebase k F h)) := by
  apply le_antisymm
  · rintro _ ⟨u, rfl⟩
    change lift h u ∈ _
    rw [← RatFunc.num_div_denom u, map_div₀, lift_algebraMap, lift_algebraMap]
    have hm : ∀ p : k[X], (aeval h p : Rebase k F h) ∈
        IntermediateField.adjoin k ({h} : Set (Rebase k F h)) := fun p =>
      IntermediateField.algebra_adjoin_le_adjoin k _
        (Polynomial.aeval_mem_adjoin_singleton k (h : Rebase k F h))
    exact div_mem (hm _) (hm _)
  · rw [IntermediateField.adjoin_le_iff, Set.singleton_subset_iff]
    exact ⟨RatFunc.X, lift_X h⟩

end Rebase

namespace Hyperelliptic

section deg

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

local notation "Dv" => Divisor (chart₁ k F) (chart₂ k F)

instance : AddLeftMono Dv := ⟨fun a _ _ h => ⟨add_le_add_left h.1 a.1, add_le_add_left h.2 a.2⟩⟩
instance : AddRightMono Dv :=
  ⟨fun a _ _ h => ⟨add_le_add_right h.1 a.1, add_le_add_right h.2 a.2⟩⟩

theorem arith_succ {j d : ℕ} {e C : ℤ} (he : e ≤ d) (hj : C < j)
    (h3 : ((j + 1) * (d + 1) : ℤ) ≤ j * e + C) : False := by
  have : (j : ℤ) * e ≤ j * d := mul_le_mul_of_nonneg_left he (by positivity)
  nlinarith

/-- **No `d + 1` elements are independent over `k[h]`** when `h ∈ L(W)`, `W ≥ 0`,
`deg W ≤ d`. -/
theorem no_succ {W : Dv} (hW0 : 0 ≤ W) {d : ℕ} (hdW : deg k W ≤ d) {h : F} (hh : h ∈ L k F W)
    (w : Fin (d + 1) → F) :
    ¬ ∀ p : Fin (d + 1) → k[X], ∑ l, aeval h (p l) * w l = 0 → ∀ l, p l = 0 := by
  intro hind
  have hw0 : ∀ l, w l ≠ 0 := by
    intro l h0
    have := hind (Pi.single l 1) (by
      rw [Finset.sum_eq_single l (fun b _ hb => by simp [Pi.single_eq_of_ne hb])
        (fun h' => absurd (Finset.mem_univ l) h'), h0, mul_zero]) l
    simp at this
  set E : Dv := ∑ l, (pdiv (chart₁ k F) (chart₂ k F) (w l) ⊔ 0)
  have hE0 : 0 ≤ E := Finset.sum_nonneg fun l _ => le_sup_right
  obtain ⟨E₀, hE₀⟩ := exists_large k F
  set E₁ : Dv := E₀ ⊔ 0
  set C : ℤ := deg k E + deg k E₁ + (constDeg k F - genus k F)
  set j : ℕ := C.toNat + 1
  set D : Dv := j • W + E + E₁
  have hD : E₀ ≤ D := by
    have h1 : 0 ≤ j • W + E := add_nonneg (nsmul_nonneg hW0 _) hE0
    calc E₀ ≤ E₁ := le_sup_left
      _ ≤ j • W + E + E₁ := le_add_of_nonneg_left h1
  have hlD := hE₀ D hD
  have hdD : deg k D = j * deg k W + deg k E + deg k E₁ := by
    simp only [D, deg_add, deg_nsmul]
  haveI : FiniteDimensional k (L k F D) := (riemann k F D).1
  let v : Fin (j + 1) × Fin (d + 1) → F := fun il => h ^ (il.1 : ℕ) * w il.2
  have hvL : ∀ il, v il ∈ L k F D := by
    rintro ⟨i, l⟩
    have h1 : v (i, l) ∈ L k F ((i : ℕ) • W + pdiv (chart₁ k F) (chart₂ k F) (w l)) :=
      mul_mem_L' (pow_mem_L' hh _) (mem_L_pdiv' (hw0 l))
    refine L_mono ?_ h1
    have hi : (i : ℕ) • W ≤ j • W := nsmul_mono hW0 (Nat.lt_succ_iff.1 i.2)
    have hl : pdiv (chart₁ k F) (chart₂ k F) (w l) ≤ E :=
      le_sup_left.trans (Finset.single_le_sum
        (f := fun l => pdiv (chart₁ k F) (chart₂ k F) (w l) ⊔ 0)
        (fun l _ => le_sup_right) (Finset.mem_univ l))
    calc (i : ℕ) • W + pdiv (chart₁ k F) (chart₂ k F) (w l) ≤ j • W + E := add_le_add hi hl
      _ ≤ j • W + E + E₁ := le_add_of_nonneg_right le_sup_right
  have hvind : LinearIndependent k v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg il
    let p : Fin (d + 1) → k[X] := fun l => ∑ i : Fin (j + 1), monomial (i : ℕ) (g (i, l))
    have hp : ∑ l, aeval h (p l) * w l = 0 := by
      rw [← hg, Fintype.sum_prod_type, Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [p, map_sum, aeval_monomial, Finset.sum_mul, v, Algebra.smul_def]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    have h0 := congrArg (coeff · (il.1 : ℕ)) (hind p hp il.2)
    simp only [p, finset_sum_coeff, coeff_monomial, coeff_zero] at h0
    rw [Finset.sum_eq_single il.1 (fun b _ hb => if_neg (fun e => hb (Fin.ext e)))
      (fun h' => absurd (Finset.mem_univ _) h'), if_pos rfl] at h0
    exact h0
  have hcard := finrank_span_eq_card hvind
  have hle : Module.finrank k (Submodule.span k (Set.range v)) ≤ Module.finrank k (L k F D) :=
    Submodule.finrank_mono (Submodule.span_le.2 (Set.range_subset_iff.2 hvL))
  rw [hcard, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at hle
  have h3 : ((j + 1) * (d + 1) : ℤ) ≤ j * deg k W + C := by
    have : (((j + 1) * (d + 1) : ℕ) : ℤ) ≤ Module.finrank k (L k F D) := by exact_mod_cast hle
    rw [hlD, hdD] at this
    push_cast at this
    simp only [C]; linarith
  have hj : C < j := by simp only [j]; omega
  exact arith_succ hdW hj h3

/-- **`[F : k(h)] ≤ d`** for `h ∈ L(W)`, `W ≥ 0` of degree `≤ d`. -/
theorem rank_coord_le {W : Dv} (hW0 : 0 ≤ W) {d : ℕ} (hdW : deg k W ≤ d) {h : F}
    (hh : h ∈ L k F W) [Fact (Transcendental k h)] :
    Module.rank (RatFunc k) (Rebase k F h) ≤ d := by
  have hnot : ∀ w : Fin (d + 1) → Rebase k F h, ¬ LinearIndependent (RatFunc k) w := by
    intro w hw
    refine no_succ hW0 hdW hh w fun p hp l => ?_
    have := (Fintype.linearIndependent_iff.1 hw) (fun l => algebraMap k[X] (RatFunc k) (p l))
      (by simpa only [Algebra.smul_def, Rebase.algebraMap_ratFunc, Rebase.lift_algebraMap]
        using hp) l
    exact (map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).1 this
  refine rank_le fun s hs => ?_
  by_contra hc
  push_neg at hc
  have hc' : Fintype.card (Fin (d + 1)) ≤ Fintype.card s := by
    rw [Fintype.card_fin, Fintype.card_coe]; omega
  obtain ⟨e⟩ : Nonempty (Fin (d + 1) ↪ s) := Function.Embedding.nonempty_of_card_le hc'
  exact hnot (fun i => (e i : Rebase k F h)) (hs.comp e e.injective)

end deg

end Hyperelliptic

end RiemannRoch
