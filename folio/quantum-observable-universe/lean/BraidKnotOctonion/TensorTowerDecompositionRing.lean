import BraidKnotOctonion.SchurWeylSeparatedRing
import BraidKnotOctonion.TensorTowerDecomposition

/-!
# The tensor tower of `V = R²` over a commutative ring

`tensor_tower_split` is the part of `prop:knot-eigenbasis-complete` that needs no field. `R` is a
commutative ring, `q` a unit, and `q^{2k} - 1` is a unit for `1 ≤ k ≤ n`, with `n = m + 1`. Then

1. `H_n(R, q) ≅ ∏_λ End_R(S_λ)`, with `S_λ` free on the standard tableaux of shape `λ`;
2. `V^{⊗n} ≅ ⊕_λ V_λ ⊗ S_λ`, where `H_n(R, q)` acts on the factor `S_λ` only;
3. each `V_λ` is stable under the raising, lowering and Cartan operators of `U_q(gl₂)`;
4. `V_λ = 0` when `λ` has more than two rows.

A module over a ring with a proper nonzero ideal has proper submodules `I · M`, so simplicity of the
`V_λ` and `S_λ` is a statement about fields. `tensor_tower_complete` joins the two halves.

LaTeX label: `prop:knot-eigenbasis-complete`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TensorTower

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib
open QOU.SchurWeyl.SemisimpleCriterion QOU.SchurWeyl.SeparatedRing
open QOU.SchurWeyl.QuantumGLRing (Tensor rhoGL uqGens rhoGL_mem_commutant)
open Module.SplitIsotypic

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- Units `q^{2k} - 1` for `1 ≤ k ≤ n` separate the contents of `n` cells. -/
theorem separatedUpTo_of_units_le {n : ℕ}
    (h : ∀ k : ℕ, 0 < k → k ≤ n → IsUnit ((q : R) ^ (2 * k) - 1)) : SeparatedUpTo q n := by
  intro x hx hn
  have hp : ∀ k : ℕ, qpow2 q (k : ℤ) = (q : R) ^ (2 * k) := fun k => by
    unfold qpow2
    rw [show (2 * (k : ℤ)) = ((2 * k : ℕ) : ℤ) by push_cast; rfl, zpow_natCast,
      Units.val_pow_eq_pow_val]
  obtain ⟨k, rfl | rfl⟩ := x.eq_nat_or_neg
  · rw [hp]; exact h k (by omega) (by omega)
  · have e : qpow2 q (-(k : ℤ)) - 1 = -qpow2 q (-(k : ℤ)) * ((q : R) ^ (2 * k) - 1) := by
      rw [← hp]; linear_combination qpow2_neg_mul q (k : ℤ)
    rw [e]
    exact (Units.isUnit _).neg.mul (h k (by omega) (by omega))

/-- **The tensor tower over a commutative ring** (`n = m + 1`, `V = R²`). -/
theorem tensor_tower_split (m : ℕ)
    (hu : ∀ k : ℕ, 0 < k → k ≤ m + 1 → IsUnit ((q : R) ^ (2 * k) - 1)) :
    ∃ (e : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m ≃ₐ[R] Blocks R m)
      (V : Nat.Partition (m + 1) → Submodule R (Tensor R 2 (m + 1)))
      (Φ : (Π lam : Nat.Partition (m + 1),
        SeminormalGeneral.SYT (partitionShape lam) (m + 1) → V lam) ≃ₗ[R] Tensor R 2 (m + 1)),
      (∀ x f, act 2 m q x (Φ f)
        = Φ (fun lam S => ∑ T, e x lam (Pi.single T 1) S • f lam T)) ∧
      (∀ X ∈ uqGens (d := 2) (q : R) ((q⁻¹ : Rˣ) : R) m, ∀ lam, ∀ v ∈ V lam, X v ∈ V lam) ∧
      ∀ lam, 2 < (partitionShape lam).colLen 0 → V lam = ⊥ := by
  have h := separatedUpTo_of_units_le hu
  have hne : ∀ lam : Nat.Partition (m + 1),
      Nonempty (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) := fun lam =>
    (HeckeSimpleModules.nonempty_syt _).map
      (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam))
  let b := fun lam => (hne lam).some
  refine ⟨heckeSplitting h, M (wed h) (act 2 m q) b, isotypicEquiv (wed h) (act 2 m q) b,
    fun x f => ?_, fun X hX lam v hv => ?_, fun lam hlam => ?_⟩
  · rw [rep_isotypicEquiv]
    simp only [wed_apply]
    rfl
  · exact commutant_mapsTo (wed h) (act 2 m q) b
      (fun a => rhoGL_mem_commutant _ _ (Units.mul_inv q) m a X hX) lam v hv
  · refine (Submodule.eq_bot_iff _).2 fun v hv => ?_
    have h0 := block_eq_bot h lam hlam
    rw [block_eq_range h b, LinearMap.range_eq_bot] at h0
    have h1 := LinearMap.congr_fun h0 fun _ => ⟨v, hv⟩
    have h2 := (isotypicEquiv (wed h) (act 2 m q) b).injective 
      (h1.trans (LinearEquiv.map_zero _).symm)
    have h3 := congrFun (congrFun h2 lam) (b lam)
    simpa using congrArg Subtype.val h3

section Field

open QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.JimboGL QOU.MathlibExt.TemperleyLieb
open QOU.SchurWeyl.QuantumGLRing (sl2GensEnd)
open QOU.SchurWeyl.JimboKernelGeneric (heckeToTLGeneric)

/-- **The tensor tower decomposes completely** (`n = m + 1`). The first part is over every commutative
ring in which `q` and `q^{2k} - 1`, `1 ≤ k ≤ n`, are units. The second is over a field of
characteristic `0` with `q` not a root of unity: semisimplicity, the Temperley–Lieb quotient as the
commutant of `U_q(sl₂)`, simplicity, and the spins. -/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
theorem tensor_tower_complete (m : ℕ) :
    (∀ (R : Type*) [CommRing R] (q : Rˣ),
      (∀ k : ℕ, 0 < k → k ≤ m + 1 → IsUnit ((q : R) ^ (2 * k) - 1)) →
      ∃ (e : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m ≃ₐ[R] Blocks R m)
        (V : Nat.Partition (m + 1) → Submodule R (Tensor R 2 (m + 1)))
        (Φ : (Π lam : Nat.Partition (m + 1),
          SeminormalGeneral.SYT (partitionShape lam) (m + 1) → V lam) ≃ₗ[R] Tensor R 2 (m + 1)),
        (∀ x f, act 2 m q x (Φ f)
          = Φ (fun lam S => ∑ T, e x lam (Pi.single T 1) S • f lam T)) ∧
        (∀ X ∈ uqGens (d := 2) (q : R) ((q⁻¹ : Rˣ) : R) m, ∀ lam, ∀ v ∈ V lam, X v ∈ V lam) ∧
        ∀ lam, 2 < (partitionShape lam).colLen 0 → V lam = ⊥) ∧
    ∀ (K : Type*) [Field K] [CharZero K] (q : K) (hq : q ≠ 0)
      (hq2 : GenericParameter.NotRootOfUnity q),
      IsSemisimpleRing (Hecke K q q⁻¹ m) ∧
      (Function.Surjective (heckeToTLGeneric hq hq2 m) ∧
        ∃ φ : TLFin K (q + q⁻¹) m ≃ₐ[K] Subalgebra.centralizer K
            (Algebra.adjoin K (sl2GensEnd q q⁻¹ m) : Set (Module.End K (TensorSpace K 2 m))),
          ∀ x, (φ (heckeToTLGeneric hq hq2 m x) : Module.End K (TensorSpace K 2 m))
            = rho 2 q hq m x) ∧
      (∃ Φ : (Π lam : Nat.Partition (m + 1), QOU.Mathlib.StandardYoungTableau (partitionShape lam) →
            mult 2 q hq hq2 m lam) ≃ₗ[K] TensorSpace K 2 m,
          ∀ (x : Hecke K q q⁻¹ m) f, rho 2 q hq m x (Φ f) = Φ (fun lam k =>
            ∑ l, SeminormalRep.seminormalRep q hq hq2 m (partitionShape_card_succ lam) x k l
              • f lam l)) ∧
      (∀ lam, mult 2 q hq hq2 m lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
      (∀ lam (x y : mult 2 q hq hq2 m lam), x ≠ 0 →
        ∃ u ∈ Algebra.adjoin K (sl2GensEnd q q⁻¹ m), u x = y ∧
          ∀ mu, mu ≠ lam → ∀ z ∈ mult 2 q hq hq2 m mu, u z = 0) ∧
      (∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
        ∃ v ∈ mult 2 q hq hq2 m lam, v ≠ 0 ∧ QuantumGLRing.raiseEnd q q⁻¹ (m + 1) 0 1 v = 0 ∧
          QuantumGLRing.cartanEnd (QuantumGLRing.kSl2 q⁻¹ q) v
            = q ^ ((partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1) • v) ∧
      (∀ lam, IsSimpleModule (Hecke K q q⁻¹ m)
        (HeckeSimpleModules.SeminormalModule q hq hq2 m lam)) ∧
      ∀ lam mu, lam ≠ mu → IsEmpty (HeckeSimpleModules.SeminormalModule q hq hq2 m lam
        ≃ₗ[Hecke K q q⁻¹ m] HeckeSimpleModules.SeminormalModule q hq hq2 m mu) :=
  ⟨fun _ _ _ hu => tensor_tower_split m hu,
    fun _ _ _ q hq hq2 => tensor_tower_decomposition q hq hq2 m⟩

end Field

end QOU.SchurWeyl.TensorTower
