import MathlibExt.Sl2WeightDecomposition
import BraidKnotOctonion.SymPowerModel

/-!
# A finitely generated `𝔰𝔩₂`-module is a weight module

Let `K` be a commutative ring that contains `ℚ`. `toQWt ρ` is the weight module (`QWt` at `q = 1`) with the operators `e, f` of a finitely generated
`𝔰𝔩₂`-module `ρ` over `K`, and with the projections to the eigenspaces of `h`. No hypothesis on the weights is needed: `h` is a root of a product of
factors `X − w` with distinct integers `w` (`Sl2Mod.Rep.exists_aeval_nod`).

* `weightProj ρ μ`: the projection to the weight space `h = μ`, with `weightProj_mem` and `weightProj_apply`;
* **`toQWt`**, with `toQWt_E`, `toQWt_F`, `toQWt_P`.

-- Ref: [kassel1995] Ch. V.4.
-/

set_option autoImplicit false

namespace Sl2Mod.Rep

open QuantumWeight QOU.SchurWeyl.SymPowerModel

variable {K : Type*} [CommRing K] [Algebra ℚ K] {W : Type*} [AddCommGroup W] [Module K W] [Module.Finite K W] (ρ : Rep K W)

theorem exists_proj : ∃ (S : Finset (Fin 1 → ℤ)) (P : (Fin 1 → ℤ) → Module.End K W), (∀ μ ∉ S, P μ = 0) ∧ ∑ μ ∈ S, P μ = 1 ∧
    (∀ (i : Fin 1) μ, ρ.h * P μ = (μ i : K) • P μ) ∧ ∀ (i : Fin 1) μ, P μ * ρ.h = (μ i : K) • P μ := by
  obtain ⟨N, hN⟩ := ρ.exists_aeval_nod
  exact WeightProjections.exists_weights (fun _ : Fin 1 => ρ.h) (fun _ _ => rfl) _ ⟨0, Finset.mem_Icc.2 (by omega)⟩ fun _ => hN

/-- **The projection to the weight space `h = μ`.** -/
noncomputable def weightProj (μ : ℤ) : Module.End K W := ρ.exists_proj.choose_spec.choose fun _ => μ

/-- **The weight module of a finitely generated `𝔰𝔩₂`-module.** -/
noncomputable def toQWt : QWt (1 : Kˣ) a1 (fun _ => 1) (Module.End K W) :=
  have H := ρ.exists_proj.choose_spec.choose_spec
  { E := fun _ => ρ.e
    F := fun _ => ρ.f
    S := ρ.exists_proj.choose
    P := ρ.exists_proj.choose_spec.choose
    P_mul := WeightProjections.proj_mul H.2.1 H.2.2.1 H.2.2.2
    P_sum := H.2.1
    E_P := fun _ μ => WeightProjections.mul_shift H.1 H.2.1 H.2.2.1 H.2.2.2 (fun _ => by
      have := ρ.he
      rw [sub_eq_iff_eq_add'] at this
      rw [this, ← Int.cast_smul_eq_zsmul K]; congr 2; exact (Int.cast_ofNat (R := K) 2).symm) μ
    F_P := fun _ μ => by
      rw [sub_eq_add_neg]
      exact WeightProjections.mul_shift H.1 H.2.1 H.2.2.1 H.2.2.2 (fun _ => by
        have := ρ.hf
        rw [sub_eq_iff_eq_add'] at this
        rw [this, ← Int.cast_smul_eq_zsmul K, ← neg_smul]; congr 2; change _ = ((-2 : ℤ) : K); rw [Int.cast_neg, Int.cast_ofNat]) μ
    EF := fun i j μ => by
      rw [if_pos (Subsingleton.elim i j), one_pow, qIntZ_one, ρ.ef]; exact H.2.2.1 i μ
    serre_E := fun i j h => absurd (Subsingleton.elim i j) h
    serre_F := fun i j h => absurd (Subsingleton.elim i j) h }

@[simp] theorem toQWt_E : ρ.toQWt.E 0 = ρ.e := rfl

@[simp] theorem toQWt_F : ρ.toQWt.F 0 = ρ.f := rfl

theorem toQWt_P (μ : Fin 1 → ℤ) : ρ.toQWt.P μ = ρ.weightProj (μ 0) :=
  congrArg ρ.exists_proj.choose_spec.choose (funext fun i => by rw [Subsingleton.elim i 0])

theorem weightProj_mem (μ : ℤ) (x : W) : ρ.h (ρ.weightProj μ x) = (μ : K) • ρ.weightProj μ x :=
  LinearMap.congr_fun (ρ.exists_proj.choose_spec.choose_spec.2.2.1 0 fun _ => μ) x

theorem weightProj_apply {x : W} {ν : ℤ} (hx : ρ.h x = (ν : K) • x) (μ : ℤ) : ρ.weightProj μ x = if ν = μ then x else 0 := by
  have H := ρ.exists_proj.choose_spec.choose_spec
  refine (WeightProjections.smul_eq (M := W) (μ := fun _ : Fin 1 => ν) H.2.1 H.2.2.2 (fun _ => hx) fun _ => μ).trans (if_congr ?_ rfl rfl)
  exact ⟨fun h => (congrFun h 0).symm, fun h => by rw [h]⟩

end Sl2Mod.Rep
