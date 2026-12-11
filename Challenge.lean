module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Data.Finset.Lattice.Fold

/-!
# Lang–Waldschmidt: the explicit eight-pair asymptotic

The theorem states eventual admissibility of the integer family below and the
asymptotic equivalent with exponent `-2 + 15 * ε` for each fixed `ε > 0`.
The Challenge is independent of the proof development.
-/

open Filter Topology

@[expose] public noncomputable section

namespace LangWaldschmidt

/-- The eight integral bases in the manuscript, in table order (Lean indices start at 0). -/
def bases (n : ℕ) : Fin 8 → ℤ :=
  let x : ℤ := n
  ![x + 60, x + 30, x - 30, x - 60, x, x ^ 2 - 540, x ^ 2 - 2250, x ^ 2 - 3300]

/-- The eight integral exponents in the manuscript, in the same order as `bases`. -/
def exponents (n : ℕ) : Fin 8 → ℤ :=
  let x : ℤ := n
  ![5148297 * x + 308224840, -10296594 * x - 409003595,
    10296594 * x - 409003595, -5148297 * x + 308224840,
    117318768, 144375000, -70467584, -31788045]

/-- The rational product, with negative integer exponents evaluated in `ℚ`. -/
def value (n : ℕ) : ℚ := ∏ i : Fin 8, (bases n i : ℚ) ^ exponents n i

/-- The absolute difference of the rational product from unity. -/
def gap (n : ℕ) : ℚ := |value n - 1|

/-- The product of the eight absolute base-exponent products, in `ℤ`. -/
def height (n : ℕ) : ℤ := ∏ i : Fin 8, |bases n i * exponents n i|

/-- The maximum of the absolute values of the eight integer exponents. -/
def maxExponent (n : ℕ) : ℤ := Finset.univ.sup' Finset.univ_nonempty (fun i : Fin 8 ↦ |exponents n i|)

/-- Admissibility of the eight-pair tuple: no zero base or exponent, and product distinct from 1. -/
def Admissible (n : ℕ) : Prop :=
  (∀ i : Fin 8, bases n i ≠ 0 ∧ exponents n i ≠ 0) ∧ value n ≠ 1

/-- The expression `Δ(n) * T(n)^(1 + ε) / B(n)`, interpreted in `ℝ`. -/
def normalized (ε : ℝ) (n : ℕ) : ℝ :=
  (gap n : ℝ) * (height n : ℝ) ^ (1 + ε) / (maxExponent n : ℝ)

/-- The eight-pair family is eventually admissible, and the ratio of the normalized
expression to `k * n^(-2 + 15 * ε)` tends to 1 for a positive `k` depending only on `ε`. -/
theorem main_result :
    (∀ᶠ n : ℕ in atTop, Admissible n) ∧
      ∀ ε : ℝ, 0 < ε → ∃ k : ℝ, 0 < k ∧
        Tendsto (fun n : ℕ ↦ normalized ε n / (k * (n : ℝ)^(-2 + 15*ε))) atTop (𝓝 1) := by
  sorry

end LangWaldschmidt
