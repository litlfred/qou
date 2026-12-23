import BraidKnotOctonion.BrauerRestrict
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDKzScalar
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDThreeStrands

/-!
# The KZ monodromy of a representation of the Brauer algebra is a BMW representation

A representation of the Brauer algebra with parameters `ε`, `δ` (the BMW relations with `z = 0`,
`r = ε`) gives KZ residues `½(P_ab - K_ab)`, `N = ε δ`. For `κ ≠ 0` near `0` their monodromy on any
number of strands satisfies the BMW relations with `q = e^{πiκ}`, `r = ε q^{ε - N}`. The proof uses
a representation `B` on more strands, which contains `A₁`.

Archimedean step: T3 `eventually_isBMWRep`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Filter Topology KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid Equiv
open QOU.HeckeTemperleyLieb.CableBraid (len)

variable {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B] [FiniteDimensional ℂ B]

/-- **The KZ monodromy satisfies the BMW relations near zero coupling**, on `n + 2` strands. -/
theorem eventually_isBMWRep {l n : ℕ} (hL : l + 1 = len (n + 1) 2) (hn : 1 ≤ n) (hnl : n ≤ l)
    {P : Perm (Fin (l + 2)) →* B} {ε δ : ℂ} {t e : Fin (l + 1) → B} (hε : ε * ε = 1) (hδ : δ ≠ 0)
    (h : IsBMWRep (l + 1) 0 ε ε δ t e) (hP : ∀ j, P (adjSwap j) = t j) (he : e 0 ≠ 0)
    (hadm : Admissible (t 0) (ε • e 0) ε (ε * δ)) (f : A →A[ℂ] B) (hf : Function.Injective f)
    {P₁ : Perm (Fin (n + 2)) →* A} {E₁ : A} (h₁ : IsBrauer P₁ E₁ ε (ε * δ))
    (hfP : ∀ π, f (P₁ π) = P (extPerm (Nat.succ_le_succ (Nat.succ_le_succ hnl)) π))
    (hfE : f E₁ = ε • e 0) :
    ∀ᶠ κ in 𝓝[≠] (0 : ℂ), ∀ θ : Fin (n + 1) → A,
      (∀ j, θ j = kzBraidRepOf (h₁.brauerRes_fourT (2 : ℂ)⁻¹) κ (h₁.brauerRes_equivariant _)
        (σ j)) →
      IsBMWRep (n + 1) (zPar κ) (rPar ε (ε * δ) κ) (rPar ε (ε * δ) κ)⁻¹ (loopPar ε (ε * δ) κ) θ
        fun j => tangle (zPar κ) (rPar ε (ε * δ) κ) (θ j) := by
  have hε0 : ε ≠ 0 := left_ne_zero_of_mul_eq_one hε
  have hB := IsBrauer.of_bmw hε h hP
  have hnl' : n + 1 ≤ l + 1 := Nat.succ_le_succ hnl
  have h2l : 2 ≤ l + 1 := by omega
  have hPn : ∀ j : Fin (n + 1), (P.comp (extPerm (Nat.succ_le_succ hnl'))) (adjSwap j) =
      t (j.castLE hnl') := fun j => by
    rw [MonoidHom.comp_apply, ← hP, extPerm_adjSwap]
  have hBn : IsBrauer (P.comp (extPerm (Nat.succ_le_succ hnl'))) (ε • e 0) ε (ε * δ) :=
    IsBrauer.of_bmw hε (h.castLE hnl') hPn
  have res₁ (a b : Fin (n + 2)) : f (brauerRes P₁ E₁ (2 : ℂ)⁻¹ a b) =
      brauerRes P (ε • e 0) (2 : ℂ)⁻¹ (a.castLE (Nat.succ_le_succ hnl'))
        (b.castLE (Nat.succ_le_succ hnl')) :=
    (map_brauerRes (f : A →ₐ[ℂ] B) (Q := P.comp (extPerm (Nat.succ_le_succ hnl'))) hfP hfE _ a
      b).trans (brauerRes_extPerm _ hB hBn _ a b)
  -- three strands
  have h3 := h.castLE h2l
  have hP3 : ∀ j : Fin 2, (P.comp (extPerm (Nat.succ_le_succ h2l))) (adjSwap j) =
      t (j.castLE h2l) := fun j => by
    rw [MonoidHom.comp_apply, ← hP, extPerm_adjSwap]
  have hB3 : IsBrauer (n := 1) (P.comp (extPerm (Nat.succ_le_succ h2l))) (ε • e 0) ε (ε * δ) :=
    IsBrauer.of_bmw (n := 1) hε h3 hP3
  have res₃ (a b : Fin (1 + 2)) := brauerRes_extPerm (n := 1) (Nat.succ_le_succ h2l) hB hB3
    (2 : ℂ)⁻¹ a b
  obtain ⟨s1, s2, s3⟩ := h3.exists_scalar hε hP3
  have closed (S : Subalgebra ℂ B) : IsClosed (S : Set B) :=
    Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S)
  have three := eventually_threeStrand_scalar hB3 (mul_ne_zero hε0 hδ) (smul_ne_zero hε0 he)
    (by rw [show (swap (0 : Fin (1 + 2)) 1) = adjSwap (0 : Fin 2) from rfl, hP3]; exact hadm)
    (closed _) s1 s2 s3
  have nr (g : Fin (l + 2) → ℕ) := (Cabling.eventually_nonResonant
    (clusterSum g (brauerRes P (ε • e 0) (2 : ℂ)⁻¹))).filter_mono
      (nhdsWithin_le_nhds (s := {0}ᶜ))
  filter_upwards [three, nr fun x => (x : ℕ) / (n + 1 + 1), nr fun x => (x : ℕ) / (2 + 1),
    (tendsto_loopPar (nN := ε * δ) hε).2] with κ three nr1 nr3 hz θ hθ
  obtain ⟨a, b, c⟩ := three _ fun _ => rfl
  have hr0 : rPar ε (ε * δ) κ ≠ 0 := mul_ne_zero hε0 (Complex.exp_ne_zero _)
  have hzr := mul_ne_zero hz hr0
  obtain rfl := funext hθ
  refine kz_isBMWRep_of_three hL (by omega) (by omega) (by omega) (h₁.brauerRes_fourT _)
    (h₁.brauerRes_equivariant _) (hB3.brauerRes_fourT _) (hB3.brauerRes_equivariant _)
    (hB.brauerRes_fourT _) (hB.brauerRes_equivariant _) f hf (ContinuousAlgHom.id ℂ B) ?_ ?_ ?_ ?_
    κ nr1 nr3 hzr (fun j => ?_) a b c
  · exact res₁
  · exact fun j => (hfP _).trans (congrArg P (extPerm_adjSwap hnl' j))
  · exact res₃
  · exact fun j => congrArg P (extPerm_adjSwap (n := 2) h2l j)
  · rw [tangle, smul_smul, mul_inv_cancel₀ hzr, one_smul]

end QOU.KohnoBCD
