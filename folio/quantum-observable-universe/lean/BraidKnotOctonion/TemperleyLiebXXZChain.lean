import BraidKnotOctonion.JimboCoproductCommute
import HeckeTemperleyLieb.TemperleyLiebSpinChainTwo

/-!
# The sum of the Temperley–Lieb generators is the open XXZ chain, for every length

Serves `rem:tl-is-the-xxz-chain`.

`R` is a commutative ring with `q·qi = 1`. The fibre is `V = R²` with the colours `1 = +`, `0 = −`,
and vectors of `V^{⊗(n+1)}` are functions of `c : Fin (n+1) → Fin 2`. The Temperley–Lieb generator
on the strands `k, k+1` is `e_k = q − Ř_k` (`tlGen`), with `Ř_k` the Jimbo braiding of
`JimboCoproduct.braidOpₗ`. In the basis `(+−, −+)` it is `(q, −1; −1, qi)`, and it is zero on `++`
and `−−`.

* `tlRep` — the `e_k` satisfy the Temperley–Lieb relations with loop weight `q + qi`, so they are a
  representation of `TL_{n+1}(q + qi)` on `V^{⊗(n+1)}`;
* `neg_two_tlGen` — on one bond, for `2Δ = q + qi`, `2h = q − qi`, `ι² = −1`,
  `−2e_k = σˣσˣ + σʸσʸ + Δσᶻσᶻ − Δ − h(σᶻ_k − σᶻ_{k+1})`;
* `neg_two_sum_tlGen` — the bonds summed: the `σᶻ` terms telescope to the two ends;
* `xxzOpen_commute_coproducts` — the open chain commutes with the coproducts of `E`, `F`, `K` of
  `U_q(𝔰𝔩₂)` on all `n + 1` sites.

No hypothesis that `2` is invertible: `Δ` and `h` are elements of `R` with the stated doubles.

-- Ref: [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-/

set_option autoImplicit false

namespace QOU.Braiding.XXZChain

open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
open QOU.Braiding.JimboCoproduct QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.TemperleyLiebSpinChainTwo

variable {R : Type*} [CommRing R] {n : ℕ} {q qi : R}

/-! ### The generators -/

/-- The Temperley–Lieb generator `e_k = q − Ř_k` on the strands `k, k+1`. -/
def tlGen (q qi : R) (k : Fin n) : Module.End R (Vec R n 2) :=
  algebraMap R _ q - braidOpₗ q qi k

/-- The entries of the `q`-singlet: `a(−,+) = 1`, `a(+,−) = −q`. -/
def sing (q : R) (x y : Fin 2) : R :=
  if x = 0 ∧ y = 1 then 1 else if x = 1 ∧ y = 0 then -q else 0

theorem swapAt_eq_put (k : Fin n) (c : ColorConfig n 2) :
    swapAt k c = put c k (c k.succ) (c k.castSucc) := by
  funext t
  by_cases h1 : t = k.succ
  · subst h1; rw [put_succ]; simp [swapAt]
  · by_cases h2 : t = k.castSucc
    · subst h2; rw [put_castSucc]; simp [swapAt]
    · simp [swapAt, put, Equiv.swap_apply_of_ne_of_ne h2 h1, h1, h2]

theorem put_self (k : Fin n) (c : ColorConfig n 2) :
    put c k (c k.castSucc) (c k.succ) = c := by
  simp [put]

/-- `e_k` is a multiple of the `q`-singlet on the strands `k, k+1`: it is the rank-one operator
`v ↦ a·(qi·v(−+) − v(+−))`. -/
theorem tlGen_apply (hqi : q * qi = 1) (k : Fin n) (v : Vec R n 2) (c : ColorConfig n 2) :
    tlGen q qi k v c
      = sing q (c k.castSucc) (c k.succ) * (qi * v (put c k 0 1) - v (put c k 1 0)) := by
  have hs := swapAt_eq_put k c
  have hp := put_self k c
  show q * v c - braidOp q qi k v c = _
  rw [braidOp, hs]
  generalize c k.castSucc = x at *
  generalize c k.succ = y at *
  fin_cases x <;> fin_cases y <;> simp [sing, jimboDiag] at hp ⊢ <;> rw [hp] <;>
    first
      | ring1
      | linear_combination (-(v c)) * hqi
      | linear_combination (v (put c k 0 1)) * hqi

theorem tlGen_sq (hqi : q * qi = 1) (i : Fin n) :
    tlGen q qi i * tlGen q qi i
      = algebraMap R (Module.End R (Vec R n 2)) (q + qi) * tlGen q qi i := by
  refine LinearMap.ext fun v => funext fun c => ?_
  simp only [Module.End.mul_apply, tlGen_apply hqi, put_castSucc, put_succ, put_put,
    Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
  simp only [sing]
  norm_num
  split_ifs <;> ring1

theorem tlGen_adj_up (hqi : q * qi = 1) {i j : Fin n} (hij : i.val + 1 = j.val) :
    tlGen q qi i * tlGen q qi j * tlGen q qi i = tlGen q qi i := by
  refine LinearMap.ext fun v => funext fun c => ?_
  simp only [Module.End.mul_apply, tlGen_apply hqi]
  rw [put_i_eq hij c 0 1, put_i_eq hij c 1 0]
  simp only [put_i_put3 hij, put_j_put3 hij, put3_a (neq_ab hij) (neq_ac hij),
    put3_b (neq_bc hij), put3_c, ← succ_eq hij]
  generalize c j.succ = z
  fin_cases z <;> simp only [sing] <;> norm_num <;> split_ifs <;>
    first
      | ring1
      | (generalize v (put3 c i.castSucc i.succ j.succ 0 1 _) = A
         generalize v (put3 c i.castSucc i.succ j.succ 1 0 _) = B
         first
           | linear_combination (A * qi - B) * hqi
           | linear_combination (q * B - q * qi * A) * hqi)

theorem tlGen_adj_down (hqi : q * qi = 1) {i j : Fin n} (hij : i.val + 1 = j.val) :
    tlGen q qi j * tlGen q qi i * tlGen q qi j = tlGen q qi j := by
  refine LinearMap.ext fun v => funext fun c => ?_
  simp only [Module.End.mul_apply, tlGen_apply hqi]
  rw [put_j_eq hij c 0 1, put_j_eq hij c 1 0]
  simp only [put_i_put3 hij, put_j_put3 hij, put3_a (neq_ab hij) (neq_ac hij),
    put3_b (neq_bc hij), put3_c, ← succ_eq hij]
  generalize c i.castSucc = z
  fin_cases z <;> simp only [sing] <;> norm_num <;> split_ifs <;>
    first
      | ring1
      | (generalize v (put3 c i.castSucc i.succ j.succ _ 0 1) = A
         generalize v (put3 c i.castSucc i.succ j.succ _ 1 0) = B
         first
           | linear_combination (A * qi - B) * hqi
           | linear_combination (q * B - q * qi * A) * hqi)

theorem tlGen_comm (hqi : q * qi = 1) {i j : Fin n}
    (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    tlGen q qi i * tlGen q qi j = tlGen q qi j * tlGen q qi i := by
  have hfar' : j.val + 2 ≤ i.val ∨ i.val + 2 ≤ j.val := hfar.symm
  refine LinearMap.ext fun v => funext fun c => ?_
  simp only [Module.End.mul_apply, tlGen_apply hqi, put_jc hfar, put_js hfar, put_jc hfar',
    put_js hfar', put_comm hfar]
  ring

/-- **The action of `TL_{n+1}(q + qi)` on `V^{⊗(n+1)}`**, over any commutative ring with
`q·qi = 1`. -/
noncomputable def tlRep (hqi : q * qi = 1) (n : ℕ) :
    TLFin R (q + qi) n →ₐ[R] Module.End R (Vec R n 2) :=
  lift R (q + qi) adjFin (tlGen q qi) (tlGen_sq hqi)
    (fun i j h => by
      rcases h with h | h
      · exact tlGen_adj_up hqi h
      · exact tlGen_adj_down hqi h)
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      · have h1 : i.val ≠ j.val := fun h' => hij (Fin.ext h')
        have h2 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := h
        exact tlGen_comm hqi (by omega))

@[simp] theorem tlRep_e (hqi : q * qi = 1) (i : Fin n) :
    tlRep hqi n (e R (q + qi) adjFin i) = tlGen q qi i :=
  lift_e R (q + qi) adjFin _ _ _ _ i

/-! ### One-site operators and the XXZ Hamiltonian -/

/-- The one-site operator with entries `A x y` (`e_y ↦ Σ_x A x y e_x`) on the site `m`. -/
def atSite (A : Fin 2 → Fin 2 → R) (m : Fin (n + 1)) : Module.End R (Vec R n 2) where
  toFun v c := ∑ y, A (c m) y * v (Function.update c m y)
  map_add' v w := by funext c; simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' r v := by
    funext c
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem atSite_apply (A : Fin 2 → Fin 2 → R) (m : Fin (n + 1)) (v : Vec R n 2)
    (c : ColorConfig n 2) : atSite A m v c = ∑ y, A (c m) y * v (Function.update c m y) := rfl

/-- `σˣ`. -/
def pX (x y : Fin 2) : R := if x = y then 0 else 1

/-- `σʸ`, with `ι` the chosen root of `−1`: `σʸ(+,−) = −ι`, `σʸ(−,+) = ι`. -/
def pY (ι : R) (x y : Fin 2) : R := if x = y then 0 else if x = 1 then -ι else ι

/-- `σᶻ`: `1` on `+`, `−1` on `−`. -/
def pZ (x y : Fin 2) : R := if x = y then (if x = 1 then 1 else -1) else 0

/-- `H_XXZ = Σ_k (σˣ_k σˣ_{k+1} + σʸ_k σʸ_{k+1} + Δ σᶻ_k σᶻ_{k+1})`. -/
def xxz (ι Δ : R) (n : ℕ) : Module.End R (Vec R n 2) :=
  ∑ k : Fin n, (atSite pX k.castSucc * atSite pX k.succ
    + atSite (pY ι) k.castSucc * atSite (pY ι) k.succ
    + Δ • (atSite pZ k.castSucc * atSite pZ k.succ))

/-- The open chain with its boundary term: `H_XXZ − h(σᶻ_first − σᶻ_last)`. -/
def xxzOpen (ι Δ h : R) (n : ℕ) : Module.End R (Vec R n 2) :=
  xxz ι Δ n - h • (atSite pZ 0 - atSite pZ (Fin.last n))

/-- A product of one-site operators on the two strands of a bond. -/
theorem atSite_mul_atSite (A B : Fin 2 → Fin 2 → R) (k : Fin n) (v : Vec R n 2)
    (c : ColorConfig n 2) :
    (atSite A k.castSucc * atSite B k.succ) v c
      = ∑ x, ∑ y, A (c k.castSucc) x * (B (c k.succ) y * v (put c k x y)) := by
  simp only [Module.End.mul_apply, atSite_apply, Finset.mul_sum,
    Function.update_of_ne (Fin.castSucc_lt_succ (i := k)).ne', put]

theorem atSite_pZ (m : Fin (n + 1)) (v : Vec R n 2) (c : ColorConfig n 2) :
    atSite pZ m v c = (if c m = 1 then 1 else -1) * v c := by
  rw [atSite_apply, Finset.sum_eq_single (c m)]
  · simp [pZ]
  · intro y _ hy; simp [pZ, hy.symm]
  · simp

/-- **One bond.** `−2e_k = σˣσˣ + σʸσʸ + Δσᶻσᶻ − Δ − h(σᶻ_k − σᶻ_{k+1})`. -/
theorem neg_two_tlGen (hqi : q * qi = 1) {ι Δ h : R} (hι : ι * ι = -1) (hΔ : 2 * Δ = q + qi)
    (hh : 2 * h = q - qi) (k : Fin n) :
    (-2 : R) • tlGen q qi k
      = atSite pX k.castSucc * atSite pX k.succ
        + atSite (pY ι) k.castSucc * atSite (pY ι) k.succ
        + Δ • (atSite pZ k.castSucc * atSite pZ k.succ) - algebraMap R _ Δ
        - h • (atSite pZ k.castSucc - atSite pZ k.succ) := by
  refine LinearMap.ext fun v => funext fun c => ?_
  simp only [LinearMap.smul_apply, LinearMap.add_apply, LinearMap.sub_apply, Pi.smul_apply,
    Pi.add_apply, Pi.sub_apply, smul_eq_mul, atSite_mul_atSite, atSite_pZ, tlGen_apply hqi,
    Module.algebraMap_end_apply, Fin.sum_univ_two]
  have hp := put_self k c
  generalize c k.castSucc = x at *
  generalize c k.succ = y at *
  fin_cases x <;> fin_cases y <;> simp [sing, pX, pY, pZ] at hp ⊢ <;> rw [hp] <;> grind

/-- **The sum of the Temperley–Lieb generators is the open XXZ chain**, for every number of sites
`N = n + 1`: `−2 Σ_k e_k = H_XXZ − Δ(N − 1) − h(σᶻ_1 − σᶻ_N)`, `2Δ = q + qi`, `2h = q − qi`. -/
theorem neg_two_sum_tlGen (hqi : q * qi = 1) {ι Δ h : R} (hι : ι * ι = -1)
    (hΔ : 2 * Δ = q + qi) (hh : 2 * h = q - qi) (n : ℕ) :
    (-2 : R) • ∑ k : Fin n, tlGen q qi k
      = xxz ι Δ n - algebraMap R _ (Δ * n)
        - h • (atSite pZ 0 - atSite pZ (Fin.last n)) := by
  have htel : ∀ f : Fin (n + 1) → Module.End R (Vec R n 2),
      ∑ k : Fin n, (f k.castSucc - f k.succ) = f 0 - f (Fin.last n) := by
    intro f
    have h1 := Fin.sum_univ_castSucc f
    rw [Fin.sum_univ_succ] at h1
    rw [Finset.sum_sub_distrib, sub_eq_sub_iff_add_eq_add, ← h1]
  rw [Finset.smul_sum, Finset.sum_congr rfl fun k _ => neg_two_tlGen hqi hι hΔ hh k,
    Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.smul_sum, htel, xxz]
  congr 2
  simp [(Nat.cast_commute n _).eq]

/-! ### The quantum-group symmetry -/

/-- `e_k` commutes with whatever commutes with `Ř_k`. -/
theorem tlGen_commute {Φ : Module.End R (Vec R n 2)} {k : Fin n}
    (hΦ : Commute (braidOpₗ q qi k) Φ) : Commute (tlGen q qi k) Φ :=
  Commute.sub_left (Algebra.commutes q Φ) hΦ

/-- **The open chain is `U_q(𝔰𝔩₂)`-symmetric**: `H_XXZ − h(σᶻ_1 − σᶻ_N)` commutes with the
`N`-site coproducts of `E`, of `F` and of every group-like diagonal, in particular of `K`. -/
theorem xxzOpen_commute_coproducts (hqi : q * qi = 1) {ι Δ h : R} (hι : ι * ι = -1)
    (hΔ : 2 * Δ = q + qi) (hh : 2 * h = q - qi) (n : ℕ) :
    (∀ w, xxzOpen ι Δ h n (coprodE q qi 1 0 w) = coprodE q qi 1 0 (xxzOpen ι Δ h n w)) ∧
      (∀ w, xxzOpen ι Δ h n (coprodF q qi 1 0 w) = coprodF q qi 1 0 (xxzOpen ι Δ h n w)) ∧
      ∀ (g : Fin 2 → R) (w), xxzOpen ι Δ h n (diagOp g w) = diagOp g (xxzOpen ι Δ h n w) := by
  have hform : xxzOpen ι Δ h n
      = (-2 : R) • ∑ k : Fin n, tlGen q qi k + algebraMap R _ (Δ * n) := by
    rw [neg_two_sum_tlGen hqi hι hΔ hh, xxzOpen]; abel
  have key : ∀ Φ : Module.End R (Vec R n 2), (∀ k, Commute (braidOpₗ q qi k) Φ) →
      ∀ w, xxzOpen ι Δ h n (Φ w) = Φ (xxzOpen ι Δ h n w) := by
    intro Φ hΦ w
    have : Commute (xxzOpen ι Δ h n) Φ := by
      rw [hform]
      exact ((Commute.sum_left _ _ _ fun k _ => tlGen_commute (hΦ k)).smul_left _).add_left
        (Algebra.commutes _ Φ)
    exact LinearMap.congr_fun this.eq w
  have h01 : (0 : Fin 2).val + 1 = (1 : Fin 2).val := rfl
  exact ⟨key (tailOpₗ _ _ 1 0) fun k => LinearMap.ext fun w => braidOp_coprodE hqi h01 k w,
    key (tailOpₗ _ _ 0 1) fun k => LinearMap.ext fun w => braidOp_coprodF hqi h01 k w,
    fun g => key (diagOpₗ g) fun k => LinearMap.ext fun w => braidOp_diagOp g k w⟩

end QOU.Braiding.XXZChain
