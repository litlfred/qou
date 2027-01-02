import HeckeTemperleyLieb.TwGeneralCoxeter

/-!
# The regular representation of a general Iwahori–Hecke algebra, and the `T_w` basis

`QOU.IwahoriHecke.TwGeneral` proves that the `T_w` span the Hecke algebra `H(W, q)` of an
arbitrary Coxeter system and that they are a basis **given** `RsBraid cs q`: the braid relations
for the right-multiplication operators `Rs i` on the free module `W →₀ R`. This file proves
`RsBraid cs q` for every Coxeter system, over every commutative ring, with no hypothesis on `q`,
and so closes the basis theorem (`basisTw`).

## Proof (Humphreys §7.3; Bourbaki, Lie Groups Ch. IV §2 Ex. 23)

1. **The lifting lemma** (`simple_mul_eq_mul_simple`): if `ℓ(s w) = ℓ(w) + 1`,
   `ℓ(w t) = ℓ(w) + 1` and `ℓ(s w t) ≠ ℓ(w) + 2`, then `s w = w t`. From the strong exchange
   condition (`QOU.Machinery.CoxeterParabolic.strong_exchange`): `t` is a right descent of `s w`,
   so `s w t` is `s w` with one letter of the reduced word `s · ω` deleted; deleting a letter of
   `ω` would give `ℓ(w t) < ℓ(w)`, so the deleted letter is `s`.
2. **Left operators** `Lop i` (left multiplication by `T_{s_i}`) commute with every `Rs j`
   (`Lop_comm_Rs`), by the four length cases on `e_w`; the lifting lemma settles the two cases
   where `s w t` could collapse.
3. **An operator commuting with every `Lop i` is determined by its value on `e_1`**
   (`eq_of_comm_Lop`), since `e_w` is `e_1` pushed through the `Lop` along a reduced word.
4. **Braid relations.** Both sides of the braid relation for `Rs i`, `Rs j` commute with every
   `Lop`, and on `e_1` both give `e_v` with `v = (s_i s_j ⋯)⁻¹`, because the two alternating
   words of length `M i j` are reduced (`isReduced_alternatingWord`, from the corpus's dihedral
   descent lemma) and have the same product (Mathlib `wordProd_braidWord_eq`).

Base ring (§7c): `[CommRing R]`, `q : R` arbitrary. Nothing archimedean.

-- Ref: [humphreys1990] https://doi.org/10.1017/CBO9780511623646 (§7.1–7.3, Lemma 7.2)
-- Ref: [bjornerbrenti2005] Combinatorics of Coxeter Groups, Thm 1.4.3 (strong exchange)
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (Thm 4.4.6)
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.TwRegular

open CoxeterSystem
open QOU.MathlibExt.IwahoriHecke QOU.IwahoriHecke.BraidWord
open QOU.Hecke.TwBasis (Rs Rs_single rsFun applyWord applyWord_one applyWord_cons)
open QOU.Machinery.CoxeterParabolic QOU.Machinery.CoxeterDihedralDescent
open QOU.IwahoriHecke.Matsumoto (altWord_eq_alternatingWord)

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)

local prefix:100 "ℓ" => cs.length
local prefix:100 "π" => cs.wordProd
local prefix:100 "σ" => cs.simple

/-! ## 1. The lifting lemma -/

/-- **Lifting lemma.** If `s_i` raises `w` on the left, `s_j` raises `w` on the right, and
`s_i w s_j` is not two longer than `w`, then `s_i w = w s_j`. -/
theorem simple_mul_eq_mul_simple {w : W} {i j : B} (hs : ℓ (σ i * w) = ℓ w + 1)
    (ht : ℓ (w * σ j) = ℓ w + 1) (h2 : ℓ (σ i * w * σ j) ≠ ℓ w + 2) :
    σ i * w = w * σ j := by
  have h3 : ℓ (σ i * w * σ j) + 1 = ℓ (σ i * w) := by
    rcases cs.length_mul_simple (σ i * w) j with h | h <;> omega
  obtain ⟨ω, hωlen, hω⟩ := (show ∃ ω : List _, ω.length = cs.length w ∧ w = cs.wordProd ω from (cs.exists_isReduced w).imp fun ω h => ⟨by rw [h.2]; exact h.1.symm, h.2⟩)
  have hprod : π (i :: ω) = σ i * w := by rw [cs.wordProd_cons, ← hω]
  have hdesc : cs.IsRightDescent (π (i :: ω)) j := by
    rw [hprod]; show ℓ (σ i * w * σ j) < ℓ (σ i * w); omega
  obtain ⟨r, hr, heq⟩ := strong_exchange cs (i :: ω)
    ((cs.isRightInversion_simple_iff_isRightDescent _ j).mpr hdesc)
  rw [hprod] at heq
  rcases r with _ | k
  · -- the deleted letter is `s_i`: `s_i w s_j = w`
    simp only [List.eraseIdx_cons_zero] at heq
    rw [← hω] at heq
    calc σ i * w = σ i * w * σ j * σ j := by
            rw [mul_assoc (σ i * w), cs.simple_mul_simple_self, mul_one]
      _ = w * σ j := by rw [heq]
  · -- a letter of `ω` was deleted: then `ℓ(w s_j) < ℓ(w)`, a contradiction
    exfalso
    simp only [List.eraseIdx_cons_succ, cs.wordProd_cons] at heq
    have hk : k < ω.length := by simp at hr; omega
    have hwt : w * σ j = π (ω.eraseIdx k) := by
      have := congrArg (fun x => σ i * x) heq
      simpa [← mul_assoc, cs.simple_mul_simple_self] using this
    have hle := cs.length_wordProd_le (ω.eraseIdx k)
    rw [← hwt, List.length_eraseIdx_of_lt hk] at hle
    omega

/-! ## 2. Left operators, and their commutation with the right operators -/

variable {R : Type*} [CommRing R] (q : R)

/-- Left multiplication by `T_{s_i}` on the basis vector `e_w`. -/
noncomputable def lsFun (i : B) (w : W) : W →₀ R :=
  if ℓ (σ i * w) = ℓ w + 1 then Finsupp.single (σ i * w) 1
  else (q - 1) • Finsupp.single w (1 : R) + q • Finsupp.single (σ i * w) (1 : R)

/-- Left multiplication by `T_{s_i}` on `W →₀ R`. -/
noncomputable def Lop (i : B) : (W →₀ R) →ₗ[R] (W →₀ R) := Finsupp.linearCombination R (lsFun cs q i)

theorem Lop_up {i : B} {w : W} (h : ℓ (σ i * w) = ℓ w + 1) :
    Lop cs q i (Finsupp.single w 1) = Finsupp.single (σ i * w) 1 := by
  simp [Lop, lsFun, h]

theorem Lop_dn {i : B} {w : W} (h : ℓ (σ i * w) + 1 = ℓ w) :
    Lop cs q i (Finsupp.single w 1)
      = (q - 1) • Finsupp.single w (1 : R) + q • Finsupp.single (σ i * w) (1 : R) := by
  have h' : ℓ (σ i * w) ≠ ℓ w + 1 := by omega
  simp [Lop, lsFun, h']

theorem Rs_up {j : B} {w : W} (h : ℓ (w * σ j) = ℓ w + 1) :
    Rs cs q j (Finsupp.single w 1) = Finsupp.single (w * σ j) 1 := by
  rw [Rs_single]; unfold rsFun; rw [if_pos h]

theorem Rs_dn {j : B} {w : W} (h : ℓ (w * σ j) + 1 = ℓ w) :
    Rs cs q j (Finsupp.single w 1)
      = (q - 1) • Finsupp.single w (1 : R) + q • Finsupp.single (w * σ j) (1 : R) := by
  have h' : ℓ (w * σ j) ≠ ℓ w + 1 := by omega
  rw [Rs_single]; unfold rsFun; rw [if_neg h']

theorem Lop_Rs_single (i j : B) (w : W) :
    Lop cs q i (Rs cs q j (Finsupp.single w 1)) = Rs cs q j (Lop cs q i (Finsupp.single w 1)) := by
  have hss : σ i * (σ i * w) = w := by rw [← mul_assoc, cs.simple_mul_simple_self, one_mul]
  have htt : w * σ j * σ j = w := by rw [mul_assoc, cs.simple_mul_simple_self, mul_one]
  have hassoc : σ i * (w * σ j) = σ i * w * σ j := (mul_assoc _ _ _).symm
  have hL := cs.length_simple_mul w i
  have hR := cs.length_mul_simple w j
  have hLR := cs.length_simple_mul (w * σ j) i
  have hRL := cs.length_mul_simple (σ i * w) j
  rw [hassoc] at hLR
  rcases hL with hL | hL <;> rcases hR with hR | hR
  · -- both raise
    by_cases h2 : ℓ (σ i * w * σ j) = ℓ w + 2
    · rw [Rs_up cs q hR, Lop_up cs q hL, Lop_up cs q (by rw [hassoc]; omega),
        Rs_up cs q (by omega), hassoc]
    · have heq := simple_mul_eq_mul_simple cs hL hR h2
      have h1 : σ i * (w * σ j) = w := by rw [← heq, hss]
      have h1' : σ i * w * σ j = w := by rw [heq, htt]
      rw [Rs_up cs q hR, Lop_up cs q hL, Lop_dn cs q (by rw [h1]; omega),
        Rs_dn cs q (by rw [h1']; omega), h1, h1', heq]
  · -- `s_i` raises, `s_j` lowers
    have hlen : ℓ (σ i * w * σ j) = ℓ w := by omega
    rw [Rs_dn cs q hR, Lop_up cs q hL, map_add, map_smul, map_smul, Lop_up cs q hL,
      Lop_up cs q (by rw [hassoc]; omega), Rs_dn cs q (by omega), hassoc]
  · -- `s_i` lowers, `s_j` raises
    have hlen : ℓ (σ i * w * σ j) = ℓ w := by omega
    rw [Rs_up cs q hR, Lop_dn cs q hL, map_add, map_smul, map_smul, Rs_up cs q hR,
      Lop_dn cs q (by rw [hassoc]; omega), Rs_up cs q (by omega), hassoc]
  · -- both lower
    rw [Rs_dn cs q hR, Lop_dn cs q hL, map_add, map_smul, map_smul, map_add, map_smul, map_smul,
      Lop_dn cs q hL, Rs_dn cs q hR]
    by_cases h0 : ℓ (σ i * w * σ j) + 2 = ℓ w
    · rw [Lop_dn cs q (by rw [hassoc]; omega), Rs_dn cs q (by omega), hassoc]
      module
    · -- `ℓ(s_i w s_j) = ℓ(w)`: the lifting lemma at `s_i w` gives `w s_j = s_i w`
      have hy1 : ℓ (σ i * (σ i * w)) = ℓ (σ i * w) + 1 := by rw [hss]; omega
      have hy2 : ℓ (σ i * w * σ j) = ℓ (σ i * w) + 1 := by omega
      have hy3 : ℓ (σ i * (σ i * w) * σ j) ≠ ℓ (σ i * w) + 2 := by rw [hss]; omega
      have heq := simple_mul_eq_mul_simple cs hy1 hy2 hy3
      rw [hss] at heq
      -- heq : w = σ i * w * σ j
      have hwt : w * σ j = σ i * w := by
        calc w * σ j = σ i * w * σ j * σ j := by rw [← heq]
          _ = σ i * w := by rw [mul_assoc (σ i * w), cs.simple_mul_simple_self, mul_one]
      rw [hwt, Lop_up cs q (by rw [hss]; omega), Rs_up cs q (by rw [← hwt, htt]; omega), hss,
        ← hwt, htt]

theorem Lop_comm_Rs (i j : B) : Lop cs q i ∘ₗ Rs cs q j = Rs cs q j ∘ₗ Lop cs q i := by
  apply Finsupp.lhom_ext'
  intro w
  apply LinearMap.ext_ring
  simpa using Lop_Rs_single cs q i j w

/-! ## 3. Operators commuting with the left operators are determined at `e_1` -/

theorem eq_of_comm_Lop {X Y : (W →₀ R) →ₗ[R] (W →₀ R)}
    (hX : ∀ i, X ∘ₗ Lop cs q i = Lop cs q i ∘ₗ X) (hY : ∀ i, Y ∘ₗ Lop cs q i = Lop cs q i ∘ₗ Y)
    (h1 : X (Finsupp.single 1 1) = Y (Finsupp.single 1 1)) : X = Y := by
  have key : ∀ n : ℕ, ∀ w : W, ℓ w = n → X (Finsupp.single w 1) = Y (Finsupp.single w 1) := by
    intro n
    induction n with
    | zero =>
        intro w hw
        rw [cs.length_eq_zero_iff.mp hw]; exact h1
    | succ n ih =>
        intro w hw
        have hne : w ≠ 1 := by
          rintro rfl; simp at hw
        obtain ⟨i, hi⟩ := cs.exists_leftDescent_of_ne_one hne
        have hi' : ℓ (σ i * w) < ℓ w := hi
        set v := σ i * w with hv
        have hsv : σ i * v = w := by rw [hv, ← mul_assoc, cs.simple_mul_simple_self, one_mul]
        have hup : ℓ (σ i * v) = ℓ v + 1 := by
          rcases cs.length_simple_mul v i with h | h <;> rw [hsv] at h ⊢ <;> omega
        have hstep : Finsupp.single w (1 : R) = Lop cs q i (Finsupp.single v 1) := by
          rw [Lop_up cs q hup, hsv]
        have hvlen : ℓ v = n := by rw [hsv] at hup; omega
        have hX' := LinearMap.congr_fun (hX i) (Finsupp.single v 1)
        have hY' := LinearMap.congr_fun (hY i) (Finsupp.single v 1)
        simp only [LinearMap.comp_apply] at hX' hY'
        rw [hstep, hX', hY', ih v hvlen]
  apply Finsupp.lhom_ext'
  intro w
  apply LinearMap.ext_ring
  exact key _ w rfl

/-! ## 4. Alternating words of length `M i j` are reduced -/

theorem mem_alternatingWord {i j l : B} {k : ℕ} (h : l ∈ alternatingWord i j k) :
    l = i ∨ l = j := by
  induction k generalizing i j with
  | zero => simp [alternatingWord] at h
  | succ k ih =>
      rw [alternatingWord_succ, List.concat_eq_append, List.mem_append] at h
      rcases h with h | h
      · exact (ih h).symm
      · simp at h; exact Or.inr h

/-- **The alternating words of length `≤ M i j` are reduced** (`i ≠ j`, finite bond). -/
theorem isReduced_alternatingWord :
    ∀ k : ℕ, ∀ a b : B, a ≠ b → M a b ≠ 0 → k ≤ M a b → cs.IsReduced (alternatingWord a b k) := by
  intro k
  induction k with
  | zero => intro a b _ _ _; simp [CoxeterSystem.IsReduced, alternatingWord]
  | succ k ih =>
      intro a b hab hM hk
      have hIH : cs.IsReduced (alternatingWord b a k) :=
        ih b a hab.symm (by rwa [M.symmetric]) (by rw [M.symmetric]; omega)
      have hvlen : ℓ (π (alternatingWord b a k)) = k := by
        have := hIH; rw [CoxeterSystem.IsReduced] at this; simpa using this
      rw [CoxeterSystem.IsReduced, alternatingWord_succ, List.concat_eq_append, cs.wordProd_append,
        cs.wordProd_singleton, List.length_append, length_alternatingWord, List.length_singleton]
      set v := π (alternatingWord b a k) with hv
      rcases cs.length_mul_simple v b with h | h
      · omega
      · exfalso
        rcases Nat.eq_zero_or_pos k with hk0 | hkpos
        · subst hk0
          simp [hv, alternatingWord] at h
        obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
        -- `b` and `a` are both right descents of `v`
        have hdb : cs.IsRightDescent v b := by
          show ℓ (v * σ b) < ℓ v; omega
        have hva : v * σ a = π (alternatingWord a b k') := by
          rw [hv, alternatingWord_succ, List.concat_eq_append, cs.wordProd_append,
            cs.wordProd_singleton, mul_assoc, cs.simple_mul_simple_self, mul_one]
        have hda : cs.IsRightDescent v a := by
          show ℓ (v * σ a) < ℓ v
          rw [hva]
          have := cs.length_wordProd_le (alternatingWord a b k')
          rw [length_alternatingWord] at this
          omega
        have hpar : v ∈ parabolic cs ({b, a} : Set B) :=
          wordProd_mem_parabolic cs _ fun l hl => by
            rcases mem_alternatingWord hl with h | h <;> simp [h]
        obtain ⟨-, hred, hprod, -⟩ :=
          alternatingWord_reduced_of_both_descents cs hab.symm hpar hdb hda
        have : ℓ v = M b a := by
          rw [← hprod]; have := hred; rw [CoxeterSystem.IsReduced] at this; simpa using this
        rw [M.symmetric] at this
        omega

/-! ## 5. The braid relations of the right operators -/

theorem altProd_Rs_apply (n : ℕ) : ∀ (i j : B) (x : W →₀ R),
    altProd (Rs cs q i) (Rs cs q j) n x = applyWord cs q (altWord i j n).reverse x := by
  induction n with
  | zero => intro i j x; rfl
  | succ n ih =>
      intro i j x
      rw [altProd_succ, Module.End.mul_apply, ih j i, altWord_succ, List.reverse_cons]
      simp [applyWord, List.foldl_append]

theorem altWord_isReduced {i j : B} (hij : i ≠ j) (hM : M i j ≠ 0) :
    cs.IsReduced (altWord i j (M i j)) := by
  rw [altWord_eq_alternatingWord]
  split_ifs
  · exact isReduced_alternatingWord cs _ i j hij hM le_rfl
  · exact isReduced_alternatingWord cs _ j i hij.symm (by rwa [M.symmetric]) (by rw [M.symmetric])

theorem altWord_wordProd (i j : B) :
    π (altWord i j (M i j)) = π (altWord j i (M j i)) := by
  rw [M.symmetric j i, altWord_eq_alternatingWord, altWord_eq_alternatingWord]
  have hb := cs.wordProd_braidWord_eq i j
  simp only [CoxeterSystem.braidWord] at hb
  rw [M.symmetric j i] at hb
  split_ifs
  · exact hb
  · exact hb.symm

theorem altProd_Rs_comm_Lop (m : ℕ) (k : B) : ∀ a b : B,
    altProd (Rs cs q a) (Rs cs q b) m ∘ₗ Lop cs q k
      = Lop cs q k ∘ₗ altProd (Rs cs q a) (Rs cs q b) m := by
  induction m with
  | zero => intro a b; rfl
  | succ m ih =>
      intro a b
      rw [altProd_succ, Module.End.mul_eq_comp, LinearMap.comp_assoc, ih b a,
        ← LinearMap.comp_assoc, ← Lop_comm_Rs, LinearMap.comp_assoc]

/-- **The braid relations hold for the right-multiplication operators**, for every Coxeter system
and every commutative ring. -/
theorem rsBraid : QOU.IwahoriHecke.TwGeneral.RsBraid cs q := by
  intro i j
  by_cases hij : i = j
  · subst hij; rfl
  by_cases hM : M i j = 0
  · rw [hM, M.symmetric j i, hM]; rfl
  refine eq_of_comm_Lop cs q (fun k => ?_) (fun k => ?_) ?_
  · exact altProd_Rs_comm_Lop cs q (M i j) k i j
  · exact altProd_Rs_comm_Lop cs q (M j i) k j i
  · rw [altProd_Rs_apply, altProd_Rs_apply,
      applyWord_one cs q _ ((cs.isReduced_reverse_iff _).mpr (altWord_isReduced cs hij hM)),
      applyWord_one cs q _ ((cs.isReduced_reverse_iff _).mpr
        (altWord_isReduced cs (Ne.symm hij) (by rwa [M.symmetric]))),
      cs.wordProd_reverse, cs.wordProd_reverse, altWord_wordProd]

/-! ## 6. The `T_w` basis, unconditionally -/

open QOU.IwahoriHecke.TwGeneral in
/-- **The `T_w` are a basis of the Iwahori–Hecke algebra of any Coxeter system**, over any
commutative ring, at any parameter `q`. -/
noncomputable def basisTw : Module.Basis W R (H (M := M) q) :=
  basisTw_of_braid cs q (rsBraid cs q)

open QOU.IwahoriHecke.TwGeneral in
@[simp] theorem basisTw_apply (w : W) : basisTw cs q w = Tw cs q w :=
  basisTw_of_braid_apply cs q _ w

open QOU.IwahoriHecke.TwGeneral in
/-- **Linear independence of the `T_w`**, unconditionally. -/
theorem linearIndependent_Tw : LinearIndependent R (Tw (R := R) cs q) :=
  linearIndependent_Tw_of_braid cs q (rsBraid cs q)

end QOU.IwahoriHecke.TwRegular
