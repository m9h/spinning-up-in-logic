/-!
# Core Lean Lab 01 (Week 6): Intro to Lean 4 via Gentzen's Natural Deduction

Primary text:
- Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §§I–II

Welcome to Lean 4! We deliberately waited until **Week 6** to open Lean because
Lean's tactic mode IS Gerhard Gentzen's 1934 Natural Deduction (`NJ` and `NK`).

## How to Read the Lean Infoview (or `live.lean-lang.org`)
When you place your cursor inside a `by ...` block, Lean displays a **proof state**:
```
P Q : Prop
hp : P
hq : Q
⊢ P ∧ Q
```
- Everything **above** `⊢` is your current list of open assumptions (Gentzen's leaves).
- Everything **below** `⊢` is the goal you still need to prove.

## Gentzen-to-Lean Rosetta Stone
| Connective | Gentzen Introduction (build goal) | Gentzen Elimination (use hypothesis `h`) |
| :---       | :---                              | :---                                     |
| `P → Q`    | `intro hp`                        | `apply h` or `exact h hp`                |
| `P ∧ Q`    | `constructor`                     | `cases h with \| intro hp hq => ...`     |
| `P ∨ Q`    | `left` (`Or.inl`) / `right`       | `cases h with \| inl hp => \| inr hq =>` |
| `¬ P`      | `intro hp` (`¬P` means `P → False`)| `exact h hp`                             |
| `False`    | *(no introduction rule!)*         | `exfalso` (*ex falso quodlibet*)         |
| Classical  | `apply Classical.byContradiction` | *(Gentzen's `NK` = `NJ` + RAA / LEM)*    |

Warmup tip: before writing text tactics, play 10 minutes of Joachim Breitner's
visual Gentzen blocks at https://incredible.pm/ — then come back here!
-/

namespace Lab01

variable (P Q R : Prop)

/-- Worked Example 1: `→`-Introduction (`intro`) and exact match (`exact`).
    In Frege/Russell's axiomatic systems, `P → P` took 5 clever substitutions.
    In Gentzen's Natural Deduction, you assume `P` and hand it right back. -/
theorem imp_self : P → P := by
  intro hp
  exact hp

/-- Worked Example 2: `∧`-Elimination (`cases`) and `∧`-Introduction (`constructor`). -/
theorem and_comm_nd : P ∧ Q → Q ∧ P := by
  intro h
  cases h with
  | intro hp hq =>
    constructor
    · exact hq
    · exact hp

/-- Worked Example 3: Chaining implications (`→`-Elimination via `apply`). -/
theorem syllogism_hypothetical : (P → Q) → (Q → R) → (P → R) := by
  intro hpq hqr hp
  apply hqr
  apply hpq
  exact hp

/-- Exercise 1.1: `∨`-Elimination (`cases`) and `∨`-Introduction (`left` / `right`). -/
theorem or_comm_nd : P ∨ Q → Q ∨ P := by
  sorry

/-- Exercise 1.2: Currying (`(P ∧ Q → R) ↔ (P → Q → R)`).
    Hint: `↔` is a conjunction of two implications; start with `constructor`. -/
theorem curry_nd : (P ∧ Q → R) ↔ (P → Q → R) := by
  sorry

/-- Exercise 1.3: Distributivity of `∧` over `∨`. -/
theorem and_or_distrib_nd : P ∧ (Q ∨ R) → (P ∧ Q) ∨ (P ∧ R) := by
  sorry

/-- Exercise 1.4: `⊥`-Elimination (`exfalso` — *ex falso quodlibet*).
    Recall that `¬ P` is definitionally `P → False`. -/
theorem exfalso_nd : P → ¬ P → Q := by
  sorry

/-- Exercise 1.5: Classical Contraposition (Gentzen's `NK`, using `Classical.byContradiction`). -/
theorem contraposition_classical : (¬ Q → ¬ P) → (P → Q) := by
  sorry

/-- Exercise 1.6: Peirce's Law (provable in classical `NK`, impossible in constructive `NJ`!). -/
theorem peirce_law : ((P → Q) → P) → P := by
  sorry

end Lab01
