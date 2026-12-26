import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostFrames

/-!
# The KZ monodromy with trivial strands

On `U^{⊗(m+1)}`, `U = ℂ^d ⊕ ℂ`, consider the KZ equation with residues `Ω_{xy} = (P_{xy} − c) p_x p_y`, where `p_x` is the
projection onto the words that are real at `x`: two real sites interact by the flip minus `c`, and a trivial site does not interact.

`ghost_kz_conj`: **if `q = e^{2πiκ}` is not a root of unity, one invertible operator `W`, diagonal in the sets of real
sites, carries the monodromy of every `σ_j` to the braiding `gBraid s q q⁻¹ j`**: `s Ř`, `s = e^{−2πiκc}`, with Jimbo's `Ř`, if both sites are real, the
flip if one is trivial. On the words whose real sites are the first `k+1` ones, `W` is any intertwiner of
the monodromy and of Jimbo's representation on `(ℂ^d)^{⊗(k+1)}`. If these intertwiners preserve contents, `W` commutes with the
number of letters `l`.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `ghost_kz_conj`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel General

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m r : ℕ}

/-- **The monodromy with trivial strands is conjugate to the braiding.** -/
theorem ghost_kz_conj {c κ : ℂ} (V : ∀ k, (MatN d k)ˣ) (hV : ∀ k, IsKZJimbo c κ (V k)) (m : ℕ) :
    ∃ W : (Module.End ℂ (Tensor ℂ (d + 1) (m + 1)))ˣ,
      (∀ j, (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) *
          endOf ℂ (d + 1) (m + 1) (ghostKZ d m c κ (σ j) : (MatN (d + 1) m)ˣ) =
            gBraid (d := d) (shiftC c κ) (qC κ) (qC κ)⁻¹ j * W) ∧
      (∀ x, Commute (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) (realE ℂ d x)) ∧
      (∀ (k : ℕ) (h : k ≤ m) (φ : Tensor ℂ d (k + 1)),
        (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) (inn ℂ (firstSites h) φ) =
          inn ℂ (firstSites h) (endOf ℂ d (k + 1) (V k : MatN d k) φ)) ∧
      ((∀ k, (V k : MatN d k) ∈ contentAlg ℂ d k) → ∀ l : Fin d,
        Commute (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) (tot (m + 1) l.castSucc l.castSucc)) := by
  choose G hG1 hG3 hG2 using exists_frames V hV m
  let W : (Module.End ℂ (Tensor ℂ (d + 1) (m + 1)))ˣ :=
    ⟨diag fun r ι => ((G r ι)⁻¹ : (Module.End ℂ (Tensor ℂ d r))ˣ), diag fun r ι => G r ι,
      by rw [diag_mul]; simp only [Units.inv_mul]; exact diag_one,
      by rw [diag_mul]; simp only [Units.mul_inv]; exact diag_one⟩
  have hinv : ∀ r (ι : Fin r ↪ Fin (m + 1)) φ, (((G r ι)⁻¹ : (Module.End ℂ (Tensor ℂ d r))ˣ) :
      Module.End ℂ (Tensor ℂ d r)) ((G r ι : Module.End ℂ (Tensor ℂ d r)) φ) = φ := fun r ι φ => by
    rw [← Module.End.mul_apply, Units.inv_mul]; rfl
  have hinv' : ∀ r (ι : Fin r ↪ Fin (m + 1)) φ, (G r ι : Module.End ℂ (Tensor ℂ d r)) ((((G r ι)⁻¹ :
      (Module.End ℂ (Tensor ℂ d r))ˣ) : Module.End ℂ (Tensor ℂ d r)) φ) = φ := fun r ι φ => by
    rw [← Module.End.mul_apply, Units.mul_inv]; rfl
  have hW : ∀ r (ι : Fin r ↪ Fin (m + 1)), StrictMono ι → ∀ φ,
      (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) (inn ℂ ι ((G r ι : Module.End ℂ (Tensor ℂ d r)) φ)) = inn ℂ ι φ :=
    fun r ι hι φ => (diag_inn _ ι hι _).trans (by rw [hinv])
  refine ⟨W, fun j => end_ext fun S φ => ?_, fun x => diag_commute_realE _ x, fun k h φ => ?_, fun hc l =>
    diag_commute_tot _ l l fun r ι => (hG3 r hc ι l).units_inv_left⟩
  · obtain ⟨ι', hι', φ', e1, e2⟩ := hG2 _ (enum S) (enum_strictMono S) j ((((G _ (enum S))⁻¹ :
      (Module.End ℂ (Tensor ℂ d S.card))ˣ) : Module.End ℂ (Tensor ℂ d S.card)) φ)
    have e3 := hW _ (enum S) (enum_strictMono S) ((((G _ (enum S))⁻¹ :
      (Module.End ℂ (Tensor ℂ d S.card))ˣ) : Module.End ℂ (Tensor ℂ d S.card)) φ)
    rw [hinv'] at e2 e3
    rw [Module.End.mul_apply, Module.End.mul_apply, e2, hW _ _ hι', e3, e1]
  · have := hW _ (firstSites h) (firstSites_strictMono h) (endOf ℂ d (k + 1) (V k : MatN d k) φ)
    rwa [hG1 (k + 1) h φ] at this

end KZHolonomy.Cabling
