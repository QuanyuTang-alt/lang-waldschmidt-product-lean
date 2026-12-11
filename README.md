# A counterexample to the Lang–Waldschmidt product bound

Quanyu Tang, Lei Wu, and Shenhao Xu supplied the mathematical proof. Doubao and Codex assisted with its Lean formalization.

## Main theorem

For the eight integer pairs $(a_i(n), b_i(n))$ in the manuscript's Table 1, set

```math
r(n) = \prod_{i=1}^{8} a_i(n)^{b_i(n)}, \qquad
\Delta(n) = \lvert r(n) - 1 \rvert .
```

```math
T(n) = \prod_{i=1}^{8} \lvert a_i(n)b_i(n) \rvert, \qquad
B(n) = \max_{1 \le i \le 8} \lvert b_i(n) \rvert .
```

The integer powers in $r(n)$ are evaluated in $\mathbb{Q}$. For every sufficiently large positive integer $n$, all eight bases and exponents are nonzero and $r(n) \ne 1$. For every fixed $\varepsilon \gt 0$ there exists a constant $k_\varepsilon \gt 0$ such that

```math
\frac{\Delta(n) T(n)^{1+\varepsilon}}{B(n)}
\sim k_\varepsilon n^{-2+15\varepsilon}
\qquad (n \to \infty).
```

`LangWaldschmidt.main_result` states this equivalence as convergence of the quotient to one. [Standalone theorem and family](Challenge.lean) · [Lean proof](Solution.lean)

## Proof and counterexample

With $u = 60/n$, the proof computes the coefficients of the finite Taylor expansion directly. The even powers through degree fourteen cancel. The coefficient of $u^{16}$ in the scaled logarithm is $-23/14745600$, and the remainder is $O(u^{18})$. [Taylor identity and remainder estimate](LangWaldschmidt/Remainder.lean) · [Logarithm and gap estimates](LangWaldschmidt/Logarithm.lean)

Counting the degrees of the bases and exponents gives the growth of $T(n)$ and $B(n)$. Together with the gap estimate, the three limits are

```math
n^{16}\Delta(n) \to d, \qquad
\frac{T(n)}{n^{15}} \to W, \qquad
\frac{B(n)}{n} \to \frac{M}{60}.
```

Here $M = 617795640$, $d = 23 M \cdot 60^{16}/14745600$, and $W \gt 0$ is the product of the absolute leading coefficients of the eight exponent polynomials. Thus $k_\varepsilon = 60 d W^{1+\varepsilon}/M$. [Height and maximum exponent](LangWaldschmidt/Arithmetic.lean) · [Asymptotic constant and limit](LangWaldschmidt/Asymptotic.lean)

Waldschmidt's Conjecture 2.5 proposes that for each $\varepsilon \gt 0$ one can choose $C \gt 0$ such that $\Delta \ge C^m B/T^{1+\varepsilon}$ for every admissible tuple of $m$ integer pairs. [Waldschmidt, *Open Diophantine problems*, p. 257](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/odp.pdf#page=13)

For this eight-pair family, `LangWaldschmidt.eventually_violates_product_bound` proves that for every $0 \lt \varepsilon \lt 2/15$ and every $C \gt 0$, all sufficiently large $n$ give admissible tuples satisfying the strict reverse inequality

```math
\Delta(n) \lt \frac{C^8 B(n)}{T(n)^{1+\varepsilon}}.
```

## Verification

From the repository root, using elan and the pinned toolchain, run

```sh
lake exe cache get
lake build
lake env lean verification/Audit.lean
```

The audit checks the eight rows against the manuscript's rational formulas for every $n$, checks the type of `main_result`, and checks that the proof and corollary use only `propext`, `Classical.choice`, and `Quot.sound`. [Audit source](verification/Audit.lean)

On Linux with Bubblewrap installed, run `bash verification/compare.sh`. Comparator compares `main_result` against the independently stated Challenge and replays the proof with the Lean kernel and `con-ron`. The single `sorry` in `Challenge.lean` marks the statement that Comparator asks the Solution to prove. [Comparator configuration](comparator.json) · [Verification workflow](.github/workflows/lean.yml)

The manuscript fingerprint, authorship, automation disclosures, and scope of the selected theorem are recorded in the [project metadata](formalization.yaml).
