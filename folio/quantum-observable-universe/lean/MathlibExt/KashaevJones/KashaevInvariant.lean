import MathlibExt.KashaevJones.KashaevTwist
import MathlibExt.KashaevJones.Twisted
import MathlibExt.KashaevJones.ColouredJones

/-!
# Kashaev's invariant is the coloured Jones polynomial at `exp(2πi/N)` (Murakami–Murakami, Theorem 4.9)

Let `R` be a commutative ring, `N ≥ 1` invertible in `R`, and `r` a unit of `R` with `Φ_{4N}(r) = 0`; `s = r²`, `q = r⁴`.
(For `R = ℂ` and `r = exp(πi/2N)` this is `q = exp(2πi/N)`.)

* `kashaevEnh`: `S_K = (R_K, μ_K, -s, 1)` is an enhanced Yang–Baxter operator.
* `kashaevEnh_openInv`: `T_{S_K,1}(b) = colouredJones N r b · id` for every braid `b`.
* `openInv_kashaev_eq_jones`: `T_{S_K,1}(b) = T_{S_J,1}(b)`.

The statement holds for every braid and is an equality of operators on `R^N`; `colouredJones N r` depends only on the Markov
class of the braid (`colouredJones_markov`). The statement for links in `ℝ³`, by the
theorems of Alexander and Markov, is `murakami_murakami` in `QOU/BraidsAndKnots/KashaevLinkTypes.lean`.

*Proof.* `S_K` is the twist of `S_J` by `P` and `D` (`kashaev_twist`, `mu_twist`), with `-s = s^{-(N+1)(N-3)/2} s^{(N²-1)/2}`.
Twisting conjugates the open invariant, and the open invariant of `S_J` is a scalar. ∎

-- Ref: [murakami-murakami2001] Theorem 4.9
-/

namespace MathlibExt.KashaevJones

open Polynomial QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

variable {R : Type*} [CommRing R] {r : Rˣ} {N : ℕ} [NeZero N] [Invertible (N : R)]
  (hr : (cyclotomic (4 * N) R).IsRoot (r : R))

omit [Invertible (N : R)] in
include hr in
/-- `-s = s^{-(N+1)(N-3)/2} s^{(N²-1)/2}`. -/
theorem al_twist : -(r ^ 2) = r ^ (-(((N : ℤ) + 1) * (N - 3))) * r ^ ((N : ℤ) ^ 2 - 1) := by
  refine Units.ext ?_
  rw [← zpow_add]
  have h := zp_half hr 2
  rw [show -(((N : ℤ) + 1) * (N - 3)) + ((N : ℤ) ^ 2 - 1) = 2 + 2 * N by ring]
  refine Eq.trans ?_ h.symm
  rw [Units.val_neg]; rfl

/-- **`S_K = (R_K, μ_K, -s, 1)`** (Proposition 4.4 and Lemma 4.7 of Murakami–Murakami). -/
noncomputable def kashaevEnh : Enhanced R (Fin N) :=
  (jonesEnh N r).twisted (fourU hr) (diagU r N) (r ^ (-(((N : ℤ) + 1) * (N - 3)))) (kashaevMu r N)
    (by rw [jonesEnh_mu, jonesMu_eq]; exact wt_comm r N _ _) (by rw [jonesEnh_mu]; exact mu_twist hr)
    (by rw [jonesEnh_br]; exact jonesOp_comm_wt r N _)

theorem kashaevEnh_br : (kashaevEnh hr).br.1 = kashaevOp r N := by
  refine (twU (fourU hr) (diagU r N)).isUnit.mul_right_cancel ?_
  refine (twBr_mul (jonesEnh N r) (fourU hr) (diagU r N) _).trans ?_
  rw [jonesEnh_br]; exact (kashaev_twist hr).symm

theorem kashaevEnh_mu : (kashaevEnh hr).mu = kashaevMu r N := rfl

theorem kashaevEnh_al : (kashaevEnh hr).al = -(r ^ 2) := by
  rw [al_twist hr, ← jonesEnh_al N r]; rfl

theorem kashaevEnh_be : (kashaevEnh hr).be = 1 := jonesEnh_be N r

/-- **`T_{S_K,1}(b)` is the coloured Jones polynomial of `b` at `r`.** -/
theorem kashaevEnh_openInv (n : ℕ) (b : BraidGroup n) :
    (kashaevEnh hr).openInv n b = colouredJones N r ⟨n, b⟩ • 1 := by
  have h := openInv_twist (S := jonesEnh N r) (S' := kashaevEnh hr) (P := fourU hr) (D := diagU r N)
    (c := r ^ (-(((N : ℤ) + 1) * (N - 3)))) (μ := jonesMu r N) (μ' := kashaevMu r N)
    (by rw [jonesMu_eq]; exact wt_comm r N _ _) (mu_twist hr) (by rw [jonesEnh_br]; exact jonesOp_comm_wt r N _)
    (by rw [kashaevEnh_br, jonesEnh_br]; exact kashaev_twist hr) (jonesEnh_mu N r) rfl rfl rfl n b
  rw [h, jonesEnh_openInv, mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv]

include hr in
/-- **Theorem 4.9 of Murakami–Murakami.** Let `r` be a unit of a commutative ring with `Φ_{4N}(r) = 0` and `N` invertible,
`s = r²`. For every braid `b`, the invariant of Kashaev's enhanced operator `(R_K, μ_K, -s, 1)` equals the invariant of the
enhanced operator `(R_J, μ_J, s^{(N²-1)/2}, 1)` of the `N`-dimensional coloured Jones polynomial. (The source prints
`s^{N²-1}` in place of `s^{(N²-1)/2}`.)

Cited result: arxiv-math-9905075v2#theorem:4.9 -/
theorem openInv_kashaev_eq_jones (J K : Enhanced R (Fin N))
    (hJ : J.br.1 = jonesOp r N ∧ J.mu = jonesMu r N ∧ J.al = r ^ ((N : ℤ) ^ 2 - 1) ∧ J.be = 1)
    (hK : K.br.1 = kashaevOp r N ∧ K.mu = kashaevMu r N ∧ K.al = -(r ^ 2) ∧ K.be = 1)
    (n : ℕ) (b : BraidGroup n) : K.openInv n b = J.openInv n b := by
  obtain ⟨j1, j2, j3, j4⟩ := hJ
  obtain ⟨k1, k2, k3, k4⟩ := hK
  rw [Enhanced.openInv_congr (S := K) (S' := kashaevEnh hr) (by rw [k1, kashaevEnh_br]) k2 (by rw [k3, kashaevEnh_al])
      (by rw [k4, kashaevEnh_be]) n b,
    Enhanced.openInv_congr (S := J) (S' := jonesEnh N r) (by rw [j1, jonesEnh_br]) (by rw [j2, jonesEnh_mu])
      (by rw [j3, jonesEnh_al]) (by rw [j4, jonesEnh_be]) n b, kashaevEnh_openInv, jonesEnh_openInv]

end MathlibExt.KashaevJones
