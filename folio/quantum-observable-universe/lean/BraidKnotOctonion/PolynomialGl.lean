import BraidKnotOctonion.GlCasimir
import BraidKnotOctonion.PolynomialBraiding

/-!
# `𝔤𝔩_{n+1}` on polynomials, and symmetric tensors

* `diffOp u v = x_u ∂_v` on polynomials in `x₀, …, x_n`;
* `jw_diffOp`: at `q = 1` the embedding `jw` of polynomials into tensors carries `x_u ∂_v` to the operator of the matrix
  unit on words;
* `polyX mon u v`: `x_u ∂_v` on polynomials of bounded degree; `symW_polyX`; `isGl_polyX`: the relations of `𝔤𝔩_{n+1}`.

Base ring: any commutative ring; for the relations, one in which the positive integers are units.

-- Ref: [toledano-laredo2000] §5.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.PolyGl

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
  QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily QOU.SchurWeyl.SkewSum QOU.SchurWeyl.SymWords QOU.SchurWeyl.PolyR
  QOU.SchurWeyl.PolyBraid QOU.SchurWeyl.GlCasimir QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
  KZHolonomy.Cabling KZHolonomy.General QOU.HeckeTemperleyLieb.CableBraid
open scoped TensorProduct

universe w

variable {R : Type w} [CommRing R] {n k D : ℕ}

/-- `x_u ∂_v`. -/
noncomputable def diffOp (R : Type w) [CommRing R] (n u v : ℕ) : Module.End R (Fock R n) :=
  monOp (fun a => up u (dn v a)) fun a => (ev v a : R)

theorem diffOp_mon (u v : ℕ) (a : Fin (n + 1) → ℕ) : diffOp R n u v (Finsupp.single a 1) =
    (ev v a : R) • Finsupp.single (up u (dn v a)) 1 := monOp_single _ _ _

theorem homog_diffOp {u v : ℕ} (hu : u < n + 1) (hv : v < n + 1) : Homog (diffOp R n u v) := fun a =>
  ⟨_, _, diffOp_mon u v a, fun h => by
    rw [sum_up u hu, sum_dn v hv a fun e => h (by rw [e, Nat.cast_zero])]⟩

theorem qintOf_at_one (m : ℕ) : qintOf (1 : R) 1 m = m := by simp [qintOf]

theorem dOp_one_mon (l : ℕ) (a : Fin (n + 1) → ℕ) : dOp (1 : R) 1 n l (Finsupp.single a 1) =
    (ev l a : R) • Finsupp.single (dn l a) 1 := by rw [dOp_mon, one_pow, mul_one, qintOf_at_one]

theorem dOp_diffOp {u v l : ℕ} (hu : u < n + 1) (hv : v < n + 1) (hl : l < n + 1) :
    dOp (1 : R) 1 n l * diffOp R n u v = diffOp R n u v * dOp 1 1 n l + if l = u then dOp 1 1 n v else 0 := by
  refine ext_mon fun a => ?_
  rw [LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, diffOp_mon, dOp_one_mon, map_smul, map_smul, dOp_one_mon,
    diffOp_mon, smul_smul, smul_smul]
  by_cases hlu : l = u
  · subst hlu
    rw [if_pos rfl, dn_up_self, dOp_one_mon, ev_up _ hu, if_pos rfl, dn_dn_comm]
    have h1 : (ev l a : R) * (ev v (dn l a) : R) = (ev v a : R) * (ev l (dn v a) : R) := by
      rw [ev_dn _ hu, ev_dn _ hv]
      by_cases e : l = v
      · subst e; rfl
      · rw [if_neg e, if_neg (Ne.symm e), Nat.sub_zero, Nat.sub_zero, mul_comm]
    rw [h1]
    by_cases h0 : ev l (dn v a) = 0
    · rw [h0]; simp
    · rw [up_dn_self _ hl h0, ← add_smul]; push_cast; ring_nf
  · rw [if_neg hlu, LinearMap.zero_apply, add_zero, ev_up _ hu, if_neg hlu, add_zero, ev_dn _ hv, ev_dn _ hl,
      ← up_dn_comm _ (Ne.symm hlu), dn_dn_comm]
    refine congrArg (· • _) ?_
    by_cases e : l = v
    · subst e; rfl
    · rw [if_neg e, if_neg (Ne.symm e), Nat.sub_zero, Nat.sub_zero, mul_comm]

theorem cst_diffOp {u v : ℕ} (hu : u < n + 1) : cst R n * diffOp R n u v = diffOp R n u v * cst R n := by
  refine ext_mon fun a => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, diffOp_mon, map_smul, cst_mon, cst_mon, sum_up u hu, if_neg (by omega), zero_smul,
    smul_zero, map_smul, diffOp_mon]
  split_ifs with h
  · rw [ev_eq_zero h, Nat.cast_zero, zero_smul, smul_zero]
  · rw [zero_smul]

theorem diffOp_zero {u v : ℕ} (hu : u < n + 1) (φ : Fock R n) : diffOp R n u v φ 0 = 0 := by
  have h : Finsupp.lapply (R := R) 0 ∘ₗ diffOp R n u v = 0 := ext_mon fun a => by
    rw [LinearMap.comp_apply, diffOp_mon, map_smul]
    refine (congrArg _ (Finsupp.single_eq_of_ne fun e => ?_)).trans (smul_zero _)
    have := congrFun e ⟨u, hu⟩
    rw [up, if_pos rfl] at this
    simp at this
  exact LinearMap.congr_fun h φ

/-- `skew` with trivial factors is the sum over the letters. -/
theorem skew_one_eq_tot {d L : ℕ} (u v : Fin d) : (skew u v (fun _ => 1) (fun _ => 1) 0 L : Module.End R (Tensor R d L)) = tot L u v := by
  have h : ∀ m a, a + m = L → (skew u v (fun _ => 1) (fun _ => 1) a m : Module.End R (Tensor R d L)) =
      ∑ i ∈ Finset.range m, mvAt u v (a + i) := by
    intro m
    induction m with
    | zero => exact fun _ _ => rfl
    | succ m ih =>
      intro a ha
      have h1 : (dgAt (fun _ => 1) a : Module.End R (Tensor R d L)) = 1 := by
        rw [dgAt]; split_ifs
        · exact dg_one _
        · rfl
      rw [skew, grp_one, mul_one, h1, one_mul, ih (a + 1) (by omega), Finset.sum_range_succ', add_comm]
      exact congrArg₂ _ (Finset.sum_congr rfl fun i _ => by rw [show a + 1 + i = a + (i + 1) by omega]) rfl
  rw [h L 0 (Nat.zero_add L), tot, Finset.sum_range]
  exact Finset.sum_congr rfl fun i _ => by rw [mvAt, dif_pos (by omega)]; exact congrArg (mv · u v) (Fin.ext (Nat.zero_add _))

/-- **At `q = 1`, `jw` carries `x_u ∂_v` to the operator of the matrix unit on words.** -/
theorem jw_diffOp {u v : ℕ} (hu : u < n + 1) (hv : v < n + 1) (N : ℕ) (φ : Fock R n) :
    jw 1 1 n N (diffOp R n u v φ) = tot N (lt n v) (lt n u) (jw 1 1 n N φ) := by
  rw [← skew_one_eq_tot]
  refine jw_skew (G := 1) (fun c => ?_) (fun _ => rfl) (fun c => ?_) (diffOp_zero hu) N φ
  · rw [mul_one, one_mul, one_smul]
  rw [one_smul, one_mul]
  rcases letter_cases c with rfl | ⟨l, hl, rfl⟩
  · rw [lop_last, if_neg (lt_ne_last _).symm, add_zero, cst_diffOp hu]
  · rw [lop_lt hl, lop_lt (by omega), dOp_diffOp hu hv (by omega)]
    exact congrArg _ (if_congr (lt_inj hl (by omega)).symm rfl rfl)

/-! ### Polynomials of bounded degree -/

variable (mon : Num n (k + 1) D)

/-- `x_u ∂_v` on polynomials of degree at most `k+1`. -/
noncomputable def polyX (u v : Fin (n + 1)) : Module.End R (Tensor R D 1) := polyOp mon (diffOp R n u v)

theorem symW_polyX (u v : Fin (n + 1)) : symW (1 : R) 1 mon ∘ₗ polyX mon u v =
    tot (k + 1) (lt n v) (lt n u) ∘ₗ symW 1 1 mon :=
  symW_polyOp mon (homog_diffOp u.2 v.2) (jw_diffOp u.2 v.2 (k + 1))

/-- `symW` is injective. -/
theorem symW_injective {q qi : R} (h1 : q * qi = 1) (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) :
    Function.Injective (symW q qi mon) := by
  refine (injective_iff_map_eq_zero _).2 fun ψ hψ => ?_
  have := jw_injective h1 hu (k + 1) (incl R mon ψ) (fun a ha => ?_) hψ
  · rw [← trunc_incl mon ψ, this, map_zero]
  · by_contra h
    refine ha ?_
    change (∑ i, ψ (fun _ => i) • Finsupp.single (mon i : Fin (n + 1) → ℕ) (1 : R)) a = 0
    rw [Finsupp.finset_sum_apply]
    exact Finset.sum_eq_zero fun i _ => by
      rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne fun e => h (by rw [e]; exact (mon i).2), smul_zero]

theorem isGl_polyX (hu : ∀ m : ℕ, IsUnit ((m + 1 : ℕ) : R)) : IsGl (polyX (R := R) mon) := fun u v w z => by
  have hinj := symW_injective (R := R) mon (mul_one 1) fun m => by rw [qintOf_at_one]; exact hu m
  have hf : Function.Injective fun u : Fin (n + 1) => lt n u := fun u v e => Fin.ext ((lt_inj (by omega) (by omega)).1 e)
  have H := isGl_tot (R := R) (fun u : Fin (n + 1) => lt n u) hf (k + 1) u v w z
  have h2 : ∀ u v w z, symW (1 : R) 1 mon ∘ₗ (polyX mon u v * polyX mon w z) =
      (tot (k + 1) (lt n v) (lt n u) * tot (k + 1) (lt n z) (lt n w)) ∘ₗ symW 1 1 mon := fun u v w z => by
    refine LinearMap.ext fun ψ => ?_
    have h := fun u v x => LinearMap.congr_fun (symW_polyX (R := R) mon u v) x
    simp only [LinearMap.comp_apply] at h
    rw [LinearMap.comp_apply, LinearMap.comp_apply, Module.End.mul_apply, Module.End.mul_apply, h, h]
  refine LinearMap.ext fun ψ => hinj ?_
  have h3 := fun u v w z => LinearMap.congr_fun (h2 u v w z) ψ
  have h4 := fun u v => LinearMap.congr_fun (symW_polyX (R := R) mon u v) ψ
  simp only [LinearMap.comp_apply] at h3 h4
  rw [LinearMap.add_apply, LinearMap.sub_apply, map_add, map_sub, h3, h3, H, LinearMap.add_apply, LinearMap.sub_apply]
  refine congrArg _ (congrArg₂ _ ?_ ?_)
  · split_ifs
    · exact (h4 _ _).symm
    · exact (map_zero _).symm
  · split_ifs
    · exact (h4 _ _).symm
    · exact (map_zero _).symm

/-- **The embedding of polynomials at every point carries the Casimir tensor of `𝔤𝔩_{n+1}` to the residue of the clusters.** -/
theorem pt_polyX {m : ℕ} {a b : Fin (m + 1)} (hab : a ≠ b) :
    pt one (blockSites m k) (fun _ => symW (1 : R) 1 mon) ∘ₗ endOf R D (m + 1) (glRes (polyX mon) m a b) =
      endOf R (n + 2) (len m k + 1) (blockSum (pairRes (n + 1) m k (0 : R)) a b) ∘ₗ
        pt one (blockSites m k) (fun _ => symW 1 1 mon) := by
  rw [endOf_blockSum_gl hab, glRes, AlgEquiv.apply_symm_apply, glR_eq _ hab]
  have e : glT R (fun u v : Fin (n + 1) => (tot (k + 1) v.castSucc u.castSucc : Module.End R (Tensor R (n + 2) (k + 1)))) =
      glT R fun u v : Fin (n + 1) => tot (k + 1) (lt n v) (lt n u) := by
    have h : ∀ u : Fin (n + 1), lt n u = (Fin.revPerm u).castSucc := fun u => Fin.ext (by simp [lt, Fin.rev])
    simp only [glT, h]
    rw [← Equiv.sum_comp Fin.revPerm]
    exact Finset.sum_congr rfl fun u _ => (Equiv.sum_comp Fin.revPerm _).symm
  rw [e]
  exact pt_glT (isSplit_one _) (isSplit_blockSites m k) _ _ _ fun _ u v => symW_polyX mon u v

end QOU.SchurWeyl.PolyGl
