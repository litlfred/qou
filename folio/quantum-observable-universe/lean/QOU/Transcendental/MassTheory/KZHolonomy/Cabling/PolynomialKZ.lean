import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostBlock
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzIntertwine
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsGBraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.WeightConj
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCMul
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCSq
import BraidKnotOctonion.ModuleResidues
import BraidKnotOctonion.SymmetricRange
import BraidKnotOctonion.SymmetricTransfer
import BraidKnotOctonion.PolynomialDegree

/-!
# The Drinfeld–Kohno theorem for `𝔤𝔩_{n+1}` on polynomials

Let `P` be the space of polynomials of degree at most `k+1` in `x₀, …, x_n`: the direct sum of the modules `S^r(ℂ^{n+1})`
of `𝔤𝔩_{n+1}`, `r ≤ k+1`. Let `q = e^{2πiκ}` be not a root of unity.

**`polyKZ_conj`**: for every `m` the monodromy representation of the KZ equation

  `dΦ = κ Σ_{a ≠ b} Ω_{ab} dz_a / (z_a − z_b) Φ`,  `Ω = Σ_{u,v} x_u ∂_v ⊗ x_v ∂_u`,

on `P^{⊗(m+1)}` is conjugate to the representation `σ_j ↦ P_j R_{j,j+1}`, with `R` the R-matrix `polyR` of `U_q(𝔤𝔩_{n+1})` on
polynomials: the ordered product of the `q`-exponentials of the root vectors, times `q^{Σ_l N_l ⊗ N_l}`. No scalar factor is needed.
The conjugating operator preserves the degree at each point, and the total exponent of each `x_l`.

*Proof.* Embed `P` into `M = (ℂ^{n+1} ⊕ ℂ)^{⊗(k+1)}` as symmetric tensors (`J`), and as quantum symmetric tensors (`J'`).
`J^{⊗(m+1)}` carries the KZ equation to that of `m+1` clusters of strands (`kz_intertwine`), and `J'^{⊗(m+1)}` carries `P_j R_{j,j+1}`
to the crossing of two cables (`cable_polyR`). By `ghostBlock_conj` one operator `U` carries the monodromy of the clusters
to the crossings of the cables, and the symmetrisers to conjugate projections. These projections fix the quantum
symmetric tensors, because both sides see the eigenvalue `q` of all braidings (`conj_fix`), and they have the same rank as
the symmetrisers (`finrank_symP`). So `U` carries the image of `J` to the image of `J'`. The degree at a point is the number of
real letters there (`symW_degP`), and the total exponent of `x_l` is the number of letters `x_l` (`pt_numP`); `U` commutes with both. ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).
-- Ref: [toledano-laredo2000] V. Toledano Laredo, A Kohno–Drinfeld theorem for quantum Weyl groups, §5–6.

Archimedean step: T3 `polyKZ_conj`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QOU.Mass.QuantumSl2
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.GlCasimir QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyR QOU.SchurWeyl.PolyBraid QOU.SchurWeyl.SymWords
open QOU.SchurWeyl.InitialWords QOU.SchurWeyl.SymmetricRange QOU.SchurWeyl.SymmetricTransfer QOU.SchurWeyl.CasimirSites

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {n k D : ℕ}

/-- **The KZ monodromy of `m+1` points with the polynomials at each point.** -/
noncomputable def polyKZ (mon : Num n (k + 1) D) (κ : ℂ) (m : ℕ) : BraidGroup m →* (MatN D m)ˣ :=
  kzBraidRepOf (glRes_fourT (isGl_polyX (R := ℂ) mon fun m => isUnit_iff_ne_zero.2 (by exact_mod_cast Nat.succ_ne_zero m))) κ
    (glRes_equivariant (polyX mon) m)

/-- **The Drinfeld–Kohno theorem for `𝔤𝔩_{n+1}` on polynomials.** -/
theorem polyKZ_conj (mon : Num n (k + 1) D) {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {K : ℕ} (hK : 2 * (k + 1) < K)
    (m : ℕ) : ∃ Φ : (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ,
      (∀ a : Fin (m + 1), Commute (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) (siteEnd (one a) (degP ℂ mon))) ∧
      (∀ l, Commute (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) (∑ a : Fin (m + 1), siteEnd (one a) (numP ℂ mon l))) ∧
      ∀ j : Fin m, (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) * endOf ℂ D (m + 1) (polyKZ mon κ m (σ j) : (MatN D m)ˣ) =
        braidP (sC κ) (sC κ)⁻¹ K m mon j * Φ := by
  have hqq : qC κ * (qC κ)⁻¹ = 1 := mul_inv_cancel₀ (qC_ne_zero κ)
  have hsi : (sC κ)⁻¹ ^ 2 = (qC κ)⁻¹ := by rw [inv_pow, sC_sq]
  have hpow : ∀ r, 0 < r → IsUnit (qC κ ^ r - 1) := fun r hr => isUnit_iff_ne_zero.2 (sub_ne_zero.2 (hκ r hr))
  have hu : ∀ r, IsUnit (qintOf (qC κ) (qC κ)⁻¹ (r + 1)) := fun r => by
    have := isUnit_qfactOf hqq hpow (r + 1)
    rw [qfactOf_succ] at this
    exact isUnit_of_mul_isUnit_right this
  have hs0 : shiftC 0 κ = 1 := by rw [shiftC, mul_zero, Complex.exp_zero, inv_one]
  -- the operator for the clusters
  choose V hV hVc using fun r => exists_weight_isKZJimbo hκ 0 (n + 1) r
  obtain ⟨U, hU1, hU2, hU3, hU4⟩ := ghostBlock_conj (d := n + 1) (0 : ℂ) ⟨0, by simp⟩ hκ V hV m k
  obtain ⟨ρ, hρ⟩ := exists_gBraid_rep hκ 0 (n + 1) (len m k)
  -- the two projections
  choose x hx hxs using fun r => symP_mem_flipAlg (K := ℂ) (d := n + 1) (r := r)
  let v : ∀ r, Module.End ℂ (Tensor ℂ (n + 1) r) := fun r => match r with
    | 0 => 1
    | r + 1 => endOf ℂ (n + 1) (r + 1) (V r : MatN (n + 1) r)
  let v' : ∀ r, Module.End ℂ (Tensor ℂ (n + 1) r) := fun r => match r with
    | 0 => 1
    | r + 1 => endOf ℂ (n + 1) (r + 1) ((V r)⁻¹ : (MatN (n + 1) r)ˣ)
  let y := parts (k + 1) (symP ℂ (n + 1))
  let z := parts (k + 1) fun r => v r * symP ℂ (n + 1) r * v' r
  have hzr : ∀ r, v (r + 1) * symP ℂ (n + 1) (r + 1) * v' (r + 1) = endOf ℂ (n + 1) (r + 1) (conj ℂ (V r) (x r)) := fun r => by
    rw [conj_apply, map_mul, map_mul, hxs]
  have hsym0 : symP ℂ (n + 1) 0 = 1 := LinearMap.ext fun φ => symP_fix fun π => by rw [Subsingleton.elim π 1]; rfl
  -- the classical and the quantum embedding
  have hJ1 : y ∘ₗ symW 1 1 mon = symW 1 1 mon := LinearMap.ext fun ψ => parts_symP_jw _
  have hJ2 : z ∘ₗ symW (qC κ) (qC κ)⁻¹ mon = symW (qC κ) (qC κ)⁻¹ mon := LinearMap.ext fun ψ => by
    refine parts_fix _ (isIni_jw _) fun r hr => ?_
    cases r with
    | zero => rw [hsym0]; rfl
    | succ r =>
      rw [hzr]
      refine conj_fix (hVc r) (A := fun i => ((kzBraidRep permRepN κ 0 (σ i) : (MatN (n + 1) r)ˣ) : MatN (n + 1) r))
        (fun i => by have := hV r i; rwa [hs0, one_smul] at this) ?_ ?_ (braid_jw hqq _ hr)
      · have := hx r
        rwa [← kzAlg_eq κ 0 hκ] at this
      · rw [hxs]
        exact symP_fix fun π => funext fun c => by
          change (Pi.single (fun _ => 0) (1 : ℂ) : Tensor ℂ (n + 1) (r + 1)) (c ∘ π) = (Pi.single (fun _ => 0) (1 : ℂ) : Tensor ℂ (n + 1) (r + 1)) c
          by_cases hc : c = fun _ => 0
          · subst hc; rfl
          · rw [Pi.single_eq_of_ne hc, Pi.single_eq_of_ne fun e => hc (funext fun t => by
              have := congrFun e (π.symm t)
              rwa [Function.comp_apply, Equiv.apply_symm_apply] at this)]
  have hy := finrank_symP (K := ℂ) mon
  have hz : Module.finrank ℂ (LinearMap.range z) ≤ Module.finrank ℂ (Tensor ℂ D 1) := by
    refine le_trans ?_ hy
    rw [show z = parts (k + 1) v * y * parts (k + 1) v' from parts_conj v v' _]
    exact finrank_range_mul_le _ _ _
  have huc : ∀ r : ℕ, IsUnit (qintOf (1 : ℂ) 1 (r + 1)) := fun r => by
    rw [qintOf_at_one]; exact isUnit_iff_ne_zero.2 (by exact_mod_cast Nat.succ_ne_zero r)
  obtain ⟨I, hI1, hI2⟩ := exists_retract (symW_injective mon (mul_one 1) huc) hJ1 hy
  obtain ⟨I', hI1', hI2'⟩ := exists_retract (symW_injective mon hqq hu) hJ2 hz
  -- `U` carries `y` to `z` at every point
  have hUy : ∀ a : Fin (m + 1), (U : Module.End ℂ (Tensor ℂ (n + 2) (len m k + 1))) * atPoint (n + 2) m k a y =
      atPoint (n + 2) m k a z * U := fun a => by
    have h0 : Commute (U : Module.End ℂ (Tensor ℂ (n + 2) (len m k + 1)))
        (atPoint (n + 2) m k a (cut (ini (Nat.zero_le (k + 1))) (1 : Module.End ℂ (Tensor ℂ (n + 1) 0)))) := by
      have hle : Algebra.adjoin ℂ (Set.range (realE (n := k + 1) ℂ (n + 1))) ≤
          (Subalgebra.centralizer ℂ {(U : Module.End ℂ (Tensor ℂ (n + 2) (len m k + 1)))}).comap (atPoint (n + 2) m k a) := by
        refine Algebra.adjoin_le ?_
        rintro _ ⟨s, rfl⟩
        refine (Subalgebra.mem_centralizer_iff ℂ).2 fun g hg => ?_
        have e := siteEnd_realE (R := ℂ) (d := n + 1) (blockSites m k a) s
        rw [Set.mem_singleton_iff.1 hg]
        exact (congrArg (_ * ·) e).trans ((hU2 _).eq.trans (congrArg (· * _) e.symm))
      exact (Subalgebra.mem_centralizer_iff ℂ).1 (hle (cut_one_mem _)) _ rfl
    change _ * atPoint (n + 2) m k a (parts (k + 1) _) = atPoint (n + 2) m k a (parts (k + 1) _) * _
    rw [parts, parts, map_sum, map_sum, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun r _ => ?_
    obtain ⟨r, hr⟩ := r
    cases r with
    | zero =>
      change _ * atPoint (n + 2) m k a (cut _ (symP ℂ (n + 1) 0)) = atPoint (n + 2) m k a (cut _ (1 * symP ℂ (n + 1) 0 * 1)) * _
      rw [hsym0, mul_one, mul_one]
      exact h0.eq
    | succ r =>
      have h := hU3 a r (by omega) (x r) (hx r)
      rw [hxs, ← hzr] at h
      exact h
  let T := fun J : Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ (n + 2) (k + 1) => pt one (blockSites m k) fun _ : Fin (m + 1) => J
  let T' := fun I : Tensor ℂ (n + 2) (k + 1) →ₗ[ℂ] Tensor ℂ D 1 => pt (blockSites m k) one fun _ : Fin (m + 1) => I
  have hTT : ∀ {J I}, I ∘ₗ J = LinearMap.id → T' I ∘ₗ T J = LinearMap.id := fun {J I} h => by
    refine (pt_comp (isSplit_blockSites m k) _ _).trans ?_
    simp only [h]
    exact pt_one (isSplit_one _)
  have hTT' : ∀ {J I w}, J ∘ₗ I = w → T J ∘ₗ T' I = pt (blockSites m k) (blockSites m k) fun _ => w := fun {J I w} h => by
    refine (pt_comp (isSplit_one _) _ _).trans ?_
    simp only [h]
  obtain ⟨Φ, hΦ⟩ := exists_transfer (P := Tensor ℂ D (m + 1)) U (hTT hI1) (hTT hI1') (by
    rw [hTT' hI2, hTT' hI2']
    exact semiconj_pt (isSplit_blockSites m k) hUy)
  have hinj : Function.Injective (T (symW (qC κ) (qC κ)⁻¹ mon)) := fun a b h => by
    have := congrArg (T' I') h
    rwa [← LinearMap.comp_apply, ← LinearMap.comp_apply, hTT hI1'] at this
  have hdeg : ∀ (q : ℂ) (a : Fin (m + 1)), T (symW q q⁻¹ mon) ∘ₗ siteEnd (one a) (degP ℂ mon) =
      (∑ x, realE ℂ (n + 1) (blockSites m k a x) : Module.End ℂ (Tensor ℂ (n + 2) (len m k + 1))) ∘ₗ T (symW q q⁻¹ mon) := fun q a => by
    refine (pt_siteEnd (isSplit_one _) (isSplit_blockSites m k) _ (symW_degP q q⁻¹ mon)).trans ?_
    rw [map_sum]
    exact congrArg (· ∘ₗ _) (Finset.sum_congr rfl fun x _ => siteEnd_realE _ x)
  have hcomm : ∀ (X : Module.End ℂ (Tensor ℂ D (m + 1))) (Y : Module.End ℂ (Tensor ℂ (n + 2) (len m k + 1))),
      (∀ q : ℂ, T (symW q q⁻¹ mon) ∘ₗ X = Y ∘ₗ T (symW q q⁻¹ mon)) → Commute (U : Module.End ℂ _) Y →
        Commute (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) X := fun X Y hXY hY => LinearMap.ext fun ψ => hinj (by
    have e0 := hXY 1
    rw [inv_one] at e0
    have e1 := fun x => LinearMap.congr_fun hΦ x
    have e2 := fun x => LinearMap.congr_fun e0 x
    have e3 := fun x => LinearMap.congr_fun (hXY (qC κ)) x
    have e4 := fun x => LinearMap.congr_fun hY.eq x
    simp only [LinearMap.comp_apply, Module.End.mul_apply] at e1 e2 e3 e4
    rw [Module.End.mul_apply, Module.End.mul_apply]
    refine (e1 _).trans ((congrArg _ (e2 _)).trans ((e4 _).trans ?_))
    rw [← e1]
    exact (e3 _).symm)
  refine ⟨Φ, fun a => hcomm _ _ (fun q => hdeg q a) (Commute.sum_right _ _ _ fun x _ => hU2 _),
    fun l => hcomm _ _ (fun q => pt_numP q q⁻¹ mon l) ?_, fun j => ?_⟩
  · have e : lt n l = (l.rev : Fin (n + 1)).castSucc := Fin.ext (by simp [lt, Fin.rev])
    rw [e]
    exact hU4 hVc _
  -- the KZ equation and the crossing of the cables, on polynomials
  have hKZ : endOf ℂ (n + 2) (len m k + 1) (clusterKZ (n + 1) m k 0 κ (σ j) : (MatN (n + 2) (len m k))ˣ) ∘ₗ T (symW 1 1 mon) =
      T (symW 1 1 mon) ∘ₗ endOf ℂ D (m + 1) (polyKZ mon κ m (σ j) : (MatN D m)ˣ) := by
    refine kz_intertwine _ (blockSum_fourT (pairRes_fourT (0 : ℂ))) _ (blockSum_equivariant (pairRes_equivariant (0 : ℂ)))
      (fun a b hab => ?_) κ j ?_
    · exact pt_polyX mon hab
    · rw [endOf_perm]
      exact (congrArg (· ∘ₗ _) (endOf_perm _)).trans (permE_pt_blocks j _)
  have hB := cable_polyR mon (sC_mul κ) (by rw [sC_sq, hsi]; exact isUnit_sub_inv hqq hpow) (by rw [sC_sq, hsi]; exact hu) hK
    (θ := (Units.coeHom _).comp ρ) (fun i => by rw [sC_sq, hsi]; exact (hρ i).trans (by rw [hs0])) j
  rw [sC_sq, hsi] at hB
  refine LinearMap.ext fun ψ => hinj ?_
  have e1 := fun x => LinearMap.congr_fun hΦ x
  have e2 := fun x => LinearMap.congr_fun hKZ x
  have e3 := fun x => LinearMap.congr_fun hB x
  have e4 := fun x => LinearMap.congr_fun (hU1 ρ hρ j) x
  simp only [LinearMap.comp_apply, Module.End.mul_apply] at e1 e2 e3 e4
  rw [Module.End.mul_apply, Module.End.mul_apply]
  refine (e1 _).trans ?_
  rw [← e2, e4, ← e1]
  exact e3 _

end KZHolonomy.Cabling
