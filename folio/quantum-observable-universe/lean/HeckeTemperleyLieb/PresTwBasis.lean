import HeckeTemperleyLieb.JonesWordsIndependent
import HeckeTemperleyLieb.HeckeMultiplicationRule
import Mathlib.RingTheory.AdjoinRoot

/-!
# QOU.IwahoriHecke.PresTwBasis — the `T_w` basis for every quadratic relation `σ² = a σ + b`

`QOU.SchurWeyl.HeckeCoset.stdBasisAny` proves that the `T_w` form a basis of `H_{N+1}(q)` over
any commutative ring, but only for a quadratic relation of the form
`σ² = (q − qi)·σ + (q·qi)`: the coefficients must come from a pair `q, qi` in the base ring.
Over `ℤ[h]` with `σ² = h σ + 1` (the ring the per-word `h`-order computations work in) no such
pair exists. This file removes the restriction. For **every** commutative ring `R` and
**every** `a b : R`, the presented algebra `Pres N a b` (`σᵢ² = a σᵢ + b`, braid, far
commutation; `QOU.IwahoriHecke.JonesNormalForm.Pres`) is free on the `T_w`, `w ∈ S_{N+1}`.

## The splitting ring

Put `K = R[t]/(t² − a t − b)`, `q = t`, `qi = t − a`. Then `q − qi = a` and `q·qi = b` in `K`,
so `Pres N a b` maps to `Pres_K N (q − qi) (q·qi) ≅ H_{N+1}(q)` over `K`, where the `T_w`
basis is known. `K` is free over `R` on `1, t` (`t² − a t − b` is monic), so `R → K` is
injective.

## The argument

1. The Jones normal words of `Pres N a b` span it (`adjoin_eq_level`) and number at most
   `(N+1)!` (`card_words_le`). The base-change map `φ` sends them onto the Jones words over
   `K`, which number exactly `(N+1)!` and are `K`-independent
   (`words_pres_linearIndependent`). So `φ` is injective on the words, and an `R`-relation
   among them would map to a `K`-relation among independent vectors with coefficients in
   `R ⊆ K`. Hence the words are an `R`-basis (`wordsBasisAB`), and `φ` is injective
   (`phi_injective`).
2. Define `T_w` as the product of the generators along the standard reduced word for `w`.
   `φ(T_w)` is the `T_w` of `H_{N+1}(q)` over `K`, so the `T_w` are `R`-independent, and the
   multiplication rule (`Tw_mul_pgen`) and Matsumoto's theorem (`prod_pgen_of_reduced`)
   transfer from `K` along the injective `φ`.
3. The span of the `T_w` contains `1` and is closed under right multiplication by every
   generator, so it is everything (`span_Tw_eq_top`).

No new combinatorics: every permutation fact is the one already used for `H_{N+1}(q)`.

## Base ring (§7c)

Generic `[CommRing R] [Nontrivial R]`, `a b : R` arbitrary (no unit hypothesis on `b`).
Nothing archimedean, no measured input.

-- Ref: [humphreys1990] https://doi.org/10.1017/CBO9780511623646 (§7.1–7.3: the generic Hecke
--   algebra with `T_s² = a_s T_s + b_s` is free on the `T_w`)
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (Thm 4.4.6)
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.PresTwBasis

open QOU.IwahoriHecke.JonesNormalForm QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset Polynomial Equiv

variable {R : Type*} [CommRing R]

/-! ## 1. Words commute with algebra maps -/

section Words

variable {A B : Type*} [Ring A] [Ring B]

theorem map_dprod (f : A →+* B) (s : ℕ → A) (j : ℕ) :
    ∀ m, f (dprod s j m) = dprod (f ∘ s) j m
  | 0 => by simp
  | m + 1 => by rw [dprod_succ, dprod_succ, map_mul, map_dprod f s j m]; rfl

theorem words_map (f : A →+* B) (s : ℕ → A) :
    ∀ n, f '' (words s n : Set A) = (words (f ∘ s) n : Set B)
  | 0 => by simp [words.eq_def]
  | n + 1 => by
      rw [words.eq_def, words.eq_def]
      simp only [Finset.coe_image₂, Finset.coe_image]
      rw [Set.image_image2_distrib (map_mul f), words_map f s n, Set.image_image]
      congr 1
      refine Set.image_congr fun j _ => ?_
      exact map_dprod f s j _

end Words

/-! ## 2. The splitting ring of `t² − a t − b` -/

section Split

variable (a b : R)

/-- The splitting polynomial `t² − (a t + b)`. -/
noncomputable abbrev splitPoly : R[X] := X ^ 2 - (C a * X + C b)

theorem splitPoly_monic [Nontrivial R] : (splitPoly a b).Monic :=
  monic_X_pow_sub (lt_of_le_of_lt degree_linear_le (by norm_num))

/-- The splitting ring `K = R[t]/(t² − a t − b)`. -/
abbrev SplitRing := AdjoinRoot (splitPoly a b)

/-- `q = t`. -/
noncomputable def sq : SplitRing a b := AdjoinRoot.root _

/-- `qi = t − a`. -/
noncomputable def sqi : SplitRing a b := AdjoinRoot.root _ - algebraMap R _ a

theorem sq_sub_sqi : sq a b - sqi a b = algebraMap R (SplitRing a b) a := by
  simp [sq, sqi]

theorem sq_mul_sqi : sq a b * sqi a b = algebraMap R (SplitRing a b) b := by
  have h := AdjoinRoot.eval₂_root (splitPoly a b)
  simp only [splitPoly, eval₂_sub, eval₂_X_pow, eval₂_add, eval₂_mul, eval₂_C, eval₂_X] at h
  simp only [sq, sqi, AdjoinRoot.algebraMap_eq]
  linear_combination h

variable [Nontrivial R]

theorem smul_one_injective : Function.Injective fun r : R => r • (1 : SplitRing a b) := by
  intro r s hrs
  let pb := AdjoinRoot.powerBasis' (splitPoly_monic a b)
  have hnd : (splitPoly a b).natDegree = 2 := by
    rw [splitPoly, natDegree_sub_eq_left_of_natDegree_lt]
    · exact natDegree_X_pow 2
    · rw [natDegree_X_pow]; exact lt_of_le_of_lt natDegree_linear_le (by norm_num)
  have hdim : 0 < pb.dim := by
    simp only [pb, AdjoinRoot.powerBasis', hnd]; norm_num
  have h1 : pb.basis ⟨0, hdim⟩ = 1 := by simp [PowerBasis.coe_basis]
  have := congrArg (fun x => pb.basis.repr x ⟨0, hdim⟩) hrs
  simp only at this
  rw [← h1, map_smul, map_smul, pb.basis.repr_self] at this
  simpa using this

theorem algebraMap_injective : Function.Injective (algebraMap R (SplitRing a b)) := by
  intro r s h
  apply smul_one_injective a b
  simpa [Algebra.smul_def] using h

instance : Nontrivial (SplitRing a b) :=
  (algebraMap_injective a b).nontrivial

end Split

/-! ## 3. The base-change map -/

section BaseChange

variable (N : ℕ) (a b : R)

/-- The algebra over the splitting ring, presented with `σ² = (q − qi)σ + q·qi`. -/
abbrev PresK := Pres (R := SplitRing a b) N (sq a b - sqi a b) (sq a b * sqi a b)

theorem presK_heckeFamily : HeckeFamily (R := R) N a b (pgen (R := SplitRing a b) N
    (sq a b - sqi a b) (sq a b * sqi a b)) where
  quad i hi := by
    rw [(pres_heckeFamily N _ _).quad i hi, sq_sub_sqi, sq_mul_sqi, algebraMap_smul,
      algebraMap_smul]
  braid i hi := (pres_heckeFamily N _ _).braid i hi
  comm i j hij hj := (pres_heckeFamily N _ _).comm i j hij hj

/-- **The base-change map** `Pres N a b → Pres_K N (q − qi) (q·qi)`, generator to generator. -/
noncomputable def phi : Pres N a b →ₐ[R] PresK N a b := lift (presK_heckeFamily N a b)

theorem phi_pgen (i : ℕ) :
    phi N a b (pgen N a b i) = pgen (R := SplitRing a b) N (sq a b - sqi a b)
      (sq a b * sqi a b) i := by
  by_cases hi : i < N
  · exact lift_pgen _ hi
  · simp [pgen, hi]

theorem phi_comp_pgen :
    (phi N a b : Pres N a b →+* PresK N a b) ∘ pgen N a b
      = pgen (R := SplitRing a b) N (sq a b - sqi a b) (sq a b * sqi a b) :=
  funext fun i => phi_pgen N a b i

end BaseChange

/-! ## 4. The Jones words are a basis of `Pres N a b` -/

section WordsBasis

variable (N : ℕ) (a b : R)

/-- The level-`N` Jones normal words of `Pres N a b`. -/
noncomputable abbrev wordsAB : Finset (Pres N a b) := words (pgen N a b) N

theorem span_wordsAB : Submodule.span R (wordsAB N a b : Set (Pres N a b)) = ⊤ := by
  have h := adjoin_eq_level (pres_heckeFamily N a b) (le_refl N)
  rw [adjoin_pgen_eq_top] at h
  rw [← Algebra.top_toSubmodule, h]
  rfl

variable [Nontrivial R]

omit [Nontrivial R] in
theorem image_wordsAB :
    (phi N a b : Pres N a b →+* PresK N a b) '' (wordsAB N a b : Set (Pres N a b))
      = (presWords (sq a b) (sqi a b) N : Set (PresK N a b)) := by
  rw [words_map, phi_comp_pgen]

theorem phi_injOn_words :
    Set.InjOn (phi N a b : Pres N a b →+* PresK N a b) (wordsAB N a b : Set (Pres N a b)) := by
  have hfin : (wordsAB N a b : Set (Pres N a b)).Finite := Finset.finite_toSet _
  apply Set.injOn_of_ncard_image_eq _ hfin
  have hK := card_words_pres (sq a b) (sqi a b) N
  have hle : (wordsAB N a b).card ≤ (N + 1).factorial := card_words_le (pgen N a b) N
  have him := Set.ncard_image_le (f := (phi N a b : Pres N a b →+* PresK N a b)) hfin
  rw [image_wordsAB, Set.ncard_coe_finset] at him ⊢
  rw [Set.ncard_coe_finset] at him ⊢
  omega

/-- The images of the Jones words under `phi` are `R`-linearly independent. -/
theorem phi_words_linearIndependent :
    LinearIndependent R (fun w : wordsAB N a b => phi N a b (w : Pres N a b)) := by
  let e : wordsAB N a b → presWords (sq a b) (sqi a b) N := fun w =>
    ⟨phi N a b w, by
      have h := image_wordsAB N a b ▸ Set.mem_image_of_mem
        (phi N a b : Pres N a b →+* PresK N a b) (Finset.mem_coe.mpr w.2)
      exact Finset.mem_coe.mp h⟩
  have he : Function.Injective e := fun x y hxy =>
    Subtype.ext (phi_injOn_words N a b x.2 y.2 (congrArg Subtype.val hxy))
  have hK : LinearIndependent (SplitRing a b) (fun w : wordsAB N a b => phi N a b w) :=
    (words_pres_linearIndependent (sq a b) (sqi a b) N).comp e he
  exact hK.restrict_scalars (smul_one_injective a b)

/-- **The Jones normal words of `Pres N a b` are linearly independent**, for every `a, b`. -/
theorem wordsAB_linearIndependent :
    LinearIndependent R (fun w : wordsAB N a b => (w : Pres N a b)) :=
  LinearIndependent.of_comp (phi N a b).toLinearMap (phi_words_linearIndependent N a b)

/-- **The Jones normal words form a basis** of `Pres N a b`, over any nontrivial commutative
ring and for every quadratic relation `σ² = a σ + b`. -/
noncomputable def wordsBasisAB : Module.Basis (wordsAB N a b) R (Pres N a b) :=
  Module.Basis.mk (wordsAB_linearIndependent N a b) (by
    convert (span_wordsAB N a b).ge using 2
    ext x; simp)

/-- **The base-change map is injective.** -/
theorem phi_injective : Function.Injective (phi N a b) := by
  have hR := phi_words_linearIndependent N a b
  show Function.Injective (phi N a b).toLinearMap
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  set B := wordsBasisAB N a b
  have hx' : Finsupp.linearCombination R (fun w : wordsAB N a b => phi N a b w) (B.repr x) = 0 := by
    have h := congrArg (phi N a b).toLinearMap (B.linearCombination_repr x)
    rw [Finsupp.apply_linearCombination, hx] at h
    rw [← h]
    congr 1
    ext w
    simp [B, wordsBasisAB]
  have h0 : B.repr x = 0 := linearIndependent_iff.mp hR _ hx'
  simpa using congrArg B.repr.symm h0

end WordsBasis

/-! ## 5. The `T_w` basis -/

section Tw

variable (N : ℕ) (a b : R)

/-- **`T_w`**: the product of the generators along the standard reduced word for `w`. -/
noncomputable def Tw (w : Perm (Fin (N + 1))) : Pres N a b :=
  ((stdWord N w).map fun i : Fin N => pgen N a b i).prod

/-- The identification of `PresK` with the Hecke algebra over the splitting ring. -/
noncomputable abbrev E : PresK N a b ≃ₐ[SplitRing a b] Hecke (SplitRing a b) (sq a b) (sqi a b) N :=
  presEquivHecke (sq a b) (sqi a b) N

/-- A word in the generators of `Pres N a b` goes to the same word in `H_{N+1}(q)` over `K`. -/
theorem E_phi_prod (u : List (Fin N)) :
    E N a b (phi N a b ((u.map fun i : Fin N => pgen N a b i).prod))
      = (u.map (Hecke.σ (SplitRing a b) (sq a b) (sqi a b) N)).prod := by
  rw [map_list_prod, map_list_prod, List.map_map, List.map_map]
  congr 1
  refine List.map_congr_left fun i _ => ?_
  simp only [Function.comp_apply, phi_pgen]
  exact presEquivHecke_pgen (sq a b) (sqi a b) N i.isLt

theorem E_phi_Tw (w : Perm (Fin (N + 1))) : E N a b (phi N a b (Tw N a b w)) = stdElt N w := by
  rw [Tw, E_phi_prod, stdElt_eq_prod_word]

/-- `phi` sends `T_w` to the known basis vector `T_w` over the splitting ring. -/
theorem phi_Tw (w : Perm (Fin (N + 1))) :
    phi N a b (Tw N a b w) = presBasis (sq a b) (sqi a b) N w := by
  rw [presBasis, Module.Basis.map_apply, stdBasisAny_apply, ← E_phi_Tw]
  exact ((E N a b).symm_apply_apply _).symm

variable [Nontrivial R]

/-- **The `T_w` are linearly independent** over `R`, for every `σ² = a σ + b`. -/
theorem Tw_linearIndependent : LinearIndependent R (Tw N a b) := by
  have hK : LinearIndependent (SplitRing a b) (fun w => phi N a b (Tw N a b w)) := by
    simpa only [phi_Tw] using (presBasis (sq a b) (sqi a b) N).linearIndependent
  exact LinearIndependent.of_comp (phi N a b).toLinearMap
    (hK.restrict_scalars (smul_one_injective a b))

theorem Tw_one : Tw N a b 1 = 1 := by
  apply phi_injective N a b
  apply (E N a b).injective
  rw [E_phi_Tw, stdElt_one, map_one, map_one]

/-- **The multiplication rule** `T_w σᵢ = T_{w sᵢ}` on an ascent and
`T_w σᵢ = a T_w + b T_{w sᵢ}` on a descent. -/
theorem Tw_mul_pgen (w : Perm (Fin (N + 1))) (i : Fin N) :
    Tw N a b w * pgen N a b i
      = if w i.castSucc < w i.succ then Tw N a b (w * adjT i)
        else a • Tw N a b w + b • Tw N a b (w * adjT i) := by
  apply phi_injective N a b
  apply (E N a b).injective
  have hσ : E N a b (phi N a b (pgen N a b i)) = Hecke.σ (SplitRing a b) (sq a b) (sqi a b) N i := by
    simpa using E_phi_prod N a b [i]
  rw [map_mul, map_mul, E_phi_Tw, hσ, stdElt_mul_σ]
  split_ifs
  · rw [E_phi_Tw]
  · rw [map_add (phi N a b), map_smul (phi N a b), map_smul (phi N a b),
      ← algebraMap_smul (SplitRing a b) a (phi N a b (Tw N a b w)),
      ← algebraMap_smul (SplitRing a b) b (phi N a b (Tw N a b (w * adjT i))),
      map_add, map_smul, map_smul, E_phi_Tw, E_phi_Tw, sq_sub_sqi, sq_mul_sqi]

/-- **Matsumoto for `Pres N a b`**: the product along any reduced word for `w` is `T_w`. -/
theorem prod_pgen_of_reduced (u : List (Fin N))
    (hu : u.length = ninv ((u.map adjT).prod)) :
    (u.map fun i : Fin N => pgen N a b i).prod = Tw N a b ((u.map adjT).prod) := by
  apply phi_injective N a b
  apply (E N a b).injective
  rw [E_phi_prod, E_phi_Tw, prod_σ_of_reduced N u hu]

/-- **The `T_w` span `Pres N a b`.** -/
theorem span_Tw : Submodule.span R (Set.range (Tw N a b)) = ⊤ := by
  set S := Submodule.span R (Set.range (Tw N a b))
  have hstep : ∀ y ∈ S, ∀ i : Fin N, y * pgen N a b i ∈ S := by
    intro y hy i
    induction hy using Submodule.span_induction with
    | mem x hx =>
        obtain ⟨w, rfl⟩ := hx
        rw [Tw_mul_pgen]
        split_ifs
        · exact Submodule.subset_span ⟨_, rfl⟩
        · exact S.add_mem (S.smul_mem _ (Submodule.subset_span ⟨_, rfl⟩))
            (S.smul_mem _ (Submodule.subset_span ⟨_, rfl⟩))
    | zero => simp
    | add x y _ _ hx hy => rw [add_mul]; exact S.add_mem hx hy
    | smul r x _ hx => rw [smul_mul_assoc]; exact S.smul_mem r hx
  have hall : ∀ x : Pres N a b, ∀ y ∈ S, y * x ∈ S := by
    intro x
    have hx : x ∈ Algebra.adjoin R (pgen N a b '' Set.Iio N) := by
      rw [adjoin_pgen_eq_top]; trivial
    induction hx using Algebra.adjoin_induction with
    | mem x hx =>
        obtain ⟨i, hi, rfl⟩ := hx
        exact fun y hy => hstep y hy ⟨i, hi⟩
    | algebraMap r =>
        intro y hy; rw [← Algebra.commutes, ← Algebra.smul_def]; exact S.smul_mem r hy
    | add x z _ _ hx hz =>
        intro y hy; rw [mul_add]; exact S.add_mem (hx y hy) (hz y hy)
    | mul x z _ _ hx hz =>
        intro y hy; rw [← mul_assoc]; exact hz _ (hx y hy)
  have h1 : (1 : Pres N a b) ∈ S := Tw_one N a b ▸ Submodule.subset_span ⟨1, rfl⟩
  refine eq_top_iff.mpr fun x _ => ?_
  simpa using hall x 1 h1

/-- **The `T_w` basis** of `Pres N a b`, over any nontrivial commutative ring `R` and for every
quadratic relation `σᵢ² = a σᵢ + b`. -/
noncomputable def twBasis : Module.Basis (Perm (Fin (N + 1))) R (Pres N a b) :=
  Module.Basis.mk (Tw_linearIndependent N a b) (span_Tw N a b).ge

@[simp] theorem twBasis_apply (w : Perm (Fin (N + 1))) : twBasis N a b w = Tw N a b w :=
  Module.Basis.mk_apply _ _ _

/-- `Pres N a b` is free of rank `(N + 1)!`. -/
theorem finrank_pres : Module.finrank R (Pres N a b) = (N + 1).factorial := by
  rw [Module.finrank_eq_card_basis (twBasis N a b), Fintype.card_perm, Fintype.card_fin]

end Tw

end QOU.IwahoriHecke.PresTwBasis
