import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Binomial

/-- The determinant from Section 10 at shifts (2, 1, 2, 0). The lower binomial
index is always nonnegative. The upper argument is rational and can be negative. -/
noncomputable def KKS109.shiftedDet (n : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin n =>
    let k := 4 * j.val + 2
    (2 : ℚ) ^ (i.val + 1) * Ring.choose ((i.val : ℚ) + 4 * (j.val : ℚ) + 2) k
      + Ring.choose (4 * (j.val : ℚ) - (i.val : ℚ)) k).det

/-- The real Gamma product on the right of equation (10.9). -/
noncomputable def KKS109.gammaProduct (n : ℕ) : ℝ :=
  ∏ i ∈ Finset.Icc 1 n,
    let x : ℝ := i
    (Real.Gamma (6 * x - 1) * Real.Gamma ((x + 2) / 4)) /
      (2 * (2 * x - 1) * Real.Gamma (5 * x - 1) * Real.Gamma ((5 * x - 2) / 4))

/-- Koutschan, Krattenthaler and Schlosser, Conjecture 23, equation (10.9). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (KKS109.shiftedDet n : ℝ) = KKS109.gammaProduct n
