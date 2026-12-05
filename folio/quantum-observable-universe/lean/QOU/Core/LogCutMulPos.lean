import QOU.Core.LogCutAdd
import QOU.Core.CutArithmetic

/-!
# QOU.Core.LogCutMulPos — `log (XY) = log X + log Y` at located real cuts, over `ℚ`

Strangler shard S2 (2026-12-05), step 4. `QOU.Core.LogCutAdd.logCut_mul` proves
`log (ab) = log a + log b` on cuts for rationals `a, b > 0`. This file moves it to
real arguments given as cuts:

* `logCut_mulPos`: for cuts `X, Y` the log image of the product cut
  `CutArithmetic.Cut.mulPos X Y` agrees with the sum of the log images of `X` and `Y`.
  This is the cut form of `Real.log_mul` for two independent positive reals.
* `applyMono_add_agree`: a pointwise agreement `h x ≈ f x + g x` of located cut-valued maps
  on `[lo, hi]` passes to their images at any cut `Z`.
* `logComp_mul_agree`: hence `log (P Z · Q Z) = log (P Z) + log (Q Z)` at a cut `Z`, for maps
  `P, Q` monotone and positive on `[lo, hi]`.

The proofs only compare rational probes: a lower probe of one side and an upper probe of the
other meet at one rational point, where `logCut_mul` and the locatedness of `logCut` close the
gap up to any `ε > 0`.

The sum used here is `QOU.Core.CutApply.Cut.add`. `QOU.Core.CutArithmetic.Cut.add` (PR 11571)
is the same definition at `K = ℚ`; consolidating the two is left for later.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LogCutMulPos

open QOU.Core.LawvereCut QOU.Core.OddModulus QOU.Core.ExpCutAdd QOU.Core.LogCutAdd
open QOU.Core.CutApply

/-! ## Two facts about `logCut` at a rational point -/

/-- Lower probes of `log x` lie below upper probes of `log y` for `0 < x ≤ y`. -/
theorem logCut_le {x y : ℚ} (hx : 0 < x) (hxy : x ≤ y) {a b : ℚ}
    (ha : (logCut x).lower a) (hb : (logCut y).upper b) : a ≤ b :=
  logCut_monoOn (lo := x) (hi := y) hx x y le_rfl hxy le_rfl a b ha hb

/-- The log cut at a positive rational is located. -/
theorem logCut_located {x : ℚ} (hx : 0 < x) : (logCut x).Located := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := logCut_uniformOn (lo := x) (hi := x) hx ε hε
  exact h x x le_rfl le_rfl le_rfl (by rw [sub_self]; exact hδ.le)

/-! ## Two independent real arguments -/

/-- Cuts inside `[lo, hi]`, `0 < lo`, have their product inside `[lo², hi²]`. -/
theorem mulPos_inInterval {X Y : Cut ℚ} {lo hi : ℚ} (hlo : 0 < lo)
    (hX : Cut.InInterval X lo hi) (hY : Cut.InInterval Y lo hi) :
    Cut.InInterval (CutArithmetic.Cut.mulPos X Y) (lo * lo) (hi * hi) := by
  have hhi : 0 < hi := hlo.trans_le (X.ev _ _ hX.1 hX.2)
  exact ⟨⟨lo, lo, hX.1, hY.1, hlo, hlo, le_rfl⟩, ⟨hi, hi, hX.2, hY.2, hhi, hhi, le_rfl⟩⟩

/-- **`log (XY) = log X + log Y` on cuts.** For cuts `X, Y`, the log image of the product
cut over `[lo², hi²]` agrees with the sum of the log images of `X` and `Y` over `[lo, hi]`:
no lower probe of either side lies above an upper probe of the other. -/
theorem logCut_mulPos (X Y : Cut ℚ) {lo hi : ℚ} (hlo : 0 < lo) :
    CutAgree
      (Cut.applyMono logCut (lo * lo) (hi * hi) (logCut_monoOn (mul_pos hlo hlo))
        (CutArithmetic.Cut.mulPos X Y))
      (Cut.add (Cut.applyMono logCut lo hi (logCut_monoOn hlo) X)
        (Cut.applyMono logCut lo hi (logCut_monoOn hlo) Y)) := by
  constructor
  · rintro a b ⟨a', ⟨x₁, y₁, hx₁, hy₁, hx₁0, hy₁0, ha'⟩, hloa, a₀, ha₀, haa⟩
      ⟨b₁, b₂, ⟨x₂, hx₂, _, u₁, hu₁, hub₁⟩, ⟨y₂, hy₂, _, u₂, hu₂, hub₂⟩, hb⟩
    have hxx := X.ev _ _ hx₁ hx₂
    have hyy := Y.ev _ _ hy₁ hy₂
    have hx₂0 : 0 < x₂ := hx₁0.trans_le hxx
    have hy₂0 : 0 < y₂ := hy₁0.trans_le hyy
    have ha'0 : 0 < a' := (mul_pos hlo hlo).trans_le hloa
    have ha'le : a' ≤ x₂ * y₂ := ha'.trans (mul_le_mul hxx hyy hy₁0.le hx₂0.le)
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := logCut_located (mul_pos hx₂0 hy₂0) ε hε
    have k1 := logCut_le ha'0 ha'le ha₀ hs
    have k2 := (logCut_mul hx₂0 hy₂0).1 r (u₁ + u₂) hr ⟨u₁, u₂, hu₁, hu₂, le_rfl⟩
    linarith
  · rintro a b ⟨a₁, a₂, ⟨x₁, hx₁, hlox, l₁, hl₁, hal₁⟩, ⟨y₁, hy₁, hloy, l₂, hl₂, hal₂⟩, ha⟩
      ⟨b', ⟨x₂, y₂, hx₂, hy₂, _, hy₂0, hb'⟩, _, b₀, hb₀, hbb⟩
    have hxx := X.ev _ _ hx₁ hx₂
    have hyy := Y.ev _ _ hy₁ hy₂
    have hx₁0 : 0 < x₁ := hlo.trans_le hlox
    have hy₁0 : 0 < y₁ := hlo.trans_le hloy
    have hle : x₁ * y₁ ≤ b' :=
      (mul_le_mul hxx hyy hy₁0.le (hx₁0.le.trans hxx)).trans hb'
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := logCut_located (mul_pos hx₁0 hy₁0) ε hε
    have k1 := (logCut_mul hx₁0 hy₁0).2 (l₁ + l₂) s ⟨l₁, l₂, hl₁, hl₂, le_rfl⟩ hs
    have k2 := logCut_le (mul_pos hx₁0 hy₁0) hle hr hb₀
    linarith

/-- The log image of a product of located positive cuts is located. -/
theorem logCut_mulPos_located {X Y : Cut ℚ} {lo hi : ℚ} (hlo : 0 < lo)
    (hX : Cut.InInterval X lo hi) (hY : Cut.InInterval Y lo hi) (hXl : X.Located)
    (hYl : Y.Located) :
    (Cut.applyMono logCut (lo * lo) (hi * hi) (logCut_monoOn (mul_pos hlo hlo))
      (CutArithmetic.Cut.mulPos X Y)).Located :=
  Cut.applyMono_located _ _ (logCut_uniformOn (mul_pos hlo hlo)) (mulPos_inInterval hlo hX hY)
    (CutArithmetic.Cut.mulPos_located hXl hYl ⟨lo, hX.1, hlo⟩ ⟨lo, hY.1, hlo⟩)

/-! ## One real argument -/

/-- **Pointwise agreement passes to images.** If on `[lo, hi]` the located monotone cut maps
satisfy `h x ≈ f x + g x`, then at any cut `Z` the image of `h` agrees with the sum of the
images of `f` and `g`. -/
theorem applyMono_add_agree (f g h : ℚ → Cut ℚ) {lo hi : ℚ}
    (hf : Cut.MonoOn f lo hi) (hg : Cut.MonoOn g lo hi) (hh : Cut.MonoOn h lo hi)
    (hfl : ∀ x, lo ≤ x → x ≤ hi → (f x).Located)
    (hgl : ∀ x, lo ≤ x → x ≤ hi → (g x).Located)
    (hhl : ∀ x, lo ≤ x → x ≤ hi → (h x).Located)
    (hagree : ∀ x, lo ≤ x → x ≤ hi → CutAgree (h x) (Cut.add (f x) (g x))) (Z : Cut ℚ) :
    CutAgree (Cut.applyMono h lo hi hh Z)
      (Cut.add (Cut.applyMono f lo hi hf Z) (Cut.applyMono g lo hi hg Z)) := by
  constructor
  · rintro a b ⟨a', ha', hloa, a₀, ha₀, haa⟩
      ⟨b₁, b₂, ⟨x₂, hx₂, hx₂hi, u₁, hu₁, hub₁⟩, ⟨y₂, hy₂, hy₂hi, u₂, hu₂, hub₂⟩, hb⟩
    set c := min x₂ y₂
    have hac : a' ≤ c := le_min (Z.ev _ _ ha' hx₂) (Z.ev _ _ ha' hy₂)
    have hcx : c ≤ x₂ := min_le_left _ _
    have hcy : c ≤ y₂ := min_le_right _ _
    have hlc : lo ≤ c := hloa.trans hac
    have hch : c ≤ hi := hcx.trans hx₂hi
    refine le_of_forall_pos_le_add fun ε hε => ?_
    have hδ : 0 < ε / 3 := by positivity
    obtain ⟨rh, sh, hrh, hsh, h1⟩ := hhl c hlc hch _ hδ
    obtain ⟨rf, sf, hrf, hsf, h2⟩ := hfl c hlc hch _ hδ
    obtain ⟨rg, sg, hrg, hsg, h3⟩ := hgl c hlc hch _ hδ
    have k1 := hh a' c hloa hac hch a₀ sh ha₀ hsh
    have k2 := (hagree c hlc hch).1 rh (sf + sg) hrh ⟨sf, sg, hsf, hsg, le_rfl⟩
    have k3 := hf c x₂ hlc hcx hx₂hi rf u₁ hrf hu₁
    have k4 := hg c y₂ hlc hcy hy₂hi rg u₂ hrg hu₂
    linarith
  · rintro a b ⟨a₁, a₂, ⟨x₁, hx₁, hlox, l₁, hl₁, hal₁⟩, ⟨y₁, hy₁, hloy, l₂, hl₂, hal₂⟩, ha⟩
      ⟨b', hb', hbhi, b₀, hb₀, hbb⟩
    set c := max x₁ y₁
    have hcb : c ≤ b' := max_le (Z.ev _ _ hx₁ hb') (Z.ev _ _ hy₁ hb')
    have hxc : x₁ ≤ c := le_max_left _ _
    have hyc : y₁ ≤ c := le_max_right _ _
    have hlc : lo ≤ c := hlox.trans hxc
    have hch : c ≤ hi := hcb.trans hbhi
    refine le_of_forall_pos_le_add fun ε hε => ?_
    have hδ : 0 < ε / 3 := by positivity
    obtain ⟨rh, sh, hrh, hsh, h1⟩ := hhl c hlc hch _ hδ
    obtain ⟨rf, sf, hrf, hsf, h2⟩ := hfl c hlc hch _ hδ
    obtain ⟨rg, sg, hrg, hsg, h3⟩ := hgl c hlc hch _ hδ
    have k1 := hf x₁ c hlox hxc hch l₁ sf hl₁ hsf
    have k2 := hg y₁ c hloy hyc hch l₂ sg hl₂ hsg
    have k3 := (hagree c hlc hch).2 (rf + rg) sh ⟨rf, rg, hrf, hrg, le_rfl⟩ hsh
    have k4 := hh c b' hlc hcb hbhi rh b₀ hrh hb₀
    linarith

/-- A product of maps monotone and positive on `[lo, hi]` is monotone there. -/
theorem monotoneOn_mul {P Q : ℚ → ℚ} {lo hi : ℚ} (hP : MonotoneOn P (Set.Icc lo hi))
    (hQ : MonotoneOn Q (Set.Icc lo hi)) (hPpos : 0 < P lo) (hQpos : 0 < Q lo) :
    MonotoneOn (fun x => P x * Q x) (Set.Icc lo hi) := by
  intro x hx y hy hxy
  have hlx : lo ∈ Set.Icc lo hi := ⟨le_rfl, hx.1.trans hx.2⟩
  have hPx : 0 < P x := hPpos.trans_le (hP hlx hx hx.1)
  have hQx : 0 < Q x := hQpos.trans_le (hQ hlx hx hx.1)
  exact mul_le_mul (hP hx hy hxy) (hQ hx hy hxy) hQx.le (hPx.le.trans (hP hx hy hxy))

/-- **`log (P Z · Q Z) = log (P Z) + log (Q Z)` at a cut `Z`.** For maps `P, Q` monotone and
positive on `[lo, hi]`, the log image of `P·Q` at any cut `Z` agrees with the sum of the log
images of `P` and `Q` there. -/
theorem logComp_mul_agree {P Q : ℚ → ℚ} {lo hi : ℚ} (hP : MonotoneOn P (Set.Icc lo hi))
    (hQ : MonotoneOn Q (Set.Icc lo hi)) (hPpos : 0 < P lo) (hQpos : 0 < Q lo) (Z : Cut ℚ) :
    CutAgree
      (Cut.applyMono (fun x => logCut (P x * Q x)) lo hi
        (LogCutOrder.logComp_monoOn (monotoneOn_mul hP hQ hPpos hQpos) (mul_pos hPpos hQpos)) Z)
      (Cut.add (Cut.applyMono (fun x => logCut (P x)) lo hi (LogCutOrder.logComp_monoOn hP hPpos) Z)
        (Cut.applyMono (fun x => logCut (Q x)) lo hi (LogCutOrder.logComp_monoOn hQ hQpos) Z)) := by
  have hPx : ∀ x, lo ≤ x → x ≤ hi → 0 < P x := fun x h1 h2 =>
    hPpos.trans_le (hP ⟨le_rfl, h1.trans h2⟩ ⟨h1, h2⟩ h1)
  have hQx : ∀ x, lo ≤ x → x ≤ hi → 0 < Q x := fun x h1 h2 =>
    hQpos.trans_le (hQ ⟨le_rfl, h1.trans h2⟩ ⟨h1, h2⟩ h1)
  exact applyMono_add_agree _ _ _ _ _ _
    (fun x h1 h2 => logCut_located (hPx x h1 h2)) (fun x h1 h2 => logCut_located (hQx x h1 h2))
    (fun x h1 h2 => logCut_located (mul_pos (hPx x h1 h2) (hQx x h1 h2)))
    (fun x h1 h2 => logCut_mul (hPx x h1 h2) (hQx x h1 h2)) Z

/-! ## Three factors (the splay defect) -/

/-- `log (xyw) = log x + log y + log w` on cuts at positive rationals. -/
theorem logCut_mul3 {x y w : ℚ} (hx : 0 < x) (hy : 0 < y) (hw : 0 < w) :
    CutAgree (logCut (x * y * w)) (Cut.add (Cut.add (logCut x) (logCut y)) (logCut w)) := by
  have hxy := mul_pos hx hy
  have A := logCut_mul hxy hw
  have B := logCut_mul hx hy
  constructor
  · rintro a b ha ⟨b₁, u₃, ⟨u₁, u₂, hu₁, hu₂, hb₁⟩, hu₃, hb⟩
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := logCut_located hxy ε hε
    have k1 := A.1 a (s + u₃) ha ⟨s, u₃, hs, hu₃, le_rfl⟩
    have k2 := B.1 r (u₁ + u₂) hr ⟨u₁, u₂, hu₁, hu₂, le_rfl⟩
    linarith
  · rintro a b ⟨a₁, l₃, ⟨l₁, l₂, hl₁, hl₂, ha₁⟩, hl₃, ha⟩ hb
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := logCut_located hxy ε hε
    have k1 := B.2 (l₁ + l₂) s ⟨l₁, l₂, hl₁, hl₂, le_rfl⟩ hs
    have k2 := A.2 (r + l₃) b ⟨r, l₃, hr, hl₃, le_rfl⟩ hb
    linarith

/-- **`log (XYW) = log X + log Y + log W` on cuts.** For cuts `X, Y, W`, the log image of the
product cut over `[lo³, hi³]` agrees with the sum of the three log images over `[lo, hi]`.
Taking `W` for the real point of `E(ab)/(E(a)E(b))` this is the cut form of the splay-defect
identity `log E(ab) − log E(a) − log E(b) = log (E(ab)/(E(a)E(b)))`. -/
theorem logCut_mulPos3 (X Y W : Cut ℚ) {lo hi : ℚ} (hlo : 0 < lo) :
    CutAgree
      (Cut.applyMono logCut (lo * lo * lo) (hi * hi * hi) (logCut_monoOn (by positivity))
        (CutArithmetic.Cut.mulPos (CutArithmetic.Cut.mulPos X Y) W))
      (Cut.add (Cut.add (Cut.applyMono logCut lo hi (logCut_monoOn hlo) X)
        (Cut.applyMono logCut lo hi (logCut_monoOn hlo) Y))
        (Cut.applyMono logCut lo hi (logCut_monoOn hlo) W)) := by
  constructor
  · rintro a b ⟨a', ⟨p₁, w₁, ⟨x₁, y₁, hx₁, hy₁, hx₁0, hy₁0, hp₁⟩, hw₁, _, hw₁0, ha'⟩, hloa,
        a₀, ha₀, haa⟩
      ⟨b₁₂, b₃, ⟨b₁, b₂, ⟨x₂, hx₂, _, u₁, hu₁, hub₁⟩, ⟨y₂, hy₂, _, u₂, hu₂, hub₂⟩, hb₁₂⟩,
        ⟨w₂, hw₂, _, u₃, hu₃, hub₃⟩, hb⟩
    have hxx := X.ev _ _ hx₁ hx₂
    have hyy := Y.ev _ _ hy₁ hy₂
    have hww := W.ev _ _ hw₁ hw₂
    have hx₂0 : 0 < x₂ := hx₁0.trans_le hxx
    have hy₂0 : 0 < y₂ := hy₁0.trans_le hyy
    have hw₂0 : 0 < w₂ := hw₁0.trans_le hww
    have ha'0 : 0 < a' := (show (0 : ℚ) < lo * lo * lo by positivity).trans_le hloa
    have e1 : x₁ * y₁ ≤ x₂ * y₂ := mul_le_mul hxx hyy hy₁0.le hx₂0.le
    have e2 : x₁ * y₁ * w₁ ≤ x₂ * y₂ * w₂ := mul_le_mul e1 hww hw₁0.le (by positivity)
    have e3 : p₁ * w₁ ≤ x₁ * y₁ * w₁ := mul_le_mul_of_nonneg_right hp₁ hw₁0.le
    have ha'le : a' ≤ x₂ * y₂ * w₂ := ha'.trans (e3.trans e2)
    have hp0 : 0 < x₂ * y₂ * w₂ := by positivity
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := logCut_located hp0 ε hε
    have k1 := logCut_le ha'0 ha'le ha₀ hs
    have k2 := (logCut_mul3 hx₂0 hy₂0 hw₂0).1 r (u₁ + u₂ + u₃) hr
      ⟨u₁ + u₂, u₃, ⟨u₁, u₂, hu₁, hu₂, le_rfl⟩, hu₃, le_rfl⟩
    linarith
  · rintro a b ⟨a₁₂, a₃, ⟨a₁, a₂, ⟨x₁, hx₁, hlox, l₁, hl₁, hal₁⟩,
        ⟨y₁, hy₁, hloy, l₂, hl₂, hal₂⟩, ha₁₂⟩, ⟨w₁, hw₁, hlow, l₃, hl₃, hal₃⟩, ha⟩
      ⟨b', ⟨p₂, w₂, ⟨x₂, y₂, hx₂, hy₂, _, _, hp₂⟩, hw₂, _, _, hb'⟩, _, b₀, hb₀, hbb⟩
    have hxx := X.ev _ _ hx₁ hx₂
    have hyy := Y.ev _ _ hy₁ hy₂
    have hww := W.ev _ _ hw₁ hw₂
    have hx₁0 : 0 < x₁ := hlo.trans_le hlox
    have hy₁0 : 0 < y₁ := hlo.trans_le hloy
    have hw₁0 : 0 < w₁ := hlo.trans_le hlow
    have e1 : x₁ * y₁ ≤ x₂ * y₂ := mul_le_mul hxx hyy hy₁0.le (hx₁0.le.trans hxx)
    have e2 : x₁ * y₁ ≤ p₂ := e1.trans hp₂
    have e3 : x₁ * y₁ * w₁ ≤ p₂ * w₂ :=
      mul_le_mul e2 hww hw₁0.le ((show (0 : ℚ) < x₁ * y₁ by positivity).le.trans e2)
    have hp0 : 0 < x₁ * y₁ * w₁ := by positivity
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := logCut_located hp0 ε hε
    have k1 := (logCut_mul3 hx₁0 hy₁0 hw₁0).2 (l₁ + l₂ + l₃) s
      ⟨l₁ + l₂, l₃, ⟨l₁, l₂, hl₁, hl₂, le_rfl⟩, hl₃, le_rfl⟩ hs
    have k2 := logCut_le hp0 (e3.trans hb') hr hb₀
    linarith

/-! ## Agreement is an equivalence through located cuts -/

theorem cutAgree_symm {c d : Cut ℚ} (h : CutAgree c d) : CutAgree d c := ⟨h.2, h.1⟩

/-- Agreement passes through a located middle cut. -/
theorem cutAgree_trans {c m d : Cut ℚ} (h₁ : CutAgree c m) (h₂ : CutAgree m d)
    (hm : m.Located) : CutAgree c d := by
  constructor
  · intro a b ha hb
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := hm ε hε
    have k1 := h₁.1 a s ha hs
    have k2 := h₂.1 r b hr hb
    linarith
  · intro a b ha hb
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨r, s, hr, hs, hrs⟩ := hm ε hε
    have k1 := h₂.2 a s ha hs
    have k2 := h₁.2 r b hr hb
    linarith

/-! ## Sums of two images -/

private theorem add_add_le (f₁ g₁ f₂ g₂ : ℚ → Cut ℚ) {lo hi : ℚ}
    (hf₁ : Cut.MonoOn f₁ lo hi) (hg₁ : Cut.MonoOn g₁ lo hi) (hf₂ : Cut.MonoOn f₂ lo hi)
    (hg₂ : Cut.MonoOn g₂ lo hi)
    (hl₁ : ∀ x, lo ≤ x → x ≤ hi → (f₁ x).Located ∧ (g₁ x).Located)
    (hl₂ : ∀ x, lo ≤ x → x ≤ hi → (f₂ x).Located ∧ (g₂ x).Located)
    (hle : ∀ x, lo ≤ x → x ≤ hi → ∀ a b, (Cut.add (f₁ x) (g₁ x)).lower a →
      (Cut.add (f₂ x) (g₂ x)).upper b → a ≤ b) (Z : Cut ℚ) :
    ∀ a b, (Cut.add (Cut.applyMono f₁ lo hi hf₁ Z) (Cut.applyMono g₁ lo hi hg₁ Z)).lower a →
      (Cut.add (Cut.applyMono f₂ lo hi hf₂ Z) (Cut.applyMono g₂ lo hi hg₂ Z)).upper b →
      a ≤ b := by
  rintro a b ⟨a₁, a₂, ⟨x₁, hx₁, hlox, l₁, hp₁, hal₁⟩, ⟨y₁, hy₁, hloy, l₂, hp₂, hal₂⟩, ha⟩
    ⟨b₁, b₂, ⟨x₂, hx₂, hx₂hi, u₁, hu₁, hub₁⟩, ⟨y₂, hy₂, hy₂hi, u₂, hu₂, hub₂⟩, hb⟩
  set c := max x₁ y₁
  have hc1 : c ≤ x₂ := max_le (Z.ev _ _ hx₁ hx₂) (Z.ev _ _ hy₁ hx₂)
  have hc2 : c ≤ y₂ := max_le (Z.ev _ _ hx₁ hy₂) (Z.ev _ _ hy₁ hy₂)
  have hxc : x₁ ≤ c := le_max_left _ _
  have hyc : y₁ ≤ c := le_max_right _ _
  have hlc : lo ≤ c := hlox.trans hxc
  have hch : c ≤ hi := hc1.trans hx₂hi
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hδ : 0 < ε / 4 := by positivity
  obtain ⟨r₁, s₁, hr₁, hs₁, e₁⟩ := (hl₁ c hlc hch).1 _ hδ
  obtain ⟨r₂, s₂, hr₂, hs₂, e₂⟩ := (hl₁ c hlc hch).2 _ hδ
  obtain ⟨r₃, s₃, hr₃, hs₃, e₃⟩ := (hl₂ c hlc hch).1 _ hδ
  obtain ⟨r₄, s₄, hr₄, hs₄, e₄⟩ := (hl₂ c hlc hch).2 _ hδ
  have k1 := hf₁ x₁ c hlox hxc hch l₁ s₁ hp₁ hs₁
  have k2 := hg₁ y₁ c hloy hyc hch l₂ s₂ hp₂ hs₂
  have k3 := hle c hlc hch (r₁ + r₂) (s₃ + s₄) ⟨r₁, r₂, hr₁, hr₂, le_rfl⟩
    ⟨s₃, s₄, hs₃, hs₄, le_rfl⟩
  have k4 := hf₂ c x₂ hlc hc1 hx₂hi r₃ u₁ hr₃ hu₁
  have k5 := hg₂ c y₂ hlc hc2 hy₂hi r₄ u₂ hr₄ hu₂
  linarith

/-- **Pointwise agreement of two sums passes to images.** If on `[lo, hi]` the located
monotone cut maps satisfy `f₁ x + g₁ x ≈ f₂ x + g₂ x`, then at any cut `Z` the sums of their
images agree. -/
theorem applyMono_add_add_agree (f₁ g₁ f₂ g₂ : ℚ → Cut ℚ) {lo hi : ℚ}
    (hf₁ : Cut.MonoOn f₁ lo hi) (hg₁ : Cut.MonoOn g₁ lo hi) (hf₂ : Cut.MonoOn f₂ lo hi)
    (hg₂ : Cut.MonoOn g₂ lo hi)
    (hl₁ : ∀ x, lo ≤ x → x ≤ hi → (f₁ x).Located ∧ (g₁ x).Located)
    (hl₂ : ∀ x, lo ≤ x → x ≤ hi → (f₂ x).Located ∧ (g₂ x).Located)
    (hagree : ∀ x, lo ≤ x → x ≤ hi → CutAgree (Cut.add (f₁ x) (g₁ x)) (Cut.add (f₂ x) (g₂ x)))
    (Z : Cut ℚ) :
    CutAgree (Cut.add (Cut.applyMono f₁ lo hi hf₁ Z) (Cut.applyMono g₁ lo hi hg₁ Z))
      (Cut.add (Cut.applyMono f₂ lo hi hf₂ Z) (Cut.applyMono g₂ lo hi hg₂ Z)) :=
  ⟨add_add_le f₁ g₁ f₂ g₂ hf₁ hg₁ hf₂ hg₂ hl₁ hl₂ (fun x h1 h2 => (hagree x h1 h2).1) Z,
    add_add_le f₂ g₂ f₁ g₁ hf₂ hg₂ hf₁ hg₁ hl₂ hl₁ (fun x h1 h2 => (hagree x h1 h2).2) Z⟩

end QOU.Core.LogCutMulPos
