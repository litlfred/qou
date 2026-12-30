import BraidKnotOctonion.Topology.PL.FlatSplit
import HeckeTemperleyLieb.GaugeHeckeBraidThreeFaithful
import QOU.BraidsAndKnots.GenBraid.DiagramConway
import QOU.BraidsAndKnots.LinkCarrierLibraryBridge

/-!
# Balanced-writhe neutral states on two and three strands

A braid is in the *Hecke kernel* when its image `σᵢ ↦ σᵢ` in the Hecke algebra `H_n(q)` is `1`. A *neutral state*
(`IsNeutralState`) is a pure braid in the Hecke kernel, of writhe `0`, whose closure is not a split link.

* `writhe_of_kernel`: a braid in the Hecke kernel has writhe `0`, over every commutative ring in which `q` has
  infinite order.
* `kernel_two`: over the same rings only the trivial braid on two strands is in the kernel.
* `vertex_cube_not_kernel`: `(σ₀σ₁⁻¹)³` is not in the Hecke kernel over a domain with `q² ≠ 1`.
* `eq_one_of_kernel_three`: only the trivial braid on three strands is in the kernel, over `ℤ[q, q⁻¹]`.
* `balanced_writhe_neutral_every_item`: all of these.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.NeutralBraidStates

open QOU.LinkCarrier QOU.SchurWeyl QOU.HeckeTemperleyLieb QOU.HeckeTemperleyLieb.BurauTwoBlockEnd QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid
  QOU.BraidKnot QOU.Knot.BraidClosure

universe u

/-- The closure of the braid is a split link. -/
def IsSplitClosure (m : ℕ) (b : Braid m) : Prop :=
  ∀ L : PolygonalLink ℝ (Fin 3 → ℝ), (⟦L⟧ : LinkClass) = braidLink m b → IsSplitLink L

/-- **A balanced-writhe neutral state** on `m + 1` strands: a pure braid of writhe `0` in the Hecke kernel, whose
closure is not split. -/
structure IsNeutralState {K : Type u} [CommRing K] (q qi : K) (hqi : q * qi = 1) (m : ℕ) (b : Braid m) : Prop where
  kernel : heckeRep q qi hqi m b = 1
  pure : permHom m b = 1
  writhe : writhe m b = 1
  not_split : ¬ IsSplitClosure m b

/-- The conditions depend only on the conjugacy class. -/
theorem IsNeutralState.conj {K : Type u} [CommRing K] {q qi : K} {hqi : q * qi = 1} {m : ℕ} {b : Braid m}
    (h : IsNeutralState q qi hqi m b) (g : Braid m) : IsNeutralState q qi hqi m (g * b * g⁻¹) where
  kernel := by rw [map_mul, map_mul, h.kernel, mul_one, map_inv, mul_inv_cancel]
  pure := by rw [map_mul, map_mul, h.pure, mul_one, map_inv, mul_inv_cancel]
  writhe := by rw [writhe_conj, h.writhe]
  not_split := by
    have e : braidLink m (g * b * g⁻¹) = braidLink m b := by
      have := congrArg closureClass (Quot.sound (MarkovStep.conj m g b))
      exact this
    unfold IsSplitClosure
    rw [e]
    exact h.not_split

/-- The closure of the trivial braid on at least two strands is split. -/
theorem isSplitClosure_one (m : ℕ) : IsSplitClosure (m + 1) 1 := by
  intro L hL
  have e : (⟦L⟧ : LinkClass) = ⟦closureLink ([] : BraidWord (m + 2))⟧ := hL.trans (braidLink_mk (m := m + 1) [])
  obtain ⟨L', h1, h2⟩ := isSplitLink_closure_nil m
  exact ⟨L', (Quotient.exact e).trans _ _ _ h1, h2⟩

section kernel

variable {K : Type u} [CommRing K] {q qi : K} (hqi : q * qi = 1)

/-- The one-dimensional representation `σᵢ ↦ q`. -/
noncomputable def oneDim (m : ℕ) : Hecke K q qi m →ₐ[K] K :=
  Hecke.lift K q qi m (fun _ => q) (fun _ => by simp only [smul_eq_mul, mul_one]; ring) (fun _ _ => rfl)
    fun _ _ _ => rfl

include hqi in
theorem oneDim_heckeRep (m : ℕ) (b : Braid m) :
    Units.map (oneDim (q := q) (qi := qi) m : Hecke K q qi m →* K) (heckeRep q qi hqi m b) =
      zpowersHom Kˣ ⟨q, qi, hqi, by rw [mul_comm, hqi]⟩ (writhe m b) := by
  have : (Units.map (oneDim (q := q) (qi := qi) m : Hecke K q qi m →* K)).comp (heckeRep q qi hqi m) =
      (zpowersHom Kˣ ⟨q, qi, hqi, by rw [mul_comm, hqi]⟩).comp (writhe m) := hom_ext fun i => by
    ext
    simp only [MonoidHom.comp_apply, writhe_σ, zpowersHom_apply, Units.coe_map, toAdd_ofAdd, zpow_one, MonoidHom.coe_coe]
    rw [heckeRep_σ]
    exact Hecke.lift_σ K q qi m _ _ _ _ i
  exact DFunLike.congr_fun this b

/-- **The Hecke kernel forces the writhe to vanish** when `q` has infinite order. -/
theorem writhe_of_kernel (hinf : ∀ n : ℕ, q ^ n = 1 → n = 0) (m : ℕ) (b : Braid m)
    (h : heckeRep q qi hqi m b = 1) : writhe m b = 1 := by
  have h1 := oneDim_heckeRep hqi m b
  rw [h, map_one, zpowersHom_apply] at h1
  set u : Kˣ := ⟨q, qi, hqi, by rw [mul_comm, hqi]⟩ with hu
  have key : ∀ k : ℕ, u ^ k = 1 → k = 0 := fun k hk => hinf k (by simpa [hu] using congrArg Units.val hk)
  apply Multiplicative.toAdd.injective
  rw [toAdd_one]
  obtain ⟨k, hk | hk⟩ := Int.eq_nat_or_neg (Multiplicative.toAdd (writhe m b))
  · rw [hk, zpow_natCast] at h1
    rw [hk, key k h1.symm, Nat.cast_zero]
  · rw [hk, zpow_neg, zpow_natCast] at h1
    rw [hk, key k (by rw [← inv_inj, ← h1, inv_one]), Nat.cast_zero, neg_zero]

/-- A braid on two strands is determined by its writhe. -/
theorem eq_one_of_writhe_two (b : Braid 1) (h : writhe 1 b = 1) : b = 1 := by
  have : (zpowersHom (Braid 1) (σ 0)).comp (writhe 1) = MonoidHom.id _ := hom_ext fun i => by
    obtain rfl : i = 0 := Subsingleton.elim _ _
    simp
  have h1 := DFunLike.congr_fun this b
  rw [MonoidHom.comp_apply, h, map_one] at h1
  exact h1.symm

/-- **On two strands only the trivial braid is in the Hecke kernel, and its closure is split.** -/
theorem kernel_two (hinf : ∀ n : ℕ, q ^ n = 1 → n = 0) (b : Braid 1)
    (h : heckeRep q qi hqi 1 b = 1) : b = 1 ∧ IsSplitClosure 1 b := by
  obtain rfl := eq_one_of_writhe_two b (writhe_of_kernel hqi hinf 1 b h)
  exact ⟨rfl, isSplitClosure_one 0⟩

/-- The photon vertex `σ₀σ₁⁻¹`. -/
def vertex : Braid 2 := σ 0 * (σ 1)⁻¹

/-- The block `[2, 1]` of the Hecke algebra on three strands. -/
noncomputable def twoDim : Hecke K q qi 2 →ₐ[K] Module.End K (Fin 2 → K) :=
  Hecke.lift K q qi 2 (gen q qi) (gen_quad q qi)
    (fun i hi => by
      obtain rfl : i = 0 := by ext; have := i.isLt; simp at hi ⊢; omega
      simpa [BurauTwoBlockEnd.gen] using gen_braid q qi)
    (fun i j hij => by exfalso; have := i.isLt; omega)

theorem twoDim_heckeRep (b : Braid 2) :
    Units.map (twoDim (q := q) (qi := qi) : Hecke K q qi 2 →* Module.End K (Fin 2 → K)) (heckeRep q qi hqi 2 b) =
      burauEnd ⟨q, qi, hqi, by rw [mul_comm, hqi]⟩ (libraryEquiv 2 b) := by
  have : (Units.map (twoDim (q := q) (qi := qi) : Hecke K q qi 2 →* Module.End K (Fin 2 → K))).comp
      (heckeRep q qi hqi 2) = (burauEnd ⟨q, qi, hqi, by rw [mul_comm, hqi]⟩).comp (libraryEquiv 2).toMonoidHom :=
    hom_ext fun i => by
      ext1
      show twoDim (heckeRep q qi hqi 2 (σ i) : Hecke K q qi 2) = (burauEnd _ (libraryEquiv 2 (σ i))).val
      rw [heckeRep_σ, libraryEquiv_σ, burauEnd_σ]
      exact Hecke.lift_σ K q qi 2 _ _ _ _ i
  exact DFunLike.congr_fun this b

/-- **The cube of the photon vertex is not in the Hecke kernel** over a domain with `q² ≠ 1`. -/
theorem vertex_cube_not_kernel [IsDomain K] (hq : q ^ 2 ≠ 1) : heckeRep q qi hqi 2 (vertex ^ 3) ≠ 1 := by
  intro h
  have h1 := twoDim_heckeRep hqi (vertex ^ 3)
  rw [h, map_one, vertex, map_pow, map_mul, map_inv, libraryEquiv_σ, libraryEquiv_σ, map_pow, map_mul, map_inv,
    burauEnd_σ, burauEnd_σ] at h1
  have h2 := congrFun (LinearMap.congr_fun (congrArg Units.val h1) ![0, 1]) 1
  set X : Module.End K (Fin 2 → K) := gen0 q qi * (gen1 q qi - (q - qi) • 1) with hX
  have h0 : ∀ v : Fin 2 → K, (gen1 q qi - (q - qi) • (1 : Module.End K (Fin 2 → K))) v =
      ![-q * v 0, -q * v 0 + qi * v 1] := fun v => by
    funext i
    fin_cases i
    · change (-qi * v 0) - (q - qi) * v 0 = -q * v 0
      ring
    · change (-q * v 0 + q * v 1) - (q - qi) * v 1 = -q * v 0 + qi * v 1
      ring
  have h3 : ∀ v, X v = ![(1 - q ^ 2) * v 0 - qi ^ 2 * v 1, v 0 - qi ^ 2 * v 1] := fun v => by
    rw [hX, Module.End.mul_apply, h0, gen0_apply]
    funext i
    fin_cases i
    · change q * (-q * v 0) - qi * (-q * v 0 + qi * v 1) = (1 - q ^ 2) * v 0 - qi ^ 2 * v 1
      linear_combination v 0 * hqi
    · change -qi * (-q * v 0 + qi * v 1) = v 0 - qi ^ 2 * v 1
      linear_combination v 0 * hqi
  have h4 : (1 : K) = (X ^ 3) ![0, 1] 1 := h2
  rw [pow_succ, pow_two, Module.End.mul_apply, Module.End.mul_apply, h3, h3, h3] at h4
  simp at h4
  have h5 : qi ^ 2 * (1 - qi ^ 2) ^ 2 = 0 := by
    linear_combination h4 + (q * qi + 1) * hqi
  have hi : qi ≠ 0 := fun H => one_ne_zero (by rw [← hqi, H, mul_zero] : (1 : K) = 0)
  rcases mul_eq_zero.1 h5 with h6 | h6
  · exact hi (pow_eq_zero_iff two_ne_zero |>.1 h6)
  · have h7 := pow_eq_zero_iff two_ne_zero |>.1 h6
    exact hq (by linear_combination q ^ 2 * h7 + (q * qi + 1) * hqi)

end kernel

section laurent

open QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree

/-- **On three strands only the trivial braid is in the Hecke kernel** over `ℤ[q, q⁻¹]`. -/
theorem eq_one_of_kernel_three (b : Braid 2) (h : heckeRep q qi q_mul_qi 2 b = 1) :
    b = 1 := by
  have e : (heckeRep q qi q_mul_qi 2) = hecke.comp (libraryEquiv 2).toMonoidHom := hom_ext fun i => by
    ext1
    show (heckeRep q qi q_mul_qi 2 (σ i) : Hecke L q qi 2) = (hecke (libraryEquiv 2 (σ i))).val
    rw [heckeRep_σ, libraryEquiv_σ, hecke_σ]
    rfl
  rw [e] at h
  apply (libraryEquiv 2).injective
  apply heckeBraidThree_injective
  rw [map_one, map_one]
  exact h

/-- In `ℤ[q, q⁻¹]` the element `q` has infinite order. -/
theorem q_infinite_order (n : ℕ) (h : (q : L) ^ n = 1) : n = 0 := by
  have h1 := T_eq_one ((uq_zpow n).symm.trans (by rw [zpow_natCast]; exact h))
  exact_mod_cast h1

/-- **Balanced-writhe neutral states, every item.** (1) A braid in the Hecke kernel has writhe `0`, on any number of
strands, over every commutative ring in which `q` has infinite order, for example `ℤ[q, q⁻¹]`. (2) Over such a ring
only the trivial braid on two strands is in the Hecke kernel, its closure is split, and no neutral state exists.
(3) Over a domain with `q² ≠ 1` the cube of the photon vertex is not in the Hecke kernel. (4) Over `ℤ[q, q⁻¹]` only
the trivial braid on three strands is in the Hecke kernel, its closure is split, and no neutral state exists. The
condition on a neutral state does not change under conjugation. -/
theorem balanced_writhe_neutral_every_item :
    (∀ {K : Type u} [CommRing K] {q qi : K} (hqi : q * qi = 1), (∀ n : ℕ, q ^ n = 1 → n = 0) →
      (∀ (m : ℕ) (b : Braid m), heckeRep q qi hqi m b = 1 → writhe m b = 1) ∧
      (∀ b : Braid 1, heckeRep q qi hqi 1 b = 1 → b = 1 ∧ IsSplitClosure 1 b) ∧
      ∀ b : Braid 1, ¬ IsNeutralState q qi hqi 1 b) ∧
    (∀ {K : Type u} [CommRing K] [IsDomain K] {q qi : K} (hqi : q * qi = 1), q ^ 2 ≠ 1 →
      heckeRep q qi hqi 2 (vertex ^ 3) ≠ 1) ∧
    ((∀ n : ℕ, (q : L) ^ n = 1 → n = 0) ∧
      (∀ b : Braid 2, heckeRep q qi q_mul_qi 2 b = 1 → b = 1 ∧ IsSplitClosure 2 b) ∧
      ∀ b : Braid 2, ¬ IsNeutralState q qi q_mul_qi 2 b) ∧
    ∀ {K : Type u} [CommRing K] {q qi : K} (hqi : q * qi = 1) (m : ℕ) (b g : Braid m),
      IsNeutralState q qi hqi m b → IsNeutralState q qi hqi m (g * b * g⁻¹) := by
  have three : ∀ b : Braid 2, heckeRep q qi q_mul_qi 2 b = 1 → b = 1 ∧ IsSplitClosure 2 b := fun b h => by
    obtain rfl := eq_one_of_kernel_three b h
    exact ⟨rfl, isSplitClosure_one 1⟩
  exact ⟨fun hqi hinf => ⟨writhe_of_kernel hqi hinf, kernel_two hqi hinf,
      fun b h => h.not_split (kernel_two hqi hinf b h.kernel).2⟩,
    fun hqi hq => vertex_cube_not_kernel hqi hq,
    ⟨q_infinite_order, three, fun b h => h.not_split (three b h.kernel).2⟩, fun _ _ _ g h => h.conj g⟩

end laurent

end QOU.BraidKnotOctonion.NeutralBraidStates
