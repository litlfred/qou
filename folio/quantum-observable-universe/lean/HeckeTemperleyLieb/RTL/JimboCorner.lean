import HeckeTemperleyLieb.RTL.JimboTLKernel
import HeckeTemperleyLieb.RTL.JonesWenzlBlocks
import MathlibExt.IdemOrder
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
# An idempotent that the in-block cups kill, with enough independent vectors, is the block Jones–Wenzl projector

On `(R²)^{⊗(n+1)}`, `n + 1 = nb (k + 1)` sites in `nb` blocks of `k + 1`, over any integral domain
`R`, let `P` be the product of the Jones–Wenzl projectors of the blocks (`RTL.JW.pBlocks`) for
Jimbo's Temperley–Lieb generators `cupTL q qi` (`q qi = 1`, with `q^j − qi^j` a unit for
`1 ≤ j ≤ k + 1`). **`eq_pBlocks`**: an idempotent `E` that the in-block cups kill on both sides,
whose range contains as many linearly independent vectors as there are colourings sorted in
every block, is `P`.

The comparison is **`eq_of_le_of_linearIndependent`**, which holds for any finitely generated
module without zero divisors over a commutative ring: if `P E = E = E P`, `range E` holds `r` independent vectors and
`range P` has rank at most `r`, then `E = P`. Otherwise `D = P − E` is a nonzero idempotent with
`D E = 0`; a vector `d = D w ≠ 0` and the `r` vectors are independent (apply `D`: it fixes `d` and
kills the rest, and `a d = 0` forces `a = 0`), so `range P` would hold `r + 1` of them.

Here `P E = E = E P` (`le_pBlocks`), the cups kill `P` (`kill_pBlocks`), and `rank P` is at most
the number of sorted colourings (`finrank_range_le_card_sorted`).

Without zero divisors in the module the comparison fails: over `R = ℤ/6` on `R²`, take
`P = diag(1, 3)` and `E = diag(1, 0)`. Both are idempotent with `P E = E = E P`, `(1, 0)` is an
independent vector in `range E`, and `range P ≅ R ⊕ 3R` has rank `1`; yet `E ≠ P`, because the
extra vector `(0, 3)` is killed by `2`. Finite generation is needed too, or `finrank` is `0`. For
`eq_pBlocks` the integral domain is what this proof uses, through the comparison; it is not
known to be necessary (over a product of fields the result holds factor by factor). No
characteristic hypothesis and no trace is used.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.Sl3JimboTower

open RTL.JW QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  QOU.MassTheory.BridgeASl3Tower

variable {n : ℕ}

/-- The generators inside a block of `k + 1` sites. -/
def inBlockGens (n k : ℕ) : Finset (Fin n) := Finset.univ.filter fun g => (g.val + 1) % (k + 1) ≠ 0

theorem inBlockGens_decomp {k : ℕ} {g : Fin n} (hg : g ∈ inBlockGens n k) :
    g.val + 1 = (g.val + 1) / (k + 1) * (k + 1) + (g.val + 1) % (k + 1) ∧
      1 ≤ (g.val + 1) % (k + 1) ∧ (g.val + 1) % (k + 1) ≤ k := by
  simp only [inBlockGens, Finset.mem_filter, Finset.mem_univ, true_and] at hg
  refine ⟨(Nat.div_add_mod' _ _).symm, Nat.one_le_iff_ne_zero.mpr hg, ?_⟩
  have := Nat.mod_lt (g.val + 1) (Nat.succ_pos k)
  simp only [Nat.succ_eq_add_one] at this; omega

/-- **Comparing idempotents by independent vectors.** -/
theorem eq_of_le_of_linearIndependent {R M : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] [NoZeroSMulDivisors R M] [Module.Finite R M] {E P : Module.End R M}
    (hE : IsIdempotentElem E) (hP : IsIdempotentElem P) (hPE : P * E = E) (hEP : E * P = E)
    {r : ℕ} (v : Fin r → M) (hv : ∀ i, v i ∈ LinearMap.range E) (hli : LinearIndependent R v)
    (hr : Module.finrank R (LinearMap.range P) ≤ r) : E = P := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI : Subsingleton M := Module.subsingleton R M
    exact LinearMap.ext fun _ => Subsingleton.elim _ _
  by_contra hne
  set D := P - E with hD
  have hDi : IsIdempotentElem D := hE.sub_of_le hP hPE hEP
  have hDE : D * E = 0 := by rw [hD, sub_mul, hPE, hE.eq, sub_self]
  have hPD : P * D = D := by rw [hD, mul_sub, hP.eq, hPE]
  obtain ⟨w, hw⟩ : ∃ w, D w ≠ 0 := by
    by_contra h
    push_neg at h
    exact hne (sub_eq_zero.mp (LinearMap.ext h)).symm
  let u : Option (Fin r) → M := fun o => o.elim (D w) v
  have hDv : ∀ i, D (v i) = 0 := fun i => by
    obtain ⟨y, hy⟩ := hv i
    rw [← hy, ← Module.End.mul_apply, hDE, LinearMap.zero_apply]
  have hDd : D (D w) = D w := by rw [← Module.End.mul_apply, hDi.eq]
  have hu : LinearIndependent R u := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fintype.sum_option] at hg
    have h0 : g none • D w = 0 := by
      have := congrArg D hg
      simpa [u, map_sum, hDv, hDd] using this
    have hn0 : g none = 0 := (smul_eq_zero.mp h0).resolve_right hw
    have hs : ∑ i, g (some i) • v i = 0 := by simpa [u, hn0] using hg
    rintro (_ | i)
    · exact hn0
    · exact Fintype.linearIndependent_iff.mp hli _ hs i
  have hmem : ∀ o, u o ∈ LinearMap.range P := by
    rintro (_ | i)
    · exact ⟨D w, by rw [← Module.End.mul_apply, hPD]; rfl⟩
    · obtain ⟨y, hy⟩ := hv i
      exact ⟨E y, by rw [← Module.End.mul_apply, hPE, hy]; rfl⟩
  let u' : Option (Fin r) → LinearMap.range P := fun o => ⟨u o, hmem o⟩
  have hu' : LinearIndependent R u' := LinearIndependent.of_comp (LinearMap.range P).subtype hu
  have := hu'.fintype_card_le_finrank
  simp only [Fintype.card_option, Fintype.card_fin] at this
  omega

/-- **The block Jones–Wenzl projector is the only such idempotent.** -/
theorem eq_pBlocks {R : Type*} [CommRing R] [IsDomain R] {q qi : R} (hqi : q * qi = 1)
    {k nb : ℕ} (hn : nb * (k + 1) = n + 1) (hq : ∀ j ≤ k, IsUnit (q ^ (j + 1) - qi ^ (j + 1)))
    {E : Module.End R (V R n 2)} (hE : IsIdempotentElem E)
    (hl : KillsLeft (cupTL q qi) k nb E) (hr : KillsRight (cupTL q qi) k nb E)
    {r : ℕ} (v : Fin r → V R n 2) (hv : ∀ i, v i ∈ LinearMap.range E)
    (hli : LinearIndependent R v)
    (hrank : Fintype.card {c : ColorConfig n 2 // Sorted (inBlockGens n k) c} ≤ r) :
    E = pBlocks (q + qi) (cupTL q qi) k nb := by
  have hTL := tlRel_cupTL (n := n) (R := R) hqi
  have hΔ : ∀ j ≤ k, IsUnit (Δ (q + qi) j) := fun j hj => isUnit_Δ_pos hqi j (hq j hj)
  have hM : nb * (k + 1) ≤ n + 1 := hn.le
  set P := pBlocks (q + qi) (cupTL (n := n) q qi) k nb
  have hP := isIdempotentElem_pBlocks hTL hΔ hM
  obtain ⟨hPE, hEP⟩ := le_pBlocks (δ := q + qi) hl hr
  obtain ⟨hkl, -⟩ := kill_pBlocks hTL hΔ nb hM
  -- rank P ≤ #sorted
  have hPr : Module.finrank R (LinearMap.range P) ≤
      Fintype.card {c : ColorConfig n 2 // Sorted (inBlockGens n k) c} := by
    refine finrank_range_le_card_sorted (q := q) (qi := qi) P fun g hg => ?_
    obtain ⟨hdec, h1, h2⟩ := inBlockGens_decomp hg
    have ha : (g.val + 1) / (k + 1) < nb := by
      have := g.isLt
      rw [Nat.div_lt_iff_lt_mul (Nat.succ_pos k), hn]; omega
    have := hkl _ ha _ h1 h2
    rw [← hdec, show cupTL (n := n) q qi (g.val + 1) = cup q qi g from cupTL_succ g] at this
    exact this
  exact eq_of_le_of_linearIndependent hE hP hPE hEP v hv hli (hPr.trans hrank)

end HeckeTemperleyLieb.Sl3JimboTower
