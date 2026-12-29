import MathlibExt.FreshCone
import QOU.Transcendental.MathlibExt.FlagSum
import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# The sum over the flags for a cocycle on distinct labelled points

The version of `sum_flags_straight` for cochains that are only defined on tuples of distinct points of a dense subset, and whose local formulas hold
on small balls. The smallness is a predicate `P y r` on the balls.

Archimedean step: T1 sum_flags_labels
-/

set_option autoImplicit false

namespace MathlibExt.FlagCycle

open Finsupp Metric MathlibExt.Smearing MathlibExt.FreshCone MathlibExt.ConeSubdivisionChains

/-- **The sum over the flags**, for labelled points. -/
theorem sum_flags_labels {Γ Y S F A : Type} {G : Type*} [Group Γ] [PseudoMetricSpace Y] [MulAction Γ Y] [IsIsometricSMul Γ Y] [MulAction Γ S]
    [MulAction Γ A] [Fintype F] [DecidableEq F] [AddCommGroup G] (s : Straight Γ Y) (hfree : ∀ (g : Γ) (y : Y), g • y = y → g = 1) {e : A → Y}
    (he : Function.Injective e) (heg : ∀ (g : Γ) a, e (g • a) = g • e a) {ε : F → ℤ} {v : F → S} {p q : F → Fin 3 → A}
    (h : Flags Γ ε v (fun x => e ∘ p x) fun x => e ∘ q x) (hp : ∀ x, Function.Injective (p x)) (hε : ∀ x, ε x = 1 ∨ ε x = -1) {γ : F → Γ}
    (hv : ∀ x, v (h.r 3 x) = γ x • v x) (hq : ∀ x j, j ≠ 2 → q (h.r 3 x) j = γ x • q x j) {I : (Fin 4 → A) → G} {K : S → (Fin 3 → A) → G}
    {Λ : (Fin 3 → A) → G} {Λ' : S → (Fin 2 → A) → G} {Ψ : F → A → G}
    (hI : ∀ u : Fin 5 → A, Function.Injective u → ∑ j : Fin 5, ((-1 : ℤ) ^ (j : ℕ)) • I (u ∘ j.succAbove) = 0) (hIi : ∀ (g : Γ) u, I (g • u) = I u)
    (hK : ∀ c (u : Fin 4 → A), Function.Injective u → ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • K c (u ∘ j.succAbove) = I u)
    (hKi : ∀ (g : Γ) c u, K (g • c) (g • u) = K c u) (hΛ : ∀ (g : Γ) u, Λ (g • u) = Λ u)
    {P : Y → ℝ → Prop} (hP : ∀ y, ∃ r, 0 < r ∧ P y r) (hPg : ∀ (g : Γ) y r, P y r → P (g • y) r)
    (hd : ∀ y r, 0 < r → {a | dist (e a) y < r}.Infinite) {N : S → Set Y} (hN : ∀ c, IsOpen (N c))
    (hV : ∀ y r, P y r → ∀ w : Fin 4 → A, Function.Injective w → (∀ j, dist (e (w j)) y < r) → I w = ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • Λ (w ∘ j.succAbove))
    (hW : ∀ y r, P y r → ∀ c, (ball y r ∩ N c).Nonempty → ∀ w : Fin 3 → A, Function.Injective w → (∀ j, dist (e (w j)) y < r) →
      K c w = Λ w - ∑ j : Fin 3, ((-1 : ℤ) ^ (j : ℕ)) • Λ' c (w ∘ j.succAbove))
    (hqN : ∀ x t, s.S 2 (e ∘ q x) t ∈ N (v x))
    (hΨ : ∀ y r, P y r → ∀ x, (ball y r ∩ N (v x)).Nonempty → ∀ w : Fin 2 → A, Function.Injective w → (∀ j, dist (e (w j)) y < r) →
      Λ' (γ x • v x) (γ x • w) - Λ' (v x) w = Ψ x (w 1) - Ψ x (w 0)) :
    ∑ x, ε x • K (v x) (p x) = ∑ x ∈ Finset.univ.filter (ε · = 1), (Ψ x (q x 1) - Ψ x (q x 0)) := by
  let O : Y → Set A := fun y => {a | ∃ r, 0 < r ∧ P y (4 * r) ∧ dist (e a) y < r}
  obtain ⟨θ, hθ, hb⟩ := exists_chainMap (Γ := Γ) (e := e) (O := O) hfree he heg (fun y => by
      obtain ⟨r, hr, h⟩ := hP y
      refine (hd y (r / 4) (by linarith)).mono fun a ha => ⟨r / 4, by linarith, ?_, ha⟩
      rwa [mul_div_cancel₀ r four_ne_zero])
    (fun g y a ⟨r, hr, h, ha⟩ => ⟨r, hr, hPg g y _ h, by rwa [heg, dist_smul]⟩) fun a => by
      obtain ⟨r, hr, h⟩ := hP (e a)
      exact ⟨r / 4, by linarith, by rwa [mul_div_cancel₀ r four_ne_zero], by rw [dist_self]; linarith⟩
  -- the values of the extended cochains
  let E : ∀ {n : ℕ} {H : Type _} [AddCommGroup H], ((Fin (n + 1) → A) → H) → (Fin (n + 1) → Y) → H := fun {n H _} f u => linearCombination ℤ f (θ n u)
  have Ec : ∀ {n : ℕ} (f f' : (Fin (n + 1) → A) → G) u, (∀ a ∈ (θ n u).support, f a = f' a) → E f u = E f' u := fun f f' u h => by
    show linearCombination ℤ f _ = linearCombination ℤ f' _
    rw [linearCombination_apply, linearCombination_apply]
    exact Finset.sum_congr rfl fun a ha => congrArg (_ • ·) (h a ha)
  have Es : ∀ {n : ℕ} (f : (Fin (n + 1) → A) → G) (a : Fin (n + 1) → A), Function.Injective a → E f (e ∘ a) = f a := fun {n} f a ha => by
    show linearCombination ℤ f _ = _
    rw [(hθ n).id a ha, linearCombination_single, one_smul]
  have Eg : ∀ {n : ℕ} (f : (Fin (n + 1) → A) → G) (g : Γ) u, E f (g • u) = E (fun a => f (g • a)) u := fun {n} f g u => by
    show linearCombination ℤ f _ = _
    rw [(hθ n).smul, act, lmapDomain_apply, linearCombination_mapDomain]; rfl
  have Eb : ∀ {n : ℕ} (f : (Fin (n + 1) → A) → G) (u : Fin (n + 2) → Y), ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • E f (u ∘ j.succAbove) =
      E (fun a => ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • f (a ∘ j.succAbove)) u := fun {n} f u => by
    have h1 : linearCombination ℤ f (bd n (θ (n + 1) u)) = linearCombination ℤ (fun a => ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • f (a ∘ j.succAbove)) (θ (n + 1) u) := by
      have : (linearCombination ℤ f).comp (bd n) = linearCombination ℤ (fun a => ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • f (a ∘ j.succAbove)) :=
        Finsupp.lhom_ext' fun w => LinearMap.ext_ring (by
          show linearCombination ℤ f (bd n (single w 1)) = linearCombination ℤ _ (single w 1)
          rw [bd_single, map_sum, linearCombination_single, one_smul]
          exact Finset.sum_congr rfl fun j _ => by rw [map_smul, linearCombination_single, one_smul])
      exact LinearMap.congr_fun this _
    refine Eq.trans ?_ h1
    rw [hb, map_sum]
    exact Finset.sum_congr rfl fun j _ => (map_smul _ _ _).symm
  have Ea : ∀ {n : ℕ} (f f' : (Fin (n + 1) → A) → G) u, E f u - E f' u = E (fun a => f a - f' a) u := fun f f' u => by
    show linearCombination ℤ f _ - linearCombination ℤ f' _ = linearCombination ℤ _ _
    simp only [linearCombination_apply, Finsupp.sum, smul_sub, Finset.sum_sub_distrib]
  -- the points of the chain of a small tuple are in a good ball
  choose ρ hρ hPρ using hP
  let U : Y → Set Y := fun y => ball y (ρ y / 4)
  have near : ∀ {n : ℕ} (y : Y) (w : Fin (n + 1) → Y), (∀ j, w j ∈ U y) → ∀ a ∈ (θ n w).support, Function.Injective a ∧
      ∃ y' r', P y' r' ∧ (∃ j, w j ∈ ball y' r') ∧ ∀ i, dist (e (a i)) y' < r' := fun {n} y w hw a ha => by
    obtain ⟨h1, h2⟩ := (hθ n).near w a ha
    choose j r hr hPr hd' using h2
    refine ⟨h1, ?_⟩
    obtain ⟨m, hm⟩ := Finite.exists_max r
    have hy := hρ y
    have hw' : ∀ j, dist (w j) y < ρ y / 4 := hw
    rcases le_total (ρ y / 4) (r m) with hc | hc
    · refine ⟨w (j m), 4 * r m, hPr m, ⟨j m, mem_ball_self (by linarith [hr m])⟩, fun i => ?_⟩
      have t1 := dist_triangle (e (a i)) (w (j i)) (w (j m))
      have t2 := dist_triangle_right (w (j i)) (w (j m)) y
      linarith [hd' i, hm i, hw' (j i), hw' (j m)]
    · refine ⟨y, ρ y, hPρ y, ⟨j m, by show dist _ _ < _; linarith [hw' (j m)]⟩, fun i => ?_⟩
      linarith [dist_triangle (e (a i)) (w (j i)) y, hd' i, hm i, hw' (j i)]
  have key := sum_flags_straight (ι := Y) s h hε hv (fun x j hj => by show e _ = _ • e _; rw [hq x j hj, heg])
    (I := E I) (K := fun c => E (K c)) (Λ := E Λ) (Λ' := fun c => E (Λ' c)) (Ψ := fun x y => E (fun a => Ψ x (a 0)) fun _ => y)
    (fun u => by
      rw [Eb, Ec _ (fun _ => 0) u fun a ha => hI a ((hθ 4).near u a ha).1]
      show linearCombination ℤ _ _ = _
      simp [linearCombination_apply])
    (fun g u => by rw [Eg]; simp only [hIi])
    (fun c u => by rw [Eb]; exact Ec _ _ u fun a ha => hK c a ((hθ 3).near u a ha).1)
    (fun g c u => by show E (K (g • c)) (g • u) = E (K c) u; rw [Eg]; simp only [hKi])
    (fun g u => by rw [Eg]; simp only [hΛ]) (U := U) (fun y => ⟨y, ball_mem_nhds _ (by linarith [hρ y])⟩) hN
    (fun y w hw => by
      rw [Eb]
      refine Ec _ _ _ fun a ha => ?_
      obtain ⟨h1, y', r', hP', -, h2⟩ := near y w hw a ha
      exact hV y' r' hP' a h1 h2)
    (fun c y w hw => by
      rw [Eb, Ea]
      refine Ec _ _ _ fun a ha => ?_
      obtain ⟨h1, y', r', hP', ⟨j, hj⟩, h2⟩ := near y w (fun j => (hw j).1) a ha
      exact hW y' r' hP' c ⟨w j, hj, (hw j).2⟩ a h1 h2)
    hqN
    (fun x y w hw => by
      have e1 := Eb (n := 0) (fun a => Ψ x (a 0)) w
      rw [Fin.sum_univ_two] at e1
      have e2 : ∀ j : Fin 2, (w ∘ j.succAbove : Fin 1 → Y) = fun _ => w (j.succAbove 0) := fun j => funext fun i => by rw [Fin.fin_one_eq_zero i]; rfl
      rw [e2, e2] at e1
      have e3 : E (fun a : Fin 1 → A => Ψ x (a 0)) (fun _ => w 1) - E (fun a : Fin 1 → A => Ψ x (a 0)) (fun _ => w 0) =
          E (fun a : Fin 2 → A => Ψ x (a 1) - Ψ x (a 0)) w := by
        refine Eq.trans ?_ (e1.trans (Ec _ _ _ fun a _ => ?_))
        · show _ = (-1 : ℤ) ^ 0 • E _ (fun _ => w 1) + (-1 : ℤ) ^ 1 • E _ (fun _ => w 0)
          rw [pow_zero, pow_one, one_smul, neg_smul, one_smul, sub_eq_add_neg]
        · rw [Fin.sum_univ_two]
          show (-1 : ℤ) ^ 0 • Ψ x (a 1) + (-1 : ℤ) ^ 1 • Ψ x (a 0) = _
          rw [pow_zero, pow_one, one_smul, neg_smul, one_smul, sub_eq_add_neg]
      show E (Λ' (γ x • v x)) (γ x • w) - E (Λ' (v x)) w = _
      rw [Eg, Ea]
      refine (Ec _ _ _ fun a ha => ?_).trans e3.symm
      obtain ⟨h1, y', r', hP', ⟨j, hj⟩, h2⟩ := near y w (fun j => (hw j).1) a ha
      exact hΨ y' r' hP' x ⟨w j, hj, (hw j).2⟩ a h1 h2)
  have e0 : ∀ x a, E (fun a : Fin 1 → A => Ψ x (a 0)) (fun _ => e a) = Ψ x a := fun x a =>
    Es (fun a : Fin 1 → A => Ψ x (a 0)) (fun _ => a) fun i j _ => (Fin.fin_one_eq_zero i).trans (Fin.fin_one_eq_zero j).symm
  refine Eq.trans (Finset.sum_congr rfl fun x _ => ?_) (key.trans (Finset.sum_congr rfl fun x _ => ?_))
  · exact congrArg (ε x • ·) (Es (K (v x)) (p x) (hp x)).symm
  · exact congrArg₂ (· - ·) (e0 x _) (e0 x _)

end MathlibExt.FlagCycle
