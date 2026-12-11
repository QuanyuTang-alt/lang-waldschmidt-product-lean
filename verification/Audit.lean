module

import Solution

open Filter Topology

example :
    (∀ᶠ n : ℕ in atTop, LangWaldschmidt.Admissible n) ∧
      ∀ ε : ℝ, 0 < ε → ∃ k : ℝ, 0 < k ∧
        Tendsto (fun n : ℕ ↦ LangWaldschmidt.normalized ε n /
          (k * (n : ℝ) ^ (-2 + 15 * ε))) atTop (𝓝 1) :=
  LangWaldschmidt.main_result

/-- info: 'LangWaldschmidt.main_result' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms LangWaldschmidt.main_result
