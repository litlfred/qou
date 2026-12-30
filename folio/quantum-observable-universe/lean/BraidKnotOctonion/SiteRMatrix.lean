import BraidKnotOctonion.GhostStrands
import BraidKnotOctonion.QuantumSl2WeightBraidAction
import HeckeTemperleyLieb.CableBraidBlocks

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cabled crossing is the R-matrix of the tensor power

Let `V = R^d` be a weight module of `U_q(sl₂)`, `q = s²`. The braid group acts on `V^{⊗n}` by `σ_j ↦ P_j R_{j,j+1}`,
with `P_j` the flip of the factors `j, j+1`. The braid `cableC a m l` carries a block of `m + 1` strands past a block
of `l + 1` strands.

* `powWt ρ n`: the weight module `V^{⊗(n+1)}`, by the coproduct;
* `blockR ρ ι ι'`: the R-matrix of `V^{⊗(m+1)}` and `V^{⊗(l+1)}`, acting on the factors `ι` and `ι'` of `V^{⊗n}`;
* `blockR_left`, `blockR_right`: the hexagons, one factor at a time;
* **`map_cableC`**: `cableC a m l` acts as the permutation of the two blocks times `blockR`. So cabling a strand is
  the same as tensoring the module, for the braiding and not only for its trace.

Both hexagons are used once each, in an induction on the length of a block. No determinant, no dimension.

Base ring: any commutative ring with `s` a unit, and `[2k]!` a unit for a bound `k` of the nilpotency of `E, F`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VIII.2, XIV.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SiteRMatrix

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands
  QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid
  QOU.HeckeTemperleyLieb.BraidedStrandAction
open scoped TensorProduct

variable {R : Type*} [CommRing R] {d n k l r : ℕ}

/-! ### Operators at disjoint sites -/

section Sites

/-- Two sets of sites with no common site. -/
def Disj (ι : Fin k ↪ Fin n) (ι' : Fin l ↪ Fin n) : Prop := ∀ s t, ι s ≠ ι' t

theorem repl_repl_comm {ι : Fin k ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') (c : Fin n → Fin d)
    (b : Fin k → Fin d) (b' : Fin l → Fin d) : repl ι' (repl ι c b) b' = repl ι (repl ι' c b') b := by
  funext x
  by_cases h1 : ∃ s, ι s = x
  · obtain ⟨s, rfl⟩ := h1
    rw [repl_site, repl_off ι' _ _ fun t => (h s t).symm, repl_site]
  · have h1' : ∀ s, ι s ≠ x := fun s e => h1 ⟨s, e⟩
    rw [repl_off ι _ _ h1']
    by_cases h2 : ∃ t, ι' t = x
    · obtain ⟨t, rfl⟩ := h2; rw [repl_site, repl_site]
    · have h2' : ∀ s, ι' s ≠ x := fun s e => h2 ⟨s, e⟩
      rw [repl_off ι' _ _ h2', repl_off ι' _ _ h2', repl_off ι _ _ h1']

theorem repl_comp_disj {ι : Fin k ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') (c : Fin n → Fin d)
    (b : Fin k → Fin d) : repl ι c b ∘ ι' = c ∘ ι' :=
  funext fun t => repl_off ι c b fun s => h s t

theorem end_apply_sum (Z : Module.End R (Tensor R d k)) (f : Tensor R d k) (w : Fin k → Fin d) :
    Z f w = ∑ b, f b * Z (Pi.single b 1) w := by
  conv_lhs => rw [show f = ∑ b, f b • (Pi.single b 1 : Tensor R d k) from funext fun c => by
    rw [Finset.sum_apply, Finset.sum_eq_single c (fun b _ hb => by
      rw [Pi.smul_apply, Pi.single_eq_of_ne hb.symm, smul_zero]) fun h => absurd (Finset.mem_univ _) h,
      Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]]
  rw [map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun b _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul]

/-- A linear functional of a function of two words, taken in either order. -/
theorem swap_eval (X : Module.End R (Tensor R d k)) (Y : Module.End R (Tensor R d l))
    (g : (Fin k → Fin d) → (Fin l → Fin d) → R) (u : Fin k → Fin d) (v : Fin l → Fin d) :
    X (fun b => Y (fun b' => g b b') v) u = Y (fun b' => X (fun b => g b b') u) v := by
  rw [end_apply_sum X, end_apply_sum Y]
  simp only [end_apply_sum Y (fun b' => g _ b'), end_apply_sum X (fun b => g b _), Finset.sum_mul]
  exact Finset.sum_comm.trans (Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_right_comm _ _ _)

/-- **Operators at disjoint sites commute.** -/
theorem siteEnd_commute {ι : Fin k ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') (X : Module.End R (Tensor R d k))
    (Y : Module.End R (Tensor R d l)) : Commute (siteEnd ι X) (siteEnd ι' Y) :=
  LinearMap.ext fun f => funext fun c => by
    have h' : Disj ι' ι := fun s t => (h t s).symm
    change X (fun b => Y (fun b' => f (repl ι' (repl ι c b) b')) (repl ι c b ∘ ι')) (c ∘ ι) =
      Y (fun b' => X (fun b => f (repl ι (repl ι' c b') b)) (repl ι' c b' ∘ ι)) (c ∘ ι')
    simp only [repl_comp_disj h, repl_comp_disj h', repl_repl_comm h]
    exact swap_eval X Y (fun b b' => f (repl ι (repl ι' c b') b)) _ _

theorem repl_trans (ι₀ : Fin r ↪ Fin k) (ι : Fin k ↪ Fin n) (c : Fin n → Fin d) (b : Fin r → Fin d) :
    repl ι c (repl ι₀ (c ∘ ι) b) = repl (ι₀.trans ι) c b := by
  refine (repl_eq_iff ι).2 ⟨fun x hx => (repl_off (ι₀.trans ι) c b fun s => hx (ι₀ s)).symm, funext fun s => ?_⟩
  by_cases hs : ∃ t, ι₀ t = s
  · obtain ⟨t, rfl⟩ := hs
    rw [repl_site]; exact (repl_site (ι₀.trans ι) c b t).symm
  · rw [repl_off ι₀ _ _ fun t e => hs ⟨t, e⟩]
    exact (repl_off (ι₀.trans ι) c b fun t e => hs ⟨t, ι.injective e⟩).symm

/-- Sites of sites. -/
theorem siteEnd_siteEnd (ι₀ : Fin r ↪ Fin k) (ι : Fin k ↪ Fin n) (X : Module.End R (Tensor R d r)) :
    siteEnd ι (siteEnd ι₀ X) = siteEnd (ι₀.trans ι) X :=
  LinearMap.ext fun f => funext fun c => by
    change X (fun b => f (repl ι c (repl ι₀ (c ∘ ι) b))) _ = X (fun b => f (repl (ι₀.trans ι) c b)) _
    simp only [repl_trans]; rfl

/-- A permutation of the factors moves the sites. -/
theorem permE_mul_siteEnd (π : Equiv.Perm (Fin n)) (ι : Fin k ↪ Fin n) (X : Module.End R (Tensor R d k)) :
    permE R d π * siteEnd ι X = siteEnd (ι.trans π.toEmbedding) X * permE R d π :=
  LinearMap.ext fun f => funext fun c => by
    change X (fun b => f (repl ι (c ∘ π) b)) ((c ∘ π) ∘ ι) = X (fun b => f (repl (ι.trans π.toEmbedding) c b ∘ π)) _
    refine congrArg (fun v => X v _) (funext fun b => congrArg f ?_)
    refine (repl_eq_iff ι).2 ⟨fun x hx => ?_, funext fun s => (repl_site (ι.trans π.toEmbedding) c b s).symm⟩
    exact (repl_off (ι.trans π.toEmbedding) c b fun s e => hx s (π.injective e)).symm

/-- `X ⊗ Y ↦ X` at the sites `ι` times `Y` at the sites `ι'`. -/
noncomputable def pairHom (ι : Fin k ↪ Fin n) (ι' : Fin l ↪ Fin n) (h : Disj ι ι') :
    Module.End R (Tensor R d k) ⊗[R] Module.End R (Tensor R d l) →ₐ[R] Module.End R (Tensor R d n) :=
  Algebra.TensorProduct.lift (siteEnd ι) (siteEnd ι') (siteEnd_commute h)

theorem pairHom_tmul (ι : Fin k ↪ Fin n) (ι' : Fin l ↪ Fin n) (h : Disj ι ι') (X : Module.End R (Tensor R d k))
    (Y : Module.End R (Tensor R d l)) : pairHom ι ι' h (X ⊗ₜ Y) = siteEnd ι X * siteEnd ι' Y :=
  Algebra.TensorProduct.lift_tmul _ _ _ _ _

theorem Disj.perm {ι : Fin k ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') (π : Equiv.Perm (Fin n)) :
    Disj (ι.trans π.toEmbedding) (ι'.trans π.toEmbedding) := fun s t e => h s t (π.injective e)

theorem permE_mul_pairHom (π : Equiv.Perm (Fin n)) (ι : Fin k ↪ Fin n) (ι' : Fin l ↪ Fin n) (h : Disj ι ι')
    (Z : Module.End R (Tensor R d k) ⊗[R] Module.End R (Tensor R d l)) :
    permE R d π * pairHom ι ι' h Z = pairHom _ _ (h.perm π) Z * permE R d π := by
  induction Z using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, mul_zero, zero_mul]
  | tmul X Y => rw [pairHom_tmul, pairHom_tmul, ← mul_assoc, permE_mul_siteEnd, mul_assoc, permE_mul_siteEnd, mul_assoc]
  | add x y hx hy => rw [map_add, map_add, mul_add, add_mul, hx, hy]

end Sites

/-! ### The hexagons in any algebra -/

section Abstract

variable {s si : R} {hsi : s * si = 1} {A B C A' D : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  [Ring C] [Algebra R C] [Ring A'] [Algebra R A'] [Ring D] [Algebra R D]

theorem map_rmat_left (ρ : WtRep hsi A) (σ : WtRep hsi B) (τ : WtRep hsi C) {N : ℕ} (hF : τ.F ^ (N + 1) = 0)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * N))) (p : A ⊗[R] B →ₐ[R] A') (Φ : A' ⊗[R] C →ₐ[R] D)
    (f : A ⊗[R] C →ₐ[R] D) (g : B ⊗[R] C →ₐ[R] D) (hf : ∀ a c, Φ (p (a ⊗ₜ 1) ⊗ₜ c) = f (a ⊗ₜ c))
    (hg : ∀ b c, Φ (p (1 ⊗ₜ b) ⊗ₜ c) = g (b ⊗ₜ c)) :
    Φ (rmat ((ρ.tensor σ).map p) τ N) = f (rmat ρ τ N) * g (rmat σ τ N) := by
  have e1 : rmat ((ρ.tensor σ).map p) τ N = Algebra.TensorProduct.map p (AlgHom.id R C) (rmat (ρ.tensor σ) τ N) :=
    (rmat_map p (AlgHom.id R C) (ρ.tensor σ) τ N).symm
  have e2 : (Φ.comp (Algebra.TensorProduct.map p (AlgHom.id R C))).comp l13 = f := Algebra.TensorProduct.ext' hf
  have e3 : (Φ.comp (Algebra.TensorProduct.map p (AlgHom.id R C))).comp l23 = g := Algebra.TensorProduct.ext' hg
  rw [e1, hexagon_left ρ σ τ hF hfact, map_mul, map_mul]
  exact congrArg₂ (· * ·) (DFunLike.congr_fun e2 _) (DFunLike.congr_fun e3 _)

theorem map_rmat_right (ρ : WtRep hsi A) (σ : WtRep hsi B) (τ : WtRep hsi C) {N : ℕ} (hE : ρ.E ^ (N + 1) = 0)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * N))) (p : B ⊗[R] C →ₐ[R] A') (Φ : A ⊗[R] A' →ₐ[R] D)
    (f : A ⊗[R] C →ₐ[R] D) (g : A ⊗[R] B →ₐ[R] D) (hf : ∀ a c, Φ (a ⊗ₜ p (1 ⊗ₜ c)) = f (a ⊗ₜ c))
    (hg : ∀ a b, Φ (a ⊗ₜ p (b ⊗ₜ 1)) = g (a ⊗ₜ b)) :
    Φ (rmat ρ ((σ.tensor τ).map p) N) = f (rmat ρ τ N) * g (rmat ρ σ N) := by
  have e1 : rmat ρ ((σ.tensor τ).map p) N = Algebra.TensorProduct.map (AlgHom.id R A) p (rmat ρ (σ.tensor τ) N) :=
    (rmat_map (AlgHom.id R A) p ρ (σ.tensor τ) N).symm
  set Ψ : (A ⊗[R] B) ⊗[R] C →ₐ[R] D :=
    (Φ.comp (Algebra.TensorProduct.map (AlgHom.id R A) p)).comp (asc R A B C).toAlgHom with hΨ
  have e2 : Ψ.comp l13 = f := Algebra.TensorProduct.ext' hf
  have e3 : Ψ.comp l12 = g := Algebra.TensorProduct.ext' hg
  have e4 : ∀ z, Φ (Algebra.TensorProduct.map (AlgHom.id R A) p z) = Ψ ((asc R A B C).symm z) := fun z =>
    congrArg (fun z => Φ (Algebra.TensorProduct.map (AlgHom.id R A) p z)) ((asc R A B C).apply_symm_apply z).symm
  rw [e1, e4, hexagon_right ρ σ τ hE hfact, map_mul]
  exact congrArg₂ (· * ·) (DFunLike.congr_fun e2 _) (DFunLike.congr_fun e3 _)

end Abstract

/-! ### The tensor powers of a weight module, and their R-matrices -/

section Power

variable {s si : R} {hsi : s * si = 1}

/-- The one-element set of sites `{x}`. -/
def one (x : Fin n) : Fin 1 ↪ Fin n := ⟨fun _ => x, fun _ _ _ => Subsingleton.elim _ _⟩

theorem disj_last (k : ℕ) : Disj (Fin.castSuccEmb : Fin k ↪ Fin (k + 1)) (one (Fin.last k)) := fun x _ =>
  (Fin.castSucc_lt_last x).ne

/-- **The weight module `V^{⊗(n+1)}`.** -/
noncomputable def powWt (ρ : WtRep hsi (Module.End R (Tensor R d 1))) : ∀ n : ℕ, WtRep hsi (Module.End R (Tensor R d (n + 1)))
  | 0 => ρ
  | n + 1 => ((powWt ρ n).tensor ρ).map (pairHom Fin.castSuccEmb (one (Fin.last (n + 1))) (disj_last _))

variable (ρ : WtRep hsi (Module.End R (Tensor R d 1))) (N : ℕ)

/-- The R-matrix of `V^{⊗(k+1)}` and `V^{⊗(l+1)}`, at the sites `ι` and `ι'`. -/
noncomputable def blockR (ι : Fin (k + 1) ↪ Fin n) (ι' : Fin (l + 1) ↪ Fin n) (h : Disj ι ι') :
    Module.End R (Tensor R d n) := pairHom ι ι' h (rmat (powWt ρ k) (powWt ρ l) N)

theorem permE_mul_blockR (π : Equiv.Perm (Fin n)) (ι : Fin (k + 1) ↪ Fin n) (ι' : Fin (l + 1) ↪ Fin n) (h : Disj ι ι') :
    permE R d π * blockR ρ N ι ι' h = blockR ρ N _ _ (h.perm π) * permE R d π := permE_mul_pairHom π ι ι' h _

theorem Disj.left {ι : Fin (k + 1) ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') : Disj (Fin.castSuccEmb.trans ι) ι' :=
  fun _ t => h _ t

theorem Disj.lastLeft {ι : Fin (k + 1) ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') :
    Disj ((one (Fin.last k)).trans ι) ι' := fun _ t => h _ t

theorem Disj.symm {ι : Fin k ↪ Fin n} {ι' : Fin l ↪ Fin n} (h : Disj ι ι') : Disj ι' ι := fun s t => (h t s).symm

/-- **First hexagon**, one factor at a time. -/
theorem blockR_left (hF : (powWt ρ l).F ^ (N + 1) = 0) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * N)))
    (ι : Fin (k + 2) ↪ Fin n) (ι' : Fin (l + 1) ↪ Fin n) (h : Disj ι ι') :
    blockR ρ N ι ι' h = blockR ρ N _ ι' h.left * blockR (k := 0) ρ N _ ι' h.lastLeft :=
  map_rmat_left (powWt ρ k) ρ (powWt ρ l) hF hfact _ (pairHom ι ι' h) (pairHom _ ι' h.left) (pairHom _ ι' h.lastLeft)
    (fun X Y => by rw [pairHom_tmul, pairHom_tmul, pairHom_tmul, map_one, mul_one, siteEnd_siteEnd])
    fun X Y => by rw [pairHom_tmul, pairHom_tmul, pairHom_tmul, map_one, one_mul, siteEnd_siteEnd]

/-- **Second hexagon**, one factor at a time. -/
theorem blockR_right (hE : (powWt ρ k).E ^ (N + 1) = 0) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * N)))
    (ι : Fin (k + 1) ↪ Fin n) (ι' : Fin (l + 2) ↪ Fin n) (h : Disj ι ι') :
    blockR ρ N ι ι' h = blockR (l := 0) ρ N ι _ h.symm.lastLeft.symm * blockR ρ N ι _ h.symm.left.symm :=
  map_rmat_right (powWt ρ k) (powWt ρ l) ρ hE hfact _ (pairHom ι ι' h) (pairHom ι _ h.symm.lastLeft.symm)
    (pairHom ι _ h.symm.left.symm)
    (fun X Y => by rw [pairHom_tmul, pairHom_tmul, pairHom_tmul, map_one, one_mul, siteEnd_siteEnd])
    fun X Y => by rw [pairHom_tmul, pairHom_tmul, pairHom_tmul, map_one, mul_one, siteEnd_siteEnd]

/-! ### The crossing of two blocks -/

/-- The block of `k + 1` sites that starts at `a`. -/
def blk (n a k : ℕ) (h : a + k < n) : Fin (k + 1) ↪ Fin n :=
  ⟨fun x => ⟨a + x, by omega⟩, fun x y e => Fin.ext (by have := congrArg Fin.val e; simp only at this; omega)⟩

theorem blockR_congr {ι ι₂ : Fin (k + 1) ↪ Fin n} {ι' ι₂' : Fin (l + 1) ↪ Fin n} (h : Disj ι ι') (h₂ : Disj ι₂ ι₂')
    (e : ∀ x, (ι x : ℕ) = ι₂ x) (e' : ∀ x, (ι' x : ℕ) = ι₂' x) : blockR ρ N ι ι' h = blockR ρ N ι₂ ι₂' h₂ := by
  obtain rfl : ι = ι₂ := Function.Embedding.ext fun x => Fin.ext (e x)
  obtain rfl : ι' = ι₂' := Function.Embedding.ext fun x => Fin.ext (e' x)
  rfl

theorem disj_blk {n a b k l : ℕ} (h : a + k < n) (h' : b + l < n) (hab : a + k < b) : Disj (blk n a k h) (blk n b l h') :=
  fun s t e => by have := congrArg Fin.val e; simp only [blk, Function.Embedding.coeFn_mk] at this; omega

/-- `R` with a permutation moved to the left. -/
theorem blockR_mul_permE (π : Equiv.Perm (Fin n)) {ι ι₂ : Fin (k + 1) ↪ Fin n} {ι' ι₂' : Fin (l + 1) ↪ Fin n}
    (h : Disj ι ι') (h₂ : Disj ι₂ ι₂') (e : ∀ x, ((π⁻¹ (ι x) : Fin n) : ℕ) = ι₂ x)
    (e' : ∀ x, ((π⁻¹ (ι' x) : Fin n) : ℕ) = ι₂' x) :
    blockR ρ N ι ι' h * permE R d π = permE R d π * blockR ρ N ι₂ ι₂' h₂ := by
  rw [permE_mul_blockR]
  refine congrArg (· * _) (blockR_congr ρ N _ _ (fun x => ?_) fun x => ?_)
  · change _ = ((π (ι₂ x) : Fin n) : ℕ)
    rw [← Fin.ext (e x), Equiv.Perm.inv_def, Equiv.apply_symm_apply]
  · change _ = ((π (ι₂' x) : Fin n) : ℕ)
    rw [← Fin.ext (e' x), Equiv.Perm.inv_def, Equiv.apply_symm_apply]

variable {L : ℕ}

/-- The braid group acts by `σ_j ↦ P_j R_{j,j+1}`. -/
def IsRAction (θ : BraidGroup L →* Module.End R (Tensor R d (L + 1))) : Prop := ∀ j (h : j < L),
  θ (gen L j) = permE R d (braidPerm L (gen L j)) *
    blockR (k := 0) (l := 0) ρ N (blk (L + 1) j 0 (by omega)) (blk (L + 1) (j + 1) 0 (by omega)) (disj_blk _ _ (by omega))

theorem permE_mul (π τ : Equiv.Perm (Fin n)) : permE R d (π * τ) = permE R d π * permE R d τ := rfl

variable (hN : ∀ r ≤ L, (powWt ρ r).Nil N) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * N)))
  {θ : BraidGroup L →* Module.End R (Tensor R d (L + 1))} (hθ : IsRAction ρ N θ)

include hN hfact hθ in
theorem map_cableH (a : ℕ) : ∀ l (h : a + l < L), θ (cableH L a l) = permE R d (braidPerm L (cableH L a l)) *
    blockR (k := 0) ρ N (blk (L + 1) a 0 (by omega)) (blk (L + 1) (a + 1) l (by omega)) (disj_blk _ _ (by omega))
  | 0, h => hθ a h
  | l + 1, h => by
    rw [cableH, map_mul, map_mul, permE_mul, hθ _ (by omega), map_cableH a l (by omega), mul_assoc, mul_assoc]
    refine congrArg (_ * ·) ?_
    rw [← mul_assoc, blockR_mul_permE ρ N (braidPerm L (cableH L a l)) (ι₂ := blk (L + 1) a 0 (by omega))
      (ι₂' := blk (L + 1) (a + l + 2) 0 (by omega)) _ (disj_blk _ _ (by omega)) ?_ ?_, mul_assoc,
      blockR_right ρ N (hN 0 (by omega)).1 hfact]
    · refine congrArg (_ * ·) (congrArg₂ (· * ·) (blockR_congr ρ N _ _ (fun x => rfl) fun x => ?_)
        (blockR_congr ρ N _ _ (fun x => rfl) fun x => rfl))
      change a + l + 2 + (x : ℕ) = a + 1 + (l + 1)
      omega
    · intro x
      rw [inv_braidPerm_cableH a l (by omega)]
      simp only [blk, Function.Embedding.coeFn_mk]
      split_ifs <;> omega
    · intro x
      rw [inv_braidPerm_cableH a l (by omega)]
      simp only [blk, Function.Embedding.coeFn_mk]
      split_ifs <;> omega

include hN hfact hθ in
/-- **The crossing of two blocks is the flip of the blocks times the R-matrix of the tensor powers.** -/
theorem map_cableC (a l : ℕ) : ∀ k (h : a + k + l < L), θ (cableC L a k l) = permE R d (braidPerm L (cableC L a k l)) *
    blockR ρ N (blk (L + 1) a k (by omega)) (blk (L + 1) (a + k + 1) l (by omega)) (disj_blk _ _ (by omega))
  | 0, h => map_cableH ρ N hN hfact hθ a l (by omega)
  | k + 1, h => by
    rw [cableC, map_mul, map_mul, permE_mul, map_cableC a l k (by omega),
      map_cableH ρ N hN hfact hθ (a + k + 1) l (by omega), mul_assoc, mul_assoc]
    refine congrArg (_ * ·) ?_
    rw [← mul_assoc, blockR_mul_permE ρ N (braidPerm L (cableH L (a + k + 1) l)) (ι₂ := blk (L + 1) a k (by omega))
      (ι₂' := blk (L + 1) (a + k + 2) l (by omega)) _ (disj_blk _ _ (by omega)) ?_ ?_, mul_assoc,
      blockR_left ρ N (hN l (by omega)).2 hfact]
    · refine congrArg (_ * ·) (congrArg₂ (· * ·) (blockR_congr ρ N _ _ (fun x => rfl) fun x => rfl)
        (blockR_congr ρ N _ _ (fun x => ?_) fun x => rfl))
      change a + k + 1 + (x : ℕ) = a + (k + 1)
      omega
    · intro x
      rw [inv_braidPerm_cableH (a + k + 1) l (by omega)]
      simp only [blk, Function.Embedding.coeFn_mk]
      split_ifs <;> omega
    · intro x
      rw [inv_braidPerm_cableH (a + k + 1) l (by omega)]
      simp only [blk, Function.Embedding.coeFn_mk]
      split_ifs <;> omega

end Power

end QOU.SchurWeyl.SiteRMatrix
