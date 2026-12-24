import BraidKnotOctonion.MilnorIndeterminacyGate
import BraidKnotOctonion.MilnorSignRepObstruction

/-!
# Backing for `prop:alpha-cluster-activation-gate`

Bundles the four parts:

1. a unit pairwise linking gives `Δ = 1`, and `ℤ/Δℤ` is a subsingleton;
2. `Δ = 0` iff all three pairwise linkings vanish, and then `ℤ/Δℤ = ℤ`;
3. over a commutative ring with no `2`-torsion, every `Σ₃`-equivariant linear map from the sign
   line to the permutation module `R³`, and every one from `R³` to the sign line, is zero;
4. `m · 0 · q = 0` (the `Vol = 0` annihilation).

Milnor's theorem that `μ̄` is well defined modulo `Δ` is cited, as in the narrative proof; what is
formalised is where the residue lives.
-/

namespace QOU.MassTheory.Backing.AlphaClusterActivationGate

open QOU.Mass.MilnorIndeterminacyGate QOU.Mass.MilnorSignRepObstruction

variable {R : Type*} [CommRing R]

/-- The standard basis vector of the pair-vector module. -/
def basisVec (k : Fin 3) : Fin 3 → R := fun i => if i = k then 1 else 0

/-- Part (3), second direction: an equivariant map from `R³` into the sign line is zero. -/
theorem equivariant_to_sign_eq_zero (h2 : ∀ x : R, x + x = 0 → x = 0)
    (f : (Fin 3 → R) →ₗ[R] R)
    (hf : ∀ (g : Equiv.Perm (Fin 3)) (w : Fin 3 → R), f (pairAct g w) = signR g * f w) :
    f = 0 := by
  have key : ∀ a b k : Fin 3, a ≠ b → k ≠ a → k ≠ b → f (basisVec k) = 0 := by
    intro a b k hab hka hkb
    have hfix : pairAct (Equiv.swap a b) (basisVec k) = (basisVec k : Fin 3 → R) := by
      funext i
      simp only [pairAct, basisVec, Equiv.swap_inv]
      by_cases hi : i = k
      · subst hi; simp [Equiv.swap_apply_of_ne_of_ne hka hkb]
      · have : Equiv.swap a b i ≠ k := by
          intro h'
          apply hi
          have := congrArg (Equiv.swap a b) h'
          rwa [Equiv.swap_apply_self, Equiv.swap_apply_of_ne_of_ne hka hkb] at this
        simp [hi, this]
    have h := hf (Equiv.swap a b) (basisVec k)
    rw [hfix, signR_swap hab] at h
    exact h2 _ (by linear_combination h)
  have hb : ∀ k : Fin 3, f (basisVec k) = 0 := by
    intro k
    fin_cases k
    · exact key 1 2 0 (by decide) (by decide) (by decide)
    · exact key 0 2 1 (by decide) (by decide) (by decide)
    · exact key 0 1 2 (by decide) (by decide) (by decide)
  refine LinearMap.ext fun w => ?_
  have hw : w = ∑ k : Fin 3, w k • (basisVec k : Fin 3 → R) := by
    funext i
    simp [basisVec, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  rw [hw, map_sum]
  simp [map_smul, hb]

/-- **`prop:alpha-cluster-activation-gate`, parts (1)–(4).** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/alpha-cluster-activation-gate.md
theorem alpha_cluster_activation_gate :
    -- (1) Hopf-spectator gate closed
    (∀ l12 l13 l23 : ℤ, (l12.natAbs = 1 ∨ l13.natAbs = 1 ∨ l23.natAbs = 1) →
      indeterminacy l12 l13 l23 = 1 ∧ Subsingleton (ZMod (indeterminacy l12 l13 l23))) ∧
    -- (2) Brunnian gate open
    (∀ l12 l13 l23 : ℤ, (indeterminacy l12 l13 l23 = 0 ↔ l12 = 0 ∧ l13 = 0 ∧ l23 = 0) ∧
      (l12 = 0 → l13 = 0 → l23 = 0 → ZMod (indeterminacy l12 l13 l23) = ℤ)) ∧
    -- (3) sign-representation obstruction, both directions
    (∀ (S : Type) [CommRing S], (∀ x : S, x + x = 0 → x = 0) →
      (∀ T : S →ₗ[S] (Fin 3 → S),
        (∀ (g : Equiv.Perm (Fin 3)) (x : S), T (signR g * x) = pairAct g (T x)) → T = 0) ∧
      (∀ f : (Fin 3 → S) →ₗ[S] S,
        (∀ (g : Equiv.Perm (Fin 3)) (w : Fin 3 → S), f (pairAct g w) = signR g * f w) →
          f = 0)) ∧
    -- (4) Vol = 0 annihilation
    (∀ (S : Type) [CommRing S] (m q : S), m * 0 * q = 0) :=
  ⟨fun _ _ _ h => ⟨indeterminacy_eq_one_of_unit_pair h, gate_kills_hopf_spectator h⟩,
   fun _ _ _ => ⟨gate_open_iff_brunnian, residue_eq_int_of_zero_linkings⟩,
   fun _ _ h2 => ⟨fun T hT => equivariant_linearMap_eq_zero h2 T hT,
     fun f hf => equivariant_to_sign_eq_zero h2 f hf⟩,
   fun _ _ m q => by ring⟩

end QOU.MassTheory.Backing.AlphaClusterActivationGate
