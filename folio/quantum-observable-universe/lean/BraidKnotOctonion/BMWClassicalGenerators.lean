import BraidKnotOctonion.BMWFormLie

/-!
# The generators `e`, `f` lie in `so(N)` and `sp(N)`

For a simple pair `(a, b)` the operators `f = root a b` and `e = root b a` of `BMWChevalley` lie in
the Lie algebra `formLie` of the form at `s = 1` (`so_root_mem`, `sp_root_mem`), and `e f - f e` is
the diagonal operator with the exponents of `K_ab = diag(s^{wt a b k})`, or half of them if `b = a'`
(`root_bracket`, `root_bracket_rev`).

## Base ring (§7c)

Any commutative ring; for `sp(N)` and the pair `b = a'`, one in which `2` is invertible.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open PairExtension RMatrixBraid Equiv

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

lemma soWeight_one (i : Fin N) : soWeight (1 : Kˣ) i = 1 := by
  rw [soWeight]; split_ifs <;> simp only [one_zpow]

/-- `E_ba - E_{a'b'}` lies in the Lie algebra of the form if `d_{a'} = d_{b'}`. -/
lemma root_mem {d : Fin N → Kˣ} {η : Kˣ} (h1 : ∀ i, d i * d i = 1) (hη : ∀ i, d i * d i.rev = η)
    {a b : Fin N} (hb : b ≠ a.rev) (hd : d a.rev = d b.rev) : root K a b ∈ formLie d := by
  have h := sub_formAdj_mem h1 hη (1 : K) (unitOp b a)
  rw [one_smul, formAdj_unitOp, hd, mul_inv_cancel, Units.val_one, one_smul] at h
  rwa [root, if_neg hb]

/-- **`so(N)`: `f` and `e` lie in the Lie algebra**, for every pair `b ≠ a'`. -/
theorem so_root_mem {a b : Fin N} (hb : b ≠ a.rev) :
    root K a b ∈ formLie (soWeight (1 : Kˣ)) :=
  root_mem (η := 1) (fun i => by rw [soWeight_one, one_mul])
    (fun i => by rw [soWeight_one, soWeight_one, one_mul]) hb (by rw [soWeight_one, soWeight_one])

lemma spWeight_one (i : Fin N) : spWeight (1 : Kˣ) i = if i < i.rev then 1 else -1 := by
  rw [spWeight, one_zpow, one_zpow]

/-- **`sp(N)`, `N` even: `f` and `e` lie in the Lie algebra**, for every simple pair. -/
theorem sp_root_mem (hN : Even N) {i2 : K} (h2 : 2 * i2 = 1) {a b : Fin N} (hab : SpSimple a b) :
    root K a b ∈ formLie (spWeight (1 : Kˣ)) ∧ root K b a ∈ formLie (spWeight (1 : Kˣ)) := by
  obtain ⟨m, hm⟩ := hN
  obtain ⟨e1, e2⟩ := hab
  rw [Fin.lt_def] at e2
  have hv (i : Fin N) : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have ha := a.isLt
  have hb := b.isLt
  have hra := hv a
  have hrb := hv b
  have h1 (i : Fin N) : spWeight (1 : Kˣ) i * spWeight (1 : Kˣ) i = 1 := by
    rw [spWeight_one]; split_ifs <;> simp
  have hη (i : Fin N) : spWeight (1 : Kˣ) i * spWeight (1 : Kˣ) i.rev = -1 := by
    have := i.isLt
    have hi := hv i
    rw [spWeight_one, spWeight_one, Fin.rev_rev]
    rcases lt_or_ge i i.rev with h | h
    · rw [if_pos h, if_neg h.not_gt, one_mul]
    · have h' : i.rev < i := by rw [Fin.le_def] at h; rw [Fin.lt_def]; omega
      rw [if_neg h.not_gt, if_pos h', mul_one]
  have ha1 : spWeight (1 : Kˣ) a = 1 := by rw [spWeight_one, if_pos (Fin.lt_def.2 e2)]
  have ha2 : spWeight (1 : Kˣ) a.rev = -1 := by rw [← hη a, ha1, one_mul]
  by_cases h : b = a.rev
  · have h' : a = b.rev := by rw [h, Fin.rev_rev]
    rw [root, root, if_pos h, if_pos h']
    have h4 {M : Type u} [AddCommGroup M] [Module K M] (x : M) : i2 • (x - (-1 : K) • x) = x := by
      rw [neg_one_smul, sub_neg_eq_add, ← two_smul K, smul_smul, mul_comm, h2, one_smul]
    have key (y x : Fin N) (hx : x.rev = y)
        (hs : spWeight (1 : Kˣ) y * (spWeight (1 : Kˣ) x)⁻¹ = -1) :
        unitOp y x ∈ formLie (spWeight (1 : Kˣ)) := by
      have h3 := sub_formAdj_mem h1 hη i2 (unitOp (K := K) y x)
      have hy : y.rev = x := by rw [← hx, Fin.rev_rev]
      rw [formAdj_unitOp, hx, hy, hs, Units.val_neg, Units.val_one] at h3
      exact (congrArg (· ∈ formLie (spWeight (1 : Kˣ))) (h4 (unitOp (K := K) y x))).mp h3
    refine ⟨key b a h.symm ?_, key a b h'.symm ?_⟩
    · rw [h, ha2, ha1, inv_one, mul_one]
    · rw [h, ha2, ha1, inv_neg, inv_one, one_mul]
  · have hb0 : (b : ℕ) ≠ a.rev := fun h' => h (Fin.ext h')
    have hb1 : spWeight (1 : Kˣ) b = 1 := by
      rw [spWeight_one, if_pos (Fin.lt_def.2 (by omega))]
    have hb2 : spWeight (1 : Kˣ) b.rev = -1 := by rw [← hη b, hb1, one_mul]
    exact ⟨root_mem h1 hη h (by rw [ha2, hb2]),
      root_mem h1 hη (fun h' => h (by rw [h', Fin.rev_rev])) (by rw [ha2, hb2])⟩

set_option linter.unusedSimpArgs false in
/-- **`e f - f e = diag(wt a b k)`** for a pair with `b ≠ a'`. -/
theorem root_bracket {a b : Fin N} (hab : a ≠ b) (ha : a ≠ a.rev) (hb : b ≠ a.rev) :
    root K b a * root K a b - root K a b * root K b a = diagOp fun k => ((wt a b k : ℤ) : K) := by
  have hb' : a ≠ b.rev := fun h => hb (by rw [h, Fin.rev_rev])
  have h5 : a.rev ≠ b.rev := fun h => hab (Fin.rev_inj.1 h)
  refine end_ext fun k => ?_
  rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, diagOp_e, root, root,
    if_neg hb, if_neg hb', wt, wt₁, wt₁]
  simp only [LinearMap.sub_apply, unitOp_e]
  by_cases k1 : k = a
  · subst k1
    simp [-Pi.basisFun_apply, hab, ha, hb, hb', h5, unitOp_e, Ne.symm hab, Ne.symm ha, Ne.symm
      hb, Ne.symm hb']
  · by_cases k2 : k = a.rev
    · subst k2
      simp [-Pi.basisFun_apply, hab, ha, hb, hb', h5, unitOp_e, Ne.symm hab, Ne.symm ha, Ne.symm
        hb, Ne.symm hb',
        Ne.symm h5]
    · by_cases k3 : k = b
      · subst k3
        by_cases k4 : k = k.rev
        · simp [-Pi.basisFun_apply, k1, k2, Ne.symm k2, ← k4, hab, ha, unitOp_e, Ne.symm ha]
        · simp [-Pi.basisFun_apply, k1, k2, Ne.symm k2, k4, hab, ha, hb', h5, unitOp_e, Ne.symm
            h5, Ne.symm hb', Ne.symm ha]
      · by_cases k4 : k = b.rev
        · subst k4
          simp [-Pi.basisFun_apply, k1, k2, k3, hab, ha, hb, hb', h5, unitOp_e, Ne.symm hb,
            Ne.symm ha, Ne.symm h5]
        · simp [k1, k2, k3, k4]

/-- **`e f - f e = E_aa - E_bb`** for the pair `b = a'`. -/
theorem root_bracket_rev {a b : Fin N} (hb : b = a.rev) :
    root K b a * root K a b - root K a b * root K b a = unitOp a a - unitOp b b := by
  have hb' : a = b.rev := by rw [hb, Fin.rev_rev]
  refine end_ext fun k => ?_
  rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, root, root,
    if_pos hb, if_pos hb', LinearMap.sub_apply]
  simp only [unitOp_e, apply_ite (unitOp (K := K) a b), apply_ite (unitOp (K := K) b a), map_zero,
    if_true]

end QOU.KohnoBCD.BMWTensor
