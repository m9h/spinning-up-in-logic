/-!
# Unit 01 (Week 1): Aristotle & The Stoics

Primary texts:
- Aristotle, *Prior Analytics*, Book I, Ch. 1–2 & 4–6
- Sextus Empiricus, *Outlines of Pyrrhonism*, Book II, §§134–167

In this module we encode:
1. Aristotelian assertoric syllogisms (term logic) as predicates over a domain `α : Type`.
2. Chrysippus's five Stoic indemonstrables (propositional logic).

Worked examples are complete; replace `sorry` in the exercises below.
-/

namespace Unit01

section Syllogisms

variable {α : Type} (A B C : α → Prop)

/-- Worked Example: Barbara (Figure 1)
    Every B is C; every A is B; therefore every A is C. -/
theorem barbara
    (hBC : ∀ x, B x → C x)
    (hAB : ∀ x, A x → B x) :
    ∀ x, A x → C x := by
  intro x hAx
  apply hBC
  apply hAB
  exact hAx

/-- Exercise 1.1: Celarent (Figure 1)
    No B is C; every A is B; therefore no A is C. -/
theorem celarent
    (hBC : ∀ x, B x → ¬ C x)
    (hAB : ∀ x, A x → B x) :
    ∀ x, A x → ¬ C x := by
  sorry

/-- Exercise 1.2: Darii (Figure 1)
    Every B is C; some A is B; therefore some A is C. -/
theorem darii
    (hBC : ∀ x, B x → C x)
    (hAB : ∃ x, A x ∧ B x) :
    ∃ x, A x ∧ C x := by
  sorry

/-- Exercise 1.3: Ferio (Figure 1)
    No B is C; some A is B; therefore some A is not C. -/
theorem ferio
    (hBC : ∀ x, B x → ¬ C x)
    (hAB : ∃ x, A x ∧ B x) :
    ∃ x, A x ∧ ¬ C x := by
  sorry

end Syllogisms

section StoicIndemonstrables

variable (P Q : Prop)

/-- Worked Example: First Indemonstrable (Modus Ponens)
    If P then Q; P; therefore Q. -/
theorem stoic_1_modus_ponens (h1 : P → Q) (h2 : P) : Q := by
  exact h1 h2

/-- Exercise 1.4: Second Indemonstrable (Modus Tollens)
    If P then Q; not Q; therefore not P. -/
theorem stoic_2_modus_tollens (h1 : P → Q) (h2 : ¬ Q) : ¬ P := by
  sorry

/-- Exercise 1.5: Third Indemonstrable (Negated Conjunction)
    Not both P and Q; P; therefore not Q. -/
theorem stoic_3_negated_conj (h1 : ¬ (P ∧ Q)) (h2 : P) : ¬ Q := by
  sorry

/-- Exercise 1.6: Fourth Indemonstrable (Disjunctive Syllogism I)
    Either P or Q; P; therefore (if exclusive, not Q) — here we prove the
    classical inclusive version: Either P or Q; not P; therefore Q (Fifth). -/
theorem stoic_5_disjunctive_syllogism_left (h1 : P ∨ Q) (h2 : ¬ P) : Q := by
  sorry

/-- Exercise 1.7: Symmetric Disjunctive Syllogism
    Either P or Q; not Q; therefore P. -/
theorem stoic_5_disjunctive_syllogism_right (h1 : P ∨ Q) (h2 : ¬ Q) : P := by
  sorry

end StoicIndemonstrables

end Unit01
