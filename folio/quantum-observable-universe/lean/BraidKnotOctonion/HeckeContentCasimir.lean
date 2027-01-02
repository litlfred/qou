import BraidKnotOctonion.HashBlockIdempotent

/-!
# The content-Casimir element of `H_n(q)` and its value on every block, over a commutative ring

`R` is a commutative ring, `q` a unit, and `1 + Q + ⋯ + Q^{k-1}`, `Q = q²`, is a unit for `1 ≤ k ≤ n = m + 1`. Over a field
this is the semisimple case. Let `L₀ = 1`, `L_{k+1} = σ_k L_k σ_k` be the Jucys–Murphy elements, `[x]` the symmetric
`q`-integer, and `μ_λ = Σ_{□ ∈ λ} [c(□)] [c(□) + 1]` with the content `c = j - i`.

* `casimir`: the element `Δ = Σ_λ μ_λ e_λ`, with `e_λ` the central idempotents of the blocks.
* `content_casimir_every_item`: `Δ` acts on the block of `λ` as `μ_λ`, it is central, and
  `(q - q⁻¹)² Δ = Σ_k (q L_k + q⁻¹ L_k⁻¹ - (q + q⁻¹))`.

No division by `q - q⁻¹` is used, so `q = 1` is included.

## Proof

On the seminormal vector of a tableau with the entry `k` in a cell of content `c`, `L_k` acts as `q^{2c}`. So the `k`-th summand
acts as `(q^c - q^{-c})(q^{c+1} - q^{-c-1})`. The entries run once over the cells of `λ`.

-- Ref: [mathas1999] Ch. 3; [dipper-james1986]
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ContentCasimir

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.SemisimpleCriterion
  QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.HashBlock

variable {R : Type*} [CommRing R]

section Integers

variable (q : Rˣ)

/-- The symmetric `q`-integer `[x] = q^{1-x} (1 + q² + ⋯ + q^{2(x-1)})`, for `x : ℤ`. -/
def symInt (x : ℤ) : R := ((q ^ (1 - x) : Rˣ) : R) * qz q x

/-- `(q - q⁻¹) [x] = q^x - q^{-x}`. -/
theorem sub_mul_symInt (x : ℤ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * symInt q x = ((q ^ x : Rˣ) : R) - ((q ^ (-x) : Rˣ) : R) := by
  have h := sq_sub_one_mul_qz q x
  have e1 : ((q ^ (1 - x) : Rˣ) : R) = (q : R) * ((q ^ (-x) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_one_add, sub_eq_add_neg]
  have e2 : ((q ^ (-x) : Rˣ) : R) * qpow2 q x = ((q ^ x : Rˣ) : R) := by
    rw [qpow2, ← Units.val_mul, ← zpow_add]; congr 2; ring
  have e3 := mul_inv_q q
  rw [symInt, e1]
  linear_combination ((q ^ (-x) : Rˣ) : R) * h + e2 - ((q ^ (-x) : Rˣ) : R) * qz q x * e3

/-- `(q - q⁻¹) [c][c+1] = q² [c]_Q + [-c]_Q`. -/
theorem sub_mul_symInt_mul (c : ℤ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * (symInt q c * symInt q (c + 1)) = (q : R) ^ 2 * qz q c + qz q (-c) := by
  have h := sub_mul_symInt q (c + 1)
  have e1 : ((q ^ (1 - c) : Rˣ) : R) * ((q ^ (c + 1) : Rˣ) : R) = (q : R) ^ 2 := by
    rw [← Units.val_mul, ← zpow_add, show 1 - c + (c + 1) = ((2 : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
      Units.val_pow_eq_pow_val]
  have e2 : ((q ^ (1 - c) : Rˣ) : R) * ((q ^ (-(c + 1)) : Rˣ) : R) = qpow2 q (-c) := by
    rw [← Units.val_mul, ← zpow_add, qpow2]; congr 2; ring
  rw [qz_neg, symInt]
  linear_combination ((q ^ (1 - c) : Rˣ) : R) * qz q c * h + qz q c * e1 - qz q c * e2

/-- `μ_λ = Σ_{□ ∈ λ} [c(□)] [c(□) + 1]`. -/
def eig (μ : YoungDiagram) : R := ∑ c ∈ μ.cells, symInt q (cont c) * symInt q (cont c + 1)

end Integers

section JucysMurphy

variable (q : Rˣ) (m : ℕ)

/-- The Jucys–Murphy element `L_k = 1 + (q - q⁻¹) L̃_k`. -/
noncomputable def jmL (k : ℕ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • jm (q : R) ((q⁻¹ : Rˣ) : R) m k

/-- The inverse of `L_k`. -/
noncomputable def jmLinv (k : ℕ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)

theorem jmL_zero : jmL q m 0 = 1 := by rw [jmL, jm, smul_zero, add_zero]

theorem σ_sq (i : Fin m) : Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i * Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i
    = 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i := by
  have h := Hecke.σ_mul_σInv R _ _ m (mul_inv_q q) i
  rw [Hecke.σInv, mul_sub, mul_smul_comm, mul_one, sub_eq_iff_eq_add] at h
  exact h

theorem jmL_succ (i : Fin m) : jmL q m (i + 1)
    = Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i * jmL q m i * Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i := by
  rw [jmL, jm, dif_pos i.2, jmL, mul_add, mul_one, add_mul, σ_sq, mul_smul_comm, smul_mul_assoc, smul_add, add_assoc]

theorem jmL_mul_inv (k : ℕ) : jmL q m k * jmLinv q m k = 1 := by
  have h := congrArg (fun x => ((q : R) - ((q⁻¹ : Rˣ) : R)) • x) (jm_hash q m k)
  simp only [smul_add, smul_zero] at h
  rw [jmL, jmLinv, add_mul, one_mul, mul_add, mul_one, smul_mul_assoc, mul_smul_comm, add_assoc, add_eq_left, ← h]
  abel

end JucysMurphy

section Blocks

variable {q : Rˣ} {m : ℕ} (h : QIntUnits q (m + 1))
include h

/-- `L_k` acts on `v_S` as `q^{2c}`. -/
theorem rep_jmL (μ : YoungDiagram) (k : Fin (m + 1)) (f : SeminormalGeneral.SYT μ (m + 1) → R)
    (S : SeminormalGeneral.SYT μ (m + 1)) : rep h μ (jmL q m k) f S = qpow2 q (cont (S.1 k).1) * f S := by
  have h1 := sq_sub_one_mul_qz q (cont (S.1 k).1)
  have h2 := mul_inv_q q
  rw [jmL, map_add, map_one, map_smul]
  show f S + ((q : R) - ((q⁻¹ : Rˣ) : R)) * rep h μ (jm (q : R) ((q⁻¹ : Rˣ) : R) m k) f S = _
  rw [rep_jm h μ k k.isLt]
  linear_combination f S * h1 - qz q (cont (S.1 k).1) * f S * h2

/-- The content-Casimir element `Δ = Σ_λ μ_λ e_λ`. -/
noncomputable def casimir : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m := ∑ lam, eig q (partitionShape lam) • blockIdem h lam

theorem rep_casimir (lam : Nat.Partition (m + 1)) :
    rep h (partitionShape lam) (casimir h) = eig q (partitionShape lam) • 1 := by
  rw [casimir, map_sum, Finset.sum_eq_single lam]
  · rw [map_smul, rep_blockIdem, if_pos rfl]
  · intro b _ hb; rw [map_smul, rep_blockIdem, if_neg (Ne.symm hb), smul_zero]
  · exact fun hn => absurd (Finset.mem_univ _) hn

theorem casimir_mul_blockIdem (lam : Nat.Partition (m + 1)) :
    casimir h * blockIdem h lam = eig q (partitionShape lam) • blockIdem h lam := by
  rw [casimir, Finset.sum_mul, Finset.sum_eq_single lam]
  · rw [smul_mul_assoc, blockIdem_mul_self]
  · intro b _ hb; rw [smul_mul_assoc, blockIdem_mul_of_ne h hb, smul_zero]
  · exact fun hn => absurd (Finset.mem_univ _) hn

/-- `(q - q⁻¹) Δ = Σ_k (q L̃_k + q⁻¹ #L̃_k)`. -/
theorem sub_smul_casimir : ((q : R) - ((q⁻¹ : Rˣ) : R)) • casimir h
    = ∑ k : Fin (m + 1), ((q : R) • jm (q : R) ((q⁻¹ : Rˣ) : R) m k
        + ((q⁻¹ : Rˣ) : R) • hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)) := by
  refine ext_rep h fun mu => LinearMap.ext fun f => funext fun S => ?_
  have hb : ∑ k : Fin (m + 1), symInt q (cont (S.1 k).1) * symInt q (cont (S.1 k).1 + 1) = eig q (partitionShape mu) := by
    rw [eig, ← Finset.sum_coe_sort (partitionShape mu).cells]
    exact Fintype.sum_bijective S.1 S.2.bijective _
      (fun c : (partitionShape mu).cells => symInt q (cont c.1) * symInt q (cont c.1 + 1)) fun _ => rfl
  rw [map_smul, rep_casimir, map_sum, ← hb]
  simp only [map_add, map_smul, LinearMap.smul_apply, Module.End.one_apply, LinearMap.sum_apply, LinearMap.add_apply,
    Pi.smul_apply, Finset.sum_apply, Pi.add_apply, smul_eq_mul]
  rw [← mul_assoc, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [rep_jm h _ k k.isLt, rep_hash_jm, sub_mul_symInt_mul]
  linear_combination (-(qz q (-cont (S.1 k).1) * f S)) * mul_inv_q q

/-- **The content-Casimir eigenvalue, every item, over a commutative ring.** -/
theorem content_casimir_every_item :
    (∀ x : ℤ, ((q : R) - ((q⁻¹ : Rˣ) : R)) * symInt q x = ((q ^ x : Rˣ) : R) - ((q ^ (-x) : Rˣ) : R)) ∧
    (jmL q m 0 = 1 ∧ ∀ i : Fin m, jmL q m (i + 1)
      = Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i * jmL q m i * Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i) ∧
    (∀ k : Fin (m + 1), jmL q m k * jmLinv q m k = 1 ∧ jmLinv q m k * jmL q m k = 1) ∧
    (∀ (lam : Nat.Partition (m + 1)) (k : Fin (m + 1)) (f : SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R)
      (S : SeminormalGeneral.SYT (partitionShape lam) (m + 1)),
      rep h (partitionShape lam) (jmL q m k) f S = ((q ^ (2 * cont (S.1 k).1) : Rˣ) : R) * f S) ∧
    ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 • casimir h = ∑ k : Fin (m + 1), ((q : R) • jmL q m k
        + ((q⁻¹ : Rˣ) : R) • jmLinv q m k - ((q : R) + ((q⁻¹ : Rˣ) : R)) • 1) ∧
    (∀ lam : Nat.Partition (m + 1), rep h (partitionShape lam) (casimir h)
      = (∑ c ∈ (partitionShape lam).cells, symInt q (cont c) * symInt q (cont c + 1)) • 1) ∧
    (∀ x, (∀ lam : Nat.Partition (m + 1), rep h (partitionShape lam) x = eig q (partitionShape lam) • 1) → x = casimir h) ∧
    casimir h ∈ Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) := by
  refine ⟨sub_mul_symInt q, ⟨jmL_zero q m, jmL_succ q m⟩, fun k => ⟨jmL_mul_inv q m k, ?_⟩,
    fun lam => rep_jmL h _, ?_, rep_casimir h, fun x hx => ext_rep h fun mu => by rw [hx, rep_casimir], ?_⟩
  · have hc : jmLinv q m k * jmL q m k = jmL q m k * jmLinv q m k := by
      refine ext_rep h fun mu => LinearMap.ext fun f => funext fun S => ?_
      have hi : ∀ g : SeminormalGeneral.SYT (partitionShape mu) (m + 1) → R, rep h (partitionShape mu) (jmLinv q m k) g S
          = (1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) * qz q (-cont (S.1 k).1))) * g S := fun g => by
        rw [jmLinv, map_add, map_one, map_smul]
        show g S + ((q : R) - ((q⁻¹ : Rˣ) : R)) * rep h _ (hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)) g S = _
        rw [rep_hash_jm]; ring
      rw [map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hi, rep_jmL, rep_jmL, hi]; ring
    rw [hc, jmL_mul_inv]
  · rw [sq, mul_smul, sub_smul_casimir, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [jmL, jmLinv, smul_add, add_smul]
    rw [smul_comm, smul_comm ((q : R) - ((q⁻¹ : Rˣ) : R)) ((q⁻¹ : Rˣ) : R)]
    abel
  · exact Subalgebra.sum_mem _ fun lam _ => Subalgebra.smul_mem _ (blockIdem_mem_center h lam) _

/-- The element acts on a combination of the parts `e_λ u` by its eigenvalues. -/
theorem casimir_mul_sum (a : Nat.Partition (m + 1) → R) (u : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    casimir h * ∑ lam, a lam • (blockIdem h lam * u) = ∑ lam, (a lam * eig q (partitionShape lam)) • (blockIdem h lam * u) := by
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun lam _ => ?_
  rw [mul_smul_comm, ← mul_assoc, casimir_mul_blockIdem, smul_mul_assoc, smul_smul]

end Blocks

/-- In an ordered ring whose positive elements are units, a positive `q` has invertible quantum integers. -/
theorem qIntUnits_of_pos [LinearOrder R] [IsStrictOrderedRing R] (hu : ∀ x : R, 0 < x → IsUnit x) {q : Rˣ} (hq : 0 < (q : R)) (n : ℕ) :
    QIntUnits q n := fun k hk _ =>
  hu _ (Finset.sum_pos (fun i _ => pow_pos (pow_pos hq 2) i) (Finset.nonempty_range_iff.mpr (by omega)))

end QOU.SchurWeyl.ContentCasimir
