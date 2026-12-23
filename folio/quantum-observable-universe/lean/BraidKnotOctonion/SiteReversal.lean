import QOU.Core.KohnoAssemblyGL

/-!
# Reversing the order of the basis at every site

On `V^{⊗n}`, `V` free of rank `d`, let `R` be the operator which reverses the order of the basis at
every site. Then `R² = 1` (`revOp_mul_self`), and `R` carries Jimbo's `Ř_{j,j+1}(q)` to the same
operator in the reversed basis (`revOp_mul_strandBraid`). The operator `Ř_{j,j+1}(q, q')` is affine
in `(q, q')` (`strandBraid_affine`).

## Base ring (§7c)

Every commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SiteReversal

open QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL

variable {R : Type*} [CommRing R] {d : ℕ}

/-- Reversal of the order of `Fin d` at every site. -/
def revAll (n d : ℕ) : (Fin n → Fin d) ≃ (Fin n → Fin d) :=
  Equiv.piCongrRight fun _ => Fin.revPerm

theorem revAll_revAll (n d : ℕ) (a : Fin n → Fin d) : revAll n d (revAll n d a) = a :=
  funext fun k => Fin.rev_rev (a k)

/-- Placing at two sites commutes with the reversal. -/
theorem embedPair_rev {n : ℕ} (i j : Fin n) (q qi : R) :
    embedPair i j ((rCheckN (d := d) q qi).submatrix (Prod.map Fin.rev Fin.rev)
        (Prod.map Fin.rev Fin.rev))
      = (embedPair i j (rCheckN (d := d) q qi)).submatrix (revAll n d) (revAll n d) := by
  ext a b
  have h : ∀ k, (revAll n d a k = revAll n d b k) ↔ a k = b k := fun k =>
    Fin.revPerm.injective.eq_iff
  change _ = embedPair i j (rCheckN q qi) (revAll n d a) (revAll n d b)
  simp only [embedPair_apply, h]
  rfl

variable (R) in
/-- The operator of the reversal. -/
def revOp (n d : ℕ) := (permRepN (R := R) (d := d) (k := n) 1).submatrix (revAll n d) id

theorem revOp_apply (n d : ℕ) (a b : Fin n → Fin d) :
    revOp R n d a b = if b = revAll n d a then 1 else 0 := rfl

theorem revOp_mul_self (n d : ℕ) : revOp R n d * revOp R n d = 1 := by
  rw [← map_one (permRepN (R := R) (d := d) (k := n))]
  ext a b
  change ∑ k, revOp R n d a k * revOp R n d k b = if b = a then 1 else 0
  simp only [revOp_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true,
    revAll_revAll]

theorem isUnit_revOp (n d : ℕ) : IsUnit (revOp R n d) :=
  ⟨⟨_, _, revOp_mul_self n d, revOp_mul_self n d⟩, rfl⟩

/-- **The reversal carries `Ř_{j,j+1}` to `Ř_{j,j+1}` in the reversed basis.** -/
theorem revOp_mul_strandBraid {N : ℕ} (q qi : R) (j : Fin N) :
    revOp R (N + 1) d * strandBraid (d := d) q qi j
      = (strandBraid (d := d) q qi j).submatrix (revAll (N + 1) d) (revAll (N + 1) d)
        * revOp R (N + 1) d := by
  ext a b
  change ∑ k, revOp R (N + 1) d a k * strandBraid (d := d) q qi j k b
    = ∑ k, strandBraid (d := d) q qi j (revAll (N + 1) d a) (revAll (N + 1) d k)
        * revOp R (N + 1) d k b
  have h : ∀ k, (b = revAll (N + 1) d k) ↔ k = revAll (N + 1) d b := fun k =>
    ⟨fun h => by rw [h, revAll_revAll], fun h => by rw [h, revAll_revAll]⟩
  simp only [revOp_apply, h, ite_mul, one_mul, zero_mul, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, revAll_revAll]

theorem rCheckN_affine (q qi : R) :
    rCheckN (d := d) q qi = rCheckN 0 0 + q • (rCheckN 1 0 - rCheckN 0 0)
      + qi • (rCheckN 0 1 - rCheckN 0 0) := by
  ext a b
  change _ = rCheckN 0 0 a b + q * (rCheckN 1 0 a b - rCheckN 0 0 a b)
    + qi * (rCheckN 0 1 a b - rCheckN 0 0 a b)
  simp only [rCheckN_apply]
  split_ifs <;> ring

/-- `Ř_{j,j+1}(q, q')` is affine in `(q, q')`. -/
theorem strandBraid_affine {N : ℕ} (j : Fin N) (q qi : R) :
    strandBraid (d := d) q qi j
      = embedPair j.castSucc j.succ (rCheckN 0 0)
        + q • embedPair j.castSucc j.succ (rCheckN 1 0 - rCheckN 0 0)
        + qi • embedPair j.castSucc j.succ (rCheckN 0 1 - rCheckN 0 0) := by
  rw [strandBraid, braidAt, rCheckN_affine, embedPair_add, embedPair_add, embedPair_smul,
    embedPair_smul]

end QOU.SchurWeyl.SiteReversal
