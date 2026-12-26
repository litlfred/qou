import QOU.MathlibExt.FunctionFieldGenus.Automorphisms
import QOU.MathlibExt.Bombieri.LSpaces

/-!
# Genus two: the canonical series

`k` algebraically closed in `F`, of genus two.

* `exists_canonical_pencil`: there is an effective canonical divisor `W` (degree 2,
  `l(W) = 2`, with the Riemann–Roch identity) and `h ∉ k` with `L(W) = span{1, h}`.
* `no_three`: no three elements of `F` are independent over `k[h]`; so `[F : k(h)] ≤ 2`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

local notation "Dv" => Divisor (chart₁ k F) (chart₂ k F)

instance : AddLeftMono Dv := ⟨fun a _ _ h => ⟨add_le_add_left h.1 a.1, add_le_add_left h.2 a.2⟩⟩
instance : AddRightMono Dv :=
  ⟨fun a _ _ h => ⟨add_le_add_right h.1 a.1, add_le_add_right h.2 a.2⟩⟩

theorem deg_nsmul (D : Dv) (n : ℕ) : deg k (n • D) = n * deg k D := by
  induction n with
  | zero =>
    rw [zero_nsmul]; simp [deg]
  | succ n ih => rw [succ_nsmul, deg_add, ih]; push_cast; ring

theorem pdiv_one' : pdiv (chart₁ k F) (chart₂ k F) (1 : F) = 0 := by
  have h := pdiv_mul (R₁ := chart₁ k F) (R₂ := chart₂ k F) (one_ne_zero' F) (one_ne_zero' F)
  rw [mul_one] at h
  exact (add_eq_left.1 h.symm)

theorem one_mem_L_of_nonneg {D : Dv} (hD : 0 ≤ D) : (1 : F) ∈ L k F D :=
  (mem_L_iff one_ne_zero).2 (by rw [pdiv_one']; exact hD)

/-- Shifting a canonical divisor by a principal divisor keeps it canonical. -/
theorem canonical_shift {W : Dv}
    (hRR : ∀ D : Dv, (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
      deg k D + 1 - genus k F) {f : F} (hf : f ≠ 0) :
    ∀ D : Dv, (Module.finrank k (L k F D) : ℤ) -
      Module.finrank k (L k F (W - pdiv (chart₁ k F) (chart₂ k F) f - D)) =
        deg k D + 1 - genus k F := by
  intro D
  have := finrank_L_pdiv (k := k) (W - pdiv (chart₁ k F) (chart₂ k F) f - D) hf
  rw [show W - pdiv (chart₁ k F) (chart₂ k F) f - D + pdiv (chart₁ k F) (chart₂ k F) f = W - D by
    abel] at this
  rw [← this, hRR D]

variable (k F) in
/-- **The canonical pencil of a curve of genus two.** -/
theorem exists_canonical_pencil
    (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) (hg : genus k F = 2) :
    ∃ (W : Dv) (h : F), 0 ≤ W ∧
      (∀ D : Dv, (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
        deg k D + 1 - genus k F) ∧
      deg k W = 2 ∧ Module.finrank k (L k F W) = 2 ∧ Transcendental k h ∧
      L k F W = Submodule.span k {1, h} := by
  obtain ⟨W, hRR, hW, hlW⟩ := riemannRoch k F hk
  rw [hg] at hW hlW
  have hne : L k F W ≠ ⊥ := fun hb => by rw [hb, finrank_bot] at hlW; omega
  obtain ⟨f, hfW, hf⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  set W₀ := W - pdiv (chart₁ k F) (chart₂ k F) f
  have hle := (mem_L_iff hf).1 hfW
  have hW₀ : 0 ≤ W₀ := ⟨fun v => sub_nonneg.2 (hle.1 v), fun v => sub_nonneg.2 (hle.2 v)⟩
  have hlW₀ : Module.finrank k (L k F W₀) = 2 := by
    rw [← finrank_L_pdiv W₀ hf, show W₀ + pdiv (chart₁ k F) (chart₂ k F) f = W by
      simp [W₀]]; exact hlW
  have hdW₀ : deg k W₀ = 2 := by
    have e := deg_add (k := k) W₀ (pdiv (chart₁ k F) (chart₂ k F) f)
    rw [show W₀ + pdiv (chart₁ k F) (chart₂ k F) f = W by simp [W₀], deg_pdiv k F hf, hW] at e
    omega
  have h1 : (1 : F) ∈ L k F W₀ := one_mem_L_of_nonneg hW₀
  haveI : FiniteDimensional k (L k F W₀) := (riemann k F W₀).1
  have hlt : Submodule.span k {(1 : F)} < L k F W₀ := by
    refine lt_of_le_of_ne ((Submodule.span_singleton_le_iff_mem _ _).2 h1) fun he => ?_
    have := finrank_span_singleton (K := k) (one_ne_zero' F)
    rw [he, hlW₀] at this
    omega
  obtain ⟨h, hhW, hh⟩ := SetLike.exists_of_lt hlt
  have htr : Transcendental k h := by
    intro halg
    obtain ⟨c, rfl⟩ := hk h halg
    apply hh
    rw [Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
  refine ⟨W₀, h, hW₀, canonical_shift hRR hf, hdW₀, hlW₀, htr, ?_⟩
  have hsp : Submodule.span k {1, h} ≤ L k F W₀ := by
    rw [Submodule.span_le]
    rintro z (rfl | rfl)
    · exact h1
    · exact hhW
  have hind : LinearIndependent k ![(1 : F), h] := by
    rw [LinearIndependent.pair_iff]
    intro s t hst
    by_cases ht : t = 0
    · subst ht; simp at hst; exact ⟨hst, rfl⟩
    · exfalso
      apply hh
      simp only [Algebra.smul_def, mul_one] at hst
      have hta : algebraMap k F t ≠ 0 := by simpa using ht
      have : h = (-(s / t)) • (1 : F) := by
        rw [Algebra.smul_def, mul_one, map_neg, map_div₀]
        rw [div_eq_mul_inv]
        first
          | linear_combination ((algebraMap k F) t)⁻¹ * hst - h * mul_inv_cancel₀ hta
          | linear_combination -((algebraMap k F) t)⁻¹ * hst - h * mul_inv_cancel₀ hta
      rw [this]; exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
  have hfr : Module.finrank k (Submodule.span k {(1 : F), h}) = 2 := by
    have := finrank_span_eq_card hind
    have hr : Set.range ![(1 : F), h] = {1, h} := by
      ext z; simp only [Set.mem_range, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, Set.mem_insert_iff, Set.mem_singleton_iff]; tauto
    rwa [hr, Fintype.card_fin] at this
  exact (Submodule.eq_of_le_of_finrank_eq hsp (by rw [hfr, hlW₀])).symm

/-- **No three elements are independent over `k[h]`** when `h ∈ L(W)`, `W ≥ 0` of degree 2:
the sections `hⁱ wₗ` would outgrow `dim L(D) = deg D + const`. -/
theorem no_three {W : Dv} (hW0 : 0 ≤ W) (hdW : deg k W = 2) {h : F} (hh : h ∈ L k F W)
    (w : Fin 3 → F) :
    ¬ ∀ p : Fin 3 → k[X], ∑ l, aeval h (p l) * w l = 0 → ∀ l, p l = 0 := by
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
  have hdD : deg k D = 2 * j + deg k E + deg k E₁ := by
    simp only [D, deg_add, deg_nsmul, hdW]; ring
  haveI : FiniteDimensional k (L k F D) := (riemann k F D).1
  let v : Fin (j + 1) × Fin 3 → F := fun il => h ^ (il.1 : ℕ) * w il.2
  have hvL : ∀ il, v il ∈ L k F D := by
    rintro ⟨i, l⟩
    have h1 : v (i, l) ∈ L k F ((i : ℕ) • W + pdiv (chart₁ k F) (chart₂ k F) (w l)) :=
      mul_mem_L (pow_mem_L hh _) (mem_L_pdiv' (hw0 l))
    refine L_mono ?_ h1
    have hi : (i : ℕ) • W ≤ j • W := nsmul_le_nsmul_left hW0 (Nat.lt_succ_iff.1 i.2)
    have hl : pdiv (chart₁ k F) (chart₂ k F) (w l) ≤ E :=
      le_sup_left.trans (Finset.single_le_sum (f := fun l => pdiv (chart₁ k F) (chart₂ k F) (w l) ⊔ 0)
        (fun l _ => le_sup_right) (Finset.mem_univ l))
    calc (i : ℕ) • W + pdiv (chart₁ k F) (chart₂ k F) (w l) ≤ j • W + E := add_le_add hi hl
      _ ≤ j • W + E + E₁ := le_add_of_nonneg_right le_sup_right
  have hvind : LinearIndependent k v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg il
    let p : Fin 3 → k[X] := fun l => ∑ i : Fin (j + 1), monomial (i : ℕ) (g (i, l))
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
  have h3 : ((j + 1) * 3 : ℤ) ≤ 2 * j + C := by
    have : (((j + 1) * 3 : ℕ) : ℤ) ≤ Module.finrank k (L k F D) := by exact_mod_cast hle
    rw [hlD, hdD] at this
    push_cast at this
    simp only [C]; linarith
  have hj : C < j := by simp only [j]; omega
  omega

end RiemannRoch
