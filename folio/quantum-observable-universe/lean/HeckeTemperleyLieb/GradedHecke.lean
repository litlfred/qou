import HeckeTemperleyLieb.TwMul
import MathlibExt.AssociatedGradedAlgebra
import MathlibExt.SquareZeroCommuting

/-!
# The associated graded algebra of the Hecke algebra for the length filtration

`H = IwahoriHecke R q n` is the Hecke algebra of `S_{n+1}` over a commutative ring `R` with any parameter `q ∈ R`, with the
generators `σ i`, `i < n`, and the basis `T_w`. Its length filtration is `F k = span {T_w : ℓ(w) ≤ k}` (`lengthFiltration`), with
`ℓ(w)` the number of inversions.

* `tgen_mul`: in the associated graded algebra the generator `t_i` times `t_w` is the basis element of the product permutation if
  the length goes up, and `0` if it goes down. (`T_w` is indexed so that left multiplication by `σ i` multiplies `w` by `s_i` on
  the right; see `TwMul`.)
* `atom_braid_exterior_every_item`: generators with indices at distance at least two generate in the graded algebra the truncated
  polynomial algebra, with the binomial ranks; it is not an exterior algebra; and at most `⌈n/2⌉` of the `n` generators of `H`
  commute pairwise.
-/

set_option autoImplicit false

open Finset Equiv
open QOU.Hecke.IwahoriHecke (σ σ_commute)
open QOU.Hecke.Inversions (invCount)
open MathlibExt

namespace QOU.Hecke.TwBasis

variable (R : Type*) [CommRing R] (q : R) (n : ℕ)

/-- The span of the `T_w` with `ℓ(w) ≤ k`. -/
def lenF (k : ℕ) : Submodule R (IwahoriHecke R q n) := Submodule.span R (Tw R q n '' {w | invCount w ≤ k})

variable {R q n}

lemma lenF_mono {j k : ℕ} (h : j ≤ k) : lenF R q n j ≤ lenF R q n k :=
  Submodule.span_mono (Set.image_mono fun _ hw => le_trans hw h)

lemma Tw_mem {w : Perm (Fin (n + 1))} {k : ℕ} (h : invCount w ≤ k) : Tw R q n w ∈ lenF R q n k :=
  Submodule.subset_span ⟨w, h, rfl⟩

lemma σ_mul_mem {k : ℕ} (i : Fin n) {x : IwahoriHecke R q n} (hx : x ∈ lenF R q n k) :
    σ R q n i * x ∈ lenF R q n (k + 1) := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨w, hw, rfl⟩ := h
    have hw : invCount w ≤ k := hw
    rw [σ_mul_Tw]
    rcases Inversions.invCount_mul_swap w i with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [if_pos h1]; exact Tw_mem (by omega)
    · rw [if_neg h1.asymm]
      exact add_mem (Submodule.smul_mem _ _ (Tw_mem (by omega))) (Submodule.smul_mem _ _ (Tw_mem (by omega)))
  | zero => rw [mul_zero]; exact zero_mem _
  | add x y _ _ h1 h2 => rw [mul_add]; exact add_mem h1 h2
  | smul c x _ h => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ h

lemma foldl_mem (ω : List (Fin n)) {k : ℕ} {x : IwahoriHecke R q n} (hx : x ∈ lenF R q n k) :
    ω.foldl (fun a i => σ R q n i * a) x ∈ lenF R q n (k + ω.length) := by
  induction ω generalizing x k with
  | nil => exact hx
  | cons i ω ih =>
    have := ih (σ_mul_mem i hx)
    rwa [Nat.add_assoc, Nat.add_comm 1] at this

lemma foldl_mul (ω : List (Fin n)) (x y : IwahoriHecke R q n) :
    ω.foldl (fun a i => σ R q n i * a) x * y = ω.foldl (fun a i => σ R q n i * a) (x * y) := by
  induction ω generalizing x with
  | nil => rfl
  | cons i ω ih => rw [List.foldl_cons, List.foldl_cons, ih, mul_assoc]

lemma length_reducedWord (w : Perm (Fin (n + 1))) : (reducedWord n w).length = invCount w := by
  have h := reducedWord_isReduced n w
  rw [CoxeterSystem.IsReduced, wordProd_reducedWord, Inversions.length_eq_invCount] at h
  exact h.symm

variable (R q n)

/-- **The length filtration** of the Hecke algebra. -/
def lengthFiltration : Filtration R (IwahoriHecke R q n) where
  F := lenF R q n
  mono k := lenF_mono (Nat.le_succ k)
  one_mem := Tw_one R q n ▸ Tw_mem (by rw [Inversions.invCount_one])
  mul_mem {i j a b} ha hb := by
    induction ha using Submodule.span_induction with
    | mem x h =>
      obtain ⟨w, hw, rfl⟩ := h
      have hw : invCount w ≤ i := hw
      rw [Tw, TwOf, foldl_mul, one_mul]
      refine lenF_mono ?_ (foldl_mem _ hb)
      rw [length_reducedWord]; omega
    | zero => rw [zero_mul]; exact zero_mem _
    | add x y _ _ h1 h2 => rw [add_mul]; exact add_mem h1 h2
    | smul c x _ h => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ h

/-- The associated graded algebra. -/
abbrev GrHecke : Type _ := (lengthFiltration R q n).Gr

lemma lenF_eq (k : ℕ) : (lengthFiltration R q n).F k = Submodule.span R (basisTwOfField R q n '' {w | invCount w ≤ k}) := by
  rw [coe_basisTwOfField]; rfl

/-- The basis `t_w` of the associated graded algebra. -/
noncomputable def tbasis : Module.Basis (Perm (Fin (n + 1))) R (GrHecke R q n) :=
  (lengthFiltration R q n).basis (basisTwOfField R q n) invCount (lenF_eq R q n)

variable {R q n}

lemma tbasis_eq {k : ℕ} {w : Perm (Fin (n + 1))} (h : invCount w = k) (hm : Tw R q n w ∈ (lengthFiltration R q n).F k) :
    (lengthFiltration R q n).symb k ⟨Tw R q n w, hm⟩ = tbasis R q n w := by
  rw [tbasis, Filtration.basis_apply]
  refine Eq.trans ?_ ((lengthFiltration R q n).symb_basis (basisTwOfField R q n) invCount (lenF_eq R q n) h
    (by rw [coe_basisTwOfField]; exact hm))
  congr 2
  rw [coe_basisTwOfField]

lemma σ_mem (i : Fin n) : σ R q n i ∈ (lengthFiltration R q n).F 1 := by
  have := σ_mul_mem (q := q) i (lengthFiltration R q n).one_mem
  rwa [mul_one] at this

variable (R q) in
/-- The symbol `t_i` of the generator `σ i`. -/
noncomputable def tgen (i : Fin n) : GrHecke R q n := (lengthFiltration R q n).symb 1 ⟨σ R q n i, σ_mem i⟩

/-- **The product in the graded algebra.** -/
theorem tgen_mul (i : Fin n) (w : Perm (Fin (n + 1))) :
    tgen R q i * tbasis R q n w =
      if w i.castSucc < w i.succ then tbasis R q n (w * swap i.castSucc i.succ) else 0 := by
  rw [← tbasis_eq rfl (Tw_mem le_rfl), tgen, Filtration.symb_mul]
  rcases Inversions.invCount_mul_swap w i with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [if_pos h1, ← tbasis_eq (k := 1 + invCount w) (by omega) (Tw_mem (by omega))]
    exact congrArg _ (Subtype.ext (σ_mul_Tw_of_lt R q n i w h1))
  · rw [if_neg h1.asymm, Filtration.symb_eq_zero]
    refine (congrArg (fun k => σ R q n i * Tw R q n w ∈ (lengthFiltration R q n).lower k) (Nat.add_comm _ _)).mpr ?_
    change σ R q n i * Tw R q n w ∈ lenF R q n (invCount w)
    rw [σ_mul_Tw_of_not_lt R q n i w h1.asymm]
    exact add_mem (Submodule.smul_mem _ _ (Tw_mem le_rfl)) (Submodule.smul_mem _ _ (Tw_mem (by omega)))

lemma tbasis_one : tbasis R q n 1 = 1 := by
  rw [← tbasis_eq (Inversions.invCount_one) (Tw_mem (by rw [Inversions.invCount_one])), ← Filtration.symb_one]
  exact congrArg _ (Subtype.ext (Tw_one R q n))

lemma tgen_eq (i : Fin n) : tgen R q i = tbasis R q n (swap i.castSucc i.succ) := by
  have := tgen_mul (R := R) (q := q) i 1
  rwa [tbasis_one, mul_one, one_mul, if_pos (by simp [Fin.lt_def])] at this

lemma tgen_sq (i : Fin n) : tgen R q i * tgen R q i = 0 := by
  nth_rewrite 2 [tgen_eq]
  rw [tgen_mul, swap_apply_left, swap_apply_right, if_neg (by simp [Fin.lt_def])]

/-! ### Generators with indices at distance at least two -/

section Far

variable {m : ℕ} {i : Fin m → Fin n} (hi : ∀ a b, a < b → (i a : ℕ) + 2 ≤ i b)
include hi

lemma far {a b : Fin m} (h : a ≠ b) : (i a : ℕ) + 2 ≤ i b ∨ (i b : ℕ) + 2 ≤ i a :=
  (lt_or_gt_of_ne h).imp (hi a b) (hi b a)

lemma tgen_comm (a b : Fin m) : tgen R q (i a) * tgen R q (i b) = tgen R q (i b) * tgen R q (i a) := by
  rcases eq_or_ne a b with rfl | h
  · rfl
  · rw [tgen, tgen, Filtration.symb_mul, Filtration.symb_mul]
    refine congrArg _ (Subtype.ext ?_)
    rcases far hi h with h | h
    · exact (σ_commute R q n _ _ h).symm
    · exact σ_commute R q n _ _ h

/-- The product of the `t_{i a}` over a set is a basis element `t_w`, of length the size of the set. -/
theorem exists_perm (y : Finset (Fin m) → GrHecke R q n) (h0 : y ∅ = 1)
    (h1 : ∀ a s, a ∉ s → y (insert a s) = tgen R q (i a) * y s) (s : Finset (Fin m)) :
    ∃ w : Perm (Fin (n + 1)), y s = tbasis R q n w ∧ invCount w = s.card ∧
      ∀ a, (a ∉ s → w (i a).castSucc = (i a).castSucc ∧ w (i a).succ = (i a).succ) ∧ (a ∈ s → w (i a).castSucc = (i a).succ) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨1, h0.trans tbasis_one.symm, Inversions.invCount_one, fun a =>
      ⟨fun _ => ⟨rfl, rfl⟩, fun h => absurd h (notMem_empty a)⟩⟩
  | insert a s ha ih =>
    obtain ⟨w, hw, hl, hf⟩ := ih
    obtain ⟨h2, h3⟩ := (hf a).1 ha
    have hlt : w (i a).castSucc < w (i a).succ := by rw [h2, h3]; simp [Fin.lt_def]
    refine ⟨w * swap (i a).castSucc (i a).succ, ?_, ?_, fun b => ?_⟩
    · rw [h1 a s ha, hw, tgen_mul, if_pos hlt]
    · rw [card_insert_of_notMem ha, ← hl]
      rcases Inversions.invCount_mul_swap w (i a) with ⟨-, h⟩ | ⟨h, -⟩
      exacts [h, absurd hlt h.asymm]
    · rcases eq_or_ne b a with rfl | hb
      · exact ⟨fun h => absurd (mem_insert_self _ _) h, fun _ => by rw [Perm.mul_apply, swap_apply_left, h3]⟩
      · have e1 : swap (i a).castSucc (i a).succ (i b).castSucc = (i b).castSucc := by
          apply swap_apply_of_ne_of_ne <;> rw [Ne, Fin.ext_iff] <;> simp only [Fin.coe_castSucc, Fin.val_succ] <;>
            rcases far hi hb with h | h <;> omega
        have e2 : swap (i a).castSucc (i a).succ (i b).succ = (i b).succ := by
          apply swap_apply_of_ne_of_ne <;> rw [Ne, Fin.ext_iff] <;> simp only [Fin.coe_castSucc, Fin.val_succ] <;>
            rcases far hi hb with h | h <;> omega
        rw [Perm.mul_apply, Perm.mul_apply, e1, e2, mem_insert, or_iff_right hb]
        exact hf b

/-- The products of the `t_{i a}`. -/
noncomputable def yprod (s : Finset (Fin m)) : GrHecke R q n :=
  s.noncommProd (fun a => tgen R q (i a)) fun a _ b _ _ => tgen_comm hi a b

theorem exists_perms : ∃ w : Finset (Fin m) → Perm (Fin (n + 1)), Function.Injective w ∧
    (∀ s, yprod (R := R) (q := q) hi s = tbasis R q n (w s)) ∧ ∀ s, invCount (w s) = s.card := by
  choose w h1 h2 h3 using exists_perm (R := R) (q := q) hi (yprod hi) (noncommProd_empty _ _)
    fun a s ha => noncommProd_insert_of_notMem s a _ _ ha
  refine ⟨w, fun s t hst => Finset.ext fun a => ?_, h1, h2⟩
  have key : ∀ s, a ∈ s ↔ w s (i a).castSucc = (i a).succ := fun s =>
    ⟨(h3 s a).2, fun h => by_contra fun hn => by
      rw [((h3 s a).1 hn).1, Fin.ext_iff] at h
      simp at h⟩
  rw [key, key, hst]

theorem family : SquareZero.Family (R := R) (fun a => tgen R q (i a)) (yprod hi) where
  comm := tgen_comm hi
  sq _ := tgen_sq _
  empty := noncommProd_empty _ _
  insert a s ha := noncommProd_insert_of_notMem s a _ _ ha
  indep := by
    obtain ⟨w, hw, h1, -⟩ := exists_perms (R := R) (q := q) hi
    rw [show yprod (R := R) (q := q) hi = tbasis R q n ∘ w from funext h1]
    exact (tbasis R q n).linearIndependent.comp w hw

/-- The part of degree `k` of the generated subalgebra is spanned by the products over the sets of size `k`. -/
theorem adjoin_inf (k : ℕ) :
    Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a))) ⊓ LinearMap.range ((lengthFiltration R q n).symb k) =
      Submodule.span R (Set.range fun s : {s : Finset (Fin m) // s.card = k} => yprod (R := R) (q := q) hi s.1) := by
  obtain ⟨w, hw, h1, h2⟩ := exists_perms (R := R) (q := q) hi
  rw [SquareZero.toSubmodule_adjoin (family hi), show yprod (R := R) (q := q) hi = tbasis R q n ∘ w from funext h1, Set.range_comp,
    (lengthFiltration R q n).range_symb (basisTwOfField R q n) invCount (lenF_eq R q n)]
  change Submodule.span R (tbasis R q n '' _) ⊓ Submodule.span R (tbasis R q n '' _) = _
  apply le_antisymm
  · intro z hz
    have h3 := (tbasis R q n).mem_span_image.1 hz.1
    have h4 := (tbasis R q n).mem_span_image.1 hz.2
    refine Submodule.span_mono ?_ ((tbasis R q n).mem_span_repr_support z)
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨s, rfl⟩ := h3 hv
    exact ⟨⟨s, (h2 s).symm.trans (h4 hv)⟩, rfl⟩
  · rw [Submodule.span_le]
    rintro _ ⟨s, rfl⟩
    exact ⟨Submodule.subset_span ⟨_, ⟨s.1, rfl⟩, rfl⟩, Submodule.subset_span ⟨_, (h2 s.1).trans s.2, rfl⟩⟩

theorem finrank_degree [Nontrivial R] (k : ℕ) :
    Module.Free R ↥(Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a))) ⊓
        LinearMap.range ((lengthFiltration R q n).symb k)) ∧
      Module.finrank R ↥(Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a))) ⊓
        LinearMap.range ((lengthFiltration R q n).symb k)) = m.choose k := by
  have b := (Module.Basis.span ((family (R := R) (q := q) hi).indep.comp (fun s : {s : Finset (Fin m) // s.card = k} => s.1)
    Subtype.val_injective)).map (LinearEquiv.ofEq _ _ (adjoin_inf hi k).symm)
  exact ⟨.of_basis b, by rw [Module.finrank_eq_card_basis b, Fintype.card_finset_len, Fintype.card_fin]⟩

end Far

/-! ### Commuting generators -/

/-- Neighbouring generators do not commute. -/
theorem not_commute [Nontrivial R] (i j : Fin n) (h : (j : ℕ) = i + 1) : σ R q n i * σ R q n j ≠ σ R q n j * σ R q n i := by
  have hs : ∀ k : Fin n, σ R q n k = Tw R q n (swap k.castSucc k.succ) := fun k => by
    have := σ_mul_Tw_of_lt R q n k 1 (by simp [Fin.lt_def])
    rwa [Tw_one, mul_one, one_mul] at this
  have e1 : swap j.castSucc j.succ i.castSucc = i.castSucc := by
    apply swap_apply_of_ne_of_ne <;> rw [Ne, Fin.ext_iff] <;> simp only [Fin.coe_castSucc, Fin.val_succ] <;> omega
  have e2 : i.succ = j.castSucc := Fin.ext (by simp [h])
  have e3 : swap i.castSucc i.succ j.succ = j.succ := by
    apply swap_apply_of_ne_of_ne <;> rw [Ne, Fin.ext_iff] <;> simp only [Fin.coe_castSucc, Fin.val_succ] <;> omega
  intro hc
  rw [hs j, σ_mul_Tw_of_lt R q n i _ (by rw [e1, e2, swap_apply_left, Fin.lt_def]; simp; omega), ← hs j, hs i,
    σ_mul_Tw_of_lt R q n j _ (by rw [e3, ← e2, swap_apply_right, Fin.lt_def]; simp; omega)] at hc
  have h1 := (linearIndependent_Tw R q n).injective hc
  have h2 := congrArg (fun w : Perm (Fin (n + 1)) => ((w i.castSucc : Fin (n + 1)) : ℕ)) h1
  simp only [Perm.mul_apply, e1, swap_apply_left] at h2
  rw [e2, swap_apply_left] at h2
  simp [h] at h2

/-- At most `⌈n/2⌉` of the `n` generators commute pairwise. -/
theorem card_commuting_le [Nontrivial R] (s : Finset (Fin n))
    (h : ∀ i ∈ s, ∀ j ∈ s, σ R q n i * σ R q n j = σ R q n j * σ R q n i) : s.card ≤ (n + 1) / 2 := by
  have hinj : Set.InjOn (fun i : Fin n => (i : ℕ) / 2) s := by
    intro i hi j hj hij
    have hij : (i : ℕ) / 2 = (j : ℕ) / 2 := hij
    by_contra hne
    have : (i : ℕ) ≠ j := fun h => hne (Fin.ext h)
    rcases lt_or_gt_of_ne this with h1 | h1
    · exact not_commute (R := R) (q := q) i j (by omega) (h i hi j hj)
    · exact not_commute (R := R) (q := q) j i (by omega) (h j hj i hi)
  rw [← card_image_of_injOn hinj, ← card_range ((n + 1) / 2)]
  refine card_le_card fun k hk => ?_
  obtain ⟨i, -, rfl⟩ := mem_image.1 hk
  have := i.2
  exact mem_range.2 (by omega)

universe u v

/-- **Every item of `prop:conj-atom-braid-exterior-algebra`.** `R` is a nonzero commutative ring and `q ∈ R`. The Hecke algebra
`IwahoriHecke R q n` has the generators `σ i`, `i < n`, so it is `H_{n+1}(q)`. (a) The subalgebra generated by one element of an
`R`-algebra is commutative, and it is not isomorphic to the exterior algebra of `R ^ m`, `m ≥ 2`, unless `2 = 0` in `R`. (b) If the
indices `i 0 < i 1 < …` of `m` generators have gaps at least two, the generators commute, and their symbols in the associated graded
algebra of the length filtration generate the truncated polynomial algebra, with the symbols as variables; its part of degree `k`
is free of rank `m.choose k`, and it is free of rank `2 ^ m`. (c) At most `⌈n/2⌉` of the generators commute pairwise. For `H₁₂`,
which has `11`, these are at most `6`, and the rank `2 ^ 10` does not occur. -/
theorem atom_braid_exterior_every_item {R : Type u} [CommRing R] [Nontrivial R] (q : R) (n : ℕ) :
    (∀ {B : Type v} [Ring B] [Algebra R B] (x : B), (∀ a b : Algebra.adjoin R {x}, a * b = b * a) ∧
      ∀ m, 2 ≤ m → (2 : R) ≠ 0 → IsEmpty (Algebra.adjoin R {x} ≃ₐ[R] ExteriorAlgebra R (Fin m → R))) ∧
    (∀ {m : ℕ} (i : Fin m → Fin n), (∀ a b : Fin m, (b : ℕ) = a + 1 → (i a : ℕ) + 2 ≤ i b) →
      (∀ a b, σ R q n (i a) * σ R q n (i b) = σ R q n (i b) * σ R q n (i a)) ∧
      (∃ e : (MvPolynomial (Fin m) R ⧸ Ideal.span (Set.range fun a => (MvPolynomial.X a : MvPolynomial (Fin m) R) ^ 2)) ≃ₐ[R]
          Algebra.adjoin R (Set.range fun a => tgen R q (i a)),
        ∀ a, (e (Ideal.Quotient.mk _ (MvPolynomial.X a)) : GrHecke R q n) = tgen R q (i a)) ∧
      (∀ k, Module.Free R ↥(Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a))) ⊓
            LinearMap.range ((lengthFiltration R q n).symb k)) ∧
          Module.finrank R ↥(Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a))) ⊓
            LinearMap.range ((lengthFiltration R q n).symb k)) = m.choose k) ∧
      Module.Free R ↥(Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a)))) ∧
      Module.finrank R ↥(Subalgebra.toSubmodule (Algebra.adjoin R (Set.range fun a => tgen R q (i a)))) = 2 ^ m) ∧
    (∀ s : Finset (Fin n), (∀ i ∈ s, ∀ j ∈ s, σ R q n i * σ R q n j = σ R q n j * σ R q n i) → s.card ≤ (n + 1) / 2) ∧
    ∀ s : Finset (Fin 11), (∀ i ∈ s, ∀ j ∈ s, σ R q 11 i * σ R q 11 j = σ R q 11 j * σ R q 11 i) →
      s.card ≤ 6 ∧ 2 ^ s.card < 2 ^ 10 := by
  refine ⟨fun x => ?_, fun {m} i hi => ?_, card_commuting_le, fun s hs => ?_⟩
  · have hc : ∀ a b : Algebra.adjoin R {x}, a * b = b * a := by
      haveI hcomm : IsMulCommutative (Algebra.adjoin R {x}) :=
        Algebra.isMulCommutative_adjoin R (s := {x}) (by rintro a rfl b rfl -; rfl)
      exact fun a b => hcomm.is_comm.comm a b
    exact ⟨hc, fun m hm h2 => ⟨fun e => h2 (Exterior.two_eq_zero_of_equiv hm hc e)⟩⟩
  · have hi' : ∀ a b, a < b → (i a : ℕ) + 2 ≤ i b := by
      have key : ∀ d : ℕ, ∀ a b : Fin m, (b : ℕ) = a + 1 + d → (i a : ℕ) + 2 ≤ i b := by
        intro d
        induction d with
        | zero => exact hi
        | succ d ih =>
          intro a b hab
          have hb := b.2
          have h1 := ih a ⟨a + 1 + d, by omega⟩ rfl
          have h2 := hi ⟨a + 1 + d, by omega⟩ b (by rw [hab]; rfl)
          omega
      exact fun a b h => key (b - a - 1) a b (by have : (a : ℕ) < b := h; omega)
    obtain ⟨e, he, -⟩ := SquareZero.exists_equiv (family (R := R) (q := q) hi')
    refine ⟨fun a b => ?_, ⟨e, he⟩, finrank_degree hi', ?_⟩
    · rcases eq_or_ne a b with rfl | h
      · rfl
      · rcases far hi' h with h | h
        · exact (σ_commute R q n _ _ h).symm
        · exact σ_commute R q n _ _ h
    · have h := SquareZero.finrank_adjoin (family (R := R) (q := q) hi')
      rw [Fintype.card_fin] at h
      exact h
  · have h1 : s.card ≤ 6 := card_commuting_le s hs
    exact ⟨h1, Nat.pow_lt_pow_right (by norm_num) (by omega)⟩

end QOU.Hecke.TwBasis
