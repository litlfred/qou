import MathlibExt.FlagScale
import QOU.Transcendental.MathlibExt.SingularLebesgueLocal
import MathlibExt.Smearing.StraightFamily

/-!
# The sum of a cocycle over the flags of a triangulation: spaces with straight simplices

Let `Γ` act on a space `Y` with straight simplices, and on a set `S` of cone points (ideal points). Let `I` be an invariant cocycle on points of
`Y`, and `K c` its value on the tuples with the additional cone point `c`. Suppose that on small tuples `I = Λ ∘ ∂`, and near the cone point `c`
also `K c = Λ - Λ' c ∘ ∂`, where `Λ` is invariant, and `Λ'` is invariant up to the coboundary of functions `Ψ` of points. Then the sum of `K` over
the flags of a triangulation is a sum of values of the functions `Ψ`.

Archimedean step: T1 sum_flags_straight
-/

set_option autoImplicit false

namespace MathlibExt.FlagCycle

open Set Finsupp MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.SubdivisionCone MathlibExt.Smearing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The sum over the flags.** -/
theorem sum_flags_straight {Γ Y S F ι : Type} {G : Type*} [Group Γ] [TopologicalSpace Y] [MulAction Γ Y] [ContinuousConstSMul Γ Y] [SMul Γ S]
    [Fintype F] [DecidableEq F] [AddCommGroup G] (s : Straight Γ Y) {ε : F → ℤ} {v : F → S} {p q : F → Fin 3 → Y} (h : Flags Γ ε v p q)
    (hε : ∀ x, ε x = 1 ∨ ε x = -1) {γ : F → Γ} (hv : ∀ x, v (h.r 3 x) = γ x • v x) (hq : ∀ x j, j ≠ 2 → q (h.r 3 x) j = γ x • q x j)
    {I : (Fin 4 → Y) → G} {K : S → (Fin 3 → Y) → G} {Λ : (Fin 3 → Y) → G} {Λ' : S → (Fin 2 → Y) → G} {Ψ : F → Y → G}
    (hI : ∀ u : Fin 5 → Y, ∑ j : Fin 5, ((-1 : ℤ) ^ (j : ℕ)) • I (u ∘ j.succAbove) = 0) (hIi : ∀ (g : Γ) u, I (g • u) = I u)
    (hK : ∀ c (u : Fin 4 → Y), ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • K c (u ∘ j.succAbove) = I u)
    (hKi : ∀ (g : Γ) c u, K (g • c) (g • u) = K c u) (hΛ : ∀ (g : Γ) u, Λ (g • u) = Λ u)
    {U : ι → Set Y} (hU : ∀ y, ∃ i, U i ∈ nhds y) {N : S → Set Y} (hN : ∀ c, IsOpen (N c))
    (hV : ∀ i (w : Fin 4 → Y), (∀ j, w j ∈ U i) → I w = ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • Λ (w ∘ j.succAbove))
    (hW : ∀ c i (w : Fin 3 → Y), (∀ j, w j ∈ U i ∩ N c) → K c w = Λ w - ∑ j : Fin 3, ((-1 : ℤ) ^ (j : ℕ)) • Λ' c (w ∘ j.succAbove))
    (hqN : ∀ x t, s.S 2 (q x) t ∈ N (v x))
    (hΨ : ∀ x i (w : Fin 2 → Y), (∀ j, w j ∈ U i ∩ N (v x)) → Λ' (γ x • v x) (γ x • w) - Λ' (v x) w = Ψ x (w 1) - Ψ x (w 0)) :
    ∑ x, ε x • K (v x) (p x) = ∑ x ∈ Finset.univ.filter (ε · = 1), (Ψ x (q x 1) - Ψ x (q x 0)) := by
  let A : AffineSimplicial := singular Y
  letI : ∀ n, SMul Γ (A.S n) := fun n => inferInstanceAs (SMul Γ C(Δ n, Y))
  let str : ∀ {n : ℕ}, (Fin (n + 1) → Y) → A.S n := fun {n} w => s.S n w
  let vt : ∀ {n : ℕ}, A.S n → Fin (n + 1) → Y := fun {n} σ i => (show C(Δ n, Y) from σ) (vert n i)
  have vstr : ∀ {n : ℕ} (w : Fin (n + 1) → Y), vt (str w) = w := fun w => funext fun i => s.vertex _ w i
  have vface : ∀ {n : ℕ} (σ : A.S (n + 1)) i, vt (A.act (fv n i) σ) = vt σ ∘ i.succAbove := fun {n} σ i => funext fun j =>
    congrArg (show C(Δ (n + 1), Y) from σ) (lin_vert_apply (fv n i) j)
  have vsmul : ∀ {n : ℕ} (g : Γ) (σ : A.S n), vt (g • σ) = g • vt σ := fun g σ => rfl
  let L : ∀ {n : ℕ}, ((Fin (n + 1) → Y) → G) → (SC A ℤ n →ₗ[ℤ] G) := fun f => linearCombination ℤ fun σ => f (vt σ)
  let L' : ∀ {n : ℕ}, (S → (Fin (n + 1) → Y) → G) → (SC (coneOver S A) ℤ n →ₗ[ℤ] G) := fun f => linearCombination ℤ fun σ => f σ.1 (vt σ.2)
  have hL : ∀ {n : ℕ} (f : (Fin (n + 1) → Y) → G) (σ : A.S n), L f (single σ 1) = f (vt σ) := fun f σ => by
    show linearCombination ℤ _ _ = _; rw [linearCombination_single, one_smul]
  have hL' : ∀ {n : ℕ} (f : S → (Fin (n + 1) → Y) → G) (c : S) (σ : A.S n), L' f (single (c, σ) 1) = f c (vt σ) := fun f c σ => by
    show linearCombination ℤ _ _ = _; rw [linearCombination_single, one_smul]
  have hLb : ∀ {n : ℕ} (f : (Fin (n + 1) → Y) → G) (σ : A.S (n + 1)), L f (sbd n (single σ 1)) =
      ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • f (vt σ ∘ j.succAbove) := fun f σ => by
    rw [sbd_single, map_sum]; exact Finset.sum_congr rfl fun j _ => by rw [map_smul, hL, vface]
  have hLb' : ∀ {n : ℕ} (f : S → (Fin (n + 1) → Y) → G) (c : S) (σ : A.S (n + 1)), L' f (sbd (A := coneOver S A) n (single (c, σ) 1)) =
      ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • f c (vt σ ∘ j.succAbove) := fun f c σ => by
    rw [sbd_single, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul]
    exact congrArg _ ((hL' f c _).trans (by rw [vface]))
  have hs : ∀ (g : Γ) {n : ℕ} (w : Fin (n + 1) → Y), str (fun j => g • w j) = g • str w := fun g n w => ContinuousMap.ext fun t => s.smul n g w t
  have hf : ∀ {n : ℕ} (w : Fin (n + 2) → Y) i, A.act (fv n i) (str w) = str (w ∘ i.succAbove) := fun w i => ContinuousMap.ext fun t => s.face _ i w t
  have hc : ∀ (g : Γ) {m p : ℕ} (w : Fin (m + 1) → Δ p) (σ : A.S p), g • A.act w σ = A.act w (g • σ) := fun _ _ _ _ _ => rfl
  let V : Sieve A := inSets U
  let W : Sieve (coneOver S A) := ⟨fun {n} τ => ∃ i, range (show C(Δ n, Y) from τ.2) ⊆ U i ∩ N τ.1, fun w τ hτ => by
    obtain ⟨i, hi⟩ := hτ
    exact ⟨i, fun _ ⟨t, ht⟩ => hi ⟨lin w t, ht⟩⟩⟩
  have hWs : ∀ x, ∃ r, Leb (A := coneOver S A) W (v x, str (q x)) r := fun x => by
    obtain ⟨r, hr⟩ := SingularLebesgueLocal.exists_leb_of_range (U := fun i => U i ∩ N (v x)) (s.S 2 (q x)) fun t =>
      (hU _).imp fun i hi => Filter.inter_mem hi ((hN _).mem_nhds (hqN x t))
    exact ⟨r, fun a w hw => hr a w hw⟩
  have hI' : ∀ y, L I (sbd 3 y) = 0 := fun y => by
    have : (L I).comp (sbd 3) = 0 := Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ((hLb I σ).trans (hI _))
    exact LinearMap.congr_fun this y
  have hK' : ∀ y, L' K (sbd 2 y) = L I (fwd ℤ (forget S A) 3 y) := fun y => by
    have : (L' K).comp (sbd 2) = (L I).comp (fwd ℤ (forget S A) 3) := Finsupp.lhom_ext' fun σ => LinearMap.ext_ring (by
      show L' K (sbd (A := coneOver S A) 2 (single (σ.1, σ.2) 1)) = L I (fwd ℤ (forget S A) 3 (single σ 1))
      rw [hLb', hK, fwd, lmapDomain_apply, mapDomain_single, hL]; rfl)
    exact LinearMap.congr_fun this y
  obtain ⟨R, hR⟩ := sum_flags (k := ℤ) (str := str) h hs hf hc hI' (fun g σ => by rw [hL, hL, vsmul, hIi]) hK'
    (fun g c σ => by rw [hL', hL', vsmul, hKi]) (Λ := L Λ) (Λ' := L' Λ') (fun g σ => by rw [hL, hL, vsmul, hΛ]) (V := V) (W := W)
    (fun σ ⟨i, hi⟩ => by rw [hL, hLb]; exact hV i _ fun j => hi ⟨_, rfl⟩)
    (fun τ ⟨i, hi⟩ => by
      show L' K (single (τ.1, τ.2) 1) = L Λ (fwd ℤ (forget S A) 2 (single τ 1)) - L' Λ' (sbd (A := coneOver S A) 1 (single (τ.1, τ.2) 1))
      rw [hL', hLb', fwd, lmapDomain_apply, mapDomain_single, hL]; exact hW τ.1 i _ fun j => hi ⟨_, rfl⟩)
    (fun w => SingularLebesgueLocal.exists_leb_of_range (s.S 3 w) fun t => hU _) hWs
  obtain ⟨R', hR'⟩ := sum_cones (k := ℤ) (str := str) (Λ' := L' Λ') h hε hv hq hs hf hc hWs (Ψ := fun x => L fun w => Ψ x (w 0)) (by
    rintro x σ ⟨i, hi⟩
    refine Eq.trans ?_ (hLb (fun w => Ψ x (w 0)) σ).symm
    rw [hL', hL', vsmul, hΨ x i _ fun j => hi ⟨_, rfl⟩, Fin.sum_univ_two]
    show Ψ x (vt σ 1) - Ψ x (vt σ 0) = (-1 : ℤ) ^ 0 • Ψ x (vt σ 1) + (-1 : ℤ) ^ 1 • Ψ x (vt σ 0)
    rw [pow_zero, pow_one, one_smul, neg_smul, one_smul, sub_eq_add_neg])
  have e1 := hR _ (le_max_left R R')
  rw [hR' _ (le_max_right R R'), neg_neg] at e1
  simpa only [hL, hL', vstr, Matrix.cons_val_fin_one] using e1

end MathlibExt.FlagCycle
