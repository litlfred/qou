import MathlibExt.PBWCrystal.StarOperators
import MathlibExt.PBWCrystal.StarStrings

/-!
# The string module of a vector killed by `e'_i` and its mirror image

Let `w ∈ ker E ∩ ker E*` with `K w = p^h w`, `h ≥ 0`, in the notation of `StarOperators`. The linear map `Φ : V h → U`, `e_{a,k} ↦ F^{(a)} D^{(k)} w`, commutes with right
multiplication by `F_i` and with `E*` (`Phi_G`, `Phi_Es`). So it commutes with `f̃*` and `ẽ*`, and these operators act on the vectors `F^{(a)} D^{(k)} w` as on the
basis of `V h`.

-- Ref: Kashiwara, Duke Math. J. 71 (1993), 839–858, §3.1
-/

namespace QuantumWeight.PBWCrystal.StarOps

open Submodule UqSl2Mod G2

variable {K : Type*} [CommRing K] {p : Kˣ} {U : Type*} [AddCommGroup U] [Module K U] {F G E Es Kw : Module.End K U}

theorem coef_a (a : ℕ) (n : ℤ) : qInt p (a + 1) * v p (n - a) = v p (n - a + 1) * qInt p a + v p (n - 2 * a) := by
  have c1 := Two.qi (p := p) a
  have c3 := Two.br_mul (p := p) a
  revert c1 c3
  generalize qInt p (a + 1) = na'; generalize qInt p a = na; generalize (a : ℤ) = a
  intro c1 c3
  have e1 : na' * v p (n - a) = v p n * (v p (-a) * na') := by v_ring p [n, a, 1]
  have c3' : v p (n - a) * (v p a - v p (-a)) = v p (n - a) * ((v p 1 - v p (-1)) * na) := by rw [c3]
  rw [e1, c1]
  revert c3'
  v_ring p [n, a, 1]

theorem coef_k (k : ℕ) (h : ℤ) : qInt p (k + 1) * (v p (-k) * (1 - v p (2 * (h - k)))) =
    (1 - v p (2 * (h - 2 * k))) + v p (-2) * (v p (1 - k) * (1 - v p (2 * (h - k + 1))) * qInt p k) := by
  have c1 := Two.qi (p := p) k
  have c3 := Two.br_mul (p := p) k
  revert c1 c3
  generalize qInt p (k + 1) = nk'; generalize qInt p k = nk; generalize (k : ℤ) = k
  intro c1 c3
  have e2 : nk' * (v p (-k) * (1 - v p (2 * (h - k)))) = (1 - v p (2 * (h - k))) * (v p (-k) * nk') := by ring
  have c3' : v p (2 * h - 3 * k) * (v p k - v p (-k)) = v p (2 * h - 3 * k) * ((v p 1 - v p (-1)) * nk) := by rw [c3]
  rw [e2, c1]
  revert c3'
  v_ring p [h, k, 1]

variable (O : StarOps p F G E Es Kw) (hu : ∀ n, IsUnit (qInt p (n + 1)))
include O

theorem K_dp {n : ℤ} {x : U} (hx : Kw x = v p n • x) (a : ℕ) : Kw (dp p F a x) = v p (n - 2 * a) • dp p F a x := by
  have h : Kw ((F ^ a) x) = v p (n - 2 * a) • (F ^ a) x := by
    induction a with
    | zero => simpa using hx
    | succ a ih =>
      rw [pow_succ', Module.End.mul_apply, O.K_F, ih, map_smul, smul_smul, v_mul]
      congr 2; push_cast; ring
  rw [dp, LinearMap.smul_apply, map_smul, h, smul_comm]

include hu

omit O in
theorem step {T : Module.End K U} (n : ℕ) (y : U) : qInt p (n + 1) • dp p T (n + 1) y = T (dp p T n y) := by
  rw [← LinearMap.smul_apply, qInt_smul_dp hu]; rfl

theorem Es_dp {n : ℤ} {x : U} (hx : Kw x = v p n • x) (a : ℕ) :
    Es (dp p F (a + 1) x) = dp p F (a + 1) (Es x) + v p (n - a) • dp p F a x := by
  induction a with
  | zero =>
    have h1 : dp p F (0 + 1) = F := by simpa using qInt_smul_dp hu F 0
    rw [h1, O.Es_F, hx]; simp
  | succ a ih =>
    apply (hu (a + 1)).smul_left_cancel.1
    rw [← map_smul, step hu, O.Es_F, ih, K_dp O hx, smul_add, step hu, map_add, map_smul, ← step hu a x]
    have h1 := coef_a (p := p) (a + 1) n
    have h2 : v p (n - ((a + 1 : ℕ) : ℤ) + 1) = v p (n - a) := by congr 1; push_cast; ring
    rw [h2] at h1
    linear_combination (norm := module) (-h1) • dp p F (a + 1) x

theorem Wt.dpD {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) (k : ℕ) : Wt (p := p) E Kw (n - 2 * k) (dp p (DD F G Kw) k x) :=
  (Wt.D_pow O hx k).smul _

theorem Es_dpD {h : ℤ} {w : U} (hw : Wt (p := p) E Kw h w) (h0 : Es w = 0) (k : ℕ) :
    Es (dp p (DD F G Kw) (k + 1) w) = (v p (-k) * (1 - v p (2 * (h - k)))) • dp p (DD F G Kw) k w := by
  induction k with
  | zero =>
    have h1 : dp p (DD F G Kw) (0 + 1) = DD F G Kw := by simpa using qInt_smul_dp hu (DD F G Kw) 0
    rw [h1, Es_D O hw, h0]; simp [v]
  | succ k ih =>
    apply (hu (k + 1)).smul_left_cancel.1
    rw [← map_smul, step hu, Es_D O (Wt.dpD O hu hw (k + 1)), ih, map_smul, ← step hu]
    have h1 := coef_k (p := p) (k + 1) h
    have h2 : v p (1 - ((k + 1 : ℕ) : ℤ)) = v p (-k) := by congr 1; push_cast; ring
    have h3 : v p (2 * (h - ((k + 1 : ℕ) : ℤ) + 1)) = v p (2 * (h - k)) := by congr 1; push_cast; ring
    rw [h2, h3] at h1
    linear_combination (norm := module) (-h1) • dp p (DD F G Kw) (k + 1) w

omit hu
variable {S : Subring K} (hS : AtZero S p) (nilD : ∀ t, E t = 0 → ∃ N, (DD F G Kw ^ N) t = 0)
include hS nilD

theorem dpD_zero {h : ℕ} {w : U} (hw : Wt (p := p) E Kw h w) (h0 : Es w = 0) : dp p (DD F G Kw) (h + 1) w = 0 := by
  have hu := isUnit_qInt hS
  have h1 := Wt.dpD O hu hw (h + 1)
  obtain ⟨N, hN⟩ := nilD _ h1.1
  have h2 := no_long O hS N (h := h - 2 * ((h + 1 : ℕ) : ℤ)) (j := 0) (t := dp p (DD F G Kw) (h + 1) w) (by simpa using h1) hN
    (by rw [zero_add, pow_one, Es_dpD O hu hw h0]; simp [v]) (by push_cast; omega)
  simpa using h2

omit O hS nilD in
/-- `e_{a,k} ↦ F^{(a)} D^{(k)} w`. -/
noncomputable def Phi (p : Kˣ) (F G Kw : Module.End K U) (h : ℕ) (w : U) : Two.V K h →ₗ[K] U :=
  (Two.b h).constr K fun x => dp p F x.1.1 (dp p (DD F G Kw) x.1.2 w)

omit O hS nilD in
theorem Phi_b (h : ℕ) (w : U) (x : Two.J h) : Phi p F G Kw h w (Two.b h x) = dp p F x.1.1 (dp p (DD F G Kw) x.1.2 w) := by
  rw [Phi, Module.Basis.constr_basis]

variable {h : ℕ} {w : U} (hw : Wt (p := p) E Kw h w) (h0 : Es w = 0)
include hw h0

theorem Phi_E' (a k : ℕ) (hk : k ≤ h + 1) : Phi p F G Kw h w (Two.E' h a k) = dp p F a (dp p (DD F G Kw) k w) := by
  rw [Two.E']
  split_ifs with H
  · exact Phi_b h w _
  · obtain rfl : k = h + 1 := by omega
    rw [dpD_zero O hS nilD hw h0, map_zero, map_zero]

theorem Phi_G (x : Two.V K h) : Phi p F G Kw h w (Two.G p h x) = G (Phi p F G Kw h w x) := by
  have hu := isUnit_qInt hS
  refine LinearMap.congr_fun ((Two.b h).ext (f₁ := Phi p F G Kw h w ∘ₗ Two.G p h) (f₂ := G ∘ₗ Phi p F G Kw h w) fun x => ?_) x
  obtain ⟨⟨a, k⟩, hk⟩ := x
  simp only at hk
  rw [LinearMap.comp_apply, LinearMap.comp_apply, Phi_b, Two.b_eq, Two.G_E' _ _ hk, map_add, map_smul, map_smul,
    Phi_E' O hS nilD hw h0 _ _ (by omega), Phi_E' O hS nilD hw h0 _ _ (by omega), map_dp (T := G) O.F_G]
  have h1 := Wt.dpD O hu hw k
  have h2 : G (dp p (DD F G Kw) k w) = DD F G Kw (dp p (DD F G Kw) k w) + F (Kw (dp p (DD F G Kw) k w)) := by rw [DD_apply]; abel
  rw [h2, h1.2, map_smul, map_add, map_smul, ← step hu, map_smul, mul_smul, step hu]
  congr 2
  exact (map_dp (T := F) (fun _ => rfl) a _)

theorem Phi_Es (x : Two.V K h) : Phi p F G Kw h w (Two.Es p h x) = Es (Phi p F G Kw h w x) := by
  have hu := isUnit_qInt hS
  refine LinearMap.congr_fun ((Two.b h).ext (f₁ := Phi p F G Kw h w ∘ₗ Two.Es p h) (f₂ := Es ∘ₗ Phi p F G Kw h w) fun x => ?_) x
  obtain ⟨⟨a, k⟩, hk⟩ := x
  simp only at hk
  have hP := Phi_E' O hS nilD hw h0
  rw [LinearMap.comp_apply, LinearMap.comp_apply, Phi_b, Two.b_eq, Two.Es_E' _ _ hk]
  have h1 : Es (dp p (DD F G Kw) k w) = Phi p F G Kw h w (match k with
      | 0 => 0
      | k + 1 => (v p (-k) * (1 - v p (2 * (h - k)))) • Two.E' h 0 k) := by
    cases k with
    | zero => simpa using h0
    | succ k => rw [Es_dpD O hu hw h0]; simp only [map_smul]; rw [hP _ _ (by omega)]; simp
  cases a with
  | zero => simp only [add_zero, dp_zero, Module.End.one_apply]; exact h1.symm
  | succ a =>
    simp only [Es_dp O hu (Wt.dpD O hu hw k).2, h1]
    cases k with
    | zero => simp only [map_add, map_zero, map_smul, hP _ 0 (by omega)]
    | succ k => simp only [map_add, map_smul, hP _ k (by omega), hP _ (k + 1) (by omega)]; simp

end QuantumWeight.PBWCrystal.StarOps
