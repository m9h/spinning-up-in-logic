/-!
# Core Lean Lab 01 (Unit 05, Week 6): Formal Proof Calculi — Gentzen's Natural Deduction

Primary texts:
- David Hilbert, "On the Infinite" (1925, selections on formalization)
- Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §I & §II.1–5

Interactive mechanized formalization in Lean 4 commences in **Unit 05 (Week 6)**, where Lean's
tactic calculus directly instantiates Gerhard Gentzen's 1934 systems of Natural Deduction
(`NJ` and `NK`) and displays sequent-style proof states (`LJ`/`LK`).

Structural note looking ahead:
- Notice how hypothesis discharge (`imp_self : P → P`), deductive chaining (`syllogism_hypothetical`),
  and currying (`curry_nd : (P ∧ Q → R) ↔ (P → Q → R)`) mirror categorical identity, morphism
  composition, and exponential adjunction—structures we revisit in **Unit 12 (Linear Logic)**
  and **Unit 14 (Lambek's Categorical Logic)**.

## Structure of the Lean Proof State (Infoview or `live.lean-lang.org`)
Within a `by ...` tactic block, Lean displays a sequent-style proof state:
```
P Q : Prop
hp : P
hq : Q
⊢ P ∧ Q
```
- Declarations **above** `⊢` represent active hypotheses (undischarged assumptions in Gentzen's derivation tree).
- The formula **below** `⊢` represents the current consequent (goal) to be established.

## Correspondence Between Gentzen's Rules and Lean 4 Tactics
| Connective | Gentzen Introduction (construct goal) | Gentzen Elimination (apply hypothesis `h`) |
| :---       | :---                                  | :---                                       |
| `P → Q`    | `intro hp`                            | `apply h` or `exact h hp`                  |
| `P ∧ Q`    | `constructor`                         | `cases h with \| intro hp hq => ...`       |
| `P ∨ Q`    | `left` (`Or.inl`) / `right`           | `cases h with \| inl hp => \| inr hq =>`   |
| `¬ P`      | `intro hp` (`¬P` abbreviates `P → False`)| `exact h hp`                            |
| `False`    | *(no introduction rule)*              | `exfalso` (*ex falso quodlibet*)           |
| Classical  | `apply Classical.byContradiction`     | *(Gentzen's `NK` = `NJ` + RAA / LEM)*      |

Preliminary visual derivation environment: Joachim Breitner's *The Incredible Proof Machine*
(https://incredible.pm/) provides a graph-based representation of Gentzen's introduction and elimination rules.
-/

namespace Lab01

variable (P Q R : Prop)

/-- Worked Example 1: `→`-Introduction (`intro`) and hypothesis discharge (`exact`).
    Whereas Hilbert-style axiomatic calculi (Frege, Russell) require multiple axiom
    instantiations to derive `P → P`, Gentzen's Natural Deduction introduces `P` as a
    temporary assumption and discharges it directly. -/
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

/-- Exercise 1.6: Peirce's Law (derivable in classical `NK`, unprovable in intuitionistic `NJ`). -/
theorem peirce_law : ((P → Q) → P) → P := by
  sorry

end Lab01
