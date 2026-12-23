import MathlibExt.QuantumCasimir.TensorAssoc
import HeckeTemperleyLieb.YangBaxterBraidAction

/-!
# The braid group action on tensor powers of a weight module of a quantum group of finite type

`BraidKnotOctonion/QuantumSl2WeightBraidAction.lean` does this for `U_q(sl₂)`. Here `U_q(𝔤)` is of any finite type,
over any commutative ring in which `q_i − q_i⁻¹` and the quantum integers `[m]_{q_i}`, `m ≠ 0`, are units.

* `rCheckWt`, `rCheckWt_intertwines`: `Ř = P R : M ⊗ N → N ⊗ M` is a map of modules;
* `rCheckWt_isBraiding`: on `M ⊗ M` it satisfies the braid relation;
* `weightBraidAction`: `σ_k ↦ Ř` on the factors `k, k+1` is a homomorphism from the braid group on `n + 2` strands to
  `GL(M^{⊗(n+2)})`;
* `powWt`, `weightBraidAction_comm`: the braid group commutes with the action of `U_q(𝔤)` on `M^{⊗(n+2)}`.

*Proof.* The braid relation is the Yang–Baxter equation (`yang_baxter`), and `Ř` is a map of modules because
`R Δ(x) = Δ^op(x) R`. An operator of the last two factors of `(M^{⊗n} ⊗ M) ⊗ M` that commutes with the action on
`M ⊗ M` commutes with the action on the whole, because the coproduct is coassociative. ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §32.1–32.2
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VIII, X.6
-/

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction QOU.MathlibExt.Braid QuantumWeight.WordForm

universe u

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I]

section TwoModules

variable {A : Type*} [CommRing A] {q : Aˣ} {a : I → I → ℤ} {d : I → ℕ}
  {M N : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
  {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}

/-- **`Ř = P R : M ⊗ N → N ⊗ M`.** -/
noncomputable def rCheckWt (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N))
    (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d) (k : ℕ) : M ⊗[A] N →ₗ[A] N ⊗[A] M :=
  (TensorProduct.comm A M N).toLinearMap ∘ₗ QWt.eT M N (rmat ρ σ D κ k)

lemma comm_eT (X : Module.End A M ⊗[A] Module.End A N) (t : M ⊗[A] N) :
    TensorProduct.comm A M N (QWt.eT M N X t) =
      QWt.eT N M (Algebra.TensorProduct.comm A _ _ X) (TensorProduct.comm A M N t) := by
  induction X using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x y hx hy => simp only [map_add, LinearMap.add_apply, hx, hy]
  | tmul x y =>
    exact LinearMap.congr_fun (TensorProduct.ext' fun _ _ => rfl :
      (TensorProduct.comm A M N).toLinearMap ∘ₗ TensorProduct.map x y =
        TensorProduct.map y x ∘ₗ (TensorProduct.comm A M N).toLinearMap) t

/-- **`Ř` is a map of modules.** -/
theorem rCheckWt_intertwines (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d) {k : ℕ}
    (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2) (hδ : ∀ i, IsUnit (dl (A := A) q d i))
    (hT : TensorSerre ρ σ) (hT' : TensorSerre σ ρ) (hρ : ρ.toPre.Kills k) (hσ : σ.toPre.flip.Kills k) :
    Intertwines (ρ.tensorOf σ hs hT) (σ.tensorOf ρ hs hT') (rCheckWt ρ σ D κ k) := by
  have key : ∀ {X : Module.End A M ⊗[A] Module.End A N} {Y : Module.End A N ⊗[A] Module.End A M},
      rmat ρ σ D κ k * X = Algebra.TensorProduct.comm A _ _ Y * rmat ρ σ D κ k →
      ∀ t, rCheckWt ρ σ D κ k (QWt.eT M N X t) = QWt.eT N M Y (rCheckWt ρ σ D κ k t) := fun {X Y} h t => by
    have h1 := LinearMap.congr_fun (congrArg (QWt.eT M N) h) t
    rw [map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply] at h1
    change TensorProduct.comm A M N (QWt.eT M N _ (QWt.eT M N X t)) = _
    rw [h1, comm_eT]
    exact congrArg (fun Z => QWt.eT N M Z _) ((Algebra.TensorProduct.comm A _ _).symm_apply_apply Y)
  refine ⟨fun i => key (rmat_E D κ hρ hσ hs ha hδ i), fun i => key (rmat_F D κ hρ hσ hs ha hδ i),
    fun μ => key (X := tP ρ σ μ) (Y := tP σ ρ μ) ?_⟩
  rw [comm_tP]
  exact (rmat_P D κ k μ).eq.symm

end TwoModules

section Power

variable {A : Type u} [CommRing A] {q : Aˣ} {a : I → I → ℤ} {d : I → ℕ}
  {M : Type u} [AddCommGroup M] [Module A M]

/-- **Yang–Baxter gives the braid relation** for `Ř` on `M ⊗ M`. -/
theorem rCheckWt_isBraiding (h : Good A q a d) (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d)
    (ρ : QWt q a d (Module.End A M)) {k : ℕ} (hk : ρ.toPre.Kills k) (hk' : ρ.toPre.flip.Kills k) :
    IsBraiding (rCheckWt ρ ρ D κ k) := by
  have h1 := rCheckOf_braid (AlgHom.id A (Module.End A M)) (R := rmat ρ ρ D κ k)
    (yang_baxter D κ h.fin.symm (h.serre ρ ρ) hk hk hk' hk' h.fin.diag h.del (h.serre ρ ρ))
  rwa [rCheckOf, Algebra.TensorProduct.map_id, AlgHom.id_apply] at h1

theorem isUnit_rCheckWt (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d)
    (ρ : QWt q a d (Module.End A M)) {k : ℕ} (hk : ρ.toPre.Kills k) : IsUnit (rCheckWt ρ ρ D κ (k + 1)) :=
  isUnit_comm.mul ((isUnit_rmat (σ := ρ) D κ hk.nil k).map (QWt.eT M M).toRingHom)

/-- **The braid group action on `M^{⊗(n+2)}`**, `σ_k ↦ Ř` on the factors `k, k+1`. -/
noncomputable def weightBraidAction (h : Good A q a d) (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d)
    (ρ : QWt q a d (Module.End A M)) {k : ℕ} (hk : ∀ m, k ≤ m → ρ.toPre.Kills m ∧ ρ.toPre.flip.Kills m) (n : ℕ) :
    BraidGroup (n + 1) →* (Module.End A (TPow A M (n + 2)))ˣ :=
  braidAction (isUnit_rCheckWt D κ ρ (hk k le_rfl).1).unit
    (rCheckWt_isBraiding h D κ ρ (hk (k + 1) (by omega)).1 (hk (k + 1) (by omega)).2) n

/-- `M^{⊗n}` as a weight module. -/
noncomputable def powWt (h : Good A q a d) (ρ : QWt q a d (Module.End A M)) :
    (n : ℕ) → QWt q a d (Module.End A (TPow A M n))
  | 0 => triv _
  | n + 1 => (powWt h ρ n).tensorOf ρ h.fin.symm (h.serre _ _)

/-- An operator on `M ⊗ M` that commutes with the action commutes, on any two adjacent factors, with the action on
`M^{⊗(n+2)}`. -/
theorem strand_comm (h : Good A q a d) (ρ : QWt q a d (Module.End A M)) {c : Module.End A (M ⊗[A] M)}
    (hc : (ρ.tensorOf ρ h.fin.symm (h.serre ρ ρ)).Comm c) (n i : ℕ) : (powWt h ρ (n + 2)).Comm (strand c n i) := by
  have hlast : ∀ m, (powWt h ρ (m + 2)).Comm (last (TPow A M m) c) := fun m =>
    Comm.conj (intertwines_assocOf (powWt h ρ m) ρ ρ h.fin.symm (h.serre _ _) (h.serre _ _) (h.serre _ _)
      (h.serre _ _)) (Comm.right (powWt h ρ m) h.fin.symm (h.serre _ _) hc).eT
  induction n with
  | zero => exact hlast 0
  | succ n ih =>
    rw [strand]
    split_ifs
    · exact hlast (n + 1)
    · exact (Comm.left ρ h.fin.symm (h.serre _ _) ih).eT

/-- **The braid group action commutes with the quantum group.** -/
theorem weightBraidAction_comm (h : Good A q a d) (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d)
    (ρ : QWt q a d (Module.End A M)) {k : ℕ} (hk : ∀ m, k ≤ m → ρ.toPre.Kills m ∧ ρ.toPre.flip.Kills m) (n : ℕ)
    (b : BraidGroup (n + 1)) :
    (powWt h ρ (n + 2)).Comm (weightBraidAction h D κ ρ hk n b : Module.End A (TPow A M (n + 2))) := by
  have hR : (ρ.tensorOf ρ h.fin.symm (h.serre ρ ρ)).Comm (rCheckWt ρ ρ D κ (k + 1)) := by
    have h1 := rCheckWt_intertwines (ρ := ρ) (σ := ρ) D κ h.fin.symm h.fin.diag h.del (h.serre ρ ρ) (h.serre ρ ρ)
      (hk (k + 1) (by omega)).1 (hk (k + 1) (by omega)).2
    exact ⟨fun i => LinearMap.ext (h1.E i), fun i => LinearMap.ext (h1.F i), fun μ => LinearMap.ext (h1.P μ)⟩
  have hσ : ∀ i : Fin (n + 1), (powWt h ρ (n + 2)).Comm
      (weightBraidAction h D κ ρ hk n (QOU.MathlibExt.Braid.σ i) : Module.End A (TPow A M (n + 2))) := fun i => by
    rw [weightBraidAction, braidAction_σ]
    exact strand_comm h ρ hR n i
  have key : ∀ X : Module.End A (TPow A M (n + 2)),
      (∀ i, Commute (weightBraidAction h D κ ρ hk n (QOU.MathlibExt.Braid.σ i) : Module.End A (TPow A M (n + 2))) X) →
      Commute (weightBraidAction h D κ ρ hk n b : Module.End A (TPow A M (n + 2))) X := fun X hX => by
    induction b using PresentedGroup.induction_on with
    | _ w =>
      induction w using FreeGroup.induction_on with
      | C1 => rw [map_one, map_one]; exact Commute.one_left X
      | of i => exact hX i
      | inv_of i ih => rw [map_inv, map_inv]; exact ih.units_inv_left
      | mul x y hx hy => rw [map_mul, map_mul]; exact hx.mul_left hy
  exact ⟨fun j => key _ fun i => (hσ i).E j, fun j => key _ fun i => (hσ i).F j, fun μ => key _ fun i => (hσ i).P μ⟩

end Power

end QWt

end QuantumWeight
