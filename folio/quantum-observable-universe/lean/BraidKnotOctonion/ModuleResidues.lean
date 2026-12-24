import BraidKnotOctonion.GhostArrays
import BraidKnotOctonion.GhostCasimir
import BraidKnotOctonion.PowerCommute
import BraidKnotOctonion.ClusterAssembly

/-!
# The Casimir residues of an `𝔰𝔩₂`-module, and the braiding of a quantum module

* `modRes`: the Casimir tensor `½ h ⊗ h + e ⊗ f + f ⊗ e` of a weight module of `𝔰𝔩₂` on `R^D`, at the points `x, y` of
  `(R^D)^{⊗(m+1)}`. It satisfies the four-term relations and is permuted by the permutations of the points;
* `endOf_blockSum`: the residue of two clusters of strands is the Casimir tensor of `M = (R³)^{⊗(k+1)}`;
* `braidR`: the braiding `P_j R_{j,j+1}` of a weight module of `U_q(𝔰𝔩₂)`; `braidR_pt`: maps of modules at the points
  intertwine the braidings;
* `isUnit_qfactOf`: the quantum factorials are units if every `q^n − 1` is.

Base ring: any commutative ring, with `2` invertible for the Casimir tensor.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.CasimirSites QOU.SchurWeyl.SymPowerModel QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QuantumWeight QOU.SchurWeyl.WeightCorner

variable {R : Type*} [CommRing R] {D m k : ℕ}

section Casimir

variable [Invertible (2 : R)]

section Module

variable (ρ : QWt (1 : Rˣ) a1 (fun _ => 1) (Module.End R (Tensor R D 1)))

/-- The Casimir tensor at the points `x, y`. -/
noncomputable def modRes (m : ℕ) (x y : Fin (m + 1)) : MatW R D (m + 1) :=
  (endOf R D (m + 1)).symm (casR (ρ.E 0) (ρ.F 0) (cartan ρ) (m + 1) x y)

theorem modRes_fourT : FourT (modRes ρ m) := by
  have h := casR_fourT (R := R) (n := m + 1) (isSl2 ρ)
  exact ⟨fun x y => congrArg _ (h.symm x y),
    fun x y z w h1 h2 h3 h4 => (h.disj x y z w h1 h2 h3 h4).map (endOf R D (m + 1)).symm,
    fun x y w h1 h2 h3 => by
      have := (h.tri x y w h1 h2 h3).map (endOf R D (m + 1)).symm
      rwa [map_add] at this⟩

theorem modRes_equivariant : Equivariant (permRepN : Equiv.Perm (Fin (m + 1)) →* MatW R D (m + 1)) (modRes ρ m) where
  comm π x y := (endOf R D (m + 1)).injective (by
    rw [map_mul, map_mul, modRes, modRes, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
    exact (casR_equivariant _ _ _).comm π x y)

end Module

/-- The residue of two clusters is the Casimir tensor of the two modules `M`. -/
theorem endOf_blockSum {a b : Fin (m + 1)} (hab : a ≠ b) :
    endOf R 3 (len m k + 1) (blockSum (pairRes 2 m k (⅟2 : R)) a b) =
      pairHom (blockSites m k a) (blockSites m k b) ((isSplit_blockSites m k).disj hab)
        (casT R (tot (k + 1) 0 1) (tot (k + 1) 1 0) (tot (k + 1) 0 1 * tot (k + 1) 1 0 - tot (k + 1) 1 0 * tot (k + 1) 0 1)) := by
  rw [totS_ef, ← totS_mv, ← totS_mv, ← sum_casR, blockSum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hne : blockSites m k a i ≠ blockSites m k b j := (isSplit_blockSites m k).disj hab i j
  rw [← sRes_eq_casR hne, ← endOf_ghostRes, ← strands_pairRes]
  refine congrArg _ ?_
  change _ = pairRes 2 m k (⅟2 : R) (finProdFinEquiv.symm (finProdFinEquiv (a, i))) (finProdFinEquiv.symm (finProdFinEquiv (b, j)))
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]

end Casimir

theorem comp_square {A B : Type*} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] {L L' : A →ₗ[R] B}
    {G P : Module.End R A} {G' P' : Module.End R B} (h : L ∘ₗ G = G' ∘ₗ L) (h' : P' ∘ₗ L = L' ∘ₗ P) :
    (P' * G') ∘ₗ L = L' ∘ₗ (P * G) := by
  change P' ∘ₗ (G' ∘ₗ L) = (L' ∘ₗ P) ∘ₗ G
  rw [← h, ← h']; rfl

/-! ### The quantum side -/

/-- If `q^n - 1` is a unit for every `n > 0`, the quantum factorials are units. -/
theorem isUnit_qfactOf {q qi : R} (h : q * qi = 1) (hq : ∀ n, 0 < n → IsUnit (q ^ n - 1)) (n : ℕ) : IsUnit (qfactOf q qi n) := by
  induction n with
  | zero => simp [qfactOf]
  | succ n ih =>
    rw [qfactOf_succ]
    refine ih.mul (isUnit_of_mul_isUnit_left (y := (q - qi) * q ^ (n + 1)) ?_)
    have e : qintOf q qi (n + 1) * ((q - qi) * q ^ (n + 1)) = q ^ (2 * (n + 1)) - 1 := by
      have h1 : qi ^ (n + 1) * q ^ (n + 1) = 1 := by rw [← mul_pow, mul_comm, h, one_pow]
      rw [← mul_assoc, qintOf_mul_sub, sub_mul, h1, ← pow_add, two_mul]
    rw [e]; exact hq _ (by omega)

theorem isUnit_sub_inv {q qi : R} (h : q * qi = 1) (hq : ∀ n, 0 < n → IsUnit (q ^ n - 1)) : IsUnit (q - qi) := by
  refine isUnit_of_mul_isUnit_left (y := q) ?_
  have e : (q - qi) * q = q ^ 2 - 1 := by linear_combination -h
  rw [e]; exact hq 2 two_pos

variable {s si : R} {hsi : s * si = 1}

/-- The R-matrix of the clusters `a ≠ b`. -/
noncomputable def clusterR (hsi : s * si = 1) (N : ℕ) {a b : Fin (m + 1)} (hab : a ≠ b) :
    Module.End R (Tensor R 3 (len m k + 1)) :=
  pairHom (blockSites m k a) (blockSites m k b) ((isSplit_blockSites m k).disj hab)
    (rmat (powWt (ghostWt hsi) k) (powWt (ghostWt hsi) k) N)

/-- **The braiding `P_j R_{j,j+1}` of a `U_q(𝔰𝔩₂)`-module `τ` on `V^{⊗(m+1)}`.** -/
noncomputable def braidR (τ : WtRep hsi (Module.End R (Tensor R D 1))) (N : ℕ) (j : Fin m) :
    Module.End R (Tensor R D (m + 1)) :=
  permE R D (adjSwap j) * pairHom (one j.castSucc) (one j.succ) (disj_one (castSucc_ne_succ j)) (rmat τ τ N)

theorem braidR_eq_of_le {τ : WtRep hsi (Module.End R (Tensor R D 1))} {N N' : ℕ}
    (h : τ.Nil N) (hN : N ≤ N') (j : Fin m) : braidR τ N' j = braidR τ N j := by
  rw [braidR, braidR, rmat_eq_of_le _ _ hN (Or.inl h.1)]

/-- The pieces of the quantum module in `M`: they are maps of `U_q(𝔰𝔩₂)`-modules, so they intertwine the braidings. -/
theorem braidR_pt {τ : WtRep hsi (Module.End R (Tensor R D 1))} (N : ℕ) (j : Fin m)
    (I : Fin (m + 1) → (Tensor R 3 (k + 1) →ₗ[R] Tensor R D 1))
    (hI : ∀ a, IsWtHom (powWt (ghostWt hsi) k) τ (I a)) :
    braidR τ N j ∘ₗ pt (blockSites m k) one I = pt (blockSites m k) one (fun a => I (adjSwap j a)) ∘ₗ
      ((permE R 3 (outerPerm (k := k) (adjSwap j)) : Module.End R (Tensor R 3 (len m k + 1))) *
        clusterR hsi N (castSucc_ne_succ j)) := by
  refine comp_square (pt_pairR (isSplit_blockSites m k) (isSplit_one _) I _ _ hI N) ?_
  refine (permE_pt (adjSwap j) (g' := adjSwap j) (fun a s => ?_) (fun a s => rfl) I).trans
    (by rw [adjSwap, Equiv.symm_swap]; rfl)
  change finProdFinEquiv (Equiv.prodCongr (adjSwap j) (Equiv.refl _) (finProdFinEquiv.symm (finProdFinEquiv (a, s)))) = _
  rw [Equiv.symm_apply_apply]; rfl

end KZHolonomy.Cabling
