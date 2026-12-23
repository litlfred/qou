/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.Kesten.Mean

/-!
# Averaging a bounded function of several points

Let every point `w` of a set `W` carry a mean `m w` on a set `Y`. A bounded function `F` of `n` points of
`Y` gives a function of `n` points of `W`, by averaging one variable after the other (`multi`).

The order of the averages matters, but the following holds in any order. The average has the same
bounds (`abs_multi_le`), it is linear (`multi_sum`), and leaving out a variable commutes with it
(`multi_face`), so cocycles have cocycles as averages. If a group acts and the means are permuted,
the average of an invariant function is invariant (`multi_smul`). If `m w` is the value at a point,
nothing changes (`multi_dirac`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt

namespace Mean

variable {I : Type*} (μ : Mean I)

theorem const (c : ℝ) : μ.toFun (fun _ => c) = c := by
  simpa [μ.one] using μ.smul c (f := fun _ => 1) ⟨1, by simp⟩

theorem mono {f f' : I → ℝ} (hf : Bdd f) (hf' : Bdd f') (h : ∀ a, f a ≤ f' a) :
    μ.toFun f ≤ μ.toFun f' := by
  have h1 := μ.nonneg (hf'.add (hf.smul (-1))) fun a => by linarith [h a]
  rw [μ.add hf' (hf.smul (-1)), μ.smul (-1) hf] at h1
  linarith

theorem abs_le {f : I → ℝ} {C : ℝ} (h : ∀ a, |f a| ≤ C) : |μ.toFun f| ≤ C := by
  have hb : ∀ c : ℝ, Bdd fun _ : I => c := fun c => ⟨|c|, fun _ => le_rfl⟩
  refine _root_.abs_le.2 ⟨?_, ?_⟩
  · rw [← μ.const (-C)]; exact μ.mono (hb _) ⟨C, h⟩ fun a => (_root_.abs_le.1 (h a)).1
  · rw [← μ.const C]; exact μ.mono ⟨C, h⟩ (hb _) fun a => (_root_.abs_le.1 (h a)).2

end Mean

namespace AmenableCollapse

variable {W Y : Type}

/-- The average of a function of `n` points, one variable after the other. -/
def multi (m : W → Mean Y) : ∀ {n : ℕ}, (Fin n → W) → ((Fin n → Y) → ℝ) → ℝ
  | 0, _, F => F Fin.elim0
  | _ + 1, w, F => (m (w 0)).toFun fun y => multi m (Fin.tail w) fun v => F (Fin.cons y v)

variable {m : W → Mean Y}

theorem abs_multi_le : ∀ {n : ℕ} (w : Fin n → W) {F : (Fin n → Y) → ℝ} {C : ℝ},
    (∀ v, |F v| ≤ C) → |multi m w F| ≤ C
  | 0, _, _, _, h => h _
  | _ + 1, w, _, _, h => (m (w 0)).abs_le fun _ => abs_multi_le _ fun _ => h _

theorem multi_const : ∀ {n : ℕ} (w : Fin n → W) (c : ℝ), multi m w (fun _ => c) = c
  | 0, _, _ => rfl
  | n + 1, w, c => by simp only [multi, multi_const (n := n), Mean.const]

theorem multi_sum {ι : Type} (s : Finset ι) (a : ι → ℝ) : ∀ {n : ℕ} (w : Fin n → W)
    {F : ι → (Fin n → Y) → ℝ}, (∀ i, Bdd (F i)) →
    multi m w (fun v => ∑ i ∈ s, a i * F i v) = ∑ i ∈ s, a i * multi m w (F i)
  | 0, _, _, _ => rfl
  | n + 1, w, F, h => by
    simp only [multi]
    have hb : ∀ i, Bdd fun y => multi m (Fin.tail w) fun v => F i (Fin.cons y v) := fun i =>
      (h i).imp fun C hC y => abs_multi_le _ fun v => hC _
    simp only [multi_sum s a (n := n) (Fin.tail w) (fun i => (h i).comp _)]
    rw [(m (w 0)).sum s fun i _ => (hb i).smul (a i)]
    exact Finset.sum_congr rfl fun i _ => (m (w 0)).smul (a i) (hb i)

/-- **Leaving out a variable commutes with the average.** -/
theorem multi_face : ∀ {n : ℕ} (w : Fin (n + 1) → W) (i : Fin (n + 1)) (F : (Fin n → Y) → ℝ),
    multi m w (fun v => F (v ∘ i.succAbove)) = multi m (w ∘ i.succAbove) F := by
  intro n w i F
  induction n with
  | zero =>
    have e : (fun v : Fin (0 + 1) → Y => F (v ∘ i.succAbove)) = fun _ => F Fin.elim0 :=
      funext fun v => congrArg F (Subsingleton.elim _ _)
    rw [e, multi_const]; rfl
  | succ n ih =>
    refine Fin.cases ?_ (fun i => ?_) i
    · have e : ∀ (y : Y) (v : Fin (n + 1) → Y),
          (Fin.cons y v : Fin (n + 2) → Y) ∘ (0 : Fin (n + 2)).succAbove = v := fun y v =>
        funext fun k => by simp
      simp only [multi.eq_2 m _ w, e, Mean.const]
      exact congrArg (multi m · F) (funext fun k => by simp [Fin.tail])
    · have e : ∀ (y : Y) (v : Fin (n + 1) → Y), (Fin.cons y v : Fin (n + 2) → Y) ∘ i.succ.succAbove =
          Fin.cons y (v ∘ i.succAbove) := fun y v => funext fun k => by
        refine Fin.cases ?_ (fun k => ?_) k <;> simp
      have e' : Fin.tail (w ∘ i.succ.succAbove) = Fin.tail w ∘ i.succAbove :=
        funext fun k => by simp [Fin.tail]
      rw [multi.eq_2 m _ w, multi.eq_2 m _ (w ∘ i.succ.succAbove), e']
      simp only [e, Function.comp_apply, Fin.succ_succAbove_zero]
      exact congrArg _ (funext fun y => ih (Fin.tail w) i fun v => F (Fin.cons y v))

/-- Averages of functions that agree where the means live. -/
theorem multi_congr {A : W → Set Y} (hA : ∀ w f f', Bdd f → Bdd f' → (∀ y ∈ A w, f y = f' y) →
    (m w).toFun f = (m w).toFun f') : ∀ {n : ℕ} (w : Fin n → W) {F F' : (Fin n → Y) → ℝ},
    Bdd F → Bdd F' → (∀ v, (∀ i, v i ∈ A (w i)) → F v = F' v) → multi m w F = multi m w F'
  | 0, _, _, _, _, _, h => h _ fun i => i.elim0
  | n + 1, w, F, F', hF, hF', h => by
    refine hA _ _ _ (hF.imp fun C hC y => abs_multi_le _ fun v => hC _)
      (hF'.imp fun C hC y => abs_multi_le _ fun v => hC _) fun y hy => ?_
    exact multi_congr hA (Fin.tail w) (hF.comp _) (hF'.comp _) fun v hv => h _ fun i => by
      refine Fin.cases ?_ (fun i => ?_) i
      · exact hy
      · exact hv i

/-- If the means are permuted by a group, so are the averages. -/
theorem multi_smul {Γ : Type} [Group Γ] [MulAction Γ W] [MulAction Γ Y]
    (he : ∀ (g : Γ) w f, Bdd f → (m (g • w)).toFun f = (m w).toFun fun y => f (g • y)) (g : Γ) :
    ∀ {n : ℕ} (w : Fin n → W) {F : (Fin n → Y) → ℝ}, Bdd F →
      multi m (g • w) F = multi m w fun v => F (g • v)
  | 0, _, F, _ => congrArg F (Subsingleton.elim _ _)
  | n + 1, w, F, hF => by
    have e : Fin.tail (g • w) = g • Fin.tail w := rfl
    have e' : ∀ (y : Y) (v : Fin n → Y), g • (Fin.cons y v : Fin (n + 1) → Y) =
        Fin.cons (g • y) (g • v) := fun y v => funext fun k => by
      refine Fin.cases ?_ (fun k => ?_) k <;> simp
    rw [multi, multi, Pi.smul_apply, he g _ _ (hF.imp fun C hC y => abs_multi_le _ fun v => hC _), e]
    simp only [e', multi_smul he g (Fin.tail w) (hF.comp _)]

/-- Averages at points are values. -/
theorem multi_dirac : ∀ {n : ℕ} (w : Fin n → W) (v : Fin n → Y),
    (∀ i f, (m (w i)).toFun f = f (v i)) → ∀ F : (Fin n → Y) → ℝ, multi m w F = F v
  | 0, _, _, _, F => congrArg F (Subsingleton.elim _ _)
  | n + 1, w, v, h, F => by
    rw [multi, h 0, multi_dirac (Fin.tail w) (Fin.tail v) (fun i => h i.succ), Fin.cons_self_tail]

end AmenableCollapse

end MathlibExt
