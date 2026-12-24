import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsRows
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsIntertwine
import BraidKnotOctonion.LusztigOneRows

/-!
# The fourth power of a Tits lift is `1`

`titsEnd_four`: let `V` be a finite-dimensional complex module of `𝔰𝔩_{m+1}`. The fourth power of `exp(E_j) exp(−F_j) exp(E_j)` is `1`.

*Proof.* On polynomials in a matrix the product exchanges two columns with a sign (`tits_rows`), so its fourth power is `1` (`titsM_four`). The maps from `V` to such
polynomials separate the vectors of `V` (`exists_map`). ∎

Archimedean step: T3 `titsEnd_four`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

variable {m : ℕ}

theorem titsEnd_four {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ V)) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    (j : Fin m) (v : V) : titsEnd x j (titsEnd x j (titsEnd x j (titsEnd x j v))) = v := by
  by_contra h
  obtain ⟨ν, f, hf, h0⟩ := exists_map ρ (sub_ne_zero.2 h)
  have hn := fun v => titsEnd_intertwine (x := x) (y := rE ℂ m ν) (L := f) (j := j) (fun v => by rw [← hE]; exact hf.E j v) (fun v => by rw [← hF]; exact hf.F j v) v
  have hr : ∀ f : rows ℂ m ν, (titsEnd (rE ℂ m ν) j f).1 = titsM ℂ m m j.castSucc j.succ f.1 := fun f => LinearMap.congr_fun (tits_rows ν j) f
  refine h0 (Subtype.ext ?_)
  rw [map_sub, hn, hn, hn, hn, Submodule.coe_sub, hr, hr, hr, hr, titsM_four, sub_self]; rfl

end KZHolonomy
