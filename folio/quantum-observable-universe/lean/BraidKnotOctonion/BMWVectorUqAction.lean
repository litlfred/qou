import BraidKnotOctonion.BMWVectorUq
import BraidKnotOctonion.QuantumGroupAlgebra

/-!
# `U_q(so_N)` and `U_q(sp_N)` act on the tensor powers of `K^N` and commute with `Ř`

`soAct s n` and `spAct hN s n` are the actions on `(K^N)^{⊗n}` of the algebras `Uq` given by
generators and relations for the Cartan data `soDatum N`, every `N`, and `spDatum hN`, `N` even. The
generators act by the operators `genE`, `genF`, `genK` of `BMWMultiCoproduct` (`soAct_gen`,
`spAct_gen`), with the factor `shortFactor s b` for `e` in the case of `so(N)`, which is `s + s⁻¹`
for the short root and `1` for the others.

`so_commute_act` and `sp_commute_act`: `Ř` on two neighbouring factors commutes with the action of
every element of `U_q(𝔤)`.

## Base ring (§7c)

Any commutative ring and any unit `s`, `q = s²`.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid QOU.QuantumSerre

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

lemma multiCop_smul {V : Type u} [AddCommGroup V] [Module K V] (k k' x : Module.End K V) (c : K) :
    ∀ n : ℕ, multiCop n k k' (c • x) = c • multiCop n k k' x
  | 0 => (smul_zero c).symm
  | n + 1 => by
    have h {M : Type u} [AddCommGroup M] [Module K M] (x y : M) :
        c • x + c • y = c • (x + y) := (smul_add c x y).symm
    rw [multiCop_succ, multiCop_succ, multiCop_smul k k' x c n, TensorProduct.map_smul_left,
      TensorProduct.map_smul_right]
    exact h _ _

/-- The action of `U_q(so_N)` on `(K^N)^{⊗n}`. -/
noncomputable def soAct (N : ℕ) (s : Kˣ) (n : ℕ) :
    Uq K s (soDatum N) →ₐ[K] Module.End K (TPow K (Fin N → K) n) := Uq.act (so_isUq s) n

/-- The action of `U_q(sp_N)` on `(K^N)^{⊗n}`, `N` even. -/
noncomputable def spAct (hN : Even N) (s : Kˣ) (n : ℕ) :
    Uq K s (spDatum hN) →ₐ[K] Module.End K (TPow K (Fin N → K) n) := Uq.act (sp_isUq hN s) n

/-- The generators of `U_q(so_N)` act by `genE`, `genF`, `genK`. -/
theorem soAct_gen (s : Kˣ) (n : ℕ) (x : UqGen {x : Fin N × Fin N // SoSimple x.1 x.2}) :
    soAct N s n (Uq.gen x) = Uq.val (fun i => shortFactor s i.1.2 • genE s n i.1.1 i.1.2)
      (fun i => genF s n i.1.1 i.1.2) (fun i => genK s n i.1.1 i.1.2)
      (fun i => genK s⁻¹ n i.1.1 i.1.2) x := by
  rw [soAct, Uq.act, Uq.lift_gen]
  cases x with
  | e i => exact multiCop_smul _ _ _ _ n
  | _ => rfl

/-- The generators of `U_q(sp_N)` act by `genE`, `genF`, `genK`. -/
theorem spAct_gen (hN : Even N) (s : Kˣ) (n : ℕ)
    (x : UqGen {x : Fin N × Fin N // SpSimple x.1 x.2}) :
    spAct hN s n (Uq.gen x) = Uq.val (fun i => genE s n i.1.1 i.1.2)
      (fun i => genF s n i.1.1 i.1.2) (fun i => genK s n i.1.1 i.1.2)
      (fun i => genK s⁻¹ n i.1.1 i.1.2) x := by
  rw [spAct, Uq.act, Uq.lift_gen]
  cases x <;> rfl

/-- `K⁻¹` on every factor commutes with `Ř`. -/
lemma commute_genK_inv (q q' : K) (d : Fin N → Kˣ) (s : Kˣ) (a b : Fin N) {n : ℕ}
    (j : Fin (n + 1)) : Commute (strand (rMat q q' d) n j) (genK s⁻¹ (n + 2) a b) :=
  commute_tens j _ (commute_kOp _ _ _ _ _ _)

/-- **`so(N)`, every `N`: `Ř` commutes with the action of `U_q(so_N)`** on any number of
factors. -/
theorem so_commute_act (s : Kˣ) {n : ℕ} (j : Fin (n + 1)) (u : Uq K s (soDatum N)) :
    Commute (strand (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (soWeight s)) n j)
      (soAct N s (n + 2) u) := by
  refine Uq.commute_of_gen _ (fun x => ?_) u
  rw [soAct_gen]
  cases x with
  | e i => exact (so_commute_multiCop s i.2 j).2.1.smul_right _
  | f i => exact (so_commute_multiCop s i.2 j).1
  | k i => exact (so_commute_multiCop s i.2 j).2.2
  | k' i => exact commute_genK_inv _ _ _ _ _ _ j

/-- **`sp(N)`, `N` even: `Ř` commutes with the action of `U_q(sp_N)`** on any number of
factors. -/
theorem sp_commute_act (hN : Even N) (s : Kˣ) {n : ℕ} (j : Fin (n + 1))
    (u : Uq K s (spDatum hN)) :
    Commute (strand (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (spWeight s)) n j)
      (spAct hN s (n + 2) u) := by
  refine Uq.commute_of_gen _ (fun x => ?_) u
  rw [spAct_gen]
  cases x with
  | e i => exact (sp_commute_multiCop s hN i.2 j).2.1
  | f i => exact (sp_commute_multiCop s hN i.2 j).1
  | k i => exact (sp_commute_multiCop s hN i.2 j).2.2
  | k' i => exact commute_genK_inv _ _ _ _ _ _ j

end QOU.KohnoBCD.BMWTensor
