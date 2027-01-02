# The complex-mass functional does not determine a quark mass

**Block.** `conj:complex-mass-constituent-functional`.

**Result.** The conjecture consists of two hypotheses: a law that ties the block of generation n + 2 to the block of generation n by a fixed ratio, and an anchor for the up–down splitting. For every choice of the ratios, of the splitting and of the up block there is a functional that satisfies both. So the hypotheses do not fix a single quark mass, and the existence claim is trivially true.

**Why.** The law is a recursion. Choose the value on the first block freely and define the later blocks by the recursion. The anchor is one equation for the difference of two free values.

**With the ratio the text names.** The text takes the ratio to be b_n / b_{n-2} of the Morgan–Voyce tower. That reading gives about 5.85 for each generation. It was compared with the measured quark masses on 2026-08-02 and does not match them ([audit](2026-08-02-charm-mass-tower-negative.md)). This is a comparison with measurement, not part of the proof.

**The volume.** The block says that it generalises m(K)/m_e = Vol(K)/ħ_q². That formula is false for the mass of the paper (`prop:vacuum-volume-scale-not-mass`).

**Literature.** The argument is elementary. No source was needed.

## Lean

Checked against the class in `complex-mass-constituent-functional.lean`. Axioms: propext, Classical.choice, Quot.sound.

```lean
/-- any first-generation value and any ratios are allowed -/
theorem any_values (r : ℕ → ℂ) (z : ℂ) (h δ : ℝ) :
    ∃ D : ComplexMassData, ComplexMassConstituent D ∧ D.contRatio = r ∧ D.hbarQSq = h ∧
      D.deltaUD = δ ∧ D.M (D.proj 3 D.up) = z := by
  let g : ℕ → ℂ := fun k => Nat.rec 1 (fun j x => r (2 * j + 5) * x) k
  let e : ℕ → ℂ := fun k => Nat.rec 1 (fun j x => r (2 * j + 4) * x) k
  let c : ℕ → ℂ := fun n => if n % 2 = 1 then g ((n - 3) / 2) else e ((n - 2) / 2)
  refine ⟨⟨ℂ, id, fun n s => c n * s, r, h, z, z - ((δ / h : ℝ) : ℂ), δ⟩, ⟨?_, ?_⟩, rfl, rfl, rfl, ?_⟩
  · intro s n hn
    change c (n + 2) * s = r (n + 2) * (c n * s)
    rw [← mul_assoc]
    congr 1
    rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      have a : c (2 * (j + 1) + 2) = e (j + 1) := by
        simp only [c]; rw [if_neg (by omega)]; rw [show (2 * (j + 1) + 2 - 2) / 2 = j + 1 by omega]
      have b : c (2 * (j + 1)) = e j := by
        simp only [c]; rw [if_neg (by omega)]; rw [show (2 * (j + 1) - 2) / 2 = j by omega]
      rw [a, b]; rfl
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      have a : c (2 * (j + 1) + 1 + 2) = g (j + 1) := by
        simp only [c]; rw [if_pos (by omega)]; rw [show (2 * (j + 1) + 1 + 2 - 3) / 2 = j + 1 by omega]
      have b : c (2 * (j + 1) + 1) = g j := by
        simp only [c]; rw [if_pos (by omega)]; rw [show (2 * (j + 1) + 1 - 3) / 2 = j by omega]
      rw [a, b]; rfl
  · have b : c 3 = 1 := rfl
    change (c 3 * z).re - (c 3 * (z - ((δ / h : ℝ) : ℂ))).re = δ / h
    rw [b, one_mul, one_mul, Complex.sub_re, Complex.ofReal_re]; ring
  · change c 3 * z = z
    exact one_mul z
```
