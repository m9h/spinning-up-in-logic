# Full 15-Week Syllabus: Reading Notes, Seminar Questions & Practicum

Each week is structured as a **90-minute SJC-style seminar** (primary text + chalkboard) followed by a **60-minute Lean 4 practicum** (translating the week's core logical move into machine-checked proofs in `LogicTutorial/`).

---

## Part I: The Birth of Classical Symbolic Logic (Weeks 1–7)

### Week 1 (Unit 01): The Bridge from SJC — Aristotle & The Stoics
- **Primary Texts:**
  - Aristotle, *Prior Analytics*, Book I, Ch. 1–2 & 4–6 (save Ch. 3 on modal syllogisms for Week 11).
  - Sextus Empiricus, *Outlines of Pyrrhonism*, Book II, §§134–167 (Chrysippus's five indemonstrables).
- **Companion Manual:** *Theorem Proving in Lean 4* (Ch. 1–2: setup & types).
- **Reading Notes:**
  - Notice the fundamental structural divide: Aristotle's logic is a logic of **terms** ("Every $A$ is $B$", "Some $A$ is $B$") bound together by a middle term. The Stoics' logic is a logic of **propositions** ("If the first, then the second; the first; therefore the second").
  - Aristotle takes *Barbara* (`All B are C`, `All A are B` $\vdash$ `All A are C`) as a "perfect" syllogism needing no further proof. Chrysippus takes five propositional rules (Modus Ponens, Modus Tollens, negated conjunction, Disjunctive Syllogism I & II) as *indemonstrable* axioms.
- **Seminar Questions:**
  1. Can every Stoic indemonstrable be translated into an Aristotelian syllogism, or vice versa? Where does each system run out of expressive power?
  2. Why does Sextus Empiricus (a Skeptic!) preserve Stoic logic so carefully—and what is his objection to *valid* vs. *sound* ("true") arguments?
  3. In what sense is a "perfect" syllogism self-evident, and why do we need *reduction* of imperfect syllogisms at all?
- **Chalkboard & Lean 4 Practicum ([`Unit01_AristotleStoics.lean`](LogicTutorial/Unit01_AristotleStoics.lean)):**
  - Encode *Barbara*, *Celarent*, *Darii*, and *Ferio* as quantified implications over a domain `α : Type` (`∀ x, B x → C x`).
  - Prove all five Stoic indemonstrables in Lean's propositional fragment (`intro`, `apply`, `cases`, `exact`).

---

### Week 2 (Unit 02): Algebraizing Thought — George Boole
- **Primary Text:** George Boole, *An Investigation of the Laws of Thought* (1854), Ch. I–III.
- **Companion Manual:** *Logic and Mechanized Reasoning* (Ch. 1–2).
- **Reading Notes:**
  - Boole treats elective symbols $x, y$ as operators selecting classes from a universe $1$ (with $0$ as Nothing). Conjunction is multiplication ($xy$); exclusive disjunction is addition ($x + y$ when disjoint).
  - The philosophical bombshell is **Idempotence**: $x^2 = x$ ("white things that are white are white"). Boole observes that $x(1 - x) = 0$ is literally Aristotle's Law of Non-Contradiction—and that ordinary arithmetic fails $x^2 = x$ except for $0$ and $1$!
- **Seminar Questions:**
  1. What does Boole mean by calling logic "the mathematics of the human intellect" rather than the science of being?
  2. Why does $x^2 = x$ force the algebra of thought to collapse onto $\{0, 1\}$?
  3. Boole uses *exclusive* or ($x + y$ only when $xy = 0$). What breaks in his algebra if we use *inclusive* or?
- **Chalkboard & Lean 4 Practicum ([`Unit02_Boole.lean`](LogicTutorial/Unit02_Boole.lean)):**
  - Work with Lean's `Bool` type (`true` / `false`), boolean algebra laws (`&&`, `||`, `!`), idempotence, and De Morgan's laws via `decide` and case analysis (`cases x`).

---

### Weeks 3–4 (Unit 03): Quantifiers & Function-Argument Structure — Gottlob Frege
- **Primary Texts:**
  - **Week 3:** Gottlob Frege, *Begriffsschrift* (1879), Preface & Part I (§§1–12).
  - **Week 4:** Gottlob Frege, "On Sense and Reference" (*Über Sinn und Bedeutung*, 1892) + *Begriffsschrift* §§13–22 (optional: §§23–31 on the ancestral).
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 4 ("Quantifiers and Equality").
- **Reading Notes:**
  - **Week 3:** Frege's masterstroke is replacing subject-predicate grammar ("Socrates is mortal") with mathematical **function-argument** structure ($\text{Mortal}(\text{Socrates})$). This immediately unlocks *multiple generality* ($\forall x \exists y \, R(x, y)$ vs. $\exists y \forall x \, R(x, y)$)—something neither Aristotle nor Boole could express cleanly.
  - **Week 4:** Why does "$a = b$" carry cognitive value while "$a = a$" is trivial? Frege splits meaning into *Sinn* (Sense: mode of presentation) and *Bedeutung* (Reference: the object itself)—and argues that the *Bedeutung* of a whole declarative sentence is its **Truth Value** (the True or the False).
- **Seminar Questions:**
  1. Why did Frege invent a two-dimensional notation instead of using linear strings, and what did he think ordinary language hides?
  2. How does Frege's distinction between *judgeable content* (`— A`) and *judgment* (`⊢ A`) anticipate the modern distinction between a formula and an asserted theorem?
  3. If the *Bedeutung* of a sentence is just the True or the False, why don't all true sentences mean the same thing?
- **Chalkboard & Lean 4 Practicum ([`Unit03_Frege.lean`](LogicTutorial/Unit03_Frege.lean)):**
  - Week 3 chalkboard: draw 3 propositions in Frege's 2D tree notation, then translate them into $\forall / \exists$ and Lean.
  - Prove quantifier-swap asymmetries (`(∃ y, ∀ x, R x y) → (∀ x, ∃ y, R x y)`, and why the converse fails), De Morgan for quantifiers, and Leibniz's law of equality (`subst`, `rw`).

---

### Weeks 5–6 (Unit 04): Truth Tables & Natural Deduction — Wittgenstein & Gentzen
- **Primary Texts:**
  - **Week 5 (first half):** Ludwig Wittgenstein, *Tractatus Logico-Philosophicus* (1921), Props 4.2–5.15.
  - **Week 5 (second half) & Week 6:** Gerhard Gentzen, "Investigations into Logical Deduction" (1934), §§I–II (`NJ` and `NK`).
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 3 ("Propositions and Proofs").
- **Reading Notes:**
  - **Wittgenstein:** A tautology ($P \lor \neg P$) is true in every row of the truth table—and therefore "says nothing" about the world (it has zero empirical content). Contradictions say nothing for the opposite reason.
  - **Gentzen:** Frege and Russell built *axiomatic* systems (Hilbert-style) where proving $P \to P$ takes five clever substitutions. Gentzen noticed that mathematicians actually reason by *assuming* $P$ temporarily, deriving $Q$, and concluding $P \to Q$ ($\to$-Introduction). Every connective gets a **Introduction** rule (how to build it) and an **Elimination** rule (how to use it).
- **Seminar Questions:**
  1. If tautologies "say nothing" (*Tractatus* 4.461), in what sense is logic informative at all?
  2. Why does Gentzen say the Introduction rules *define* the meaning of the logical constants, while the Elimination rules are consequences of them?
  3. Look at Gentzen's two systems: `NJ` (intuitionistic) and `NK` (classical). What *single* rule separates them?
- **Chalkboard & Lean 4 Practicum ([`Unit04_WittgensteinGentzen.lean`](LogicTutorial/Unit04_WittgensteinGentzen.lean)):**
  - Build a complete correspondence table between Gentzen's `NJ` rules ($\land I, \land E, \lor I, \lor E, \to I, \to E, \bot E$) and Lean 4 tactics (`constructor`, `cases`, `Or.inl`, `intro`, `apply`, `exfalso`).
  - Prove classical equivalences (contraposition, Peirce's Law) using `Classical.byContradiction`.

---

### Week 7 (Unit 05): Syntax vs. Semantics — Alfred Tarski
- **Primary Text:** Alfred Tarski, "The Semantic Conception of Truth and the Foundations of Semantics" (1944). *(Optional deeper reading: "The Concept of Truth in Formalized Languages", 1933, Intro & §1.)*
- **Companion Manual:** *Logic and Mechanized Reasoning*, Ch. 3–4 (syntax vs. valuation semantics).
- **Reading Notes:**
  - Tarski distinguishes **object language** (the formal language we are studying) from **metalanguage** (the richer language in which we talk *about* it).
  - **Convention T:** `"Snow is white" is true iff snow is white.` This gives us the split between **syntactic provability** ($\Gamma \vdash \varphi$, manipulating symbols by Gentzen's rules) and **semantic truth** ($\Gamma \models \varphi$, holding in every model/valuation).
- **Seminar Questions:**
  1. Why does Tarski insist that "true" cannot be defined inside a *semantically closed* language like English without generating the Liar Paradox?
  2. Is Tarski's Convention T a *philosophical theory* of truth (correspondence, coherence, deflationism), or is it neutral among them?
  3. What is the difference between a sentence being *provable* ($\vdash \varphi$) and being *true in a model* ($\mathcal{M} \models \varphi$)?
- **Chalkboard & Lean 4 Practicum ([`Unit05_Tarski.lean`](LogicTutorial/Unit05_Tarski.lean)):**
  - Define a tiny propositional language (`inductive Form`), a Tarskian valuation (`eval : (Nat → Bool) → Form → Bool`), a tiny Gentzen/Hilbert proof relation (`Prov : Form → Prop`), and prove **Soundness**: if `Prov φ`, then `∀ v, eval v φ = true`.

---

## Part II: Breaking the Classical Rules (Weeks 8–15)

### Week 8 (Unit 06): Many-Valued Logic & Future Contingents — Aristotle & Łukasiewicz
- **Primary Texts:**
  - Aristotle, *De Interpretatione*, Ch. 9 ("Tomorrow's Sea-Battle").
  - Jan Łukasiewicz, "On Three-Valued Logic" (1920) & "On Determinism" (1922/1946).
- **Reading Notes:**
  - Classical logic assumes **Bivalence** (every proposition is either $T$ or $F$). Aristotle worries: if "There will be a sea-battle tomorrow" is *already* true today, then tomorrow's battle is necessary—fatalism!
  - Łukasiewicz invents a **third truth value** ($\frac{1}{2}$, *indeterminate / possible*) and defines the truth tables for $\mathbf{Ł}_3$ ($\neg, \land, \lor, \to$). Notice what happens to $P \lor \neg P$ when $P = \frac{1}{2}$!
- **Seminar Questions:**
  1. Does Aristotle himself reject Bivalence in *De Interpretatione* 9, or does he distinguish between $\Box(P \lor \neg P)$ and $\Box P \lor \Box \neg P$?
  2. In Łukasiewicz's $\mathbf{Ł}_3$, why is $\frac{1}{2} \to \frac{1}{2}$ equal to $T$ ($1$), while $\frac{1}{2} \lor \neg \frac{1}{2}$ is only $\frac{1}{2}$?
  3. Does a third truth value actually rescue human freedom, or does it just push determinism up to "it is determined that $P$ has value $\frac{1}{2}$"?
- **Chalkboard & Lean 4 Practicum ([`Unit06_Lukasiewicz.lean`](LogicTutorial/Unit06_Lukasiewicz.lean)):**
  - Define `inductive L3 | T | U | F` in Lean 4, implement Łukasiewicz's connectives, and **prove** that Excluded Middle (`p ∨ ¬p`) fails at `U` while self-implication (`p → p`) still holds for all `p : L3`.

---

### Weeks 9–10 (Unit 07): Intuitionistic / Constructive Logic — Brouwer & Heyting
- **Primary Texts:**
  - **Week 9:** L.E.J. Brouwer, "Intuitionism and Formalism" (1912/1913).
  - **Week 10:** Arend Heyting, *Intuitionism: An Introduction* (1956), Ch. I ("Disputation") & Ch. VII (Logic).
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 3 & 5 (constructive `Prop` vs. `Classical`).
- **Reading Notes:**
  - Brouwer argues that mathematics is a *mental construction*, not a game of marks on paper. Saying "there exists an $x$ with property $P$" is meaningless unless you can *construct* $x$.
  - Therefore, **Excluded Middle** ($P \lor \neg P$) and **Double Negation Elimination** ($\neg\neg P \to P$) are rejected as general laws. Heyting's 1956 *Disputation* is a literal dialogue between *Class*, *Int*, *Form*, *Letter*, *Prag*, and *Sign*—ideal for a Johnnie seminar.
  - **The Lean 4 Click:** Lean's core logic *is* intuitionistic! You never get `P ∨ ¬P` or `¬¬P → P` unless you explicitly import `Classical.em` or `Classical.byContradiction`.
- **Seminar Questions:**
  1. Is intuitionism a restriction on *logic*, or a claim about what mathematical *objects* are?
  2. Why can an intuitionist still prove $\neg\neg(P \lor \neg P)$ even though they refuse to assert $P \lor \neg P$?
  3. In Heyting's *Disputation*, who gets the better of the argument between *Class* and *Int*?
- **Chalkboard & Lean 4 Practicum ([`Unit07_BrouwerHeyting.lean`](LogicTutorial/Unit07_BrouwerHeyting.lean)):**
  - Prove the intuitionistically valid half of De Morgan's laws, $\neg\neg(P \lor \neg P)$, and triple-negation collapse ($\neg\neg\neg P \to \neg P$) **without** `Classical`.
  - Prove that `DNE` ($\forall P, \neg\neg P \to P$) and `LEM` ($\forall P, P \lor \neg P$) are constructively equivalent.

---

### Weeks 11–12 (Unit 08): Modal Logic & Possible Worlds — Lewis, Marcus, & Kripke
- **Primary Texts:**
  - **Week 11:** C.I. Lewis, *A Survey of Symbolic Logic* (1918), Ch. V + Saul Kripke, "Semantical Considerations on Modal Logic" (1963), §§1–3.
  - **Week 12:** Ruth Barcan Marcus, "Modalities and Intensional Languages" (1961) + Kripke (1963), §4.
- **Reading Notes:**
  - **Week 11:** Classical material implication ($P \to Q$) makes "If the moon is made of cheese, then $2+2=4$" true. Lewis introduces strict implication ($\Box(P \to Q)$). Kripke gives $\Box$ and $\Diamond$ a crystal-clear semantics: a triple $(W, R, V)$ of **possible worlds** $W$, an **accessibility relation** $R$, and a valuation $V$. Different properties of $R$ (reflexive, transitive, symmetric) correspond to different modal axioms ($\mathbf{T}, \mathbf{S4}, \mathbf{S5}$)!
  - **Week 12:** Moving from *propositional* to *quantified* modal logic raises deep metaphysical puzzles: Does $\forall x \Box Fx \to \Box \forall x Fx$ (the Barcan Formula) hold? Only if all possible worlds share the same domain of individuals!
- **Seminar Questions:**
  1. Are Kripke's "possible worlds" real universes, useful mathematical fictions, or ways this world *could have been*?
  2. Why does the axiom $\Box P \to P$ ($\mathbf{T}$) correspond to $R$ being reflexive, while $\Box P \to \Box\Box P$ ($\mathbf{4}$) corresponds to $R$ being transitive?
  3. What metaphysical assumptions are hidden inside the Barcan Formula ($\forall x \Box Fx \to \Box \forall x Fx$)?
- **Chalkboard & Lean 4 Practicum ([`Unit08_ModalLogic.lean`](LogicTutorial/Unit08_ModalLogic.lean)):**
  - Define a `KripkeFrame` structure (`World : Type`, `R : World → World → Prop`), define `Box` and `Dia`, and **prove** the modal correspondence theorems:
    - Always: `Box (P → Q) → Box P → Box Q` (Axiom **K**)
    - If `R` is reflexive: `Box P → P` (Axiom **T**)
    - If `R` is transitive: `Box P → Box (Box P)` (Axiom **4**)
    - If `R` is symmetric: `P → Box (Dia P)` (Axiom **B**)

---

### Weeks 13–14 (Unit 09): Paraconsistent Logic & Dialetheism — Belnap & Priest
- **Primary Texts:**
  - **Week 13:** Nuel Belnap, "How a Computer Should Think" (1977) *(companion: "A Useful Four-Valued Logic", 1977)*.
  - **Week 14:** Graham Priest, "The Logic of Paradox" (1979).
- **Reading Notes:**
  - In classical (and intuitionistic!) logic, **Explosion** (*ex falso quodlibet*: $P \land \neg P \vdash Q$) holds: one contradiction infects the entire database and proves every sentence.
  - **Belnap** asks: how should a computer reason when two sensors feed it contradictory data ($T$ and $F$)? He introduces four epistemic states: `None` (neither), `T`, `F`, and `Both` (told both).
  - **Priest** goes further metaphysically: in **LP** (Logic of Paradox), a proposition can be *both true and false* (a *dialetheia*, such as the Liar sentence). Both systems drop Explosion; Priest also drops Modus Ponens for the material conditional!
- **Seminar Questions:**
  1. Belnap's `Both` is *epistemic* ("the database was told both $T$ and $F$"); Priest's `Both` is *ontological* ("some contradictions are actually true"). Can we keep the math while rejecting Priest's metaphysics?
  2. If we drop Explosion ($P \land \neg P \vdash Q$), why do we also lose Disjunctive Syllogism ($P \lor Q, \neg P \vdash Q$)? Can we live without Disjunctive Syllogism?
  3. Does Priest's **LP** actually solve the Liar Paradox, or does it just generate a "Revenge Liar" ("This sentence is *only* false")?
- **Chalkboard & Lean 4 Practicum ([`Unit09_BelnapPriest.lean`](LogicTutorial/Unit09_BelnapPriest.lean)):**
  - Define Belnap's 4-valued `FDE` (`None | True | False | Both`) and Priest's 3-valued `LP` (`T | B | F`), implement negation/conjunction/disjunction, and **prove by counterexample** that Explosion fails in both `FDE` and `LP`, while Excluded Middle still holds in `LP`!

---

### Week 15 (Unit 10): Capstone — Proofs Are Programs
- **Primary Text:** Philip Wadler, "Propositions as Types" (2015). *(Optional deeper reading: Per Martin-Löf, "On the Meanings of the Logical Constants and the Justifications of the Logical Laws", 1983.)*
- **Companion Manual:** *Theorem Proving in Lean 4*, Ch. 2 & 3 (dependent type theory & proof terms).
- **Reading Notes:**
  - Wadler tells the astonishing story of how two completely independent traditions—**Gentzen's** natural deduction (1934) and **Church's** lambda calculus (1932/1936)—turned out to be the *exact same mathematical object* (the **Curry-Howard correspondence**):
    - Proposition $A \to B$ $\iff$ Function type `A → B`
    - Proposition $A \land B$ $\iff$ Product / Pair type `A × B`
    - Proposition $A \lor B$ $\iff$ Sum / Either type `A ⊕ B`
    - Truth $\top$ $\iff$ Unit type `Unit`
    - Falsity $\bot$ $\iff$ Empty type `Empty`
    - A **proof** of $A$ $\iff$ A **program** of type $A$!
- **Seminar Questions:**
  1. Wadler calls Curry-Howard a *discovery*, not an *invention* (like a universal law of nature). Do you buy that?
  2. If proofs are programs, what *program* corresponds to `Classical.em` (Excluded Middle) or `byContradiction`?
  3. Looking back over 15 weeks: did formalizing philosophy in Lean 4 clarify the philosophical arguments, or did it leave something essential behind?
- **Chalkboard & Lean 4 Practicum ([`Unit10_PropositionsAsTypes.lean`](LogicTutorial/Unit10_PropositionsAsTypes.lean)):**
  - Write side-by-side **tactic proofs** (`intro`, `apply`, `constructor`, `cases`) and **raw lambda-calculus proof terms** (`fun x => ...`, `Prod.mk`, `Sum.inl`)—and use `#print` in Lean 4 to see that tactics literally compile down to lambda terms!
