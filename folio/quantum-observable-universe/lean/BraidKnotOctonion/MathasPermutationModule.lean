import BraidKnotOctonion.CompositionDominanceBruhat
import HeckeTemperleyLieb.MathasYoungEigen

/-!
# Mathas: the standard basis, distinguished representatives, and the permutation modules

Three results of A. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*
(1999), each in the form of the source.

* **Theorem 1.11** (`theorem_1_11`). The Iwahori–Hecke algebra of the symmetric group is free
  with basis the `T_w`, and `T_w T_s` is `T_{ws}` when the length goes up and
  `q T_{ws} + (q - 1) T_w` when it goes down.
* **Proposition 3.3** (`proposition_3_3`). For a composition `μ`, the permutations `d` for
  which `t^μ d` is row standard form a complete set of right coset representatives of the Young
  subgroup, lengths add, and `T_{wd} = T_w T_d`.
* **Corollary 3.4** (`corollary_3_4`). The right ideal `M^μ = m_μ H` is free with basis the
  `m_μ T_{d(t)}`, `t` a row standard `μ`-tableau, with the action of each generator.

The first two were on main in pieces (`TwBasisField`, `HeckeMurphy`, `CompositionCosetSum`);
here each is one statement. Of Corollary 3.4 main had the linear independence. That the family
spans `M^μ`, and the action of the generators, are proved here.

## Ground ring

Every statement is over an arbitrary commutative ring and an arbitrary `q`. The source assumes a
domain in the first chapter and `q` invertible later; neither is used.

## Conventions

Mathas lets permutations act on the right, so his product `v w` means "first `v`, then `w`".
In Lean `w * v` is the composite "first `v`, then `w`". His `ws` is therefore `sw i * w`, his
right coset `S_μ d` is the set of `d * w` with `w` in the Young subgroup, and his `T_v T_w =
T_{vw}` reads `Tw v * Tw w = Tw (w * v)`. A `μ`-tableau `t` is given by its permutation `d(t)`,
which sends the position `x` of `t^μ` to the entry of `t` there. The symmetric group is that on
`n + 1` letters, so that its generators are indexed by `Fin n`.
-/

-- Ref: [mathas1999] Theorem 1.11 (p. 4), Proposition 3.3 (p. 18), Corollary 3.4 (p. 19).

namespace QOU.BraidKnot.MathasPermutationModule

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionMurphy
open QOU.BraidKnot.HeckeMurphy QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionDominanceBruhat

variable (K : Type*) [CommRing K] (q : K) {n : ℕ}

/-! ### 1. Theorem 1.11 -/

/-- The generators multiplied along a word, first letter first. -/
theorem TwOf_eq_prod (ω : List (Fin n)) :
    TwOf K q n ω.reverse = (ω.map (σ K q n)).prod := by
  rw [TwOf, List.foldl_reverse]
  induction ω with
  | nil => rfl
  | cons i ω ih => rw [List.foldr_cons, ih, List.map_cons, List.prod_cons]

/-- `T_w` is the product of the generators along **any** reduced expression of `w`. With the
source's convention `w = s_{i₁} ⋯ s_{i_k}` acts on the right, so in Lean the word is reversed. -/
theorem prod_eq_Tw (ω : List (Fin n)) (h : (permCoxeterSystem n).IsReduced ω.reverse) :
    (ω.map (σ K q n)).prod = Tw K q n ((permCoxeterSystem n).wordProd ω.reverse) := by
  rw [← TwOf_eq_prod]
  exact orbitMap_injective K q n (by rw [orbitMap_TwOf K q n _ h, orbitMap_Tw])

/-- **Mathas (1999), Theorem 1.11.** The Iwahori–Hecke algebra `H` of the symmetric group on
`n + 1` letters, over any commutative ring and for any `q`, is free with basis `{T_w}`, where
`T_w` is the product of the generators along any reduced expression of `w`. For a simple
reflection `s = s_i`, `T_w T_s = T_{ws}` if `ℓ(ws) > ℓ(w)` and
`T_w T_s = q T_{ws} + (q - 1) T_w` otherwise.
Cited result: hecke-alg#theorem:1.11 -/
theorem theorem_1_11 :
    (∃ b : Module.Basis (Perm (Fin (n + 1))) K (QOU.Hecke.IwahoriHecke K q n),
      ∀ w, b w = Tw K q n w) ∧
    (∀ ω : List (Fin n), (permCoxeterSystem n).IsReduced ω.reverse →
      Tw K q n ((permCoxeterSystem n).wordProd ω.reverse) = (ω.map (σ K q n)).prod) ∧
    ∀ (w : Perm (Fin (n + 1))) (i : Fin n),
      ((permCoxeterSystem n).length w < (permCoxeterSystem n).length (sw i * w) →
        Tw K q n w * σ K q n i = Tw K q n (sw i * w)) ∧
      (¬ (permCoxeterSystem n).length w < (permCoxeterSystem n).length (sw i * w) →
        Tw K q n w * σ K q n i = q • Tw K q n (sw i * w) + (q - 1) • Tw K q n w) := by
  refine ⟨⟨basisTwOfField K q n, fun w => by rw [coe_basisTwOfField]⟩,
    fun ω h => (prod_eq_Tw K q ω h).symm, fun w i => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rcases sw_length_dichotomy (n := n) i w with h' | h'
    · exact Tw_mul_σ_of_length_add K q n i w h'
    · omega
  · have hs : (permCoxeterSystem n).length (sw i) = 1 := by
      rw [← simple_eq_sw]; exact (permCoxeterSystem n).length_simple i
    rcases sw_length_dichotomy (n := n) i w with h' | h'
    · omega
    · rw [Tw_mul_σ_of_length_sub K q n i w h', add_comm]

/-! ### 2. Proposition 3.3 -/

/-- **Mathas (1999), Proposition 3.3.** Let `c` be a composition of `n + 1` with Young subgroup
`S_c`. The `d` for which the tableau `t^c d` is row standard are a complete set of
representatives of the cosets of `S_c`: every permutation `u` lies in the coset of exactly one of
them. If `w ∈ S_c` and `d` is one of them, then `ℓ(wd) = ℓ(w) + ℓ(d)` and `T_{wd} = T_w T_d`.
Cited result: hecke-alg#proposition:3.3 -/
theorem proposition_3_3 (c : Composition (n + 1)) :
    (∀ u : Perm (Fin (n + 1)), ∃! d, IsRowStandard c d ∧ ∃ w ∈ youngOfComp c, u = d * w) ∧
    ∀ w ∈ youngOfComp c, ∀ d, IsRowStandard c d →
      (permCoxeterSystem n).length (d * w)
        = (permCoxeterSystem n).length w + (permCoxeterSystem n).length d ∧
      Tw K q n (d * w) = Tw K q n w * Tw K q n d := by
  refine ⟨fun u => ?_, fun w hw d hd => ?_⟩
  · have key : ∀ d, (IsRowStandard c d ∧ ∃ w ∈ youngOfComp c, u = d * w) ↔
        (IsDistinguishedL c d ∧ u⁻¹ * d ∈ youngOfComp c) := by
      intro d
      rw [isRowStandard_iff_isDistinguishedL]
      refine and_congr_right fun _ => ⟨?_, fun h => ⟨d⁻¹ * u, ?_, by group⟩⟩
      · rintro ⟨w, hw, rfl⟩
        have := inv_mem hw
        simpa [mul_assoc] using this
      · have := inv_mem h
        simpa [mul_inv_rev] using this
    simpa only [key] using existsUnique_isDistinguishedL c u
  · have h := length_mul_eq_add_of_isDistinguishedL
      ((isRowStandard_iff_isDistinguishedL c d).1 hd) hw
    exact ⟨by rw [h, add_comm], (Tw_mul_Tw K q n w d h).symm⟩

/-! ### 3. Corollary 3.4 -/

/-- The permutation module `M^c = m_c H`, the right ideal generated by `m_c`. -/
noncomputable def permutationModule (c : Composition (n + 1))
    [DecidablePred (· ∈ youngOfComp c)] : Submodule K (QOU.Hecke.IwahoriHecke K q n) :=
  LinearMap.range (LinearMap.mulLeft K (xComp K q c))

theorem mem_permutationModule {c : Composition (n + 1)} [DecidablePred (· ∈ youngOfComp c)]
    {x : QOU.Hecke.IwahoriHecke K q n} :
    x ∈ permutationModule K q c ↔ ∃ h, xComp K q c * h = x := Iff.rfl

/-- `M^c` is a right ideal. -/
theorem mul_mem_permutationModule {c : Composition (n + 1)} [DecidablePred (· ∈ youngOfComp c)]
    {x : QOU.Hecke.IwahoriHecke K q n} (hx : x ∈ permutationModule K q c)
    (h : QOU.Hecke.IwahoriHecke K q n) : x * h ∈ permutationModule K q c := by
  obtain ⟨g, rfl⟩ := hx
  exact ⟨g * h, by simp [mul_assoc]⟩

/-- `m_c T_{dw} = q^{ℓ(w)} m_c T_d` for `w` in the Young subgroup and `d` row standard. -/
theorem xComp_mul_Tw_mul (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    {d w : Perm (Fin (n + 1))} (hd : IsRowStandard c d) (hw : w ∈ youngOfComp c) :
    xComp K q c * Tw K q n (d * w)
      = q ^ (permCoxeterSystem n).length w • (xComp K q c * Tw K q n d) := by
  rw [((proposition_3_3 K q c).2 w hw d hd).2, ← mul_assoc, xComp_mul_Tw K q c w hw,
    smul_mul_assoc]

theorem span_permutationModule (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] :
    Submodule.span K (Set.range fun t : {t // IsRowStandard c t} => xComp K q c * Tw K q n t.1)
      = permutationModule K q c := by
  refine le_antisymm (Submodule.span_le.2 ?_) ?_
  · rintro _ ⟨t, rfl⟩
    exact ⟨_, rfl⟩
  · rintro _ ⟨h, rfl⟩
    induction (basisTwOfField K q n).mem_span h using Submodule.span_induction with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    | smul r x _ hx => rw [map_smul]; exact Submodule.smul_mem _ _ hx
    | mem _ hu =>
      obtain ⟨u, rfl⟩ := hu
      obtain ⟨d, ⟨hd, w, hw, rfl⟩, -⟩ := (proposition_3_3 K q c).1 u
      rw [coe_basisTwOfField, LinearMap.mulLeft_apply, xComp_mul_Tw_mul K q c hd hw]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨d, hd⟩, rfl⟩)

/-- If `t` is row standard and `t s_i` is not, then `i` and `i + 1` lie in one row of `t`, and
`t s_i` lies in the coset of `t`. -/
theorem exists_young_of_not_rowStandard {c : Composition (n + 1)} {t : Perm (Fin (n + 1))}
    (ht : IsRowStandard c t) {i : Fin n} (hs : ¬ IsRowStandard c (sw i * t)) :
    ∃ w ∈ youngOfComp c, sw i * t = t * w := by
  unfold IsRowStandard at hs
  push_neg at hs
  obtain ⟨x, y, hxy, hlt, hle⟩ := hs
  have h1 := ht x y hxy hlt
  have hx : t x = i.castSucc ∧ t y = i.succ := by
    simp only [Perm.mul_apply, sw, swap_apply_def] at hle
    simp only [Fin.ext_iff, Fin.lt_def, Fin.le_def, Fin.coe_castSucc, Fin.val_succ] at *
    split_ifs at hle <;> (try simp only [Fin.coe_castSucc, Fin.val_succ] at hle) <;> omega
  refine ⟨swap x y, ?_, ?_⟩
  · rw [mem_youngOfComp]
    intro z
    rcases eq_or_ne z x with rfl | hzx
    · simp [hxy]
    rcases eq_or_ne z y with rfl | hzy
    · simp [hxy]
    · simp [swap_apply_of_ne_of_ne hzx hzy]
  · rw [sw, ← hx.1, ← hx.2, Equiv.mul_swap_eq_swap_mul]

/-- **Mathas (1999), Corollary 3.4.** Let `c` be a composition of `n + 1`. The right ideal
`M^c = m_c H` is free with basis `{m_c T_{d(t)}}`, `t` a row standard `c`-tableau. If `t` is row
standard and `s = t s_i`, then `m_c T_{d(t)} T_i` is

* `q m_c T_{d(t)}` if `s` is not row standard;
* `m_c T_{d(s)}` if `s` is row standard and `ℓ(d(s)) > ℓ(d(t))`;
* `q m_c T_{d(s)} + (q - 1) m_c T_{d(t)}` if `s` is row standard and `ℓ(d(s)) < ℓ(d(t))`.

Cited result: hecke-alg#corollary:3.4 -/
theorem corollary_3_4 (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] :
    (∃ b : Module.Basis {t // IsRowStandard c t} K (permutationModule K q c),
      ∀ t, (b t : QOU.Hecke.IwahoriHecke K q n) = xComp K q c * Tw K q n t.1) ∧
    ∀ (t : Perm (Fin (n + 1))) (i : Fin n), IsRowStandard c t →
      (¬ IsRowStandard c (sw i * t) →
        xComp K q c * Tw K q n t * σ K q n i = q • (xComp K q c * Tw K q n t)) ∧
      (IsRowStandard c (sw i * t) →
        (permCoxeterSystem n).length t < (permCoxeterSystem n).length (sw i * t) →
        xComp K q c * Tw K q n t * σ K q n i = xComp K q c * Tw K q n (sw i * t)) ∧
      (IsRowStandard c (sw i * t) →
        (permCoxeterSystem n).length (sw i * t) < (permCoxeterSystem n).length t →
        xComp K q c * Tw K q n t * σ K q n i
          = q • (xComp K q c * Tw K q n (sw i * t)) + (q - 1) • (xComp K q c * Tw K q n t)) := by
  refine ⟨?_, fun t i ht => ⟨fun hs => ?_, fun _ hl => ?_, fun _ hl => ?_⟩⟩
  · have hli := linearIndependent_xComp_mul_Tw K q c
      (fun t : {t // IsRowStandard c t} => t.1)
      (fun t => (isRowStandard_iff_isDistinguishedL c t.1).1 t.2) Subtype.val_injective
    refine ⟨(Module.Basis.span hli).map (LinearEquiv.ofEq _ _ (span_permutationModule K q c)),
      fun t => ?_⟩
    rw [Module.Basis.map_apply, LinearEquiv.coe_ofEq_apply, Module.Basis.span_apply]
  · obtain ⟨w, hw, he⟩ := exists_young_of_not_rowStandard ht hs
    have hone : (permCoxeterSystem n).length (sw i) = 1 := by
      rw [← simple_eq_sw]; exact (permCoxeterSystem n).length_simple i
    have hl := ((proposition_3_3 K q c).2 w hw t ht).1
    rw [← he] at hl
    rcases sw_length_dichotomy (n := n) i t with h' | h'
    · rw [mul_assoc, Tw_mul_σ_of_length_add K q n i t h', he, xComp_mul_Tw_mul K q c ht hw,
        show (permCoxeterSystem n).length w = 1 by omega, pow_one]
    · omega
  · rw [mul_assoc, ((theorem_1_11 K q).2.2 t i).1 hl]
  · rw [mul_assoc, ((theorem_1_11 K q).2.2 t i).2 (by omega), mul_add, mul_smul_comm,
      mul_smul_comm]

end QOU.BraidKnot.MathasPermutationModule
