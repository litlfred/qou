import BraidKnotOctonion.BMWChevalley

/-!
# The quantum group generators commute with `Ř` on any number of factors

`multiCop n k k' x = Σ_i k ⊗ ⋯ ⊗ k ⊗ x ⊗ k' ⊗ ⋯ ⊗ k'`, with `x` on the factor `i`, is the iterated
coproduct of `x` for `Δ(x) = k ⊗ x + x ⊗ k'`. If `c` commutes with `Δ(x)`, `k ⊗ k` and `k' ⊗ k'` on
two factors, then `c` on any two neighbouring factors of `V^{⊗n}` commutes with it
(`commute_multiCop`).

`so_commute_multiCop` and `sp_commute_multiCop` are the case of the vector `Ř` of `so(N)` and
`sp(N)`, for the generators `e`, `f`, `K` of every simple pair (`BMWChevalley`).

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

section General

variable {K V : Type u} [CommRing K] [AddCommGroup V] [Module K V]

/-- `Σ_i k ⊗ ⋯ ⊗ k ⊗ x ⊗ k' ⊗ ⋯ ⊗ k'`, with `x` on the factor `i`. -/
noncomputable def multiCop (n : ℕ) (k k' x : Module.End K V) : Module.End K (TPow K V n) :=
  ∑ i : Fin n, tens n fun l => if l < i then k else if l = i then x else k'

variable {c : Module.End K (V ⊗[K] V)}

/-- An operator that agrees with `X ⊗ Y` on the factors `j`, `j + 1`. -/
lemma commute_tens {n : ℕ} (j : Fin (n + 1)) (A : Fin (n + 2) → Module.End K V)
    (h : Commute c (TensorProduct.map (A j.castSucc) (A j.succ))) :
    Commute (strand c n j) (tens (n + 2) A) := by
  obtain ⟨φ, h1, h2⟩ := exists_pair n A j
  have e1 : tens (n + 2) A = φ (TensorProduct.map (A j.castSucc) (A j.succ)) := by
    rw [h1, Function.update_eq_self, Function.update_eq_self]
  rw [e1]
  exact (h2 _ _).1.trans ((congrArg φ h.eq).trans (h2 _ _).2.symm)

/-- **The iterated coproduct commutes with `c` on neighbouring factors.** -/
theorem commute_multiCop {k k' x : Module.End K V}
    (hx : Commute c (TensorProduct.map k x + TensorProduct.map x k'))
    (hk : Commute c (TensorProduct.map k k)) (hk' : Commute c (TensorProduct.map k' k')) {n : ℕ}
    (j : Fin (n + 1)) : Commute (strand c n j) (multiCop (n + 2) k k' x) := by
  let A (i l : Fin (n + 2)) := if l < i then k else if l = i then x else k'
  have hj : j.castSucc < j.succ := Fin.castSucc_lt_succ (i := _)
  rw [multiCop, ← Finset.add_sum_erase _ _ (Finset.mem_univ j.castSucc),
    ← Finset.add_sum_erase _ _ (Finset.mem_erase.2 ⟨hj.ne', Finset.mem_univ j.succ⟩), ← add_assoc]
  refine Commute.add_right ?_ (Commute.sum_right _ _ _ fun i hi => ?_)
  · obtain ⟨φ, h1, h2⟩ := exists_pair n (A j.castSucc) j
    have e1 : tens (n + 2) (A j.castSucc) = φ (TensorProduct.map x k') := by
      rw [h1]
      congr 1
      funext l
      by_cases hl : l = j.succ
      · subst hl
        rw [Function.update_self]
        simp only [A, if_neg hj.not_gt, if_neg hj.ne']
      · rw [Function.update_of_ne hl]
        by_cases hl' : l = j.castSucc
        · subst hl'
          rw [Function.update_self]
          simp only [A, lt_irrefl, if_false, if_true]
        · rw [Function.update_of_ne hl']
    have e2 : tens (n + 2) (A j.succ) = φ (TensorProduct.map k x) := by
      rw [h1]
      congr 1
      funext l
      by_cases hl : l = j.succ
      · subst hl
        rw [Function.update_self]
        simp only [A, lt_irrefl, if_false, if_true]
      · rw [Function.update_of_ne hl]
        by_cases hl' : l = j.castSucc
        · subst hl'
          rw [Function.update_self]
          simp only [A, if_pos hj]
        · rw [Function.update_of_ne hl']
          have h3 : l < j.succ ↔ l < j.castSucc := by
            rw [Fin.ext_iff] at hl hl'
            rw [Fin.lt_def, Fin.lt_def]
            simp only [Fin.val_succ, Fin.coe_castSucc] at *
            omega
          simp only [A, if_neg hl, if_neg hl', h3]
    change Commute _ (tens (n + 2) (A j.castSucc) + tens (n + 2) (A j.succ))
    have hx' : Commute c (TensorProduct.map x k' + TensorProduct.map k x) := by
      rw [add_comm]; exact hx
    rw [e1, e2, ← map_add]
    exact (h2 _ _).1.trans ((congrArg φ hx'.eq).trans (h2 _ _).2.symm)
  · rw [Finset.mem_erase, Finset.mem_erase] at hi
    refine commute_tens j _ ?_
    have h1 : j.castSucc ≠ i := hi.2.1.symm
    have h2 : j.succ ≠ i := hi.1.symm
    have h3 : j.succ < i ↔ j.castSucc < i := by
      rw [ne_eq, Fin.ext_iff] at h1 h2
      rw [Fin.lt_def, Fin.lt_def]
      simp only [Fin.val_succ, Fin.coe_castSucc] at *
      omega
    simp only [if_neg h1, if_neg h2, h3]
    split_ifs
    exacts [hk, hk']

end General

section Vector

variable {K : Type u} [CommRing K] {N : ℕ}

/-- `K_ab ⊗ ⋯ ⊗ K_ab` commutes with `Ř` on neighbouring factors. -/
lemma commute_kOp (q q' : K) (d : Fin N → Kˣ) (s : Kˣ) (a b : Fin N) :
    Commute (rMat q q' d) (TensorProduct.map (kOp s a b) (kOp s a b)) :=
  commute_diagOp q q' d fun k => by
    have h (a k : Fin N) : wt₁ a k.rev = -wt₁ a k := by
      simp only [wt₁, Fin.rev_inj, show k.rev = a ↔ k = a.rev from
        ⟨fun h => by rw [← h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩]; ring
    rw [← Units.val_mul, ← zpow_add, wt, wt, h, h,
      show wt₁ a k - wt₁ b k + (-wt₁ a k - -wt₁ b k) = 0 by ring, zpow_zero, Units.val_one]

/-- The generators `f`, `e`, `K` of the pair `(a, b)` on `(K^N)^{⊗n}`. -/
noncomputable def genF (s : Kˣ) (n : ℕ) (a b : Fin N) : Module.End K (TPow K (Fin N → K) n) :=
  multiCop n (kOp s a b) (kOp s⁻¹ a b) (root K a b)

@[inherit_doc genF]
noncomputable def genE (s : Kˣ) (n : ℕ) (a b : Fin N) : Module.End K (TPow K (Fin N → K) n) :=
  multiCop n (kOp s a b) (kOp s⁻¹ a b) (root K b a)

@[inherit_doc genF]
noncomputable def genK (s : Kˣ) (n : ℕ) (a b : Fin N) : Module.End K (TPow K (Fin N → K) n) :=
  tens n fun _ => kOp s a b

/-- **`so(N)`: `Ř` on neighbouring factors commutes with the action of `f`, `e` and `K`** for every
simple pair, on any number of factors. -/
theorem so_commute_multiCop (s : Kˣ) {a b : Fin N} (hab : SoSimple a b) {n : ℕ} (j : Fin (n + 1)) :
    let R := strand (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight s)) n j
    Commute R (genF s (n + 2) a b) ∧ Commute R (genE s (n + 2) a b) ∧
      Commute R (genK s (n + 2) a b) :=
  ⟨commute_multiCop (so_commute_cop s hab).1 (commute_kOp _ _ _ _ _ _) (commute_kOp _ _ _ _ _ _) j,
    commute_multiCop (so_commute_cop s hab).2 (commute_kOp _ _ _ _ _ _) (commute_kOp _ _ _ _ _ _) j,
    commute_tens j _ (commute_kOp _ _ _ _ _ _)⟩

/-- **`sp(N)`, `N` even: `Ř` on neighbouring factors commutes with the action of `f`, `e` and
`K`** for every simple pair, on any number of factors. -/
theorem sp_commute_multiCop (s : Kˣ) (hN : Even N) {a b : Fin N} (hab : SpSimple a b) {n : ℕ}
    (j : Fin (n + 1)) :
    let R := strand (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight s)) n j
    Commute R (genF s (n + 2) a b) ∧ Commute R (genE s (n + 2) a b) ∧
      Commute R (genK s (n + 2) a b) :=
  ⟨commute_multiCop (sp_commute_cop s hN hab).1 (commute_kOp _ _ _ _ _ _)
      (commute_kOp _ _ _ _ _ _) j,
    commute_multiCop (sp_commute_cop s hN hab).2 (commute_kOp _ _ _ _ _ _)
      (commute_kOp _ _ _ _ _ _) j,
    commute_tens j _ (commute_kOp _ _ _ _ _ _)⟩

end Vector

end QOU.KohnoBCD.BMWTensor
