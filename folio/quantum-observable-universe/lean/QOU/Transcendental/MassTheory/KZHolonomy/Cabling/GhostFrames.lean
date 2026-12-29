import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostStep
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsIsKZJimbo
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsFrame
import BraidKnotOctonion.GhostContent

/-!
# Frames in which the monodromy with trivial strands is the braiding

For every set of real sites there is an invertible frame, such that in the frames the monodromy of `σ_j` is the braiding
`gBraid`: `s Ř`, `s = e^{−2πiκc}`, if both sites are real, the flip otherwise. The frame of the first sites is the inverse of
a given intertwiner. If the intertwiners preserve contents, the frames commute with the number of letters `l`.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `exists_frames`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel General

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m r : ℕ}

/-- Frames on the parts of `U^{⊗(m+1)}` in which the monodromy is the braiding. -/
theorem exists_frames {c κ : ℂ} (V : ∀ k, (MatN d k)ˣ) (hV : ∀ k, IsKZJimbo c κ (V k)) (m r : ℕ) :
    ∃ G : (Fin r ↪ Fin (m + 1)) → (Module.End ℂ (Tensor ℂ d r))ˣ, FrameInit V r G ∧
      ((∀ k, (V k : MatN d k) ∈ contentAlg ℂ d k) → ∀ ι l, Commute (G ι : Module.End ℂ (Tensor ℂ d r)) (tot r l l)) ∧
      ∀ ι : Fin r ↪ Fin (m + 1), StrictMono ι → ∀ (j : Fin m) (φ : Tensor ℂ d r),
        ∃ ι' : Fin r ↪ Fin (m + 1), StrictMono ι' ∧ ∃ φ' : Tensor ℂ d r,
          gBraid (shiftC c κ) (qC κ) (qC κ)⁻¹ j (inn ℂ ι φ) = inn ℂ ι' φ' ∧
          endOf ℂ (d + 1) (m + 1) (ghostKZ d m c κ (σ j) : (MatN (d + 1) m)ˣ)
            (inn ℂ ι ((G ι : Module.End ℂ (Tensor ℂ d r)) φ)) =
              inn ℂ ι' ((G ι' : Module.End ℂ (Tensor ℂ d r)) φ') := by
  have hch : ∀ {n : ℕ} {ι : Fin n → Fin (m + 1)}, StrictMono ι → Chamber (basePt (1 : Equiv.Perm (Fin (m + 1))) ∘ ι) :=
    fun hι a b hab => by
      change ((((_ : Fin (m + 1)) : ℕ) : ℂ)).re < ((((_ : Fin (m + 1)) : ℕ) : ℂ)).re
      rw [Complex.natCast_re, Complex.natCast_re]
      exact_mod_cast hι hab
  cases r with
  | zero =>
    refine ⟨fun _ => 1, trivial, fun _ _ _ => Commute.one_left _, fun ι hι j φ => ⟨_, strictMono_ghost hι (Or.inl fun s => s.elim0), φ,
      gBraid_inn_ghost ι _ _ _ (Or.inl fun s => s.elim0) φ, ?_⟩⟩
    have hΩ : FourT (fun _ _ : Fin 0 => c) := ⟨fun a => a.elim0, fun a => a.elim0, fun a => a.elim0⟩
    have hu := isUnit_radialTransport (starConvex_kzRegion 0)
      ((kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective 0)) (x := basePt (1 : Equiv.Perm (Fin (m + 1))) ∘ ι)
      fun a => a.elim0
    have h := ghost_step (Algebra.ofId ℂ (Module.End ℂ (Tensor ℂ d 0))) hΩ c (fun s => s.elim0) κ ι hι j φ
    rw [Subsingleton.elim (basePt (Equiv.swap j.castSucc j.succ) ∘ ι) (basePt 1 ∘ ι)] at h
    simp only [Algebra.ofId_apply, Module.algebraMap_end_apply, map_smul] at h
    change _ = inn ℂ _ φ
    rw [← perm_inn]
    exact smul_right_injective _ hu.ne_zero h
  | succ k =>
    let E := endOf ℂ d (k + 1)
    have hΩ : FourT (resid (permRepN : Equiv.Perm (Fin (k + 1)) →* MatN d k) c) := kzResidue_fourT _ _
    obtain ⟨A₀, hA⟩ := exists_frame hΩ (permResid_equivariant _ _) κ (V k)
      (fun i => shiftC c κ • strandBraid (d := d) (qC κ) (qC κ)⁻¹ i) fun i => by
        have := hV k i
        rwa [kzBraidRep_σ] at this
    have hex : ∀ ι : Fin (k + 1) ↪ Fin (m + 1), ∃ G : (MatN d k)ˣ, (StrictMono ι →
        (G : MatN d k) * A₀ =
          radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1)) (basePt 1 ∘ ι) ∧
        (∀ i : Fin k, (permRepN (Equiv.swap i.castSucc i.succ) : MatN d k) *
          radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1))
            ((basePt 1 ∘ ι) ∘ Equiv.swap i.castSucc i.succ) =
              G * (shiftC c κ • strandBraid (d := d) (qC κ) (qC κ)⁻¹ i) * A₀) ∧
        (basePt 1 ∘ ι = basePt 1 → G = (V k)⁻¹) ∧
        ∀ Y : MatN d k, (∀ a b, Commute Y (resid permRepN c a b)) → Commute Y (V k : MatN d k) → Commute Y (G : MatN d k)) ∧
        (¬ StrictMono ι → G = 1) := fun ι => by
      by_cases h : StrictMono ι
      · obtain ⟨G, hG⟩ := hA _ (hch h)
        exact ⟨G, fun _ => hG, fun h' => absurd h h'⟩
      · exact ⟨1, fun h' => absurd h' h, fun _ => rfl⟩
    choose G hG using hex
    refine ⟨fun ι => Units.map (E : MatN d k →* _) (G ι), fun h φ => ?_, fun hV ι l => ?_, fun ι hι j φ => ?_⟩
    · change (E (G (firstSites h) : MatN d k) * E _) φ = φ
      rw [((hG (firstSites h)).1 (firstSites_strictMono h)).2.2.1 rfl, ← map_mul, Units.inv_mul, map_one]; rfl
    · by_cases hι : StrictMono ι
      · have h := ((hG ι).1 hι).2.2.2 (E.symm (tot (k + 1) l l)) (fun a b => E.injective ?_) (E.injective ?_)
        · have := congrArg E h.eq
          rw [map_mul, map_mul, AlgEquiv.apply_symm_apply] at this
          exact this.symm
        · rw [map_mul, map_mul, AlgEquiv.apply_symm_apply]
          exact (commute_tot_of_content (sub_mem (perm_mem_contentAlg _) (Subalgebra.algebraMap_mem _ c)) l).symm.eq
        · rw [map_mul, map_mul, AlgEquiv.apply_symm_apply]
          exact (commute_tot_of_content (hV k) l).symm.eq
      · change Commute (E (G ι : MatN d k)) _
        rw [(hG ι).2 hι, Units.val_one, map_one]; exact Commute.one_left _
    have hφ : E (A₀ : MatN d k) (E ((A₀⁻¹ : (MatN d k)ˣ) : MatN d k) φ) = φ := by
      rw [← Module.End.mul_apply, ← map_mul, Units.mul_inv, map_one]; rfl
    set ψ := E ((A₀⁻¹ : (MatN d k)ˣ) : MatN d k) φ with hψ
    have h := ghost_step (E : MatN d k →ₐ[ℂ] _) hΩ c (fun s t => by
      change E (permRepN _ - algebraMap ℂ _ c) = _
      rw [map_sub, AlgEquiv.commutes]; rfl) κ ι hι j ψ
    have hl : E (radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1)) (basePt 1 ∘ ι)) ψ =
        E (G ι : MatN d k) φ := by
      rw [← ((hG ι).1 hι).1, map_mul, Module.End.mul_apply, hφ]
    change endOf ℂ (d + 1) (m + 1) _ (inn ℂ ι (E _ ψ)) = permE ℂ (d + 1) _ (inn ℂ ι (E _ ψ)) at h
    rw [hl] at h
    by_cases hr : (∃ s, ι s = j.castSucc) ∧ ∃ t, ι t = j.succ
    · obtain ⟨⟨s, hs⟩, t, ht⟩ := hr
      have hst : (t : ℕ) = s + 1 := by
        have h1 : s < t := hι.lt_iff_lt.1 (by rw [hs, ht]; exact Fin.castSucc_lt_succ (i := _))
        by_contra hne
        have h1' : (s : ℕ) < t := h1
        have hu : (s : ℕ) + 1 < k + 1 := by have := t.2; omega
        have a1 : ι s < ι ⟨s + 1, hu⟩ := hι (Fin.lt_def.2 (Nat.lt_succ_self _))
        have a2 : ι ⟨s + 1, hu⟩ < ι t := hι (Fin.lt_def.2 (by change (s : ℕ) + 1 < t; omega))
        rw [hs, Fin.lt_def] at a1
        rw [ht, Fin.lt_def] at a2
        change (j : ℕ) < _ at a1; change _ < (j : ℕ) + 1 at a2; omega
      let i : Fin k := ⟨s, by have := t.2; omega⟩
      have h0 : ι i.castSucc = j.castSucc := hs
      have h1 : ι i.succ = j.succ := by rw [← ht]; exact congrArg ι (Fin.ext hst.symm)
      have hcomm : ∀ x, Equiv.swap j.castSucc j.succ (ι x) = ι (Equiv.swap i.castSucc i.succ x) := fun x => by
        rw [← h0, ← h1]; exact ι.injective.swap_apply _ _ x
      refine ⟨ι, hι, (shiftC c κ • braidEnd (qC κ) (qC κ)⁻¹ i) φ, gBraid_inn_real ι _ _ _ h0 h1 φ, h.trans ?_⟩
      have hb : basePt (Equiv.swap j.castSucc j.succ) ∘ ι = (basePt 1 ∘ ι) ∘ Equiv.swap i.castSucc i.succ :=
        funext fun x => congrArg (fun y : Fin (m + 1) => ((y : ℕ) : ℂ)) (hcomm x)
      have he : ι.trans (Equiv.swap j.castSucc j.succ).toEmbedding =
          (Equiv.swap i.castSucc i.succ).toEmbedding.trans ι := Function.Embedding.ext hcomm
      have e := congrArg (fun X : MatN d k => E X ψ) (((hG ι).1 hι).2.1 i)
      simp only [map_mul, map_smul, Module.End.mul_apply, hφ] at e
      rw [perm_inn, he, inn_perm, hb, ← permHom_apply]
      exact congrArg (inn ℂ ι) e
    · have hg : (∀ s, ι s ≠ j.castSucc) ∨ ∀ s, ι s ≠ j.succ := by
        rw [not_and_or, not_exists, not_exists] at hr; exact hr
      have hm := strictMono_ghost hι hg
      refine ⟨_, hm, φ, gBraid_inn_ghost ι _ _ _ hg φ, h.trans ?_⟩
      rw [perm_inn]
      refine congrArg _ ?_
      change E (radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1))
        (basePt 1 ∘ ι.trans (Equiv.swap j.castSucc j.succ).toEmbedding)) ψ = E _ φ
      rw [← ((hG _).1 hm).1, map_mul, Module.End.mul_apply, hφ]

end KZHolonomy.Cabling
