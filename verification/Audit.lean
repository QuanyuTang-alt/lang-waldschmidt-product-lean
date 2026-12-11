module

import Solution
import Mathlib.Tactic

open Filter Topology

-- Compare every row with Table 1 of the manuscript before clearing denominators.
open LangWaldschmidt in
example (n : ℕ) (i : Fin 8) :
    let x : ℚ := n
    (bases n i : ℚ) =
      ![x + 60, x + 30, x - 30, x - 60, x, x ^ 2 - 540, x ^ 2 - 2250, x ^ 2 - 3300] i ∧
    (exponents n i : ℚ) / 617795640 =
      ![x / 120 + 229 / 459, -x / 60 - 143 / 216, x / 60 - 143 / 216, -x / 120 + 229 / 459,
        94 / 495, 15625 / 66861, -2048 / 17955, -729 / 14168] i := by
  dsimp only
  constructor <;> fin_cases i <;>
    norm_num [bases, exponents, Matrix.cons_val_zero, Matrix.cons_val_succ] <;> ring

example :
    (∀ᶠ n : ℕ in atTop, LangWaldschmidt.Admissible n) ∧
      ∀ ε : ℝ, 0 < ε → ∃ k : ℝ, 0 < k ∧
        Tendsto (fun n : ℕ ↦ LangWaldschmidt.normalized ε n /
          (k * (n : ℝ) ^ (-2 + 15 * ε))) atTop (𝓝 1) :=
  LangWaldschmidt.main_result

/-- info: 'LangWaldschmidt.main_result' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LangWaldschmidt.main_result

/-- info: 'LangWaldschmidt.eventually_violates_product_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LangWaldschmidt.eventually_violates_product_bound
