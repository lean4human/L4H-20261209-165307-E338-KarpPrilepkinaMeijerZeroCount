import Mathlib.Analysis.MellinInversion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Data.Set.Card

open MeasureTheory

noncomputable def MeijerZeroCount.gammaQuot {p : ℕ} (a b : Fin p → ℝ) (s : ℂ) : ℂ :=
  (∏ i, Complex.Gamma (a i + s)) / ∏ i, Complex.Gamma (b i + s)

/-- The vertical-contour value on (0, 1), with the improper integral from Theorem 6
of arXiv:1501.05388v2 when the parameter excess is at most one. -/
noncomputable def MeijerZeroCount.meijerG {p : ℕ} (a b : Fin p → ℝ) (x : ℝ) : ℂ :=
  if 1 < ∑ i, (b i - a i) then
    mellinInv 1 (MeijerZeroCount.gammaQuot a b) x
  else
    Filter.limUnder Filter.atTop (fun R : ℝ =>
      ((2 * Real.pi : ℝ) : ℂ)⁻¹ *
        (∫ t in -R..R,
          let s : ℂ := 1 + (t : ℂ) * Complex.I
          (x : ℂ) ^ (-s) * MeijerZeroCount.gammaQuot a b s))

noncomputable def MeijerZeroCount.control {p : ℕ} (a b : Fin p → ℝ) (t : ℝ) : ℝ :=
  ∑ i, (t ^ (a i) - t ^ (b i))

/-- Karp–Prilepkina Conjecture 1, arXiv:1501.05388v2, §2, p. 5. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) (a b : Fin p → ℝ), 0 < p → (∀ i, 0 ≤ a i) →
    0 < ∑ i, (b i - a i) →
    {x : ℝ | x ∈ Set.Ioo 0 1 ∧ MeijerZeroCount.meijerG a b x = 0}.encard ≤
      {t : ℝ | t ∈ Set.Ioo 0 1 ∧ MeijerZeroCount.control a b t = 0}.encard
