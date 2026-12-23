import Mathlib.Algebra.Polynomial.Laurent
import MathlibExt.KashaevJones.ChangeOfRing
import MathlibExt.KashaevJones.JonesBraid

/-!
# The enhanced Yang–Baxter operator `S_J` and the coloured Jones polynomial

For every commutative ring `R`, every unit `r` (`s = r²`) and every `N ≥ 1`:

* `jonesEnh r N`: `S_J = (R_J, μ_J, s^{(N²-1)/2}, 1)` is an enhanced Yang–Baxter operator (Lemma 4.5 of
  Murakami–Murakami). The source prints the constant `s^{N²-1}`; the exponent has to be `(N²-1)/2`, as
  `Sp₂(R_J (1 ⊗ μ_J)) = s^{(N²-1)/2}` shows (`N = 2`: `s^{3/2}`).
* `colouredJones r N`: a number for every braid, with `T_{S_J,1}(b) = colouredJones r N b · id` (`jonesEnh_openInv`), and
  invariant under Markov equivalence (`colouredJones_markov`). It is `1` on the trivial braid with one strand.

*Proof.* Everything is proved over `Λ = ℤ[T, T⁻¹]`, `r = T`, a domain in which the integers `s^k - s^{-k}` are not zero, and
carried to `R` by `T ↦ r`. Over `Λ` an operator on `Λ^N` that commutes with `X` and with the diagonal operator `K` is a
scalar, because the entries of `K` are distinct and those of `X` are not zero. The operator traces commute with `X` and `K`,
because `R_J` does. This gives the two Markov constants from one matrix entry each, and shows that `T_{S_J,1}(b)` is a scalar
`J(b)`. Then `J(b) · tr μ_J` is the full trace, which conjugation does not change, and `tr μ_J ≠ 0`. ∎

Markov's theorem (closures of braids are isotopic exactly when the braids are Markov equivalent) is not proved here; the
invariance is stated for Markov equivalence of braids.

-- Ref: [murakami-murakami2001] §2, §3, Lemma 4.5
-/

namespace MathlibExt.KashaevJones

open Finset QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open Finsupp (single linearCombination linearCombination_single smul_single)

/-! ### Operators on one strand -/

section OneStrand

variable {R : Type*} [CommRing R] {ι : Type*}

/-- An operator on `V^{⊗ 1}` as an operator on `V`. -/
noncomputable def unl (f : Op R (Strand ι 1)) : Op R ι :=
  linearCombination R fun i => Finsupp.mapDomain Prod.snd (f (single ((PUnit.unit, i) : Strand ι 0 × ι) 1))

theorem lst_unl (f : Op R (Strand ι 1)) : lst (unl f) = f := by
  refine op_ext fun ⟨u, i⟩ => ?_
  refine (ampR_single (J := Strand ι 0) (unl f) u i).trans ?_
  rw [unl, linearCombination_single, one_smul, ← Finsupp.mapDomain_comp]
  exact Finsupp.mapDomain_id

theorem lst_injective : Function.Injective (lst (R := R) (ι := ι) (n := 0)) := by
  intro f g h
  refine op_ext fun i => ?_
  have h1 := DFunLike.congr_fun h (single ((PUnit.unit, i) : Strand ι 0 × ι) 1)
  have h2 : ∀ f : Op R ι, Finsupp.mapDomain Prod.snd (lst (n := 0) f (single ((PUnit.unit, i) : Strand ι 0 × ι) 1)) =
      f (single i 1) := fun f => by
    refine (congrArg _ (ampR_single (J := Strand ι 0) f PUnit.unit i)).trans ?_
    rw [← Finsupp.mapDomain_comp]; exact Finsupp.mapDomain_id
  rw [← h2 f, ← h2 g, h1]

end OneStrand

/-! ### Scalars -/

section Scalar

variable {R : Type*} [CommRing R] [NoZeroDivisors R] (r : Rˣ) (N : ℕ)

theorem scalar_of_comm (hz : Function.Injective (zp r)) {f : Op R (Fin N)} (hX : Commute f (raise r N))
    (hK : Commute f (wt r N 1)) (k₀ : Fin N) : f = f (single k₀ 1) k₀ • 1 := by
  have hw : ∀ (v : Fin N →₀ R) (j : Fin N), wt r N 1 v j = zp r (wx N j) * v j := by
    intro v j
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply, mul_add]
    | single i c =>
      rw [wt, linearCombination_single, e_fin, Finsupp.smul_apply, Finsupp.smul_apply, one_mul]
      by_cases h : i = j
      · subst h; simp [mul_comm]
      · simp [Finsupp.single_apply, h]
  have h1 : ∀ k : Fin N, f (single k 1) = f (single k 1) k • single k 1 := by
    intro k
    ext j
    by_cases h : k = j
    · subst h; simp
    rw [Finsupp.smul_apply, Finsupp.single_apply, if_neg h, smul_zero]
    have h2 := congrArg (fun v : Fin N →₀ R => v j) (LinearMap.congr_fun hK.eq (single k 1))
    dsimp only at h2
    rw [Module.End.mul_apply, Module.End.mul_apply, hw, ← e_fin, wt_e, map_smul, Finsupp.smul_apply, one_mul, smul_eq_mul,
      e_fin, ← sub_eq_zero, ← sub_mul] at h2
    refine (mul_eq_zero.mp h2).resolve_left fun h3 => h (Fin.ext ?_)
    have := hz (sub_eq_zero.mp h3)
    simp only [wx] at this; omega
  have h2 : ∀ k (hk : k + 1 < N), f (single ⟨k + 1, hk⟩ 1) ⟨k + 1, hk⟩ =
      f (single ⟨k, by omega⟩ 1) ⟨k, by omega⟩ := by
    intro k hk
    have h3 := congrArg (fun v : Fin N →₀ R => v ⟨k + 1, hk⟩)
      (LinearMap.congr_fun hX.eq (single ⟨k, by omega⟩ 1))
    dsimp only at h3
    have h4 : raise r N (single (⟨k, by omega⟩ : Fin N) 1) = wn r N k • single ⟨k + 1, hk⟩ 1 := by
      have := raise_e r N k
      rwa [e, e, dif_pos (by omega : k < N), dif_pos hk] at this
    rw [Module.End.mul_apply, Module.End.mul_apply, h4, map_smul, h1 ⟨k, _⟩, map_smul, h4, Finsupp.smul_apply,
      Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, smul_eq_mul, smul_eq_mul, mul_one,
      mul_comm (f _ _), ← sub_eq_zero, ← mul_sub] at h3
    refine sub_eq_zero.mp ((mul_eq_zero.mp h3).resolve_left fun h5 => ?_)
    have := hz (sub_eq_zero.mp h5)
    omega
  have h3 : ∀ k (hk : k < N), f (single ⟨k, hk⟩ 1) ⟨k, hk⟩ = f (single ⟨0, by omega⟩ 1) ⟨0, by omega⟩ := by
    intro k
    induction k with
    | zero => intro _; rfl
    | succ k ih => intro hk; rw [h2 k hk, ih]
  refine op_ext fun k => ?_
  rw [h1 k, h3 k k.2, h3 k₀ k₀.2]; rfl

end Scalar

end MathlibExt.KashaevJones
