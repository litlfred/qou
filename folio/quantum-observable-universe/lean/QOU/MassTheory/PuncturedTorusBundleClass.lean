import QOU.MassTheory.NeumannZagierBloch

/-!
# The bundles `RᵃL`: twice the class is in the Bloch group, for every `a ≥ 2`

`RaLSymplectic.raClass_mem_blochGroup_all` gives `det B · ∑_i [z_i] ∈ B(F)` for the gluing rows of the
once-punctured-torus bundle `RᵃL`, for `a ≥ 3`, with `det B = ±2(a − 2)`. The factor `a − 2` comes
from solving the rows for `log (1 − z_i)`. It is not in the geometry of the rows. This file writes
`2 log z_i` in terms of `log (1 − z_j) − log z_j` and finds the factor `2` for every `a ≥ 2`.

Write `e_j = log z_j` and `g_j = log (1 − z_j) − log z_j`. The rows become (`Rows`)

* `4 e_a = 2 g_0 − 2 g_{a−1} − 2 g_a` (the cusp),
* `2 e_{a−1} + 2 e_a = g_0 + g_{a−2} − 2 g_{a−1} − 2 g_a`,
* `2 e_0 = g_1 + g_a − 2 g_0`,
* `2 e_m = g_{m−1} + g_{m+1} − 2 g_m` for `1 ≤ m ≤ a − 2`.

In `2 ∑_j e_j ∧ g_j` the terms `g_i ∧ g_j` cancel in pairs. What is left is `t ∧ (g_a − g_{a−1})`, where
`t = 2 e_a − g_0 + g_{a−1} + g_a` has `2t = 0` by the cusp row. Modulo `2` the other rows say that all `g_j`
with `j` of one parity agree, and that the two parities are joined by `g_1 = g_a` and `g_0 = g_{a−2}`. So
`g_a − g_{a−1}` is even, and the last term is zero.

No symmetry of `A Bᵀ`, no determinant and no case distinction on `a` is used.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-/

set_option autoImplicit false

namespace QOU.Archimedean.PuncturedTorusBundleClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NeumannZagierBloch

section Pairing

variable {E A : Type*} [AddCommGroup E] [AddCommGroup A]

/-- **The rows of `R^{n+2}L`** for `e_j = log z_j` and `g_j = log (1 − z_j) − log z_j`. -/
structure Rows (n : ℕ) (e g : ℕ → E) : Prop where
  cusp : e (n + 2) + e (n + 2) + (e (n + 2) + e (n + 2)) =
    g 0 + g 0 - (g (n + 1) + g (n + 1)) - (g (n + 2) + g (n + 2))
  top : e (n + 1) + e (n + 1) + (e (n + 2) + e (n + 2)) =
    g 0 + g n - (g (n + 1) + g (n + 1)) - (g (n + 2) + g (n + 2))
  bot : e 0 + e 0 = g 1 + g (n + 2) - (g 0 + g 0)
  mid : ∀ m < n, e (m + 1) + e (m + 1) = g m + g (m + 2) - (g (m + 1) + g (m + 1))

variable {n : ℕ} {e g : ℕ → E}

/-- A homomorphism that kills all doubles takes the same value on `g_{n+1}` and `g_{n+2}`. -/
theorem Rows.parity (h : Rows n e g) (φ : E →+ A) (h2 : ∀ x, φ x + φ x = 0) :
    φ (g (n + 2)) = φ (g (n + 1)) := by
  have hs : ∀ m < n, φ (g (m + 2)) = φ (g m) := fun m hm => by
    have h1 := congrArg φ (h.mid m hm)
    simp only [map_add, map_sub, h2, sub_zero] at h1
    calc φ (g (m + 2)) = φ (g m) + φ (g (m + 2)) - φ (g m) := by abel
      _ = 0 - φ (g m) := by rw [← h1]
      _ = φ (g m) + φ (g m) - φ (g m) := by rw [h2]
      _ = φ (g m) := by abel
  have join : ∀ x y : A, x + x = 0 → x + y = 0 → y = x := fun x y hx hxy => by
    rw [← add_left_cancel_iff (a := x), hxy, hx]
  have hb : φ (g (n + 2)) = φ (g 1) := by
    have h1 := congrArg φ h.bot
    simp only [map_add, map_sub, h2, sub_zero] at h1
    exact join _ _ (h2 _) h1.symm
  have ht : φ (g n) = φ (g 0) := by
    have h1 := congrArg φ h.top
    simp only [map_add, map_sub, h2, sub_zero, add_zero] at h1
    exact join _ _ (h2 _) h1.symm
  have pair : ∀ m ≤ n, (φ (g m) = φ (g 0) ∧ φ (g (m + 1)) = φ (g 1)) ∨
      (φ (g m) = φ (g 1) ∧ φ (g (m + 1)) = φ (g 0)) := fun m => by
    induction m with
    | zero => exact fun _ => Or.inl ⟨rfl, rfl⟩
    | succ m ih =>
      intro hm
      have h1 := hs m hm
      rcases ih (Nat.le_of_succ_le hm) with ⟨a, b⟩ | ⟨a, b⟩
      · exact Or.inr ⟨b, h1.trans a⟩
      · exact Or.inl ⟨b, h1.trans a⟩
  rcases pair n le_rfl with ⟨-, b⟩ | ⟨a, b⟩
  · rw [hb, b]
  · rw [hb, b, ← a, ht]

/-- **Twice the Dehn invariant of the rows is zero**, for every alternating pairing. -/
theorem Rows.two_sum (h : Rows n e g) (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0) :
    (2 : ℤ) • ∑ j ∈ Finset.range (n + 3), β (e j) (g j) = 0 := by
  have anti := QOU.Core.AlternatingSquare.antisymm_of_alternating hβ
  have hmid : ∀ k ≤ n, (2 : ℤ) • ∑ j ∈ Finset.range k, β (e (j + 1)) (g (j + 1)) =
      β (g 0) (g 1) - β (g k) (g (k + 1)) := fun k => by
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      rw [Finset.sum_range_succ, smul_add, ih (Nat.le_of_succ_le hk), two_zsmul,
        ← AddMonoidHom.add_apply, ← map_add, h.mid k hk]
      simp only [map_add, map_sub, AddMonoidHom.add_apply, AddMonoidHom.sub_apply, hβ]
      rw [anti (g (k + 1)) (g (k + 2))]
      abel
  have hbot : (2 : ℤ) • β (e 0) (g 0) = β (g 1) (g 0) + β (g (n + 2)) (g 0) := by
    rw [two_zsmul, ← AddMonoidHom.add_apply, ← map_add, h.bot]
    simp only [map_add, map_sub, AddMonoidHom.add_apply, AddMonoidHom.sub_apply, hβ]
    abel
  obtain ⟨t, ht⟩ : ∃ t, t = e (n + 2) + e (n + 2) - g 0 + g (n + 1) + g (n + 2) := ⟨_, rfl⟩
  have ht2 : t + t = 0 := by
    rw [ht]
    calc _ = (e (n + 2) + e (n + 2) + (e (n + 2) + e (n + 2))) -
        (g 0 + g 0 - (g (n + 1) + g (n + 1)) - (g (n + 2) + g (n + 2))) := by abel
      _ = 0 := by rw [h.cusp, sub_self]
  have hpar : β t (g (n + 2)) = β t (g (n + 1)) := h.parity (β t) fun x => by
    rw [← AddMonoidHom.add_apply, ← map_add, ht2, map_zero, AddMonoidHom.zero_apply]
  have hee : e (n + 2) + e (n + 2) = t + g 0 - g (n + 1) - g (n + 2) := by rw [ht]; abel
  have he1 : e (n + 1) + e (n + 1) = g n - g (n + 1) - g (n + 2) - t := by
    have h1 := h.top
    rw [hee] at h1
    rw [eq_sub_of_add_eq h1]
    abel
  have htop1 : (2 : ℤ) • β (e (n + 1)) (g (n + 1)) =
      β (g n) (g (n + 1)) - β (g (n + 2)) (g (n + 1)) - β t (g (n + 1)) := by
    rw [two_zsmul, ← AddMonoidHom.add_apply, ← map_add, he1]
    simp only [map_sub, AddMonoidHom.sub_apply, hβ]
    abel
  have htop2 : (2 : ℤ) • β (e (n + 2)) (g (n + 2)) =
      β t (g (n + 1)) + β (g 0) (g (n + 2)) - β (g (n + 1)) (g (n + 2)) := by
    rw [two_zsmul, ← AddMonoidHom.add_apply, ← map_add, hee]
    simp only [map_sub, map_add, AddMonoidHom.add_apply, AddMonoidHom.sub_apply, hβ, hpar]
    abel
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ', smul_add, smul_add, smul_add,
    hmid n le_rfl, hbot, htop1, htop2, anti (g 0) (g 1), anti (g 0) (g (n + 2)),
    anti (g (n + 1)) (g (n + 2))]
  abel

end Pairing

/-! ## The gluing rows of the bundle -/

section Gluing

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- A family on `Fin N`, extended by zero. -/
def ext {E : Type*} [Zero E] {N : ℕ} (v : Fin N → E) (j : ℕ) : E := if h : j < N then v ⟨j, h⟩ else 0

theorem sum_ext {E A : Type*} [Zero E] [AddCommMonoid A] {N : ℕ} (v : Fin N → E) (φ : ℕ → E → A) :
    ∑ j : Fin N, φ j (v j) = ∑ j ∈ Finset.range N, φ j (ext v j) := by
  rw [← Fin.sum_univ_eq_sum_range fun j => φ j (ext v j)]
  exact Finset.sum_congr rfl fun j _ => by simp only [ext, j.isLt, dite_true]

/-- A combination of four unit vectors picks out four entries. -/
theorem sum_four {E : Type*} [AddCommGroup E] {N p q r t : ℕ} (hp : p < N) (hq : q < N) (hr : r < N)
    (ht : t < N) (a b c d : ℤ) (x : ℕ → E) :
    ∑ j ∈ Finset.range N, (a * ind p j + b * ind q j + c * ind r j + d * ind t j) • x j =
      a • x p + b • x q + c • x r + d • x t := by
  have one : ∀ (c : ℤ) {p : ℕ}, p < N → ∑ j ∈ Finset.range N, (c * ind p j) • x j = c • x p :=
    fun c p hp => by
      rw [Finset.sum_eq_single_of_mem p (Finset.mem_range.2 hp) fun j _ hj => by simp [ind, hj]]
      simp [ind]
  rw [← one a hp, ← one b hq, ← one c hr, ← one d ht, ← Finset.sum_add_distrib,
    ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by rw [add_smul, add_smul, add_smul]

/-- The logarithms `log z_j` of a solution. -/
def logShape {n : ℕ} (s : NZSolution F (Fin (n + 2 + 1)) (raA (n + 2)) (raB (n + 2))) : ℕ → Additive Fˣ :=
  ext fun j => Additive.ofMul (s.w j)

/-- The logarithms `log (1 − z_j)` of a solution. -/
def logCompl {n : ℕ} (s : NZSolution F (Fin (n + 2 + 1)) (raA (n + 2)) (raB (n + 2))) : ℕ → Additive Fˣ :=
  ext fun j => Additive.ofMul (s.w' j)

/-- **The gluing rows of `R^{n+2}L` are the four relations of `Rows`.** -/
theorem rows {n : ℕ} (s : NZSolution F (Fin (n + 2 + 1)) (raA (n + 2)) (raB (n + 2))) :
    Rows n (logShape s) fun j => logCompl s j - logShape s j := by
  have key : ∀ (k : Fin (n + 2 + 1)) {p q r t : ℕ} (a b c d a' b' c' d' : ℤ), p < n + 3 → q < n + 3 →
      r < n + 3 → t < n + 3 →
      (∀ j, raA (n + 2) k j = a * ind p j + b * ind q j + c * ind r j + d * ind t j) →
      (∀ j, raB (n + 2) k j = a' * ind p j + b' * ind q j + c' * ind r j + d' * ind t j) →
      (a • logShape s p + b • logShape s q + c • logShape s r + d • logShape s t) +
        (a' • logCompl s p + b' • logCompl s q + c' • logCompl s r + d' • logCompl s t) = 0 :=
    fun k p q r t a b c d a' b' c' d' hp hq hr ht ha hb => by
      have h := rows_additive s k
      simp only [ha, hb, Finset.sum_add_distrib] at h
      rw [← sum_four hp hq hr ht, ← sum_four hp hq hr ht, logShape, logCompl,
        ← sum_ext _ fun j x => (a * ind p j + b * ind q j + c * ind r j + d * ind t j) • x,
        ← sum_ext _ fun j x => (a' * ind p j + b' * ind q j + c' * ind r j + d' * ind t j) • x]
      exact h
  refine ⟨?_, ?_, ?_, fun m hm => ?_⟩
  · have h := key ⟨0, by omega⟩ (p := 0) (q := n + 1) (r := n + 2) (t := 0) (-2) 2 (-2) 0 2 (-2) (-2) 0
      (by omega) (by omega) (by omega) (by omega)
      (fun j => by change -2 * ind 0 j + 2 * ind (n + 1) j - 2 * ind (n + 2) j = _; ring)
      fun j => by change 2 * ind 0 j - 2 * ind (n + 1) j - 2 * ind (n + 2) j = _; ring
    rw [← sub_eq_zero, ← neg_eq_zero, ← h]
    module
  · have h := key ⟨1, by omega⟩ (p := 0) (q := n) (r := n + 1) (t := n + 2) (-1) (-1) 0 0 1 1 (-2) (-2)
      (by omega) (by omega) (by omega) (by omega)
      (fun j => by change -ind 0 j - ind n j = _; ring)
      fun j => by change ind 0 j + ind n j - 2 * ind (n + 1) j - 2 * ind (n + 2) j = _; ring
    rw [← sub_eq_zero, ← neg_eq_zero, ← h]
    module
  · have h := key ⟨2, by omega⟩ (p := 1) (q := n + 2) (r := 0) (t := 0) (-1) (-1) 0 0 1 1 (-2) 0
      (by omega) (by omega) (by omega) (by omega)
      (fun j => by change -ind 1 j - ind (n + 2) j = _; ring)
      fun j => by change -2 * ind 0 j + ind 1 j + ind (n + 2) j = _; ring
    rw [← sub_eq_zero, ← neg_eq_zero, ← h]
    module
  · have h := key ⟨m + 3, by omega⟩ (p := m) (q := m + 2) (r := m + 1) (t := 0) (-1) (-1) 0 0 1 1 (-2) 0
      (by omega) (by omega) (by omega) (by omega)
      (fun j => by change -ind m j - ind (m + 2) j = _; ring)
      fun j => by change ind m j - 2 * ind (m + 1) j + ind (m + 2) j = _; ring
    rw [← sub_eq_zero, ← neg_eq_zero, ← h]
    module

/-- **Twice the class of `RᵃL` is in the Bloch group**, for every `a = n + 2 ≥ 2` and every solution of the
gluing rows over every commutative ring. -/
theorem two_smul_mem_blochGroup {n : ℕ}
    (s : NZSolution F (Fin (n + 2 + 1)) (raA (n + 2)) (raB (n + 2))) :
    (2 : ℤ) • nzClass s ∈ BlochGroup F := by
  rw [BlochGroup, AddMonoidHom.mem_ker, map_zsmul]
  have h1 : deltaP (wedge F) wedge_antisymm (nzClass s) =
      ∑ i, wedge F (Additive.ofMul (s.w i)) (Additive.ofMul (s.w' i)) := by
    change delta (wedge F) (∑ i, gen (s.w i : F)) = _
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by
      rw [delta_gen _ (s.w i).isUnit (s.hw' i ▸ (s.w' i).isUnit), ← s.hw' i, u_units, u_units]
  have h2 := (rows s).two_sum (wedge F) wedge_self
  simp only [map_sub, wedge_self, sub_zero] at h2
  have h3 : ∑ i, wedge F (Additive.ofMul (s.w i)) (Additive.ofMul (s.w' i)) =
      ∑ j ∈ Finset.range (n + 3), wedge F (logShape s j) (logCompl s j) := by
    rw [← Fin.sum_univ_eq_sum_range fun j => wedge F (logShape s j) (logCompl s j)]
    exact Finset.sum_congr rfl fun j _ => by
      rw [logShape, logCompl, ext, ext, dite_eq_left j.isLt, dite_eq_left j.isLt]
  rw [h1, h3]
  exact h2

end Gluing

end QOU.Archimedean.PuncturedTorusBundleClass

