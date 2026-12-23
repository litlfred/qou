import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CornerTransport
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsPsiAtEqMul
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import BraidKnotOctonion.GhostStrands

/-!
# The KZ monodromy with trivial strands

On `U^{⊗(m+1)}`, `U = ℂ^d ⊕ ℂ`, consider the KZ equation with residues `Ω_{xy} = (P_{xy} − c) p_x p_y`, where `p_x` is the
projection onto the words that are real at `x`: two real sites interact by the flip minus `c`, and a trivial site does not interact.

* `ghost_step`: on the part with real sites `ι`, the monodromy of the half-turn `σ_j` is computed by the KZ transport on
  the real sites alone;
* `ghost_kz_conj`: **if `q = e^{2πiκ}` is not a root of unity, one invertible operator `W`, diagonal in the sets of real
  sites, carries the monodromy of every `σ_j` to the braiding `gBraid s q q⁻¹ j`**: `s Ř`, `s = e^{−2πiκc}`, with Jimbo's `Ř`, if both sites are real, the
  flip if one is trivial. On the words whose real sites are the first `k+1` ones, `W` is any intertwiner of
  the monodromy and of Jimbo's representation on `(ℂ^d)^{⊗(k+1)}`.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands General

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m r : ℕ}

/-- The projection onto the words that are real at `x`, as an array. -/
noncomputable def realN (d m : ℕ) (x : Fin (m + 1)) : MatN (d + 1) m := (endOf ℂ (d + 1) (m + 1)).symm (realE ℂ d x)

theorem endOf_realN (x : Fin (m + 1)) : endOf ℂ (d + 1) (m + 1) (realN d m x) = realE ℂ d x :=
  AlgEquiv.apply_symm_apply _ _

theorem sites_realN : Sites (permRepN : Equiv.Perm (Fin (m + 1)) →* MatN (d + 1) m) (realN d m) where
  idem x := (endOf ℂ (d + 1) (m + 1)).injective (by rw [map_mul, endOf_realN]; exact sites_realE.idem x)
  comm x y := (endOf ℂ (d + 1) (m + 1)).injective (by
    rw [map_mul, map_mul, endOf_realN, endOf_realN]; exact sites_realE.comm x y)
  perm π x := (endOf ℂ (d + 1) (m + 1)).injective (by
    rw [map_mul, map_mul, endOf_realN, endOf_realN]; exact sites_realE.perm π x)

/-- The residues with trivial strands. -/
noncomputable def ghostRes (d m : ℕ) (c : ℂ) : Fin (m + 1) → Fin (m + 1) → MatN (d + 1) m :=
  sRes permRepN (realN d m) c

theorem endOf_ghostRes (c : ℂ) (x y : Fin (m + 1)) :
    endOf ℂ (d + 1) (m + 1) (ghostRes d m c x y) = sRes (permHom ℂ (d + 1) (m + 1)) (realE ℂ d) c x y := by
  rw [ghostRes, sRes, gRes, map_sub, map_smul, map_mul, map_mul, endOf_realN, endOf_realN]; rfl

theorem ghostRes_fourT (c : ℂ) : FourT (ghostRes d m c) := (sites_realN.sRes_pairFourT c).fourT

theorem ghostRes_equivariant (c : ℂ) : Equivariant permRepN (ghostRes d m c) := sites_realN.sRes_equivariant c

/-- The monodromy of the KZ equation with trivial strands. -/
noncomputable def ghostKZ (d m : ℕ) (c κ : ℂ) : BraidGroup m →* (MatN (d + 1) m)ˣ :=
  kzBraidRepOf (ghostRes_fourT c) κ (ghostRes_equivariant c)

/-- **The monodromy on the part with real sites `ι`** is computed by the transport on the real sites. -/
theorem ghost_step {B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B] [FiniteDimensional ℂ B]
    (g : B →ₐ[ℂ] Module.End ℂ (Tensor ℂ d r)) {Ω' : Fin r → Fin r → B} (hΩ' : FourT Ω')
    (c : ℂ) (hg : ∀ s t, g (Ω' s t) = permHom ℂ d r (Equiv.swap s t) - algebraMap ℂ _ c) (κ : ℂ) (ι : Fin r ↪ Fin (m + 1)) (hι : StrictMono ι)
    (j : Fin m) (φ : Tensor ℂ d r) :
    endOf ℂ (d + 1) (m + 1) (ghostKZ d m c κ (σ j) : (MatN (d + 1) m)ˣ)
        (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (basePt 1 ∘ ι)) φ)) =
      permE ℂ (d + 1) (Equiv.swap j.castSucc j.succ)
        (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (basePt (Equiv.swap j.castSucc j.succ) ∘ ι)) φ)) := by
  let E := endOf ℂ (d + 1) (m + 1)
  let f : B →ₗ[ℂ] MatN (d + 1) m := E.symm.toLinearMap ∘ₗ
    { toFun := fun X => inn ℂ ι ∘ₗ g X ∘ₗ out ℂ ι
      map_add' := fun X Y => by rw [map_add, LinearMap.add_comp, LinearMap.comp_add]
      map_smul' := fun c X => by rw [map_smul, LinearMap.smul_comp, LinearMap.comp_smul]; rfl }
  have hf : ∀ X ψ, E (f X) ψ = inn ℂ ι (g X (out ℂ ι ψ)) := fun X ψ => by
    change E (E.symm _) ψ = _
    rw [AlgEquiv.apply_symm_apply]; rfl
  have hfi : ∀ X ψ, E (f X) (inn ℂ ι ψ) = inn ℂ ι (g X ψ) := fun X ψ => by rw [hf, out_inn]
  have hmul : ∀ x y, f (x * y) = f x * f y := fun x y => E.injective (LinearMap.ext fun ψ => by
    rw [map_mul E, Module.End.mul_apply, hf, hf, hf, out_inn, map_mul]; rfl)
  have hf1 : ∀ ψ, E (f 1) ψ = inn ℂ ι (out ℂ ι ψ) := fun ψ => by rw [hf, map_one]; rfl
  have key := fun z hz => corner_radialTransport f (LinearMap.continuous_of_finiteDimensional f) hmul hι
    (ghostRes_fourT (d := d) (m := m) c) hΩ' (fun s t => E.injective (LinearMap.ext fun ψ => by
      rw [map_mul, Module.End.mul_apply, hf1, hf, endOf_ghostRes, sRes_inn, hg]))
    (fun a b hab => E.injective (LinearMap.ext fun ψ => by
      rw [map_mul, Module.End.mul_apply, hf1, endOf_ghostRes, map_zero]
      rcases hab with h | h
      · exact sRes_inn_left ι c (fun s hs => h ⟨s, hs⟩) b _
      · exact sRes_inn_right ι c (fun s hs => h ⟨s, hs⟩) a _)) κ (z := z) hz
  have hpsi : ∀ π ψ, E (psiOf permRepN (ghostRes d m c) κ π)
      (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (kzCenter (m + 1) ∘ ι)) ψ)) =
      permE ℂ (d + 1) π (inn ℂ ι (g (radialTransport (kzFormOf Ω' κ) (kzCenter r) (basePt π ∘ ι)) ψ)) := fun π ψ => by
    rw [psiOf, map_mul, Module.End.mul_apply, endOf_perm, ← hfi, ← hfi, ← key _ (basePt_mem π), map_mul,
      Module.End.mul_apply]
  have h1 := hpsi 1 φ
  have hone : permE ℂ (d + 1) (1 : Equiv.Perm (Fin (m + 1))) = 1 := rfl
  rw [hone, Module.End.one_apply] at h1
  rw [← h1, ← hpsi, ← Module.End.mul_apply, ← map_mul]
  congr 2
  rw [ghostKZ, kzBraidRepOf_σ]
  have := gen_mul_psiOf (ghostRes_fourT (d := d) (m := m) c) κ (ghostRes_equivariant c) j 1 (by simp)
  rwa [mul_one] at this

/-- The initial segment of the sites. -/
def firstSites {k m : ℕ} (h : k ≤ m) : Fin (k + 1) ↪ Fin (m + 1) := (Fin.castLEEmb (Nat.succ_le_succ h))

theorem firstSites_strictMono {k m : ℕ} (h : k ≤ m) : StrictMono (firstSites h) :=
  Fin.strictMono_castLE (Nat.succ_le_succ h)

/-- The factor `e^{−2πiκc}` of every crossing. -/
noncomputable def shiftC (c κ : ℂ) : ℂ := (Complex.exp (2 * κ * (Real.pi * Complex.I) * c))⁻¹

/-- `V` intertwines the monodromy of the KZ equation with residues `P_{ab} − c` on `(ℂ^d)^{⊗(k+1)}` and Jimbo's
representation, multiplied by `e^{−2πiκc}` on every crossing. -/
def IsKZJimbo (c κ : ℂ) {k : ℕ} (V : (MatN d k)ˣ) : Prop := ∀ i : Fin k,
  (V : MatN d k) * ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k) =
    (shiftC c κ • strandBraid (d := d) (qC κ) (qC κ)⁻¹ i) * V

theorem isKZJimbo_iff {c κ : ℂ} {k : ℕ} {V : (MatN d k)ˣ} : IsKZJimbo c κ V ↔ ∀ i : Fin k,
    (V : MatN d k) * (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
      ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k)) =
        strandBraid (d := d) (qC κ) (qC κ)⁻¹ i * V := forall_congr' fun i => by
  have hne := Complex.exp_ne_zero (2 * κ * (Real.pi * Complex.I) * c)
  constructor
  · intro h
    rw [mul_smul_comm, h, shiftC, smul_mul_assoc, smul_smul, mul_inv_cancel₀ hne, one_smul]
  · intro h
    rw [smul_mul_assoc, ← h, mul_smul_comm, shiftC, smul_smul, inv_mul_cancel₀ hne, one_smul]

theorem exists_isKZJimbo {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (c : ℂ) (d k : ℕ) :
    ∃ V : (MatN d k)ˣ, IsKZJimbo c κ V := by
  obtain ⟨V, hV⟩ := kz_conj_jimboN_complex_σ (d := d) (m := k) c κ hκ
  exact ⟨V, isKZJimbo_iff.2 hV⟩

theorem chamber_comp {ι : Fin r → Fin (m + 1)} (hι : StrictMono ι) : Chamber (basePt (1 : Equiv.Perm (Fin (m + 1))) ∘ ι) :=
  fun a b hab => by
    change ((((ι a : Fin (m + 1)) : ℕ) : ℂ)).re < ((((ι b : Fin (m + 1)) : ℕ) : ℂ)).re
    rw [Complex.natCast_re, Complex.natCast_re]
    exact_mod_cast hι hab

/-- **Frames.** If `V` carries the monodromy of the KZ equation to `R`, then at every base point `z` of the ordered chamber
the transport `Φ(z)` is `G A₀` with `A₀` independent of `z`, and `P(s_i) Φ(z ∘ s_i) = G R_i A₀`. -/
theorem exists_frame {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] {k : ℕ}
    {P : Equiv.Perm (Fin (k + 1)) →* A} {Ω : Fin (k + 1) → Fin (k + 1) → A} (hΩ : FourT Ω) (hP : Equivariant P Ω) (κ : ℂ)
    (V : Aˣ) (R : Fin k → A) (hV : ∀ i, (V : A) * genImageOf P hΩ κ i = R i * V) :
    ∃ A₀ : Aˣ, ∀ z : Fin (k + 1) → ℂ, Chamber z → ∃ G : Aˣ,
      (G : A) * A₀ = radialTransport (kzFormOf Ω κ) (kzCenter (k + 1)) z ∧
      (∀ i : Fin k, P (Equiv.swap i.castSucc i.succ) *
        radialTransport (kzFormOf Ω κ) (kzCenter (k + 1)) (z ∘ Equiv.swap i.castSucc i.succ) = G * R i * A₀) ∧
      (z = basePt 1 → G = V⁻¹) := by
  have hch : Chamber (basePt (1 : Equiv.Perm (Fin (k + 1)))) := chamber_comp (r := k + 1) (ι := id) strictMono_id
  have h1u := isUnit_psiAt (P := P) hΩ κ hch 1
  refine ⟨V * h1u.unit, fun z hz => ?_⟩
  obtain ⟨T, hT, -⟩ := exists_psiAt_eq_mul hΩ hP κ hch hz
  have hθ : ∀ i : Fin k, psiAt P Ω κ (basePt 1) (Equiv.swap i.castSucc i.succ) =
      genImageOf P hΩ κ i * psiAt P Ω κ (basePt 1) 1 := fun i => by
    have := gen_mul_psiOf hΩ κ hP i 1 (by simp)
    rw [mul_one] at this
    exact this.symm
  have hone : ∀ y, psiAt P Ω κ y 1 = radialTransport (kzFormOf Ω κ) (kzCenter (k + 1)) y :=
    fun y => by rw [psiAt, map_one, one_mul]; rfl
  refine ⟨T * V⁻¹, ?_, fun i => ?_, ?_⟩
  · rw [← hone z, hT 1, Units.val_mul, Units.val_mul, IsUnit.unit_spec, mul_assoc, Units.inv_mul_cancel_left]
  · change psiAt P Ω κ z (Equiv.swap i.castSucc i.succ) = _
    rw [hT, hθ, Units.val_mul, Units.val_mul, IsUnit.unit_spec, mul_assoc (T : A), mul_assoc (T : A),
      mul_assoc _ (R i), ← mul_assoc (R i), ← hV, mul_assoc (V : A), Units.inv_mul_cancel_left]
  · rintro rfl
    have hT1 := hT 1
    have : T = 1 := Units.ext (h1u.mul_right_cancel (by rw [← hT1, Units.val_one, one_mul]))
    rw [this, one_mul]

theorem strictMono_ghost {ι : Fin r ↪ Fin (m + 1)} (hι : StrictMono ι) {j : Fin m}
    (h : (∀ s, ι s ≠ j.castSucc) ∨ ∀ s, ι s ≠ j.succ) :
    StrictMono (ι.trans (Equiv.swap j.castSucc j.succ).toEmbedding) := fun a b hab => by
  have h1 := hι hab
  have h2 : (∀ s, ((ι s : Fin (m + 1)) : ℕ) ≠ j) ∨ ∀ s, ((ι s : Fin (m + 1)) : ℕ) ≠ j + 1 :=
    h.imp (fun h s e => h s (Fin.ext e)) fun h s e => h s (Fin.ext e)
  have hv : ∀ x : Fin (m + 1), ((Equiv.swap j.castSucc j.succ x : Fin (m + 1)) : ℕ) =
      if (x : ℕ) = j then (j : ℕ) + 1 else if (x : ℕ) = j + 1 then (j : ℕ) else x := fun x => by
    rw [Equiv.swap_apply_def]
    simp only [Fin.ext_iff]
    exact (apply_ite _ _ _ _).trans (if_congr Iff.rfl rfl ((apply_ite _ _ _ _).trans rfl))
  change Equiv.swap j.castSucc j.succ (ι a) < Equiv.swap j.castSucc j.succ (ι b)
  rw [Fin.lt_def, hv, hv]
  rw [Fin.lt_def] at h1
  rcases h2 with h2 | h2
  · have := h2 a; have := h2 b
    split_ifs <;> omega
  · have := h2 a; have := h2 b
    split_ifs <;> omega

/-- The frames of the first sites are the inverses of the given intertwiners. -/
def FrameInit (V : ∀ k, (MatN d k)ˣ) :
    ∀ r : ℕ, ((Fin r ↪ Fin (m + 1)) → (Module.End ℂ (Tensor ℂ d r))ˣ) → Prop
  | 0, _ => True
  | k + 1, G => ∀ (h : k ≤ m) (φ : Tensor ℂ d (k + 1)),
      (G (firstSites h) : Module.End ℂ (Tensor ℂ d (k + 1))) (endOf ℂ d (k + 1) (V k : MatN d k) φ) = φ

/-- Frames on the parts of `U^{⊗(m+1)}` in which the monodromy is the braiding. -/
theorem exists_frames {c κ : ℂ} (V : ∀ k, (MatN d k)ˣ) (hV : ∀ k, IsKZJimbo c κ (V k)) (m r : ℕ) :
    ∃ G : (Fin r ↪ Fin (m + 1)) → (Module.End ℂ (Tensor ℂ d r))ˣ, FrameInit V r G ∧
      ∀ ι : Fin r ↪ Fin (m + 1), StrictMono ι → ∀ (j : Fin m) (φ : Tensor ℂ d r),
        ∃ ι' : Fin r ↪ Fin (m + 1), StrictMono ι' ∧ ∃ φ' : Tensor ℂ d r,
          gBraid (shiftC c κ) (qC κ) (qC κ)⁻¹ j (inn ℂ ι φ) = inn ℂ ι' φ' ∧
          endOf ℂ (d + 1) (m + 1) (ghostKZ d m c κ (σ j) : (MatN (d + 1) m)ˣ)
            (inn ℂ ι ((G ι : Module.End ℂ (Tensor ℂ d r)) φ)) =
              inn ℂ ι' ((G ι' : Module.End ℂ (Tensor ℂ d r)) φ') := by
  cases r with
  | zero =>
    refine ⟨fun _ => 1, trivial, fun ι hι j φ => ⟨_, strictMono_ghost hι (Or.inl fun s => s.elim0), φ,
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
    have hex : ∀ ι : Fin (k + 1) ↪ Fin (m + 1), ∃ G : (MatN d k)ˣ, StrictMono ι →
        (G : MatN d k) * A₀ =
          radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1)) (basePt 1 ∘ ι) ∧
        (∀ i : Fin k, (permRepN (Equiv.swap i.castSucc i.succ) : MatN d k) *
          radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1))
            ((basePt 1 ∘ ι) ∘ Equiv.swap i.castSucc i.succ) =
              G * (shiftC c κ • strandBraid (d := d) (qC κ) (qC κ)⁻¹ i) * A₀) ∧
        (basePt 1 ∘ ι = basePt 1 → G = (V k)⁻¹) := fun ι => by
      by_cases h : StrictMono ι
      · obtain ⟨G, hG⟩ := hA _ (chamber_comp h)
        exact ⟨G, fun _ => hG⟩
      · exact ⟨1, fun h' => absurd h' h⟩
    choose G hG using hex
    refine ⟨fun ι => Units.map (E : MatN d k →* _) (G ι), fun h φ => ?_, fun ι hι j φ => ?_⟩
    · change (E (G (firstSites h) : MatN d k) * E _) φ = φ
      rw [(hG (firstSites h) (firstSites_strictMono h)).2.2 rfl, ← map_mul, Units.inv_mul, map_one]; rfl
    have hφ : E (A₀ : MatN d k) (E ((A₀⁻¹ : (MatN d k)ˣ) : MatN d k) φ) = φ := by
      rw [← Module.End.mul_apply, ← map_mul, Units.mul_inv, map_one]; rfl
    set ψ := E ((A₀⁻¹ : (MatN d k)ˣ) : MatN d k) φ with hψ
    have h := ghost_step (E : MatN d k →ₐ[ℂ] _) hΩ c (fun s t => by
      change E (permRepN _ - algebraMap ℂ _ c) = _
      rw [map_sub, AlgEquiv.commutes]; rfl) κ ι hι j ψ
    have hl : E (radialTransport (kzFormOf (resid permRepN c) κ) (kzCenter (k + 1)) (basePt 1 ∘ ι)) ψ =
        E (G ι : MatN d k) φ := by
      rw [← (hG ι hι).1, map_mul, Module.End.mul_apply, hφ]
    change endOf ℂ (d + 1) (m + 1) _ (inn ℂ ι (E _ ψ)) = permE ℂ (d + 1) _ (inn ℂ ι (E _ ψ)) at h
    rw [hl] at h
    by_cases hr : (∃ s, ι s = j.castSucc) ∧ ∃ t, ι t = j.succ
    · obtain ⟨⟨s, hs⟩, t, ht⟩ := hr
      have hst : (t : ℕ) = s + 1 := by
        have h1 : s < t := hι.lt_iff_lt.1 (by rw [hs, ht]; exact Fin.castSucc_lt_succ _)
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
      have e := congrArg (fun X : MatN d k => E X ψ) ((hG ι hι).2.1 i)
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
      rw [← (hG _ hm).1, map_mul, Module.End.mul_apply, hφ]

/-- **The monodromy with trivial strands is conjugate to the braiding.** -/
theorem ghost_kz_conj {c κ : ℂ} (V : ∀ k, (MatN d k)ˣ) (hV : ∀ k, IsKZJimbo c κ (V k)) (m : ℕ) :
    ∃ W : (Module.End ℂ (Tensor ℂ (d + 1) (m + 1)))ˣ,
      (∀ j, (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) *
          endOf ℂ (d + 1) (m + 1) (ghostKZ d m c κ (σ j) : (MatN (d + 1) m)ˣ) =
            gBraid (d := d) (shiftC c κ) (qC κ) (qC κ)⁻¹ j * W) ∧
      (∀ x, Commute (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) (realE ℂ d x)) ∧
      ∀ (k : ℕ) (h : k ≤ m) (φ : Tensor ℂ d (k + 1)),
        (W : Module.End ℂ (Tensor ℂ (d + 1) (m + 1))) (inn ℂ (firstSites h) φ) =
          inn ℂ (firstSites h) (endOf ℂ d (k + 1) (V k : MatN d k) φ) := by
  choose G hG1 hG2 using exists_frames V hV m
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
  refine ⟨W, fun j => end_ext fun S φ => ?_, fun x => diag_commute_realE _ x, fun k h φ => ?_⟩
  · obtain ⟨ι', hι', φ', e1, e2⟩ := hG2 _ (enum S) (enum_strictMono S) j ((((G _ (enum S))⁻¹ :
      (Module.End ℂ (Tensor ℂ d S.card))ˣ) : Module.End ℂ (Tensor ℂ d S.card)) φ)
    have e3 := hW _ (enum S) (enum_strictMono S) ((((G _ (enum S))⁻¹ :
      (Module.End ℂ (Tensor ℂ d S.card))ˣ) : Module.End ℂ (Tensor ℂ d S.card)) φ)
    rw [hinv'] at e2 e3
    rw [Module.End.mul_apply, Module.End.mul_apply, e2, hW _ _ hι', e3, e1]
  · have := hW _ (firstSites h) (firstSites_strictMono h) (endOf ℂ d (k + 1) (V k : MatN d k) φ)
    rwa [hG1 (k + 1) h φ] at this

end KZHolonomy.Cabling
